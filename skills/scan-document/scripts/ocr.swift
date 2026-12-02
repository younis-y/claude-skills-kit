#!/usr/bin/env swift
//
// ocr.swift — Mac-native OCR using Apple's Vision framework.
//
// Extracts text from an image OR a PDF (rendered page-by-page via PDFKit),
// using only system frameworks — no Homebrew, no Python, no model downloads.
//
// Usage:
//   swift ocr.swift <image-or-pdf> [--langs en-US,fr-FR]
//
// Output: recognized text on stdout (Markdown "## Page N" headers for PDFs).
// Exit codes: 0 ok, 1 runtime error, 2 bad arguments.

import Foundation
import Vision
import ImageIO
import CoreGraphics
import PDFKit

func die(_ message: String, _ code: Int32) -> Never {
    FileHandle.standardError.write((message + "\n").data(using: .utf8)!)
    exit(code)
}

// --- Arguments --------------------------------------------------------------
let args = CommandLine.arguments
guard args.count >= 2 else {
    die("usage: swift ocr.swift <image-or-pdf> [--langs en-US,fr-FR]", 2)
}
let inputPath = args[1]
var languages: [String] = []
if let i = args.firstIndex(of: "--langs"), i + 1 < args.count {
    languages = args[i + 1].split(separator: ",").map(String.init)
}

// --- OCR a single CGImage ---------------------------------------------------
func recognize(_ image: CGImage) -> String {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    request.usesLanguageCorrection = true
    if languages.isEmpty {
        // macOS 13+: let Vision pick the script/language itself.
        request.automaticallyDetectsLanguage = true
    } else {
        request.recognitionLanguages = languages
    }

    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    do {
        try handler.perform([request])
    } catch {
        die("error: OCR failed: \(error.localizedDescription)", 1)
    }
    guard let observations = request.results else { return "" }

    // Vision uses a bottom-left origin and does not guarantee reading order.
    // Quantize midY into row bands so the comparator is a strict weak ordering,
    // then read top-to-bottom, left-to-right.
    let band: CGFloat = 0.012
    return observations
        .compactMap { obs -> (row: Int, x: CGFloat, text: String)? in
            guard let best = obs.topCandidates(1).first else { return nil }
            let row = Int((obs.boundingBox.midY / band).rounded())
            return (row, obs.boundingBox.minX, best.string)
        }
        .sorted { $0.row != $1.row ? $0.row > $1.row : $0.x < $1.x }
        .map { $0.text }
        .joined(separator: "\n")
}

// --- Render one PDF page to a white-backed bitmap ---------------------------
func render(_ page: PDFPage, scale: CGFloat) -> CGImage? {
    let bounds = page.bounds(for: .mediaBox)
    let width = Int(bounds.width * scale)
    let height = Int(bounds.height * scale)
    guard width > 0, height > 0,
          let ctx = CGContext(
              data: nil, width: width, height: height,
              bitsPerComponent: 8, bytesPerRow: 0,
              space: CGColorSpaceCreateDeviceRGB(),
              bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
    else { return nil }

    ctx.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 1))
    ctx.fill(CGRect(x: 0, y: 0, width: width, height: height))
    ctx.scaleBy(x: scale, y: scale)
    ctx.translateBy(x: -bounds.origin.x, y: -bounds.origin.y)
    page.draw(with: .mediaBox, to: ctx)
    return ctx.makeImage()
}

// --- Dispatch on input type -------------------------------------------------
let url = URL(fileURLWithPath: inputPath)
guard FileManager.default.fileExists(atPath: url.path) else {
    die("error: no such file: \(inputPath)", 1)
}

if url.pathExtension.lowercased() == "pdf" {
    guard let doc = PDFDocument(url: url) else {
        die("error: could not open PDF: \(inputPath)", 1)
    }
    let scale: CGFloat = 3.0  // ~216 DPI: enough detail for reliable OCR.
    var pages: [String] = []
    for i in 0..<doc.pageCount {
        guard let page = doc.page(at: i) else { continue }
        guard let image = render(page, scale: scale) else {
            die("error: could not render PDF page \(i + 1)", 1)
        }
        pages.append("## Page \(i + 1)\n\n" + recognize(image))
    }
    print(pages.joined(separator: "\n\n"))
} else {
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        die("error: could not load image: \(inputPath)", 1)
    }
    print(recognize(image))
}
