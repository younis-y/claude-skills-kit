# Vendor plugin catalogue

216 third-party plugins from the official Claude Code marketplace (`claude-plugins-official`) that help with development. The install scripts do **not** add them: most connect to a vendor service and need your own account or API key.

Install one with:

    claude plugin install <name>@claude-plugins-official


## Database

| Plugin | What it does |
|---|---|
| `aiven` | Easily deploy managed PostgreSQL (pg), Kafka, OpenSearch, Clickhouse and other databases, streaming and apps. Free tier available, up and running in minutes. |
| `alloydb` | Create, connect, and interact with an AlloyDB for PostgreSQL database and data. |
| `alloydb-omni` | Create, connect, and interact with an AlloyDB Omni database and data. |
| `altimate-code` | Delegates dbt and warehouse work to altimate-code, a specialized CLI agent with 100+ purpose-built data tools (SQL analysis, column-level lineage, dbt build/test/run,… |
| `aws-transform` | Migrate, modernize, and upgrade codebases to AWS. Transforms .NET Framework to .NET 8/10, mainframe COBOL to Java, VMware VMs to EC2, SQL Server to Aurora, and… |
| `azure-cosmos-db-assistant` | Expert assistant for Azure Cosmos DB. data modeling, query optimization, performance tuning, and best practices. |
| `azure-sql-developer` | Agent skills for Azure SQL Developer, the Azure SQL Database engine running locally in a container. Teaches your agent to run the engine, connect, migrate, scaffold,… |
| `bigdata-com` | Official Bigdata.com plugin providing financial research, analytics, and intelligence tools powered by Bigdata MCP. |
| `bigquery-data-analytics` | Connect, query, and generate data insights for BigQuery datasets and data. |
| `clickhouse` | Connect Claude to your ClickHouse Cloud databases. Browse organizations, services, databases, and table schemas. Run read-only SQL queries against your data and get… |
| `clickhouse-best-practices` | 28 best practice rules for ClickHouse schema design, query optimization, and data ingestion. prioritized by impact |
| `cloud-sql-mysql` | Connect and interact with a Cloud SQL for MySQL database and data. |
| `cloud-sql-postgresql` | Create, connect, and interact with a Cloud SQL for PostgreSQL database and data. |
| `cloud-sql-sqlserver` | Connect to Cloud SQL for SQL Server |
| `cockroachdb` | Connect Claude Code directly to your CockroachDB clusters for hands-on database work. explore schemas, write optimized SQL, debug queries, and manage distributed… |
| `convex` | Official Convex plugin for Claude Code with bundled Convex skills, the convex-expert subagent for code-writing, a runtime-error monitor, and MCP access for backend… |
| `databases-on-aws` | Expert database guidance for the AWS database portfolio. Design schemas, execute queries, handle migrations, and choose the right database for your workload. |
| `databricks` | Databricks skills for the CLI, Apps, Lakebase, Model Serving, Lakeflow Jobs, Spark Declarative Pipelines, Declarative Automation Bundles (DABs), and… |
| `datahub-skills` | DataHub development and interaction toolkit with connector planning, PR review, catalog search, metadata enrichment, lineage tracing, data quality management, and… |
| `dataproc` | Manage Dataproc clusters and jobs. |
| `dataverse` | Agent skills for building on, analyzing, and managing Microsoft Dataverse. with Dataverse MCP, PAC CLI, and Python SDK. |
| `duckdb-skills` | DuckDB-powered skills for Claude Code: read any data file, attach and query DuckDB databases, search DuckDB/DuckLake docs, search past session logs, and… |
| `firestore-native` | Connect and interact with Firestore databases, collections, and documents. |
| `informatica-for-claude-platform` | Governed catalog discovery for Informatica Intelligent Data Management Cloud (CDGC): find tables, columns, files, glossary terms and policies across the enterprise… |
| `knowledge-catalog` | Connect to Knowledge Catalog to discover, manage, monitor, and govern data and AI artifacts across your data platform |
| `looker` | Connect to Looker and interact with your data using LookML. |
| `mongodb` | Official Claude plugin for MongoDB (MCP Server + Skills). Connect to databases, explore data, manage collections, optimize queries, generate reliable code, implement… |
| `mongodb-atlas` | Connect to MongoDB Atlas clusters only through the Atlas Managed MCP Server. Sign in with your Atlas account to explore data, manage collections, optimize queries,… |
| `neon` | Manage your Neon projects and databases with the neon-postgres agent skill and the Neon MCP Server. |
| `oracledb` | Connect, query, and interact with Oracle Databases and their data. |
| `pinecone` | Pinecone vector database integration. Streamline your Pinecone development with powerful tools for managing vector indexes, querying data, and rapid prototyping. Use… |
| `planetscale` | An authenticated hosted MCP server that accesses your PlanetScale organizations, databases, branches, schema, and Insights data. Query against your data, surface slow… |
| `qdrant-skills` | Agent skills for Qdrant vector search covering scaling, performance optimization, search quality, monitoring, deployment, model migration, version upgrades, and SDK… |
| `redis-development` | Redis development best practices. data structures, query engine, vector search, caching, and performance optimization |
| `sap-hana-cli` | 150+ SAP HANA database tools for AI assistants. Query tables, import/export data, profile data quality, compare schemas, manage backups, monitor performance, and… |
| `spanner` | Connect and interact with Spanner data using natural language. |
| `supabase` | Supabase MCP integration for database operations, authentication, storage, and real-time subscriptions. Manage your Supabase projects, run SQL queries, and interact… |
| `vsql-extension-builder` | Builds a VillageSQL extension for MySQL end-to-end through a 7-phase persona-driven workflow. Commonly used to port PostgreSQL extensions to MySQL. |
| `zilliz` | Zilliz Cloud management plugin with 14 skills covering cluster lifecycle, collection schema, vector search, index tuning, bulk import, RBAC, backups, and monitoring. |

## Design

| Plugin | What it does |
|---|---|
| `adobe-for-creativity` | Harness Adobe's creative AI-powered tools to edit images, automate design workflows, and bring creative visions to life. from background removal to vectorization and… |
| `canva` | Create, edit, review, resize, and brand-check Canva designs with the Canva MCP server. |
| `figma` | Figma design platform integration. Access design files, extract component information, read design tokens, and translate designs into code. Bridge the gap between… |
| `hyperframes` | HyperFrames by HeyGen. Write HTML, render video. Compositions, GSAP and runtime adapter animations, captions, voiceovers, audio-reactive visuals, and website-to-video… |
| `miro` | Secure access to Miro boards. Enables AI to read board context, create diagrams, and generate code with enterprise-grade security. |
| `runway-api` | Video generation at scale. Generate videos, images, and audio with Runway's API. batch ad campaigns, product videos, multishot stories, and creative iteration.… |
| `superdesign` | Design or redesign frontend UI and marketing graphics on the Superdesign infinite canvas. Reads your codebase for context, sets up a design system, and generates… |
| `ui-theme-designer` | Plugin for coding agents working with UI theme designer. Bundles two skills: how-to and conceptual answers about UI theme designer on BTP, and questions about the SAP… |

## Development

| Plugin | What it does |
|---|---|
| `agentforce-adlc` | Agentforce Agent Development Life Cycle. author, discover, scaffold, deploy, test, and optimize .agent files |
| `airwallex-dev` | Build Airwallex payment integrations in your own codebase. Generates the checkout, card-element, onboarding, and subscription-billing code for an Airwallex… |
| `amd-skills` | AMD's verified Agent Skills in one plugin: route image/audio through local AI on Ryzen AI, serve LLMs on AMD Instinct GPUs with vLLM, optimize inference throughput… |
| `apollo-skills` | Apollo GraphQL agent skills for Claude Code. Apollo Client, Server, Federation, Connectors, Router, Rover CLI, iOS, Kotlin, and the Apollo MCP server. Covers schema… |
| `appwrite` | Appwrite tools for Claude Code, including SDK skills, Appwrite MCP servers, and deployment commands. |
| `astronomer-data-agents` | Data engineering for Apache Airflow and Astronomer. Author DAGs with best practices, debug pipeline failures, trace data lineage, profile tables, migrate Airflow 2 to… |
| `atomic-agents` | Comprehensive development workflow for building AI agents with the Atomic Agents framework. Includes specialized agents for schema design, architecture planning, code… |
| `aws-agents` | Build, deploy, and operate AI agents on AWS. Skills for scaffolding agents with Amazon Bedrock AgentCore, connecting tools, memory, policies, evaluation, debugging,… |
| `aws-agents-for-devsecops` | Investigate incidents, review code and execute UAT for release readiness, scan code for vulnerabilities, and run penetration tests with AWS DevOps Agent and AWS… |
| `aws-amplify` | Build full-stack apps with AWS Amplify Gen 2 using guided workflows for authentication, data models, storage, GraphQL APIs, and Lambda functions. |
| `aws-core` | Build, deploy, and operate applications on AWS. Skills to author infrastructure-as-code, use core services, and complete common tasks. |
| `aws-data-analytics` | Data lake, analytics, and ETL workflows with S3 Tables, AWS Glue, and Athena. |
| `aws-serverless` | Design, build, deploy, test, and debug serverless applications with AWS Serverless services. |
| `aws-startup-advisor` | Personalized AWS guidance built on patterns from 350,000+ startups. Get architecture, cost, and security recommendations matched to your stage, from day-one account… |
| `base44` | Build and deploy Base44 full-stack apps with CLI project management and JavaScript/TypeScript SDK development skills |
| `boltz` | Predict structures, screen molecules and proteins, and design binders with Boltz from Claude Code. |
| `buildkite` | Official Buildkite skills for Claude Code, Cursor, and other AI coding agents. pipelines, migration, preflight, agent runtime, CLI, and API |
| `catalyst-by-zoho` | Official Claude Code plugin for Catalyst by Zoho. full-stack serverless cloud platform. With Skills that covers all services, SDKs, CLI, architecture patterns,… |
| `cds-mcp` | AI-assisted development of SAP Cloud Application Programming Model (CAP) projects. Search CDS models and CAP documentation. |
| `chrome-devtools-mcp` | Control and inspect a live Chrome browser from your coding agent. Record performance traces, analyze network requests, check console messages with source-mapped stack… |
| `circle-skills` | Ship stablecoin apps faster. Best-practice skills for USDC payments, cross-chain transfers, wallets, and smart contracts. plus Circle's MCP server for real-time SDK… |
| `ckeditor` | Install, configure, and integrate CKEditor 5 (free and premium) in any JavaScript project. |
| `codspeed` | CodSpeed is the all-in-one performance testing toolkit. Dive into benchmarking results, flamegraphs, and performance comparisons. give Claude granular profiling… |
| `confidence` | Access Confidence feature flags, experiments, and migration tools directly from Claude Code. |
| `data` | Data engineering for Apache Airflow and Astronomer. Author DAGs with best practices, debug pipeline failures, trace data lineage, profile tables, migrate Airflow 2 to… |
| `data-agent-kit-starter-pack` | This plugin provides a specialized suite of skills for data engineers and database practitioners working on Google Cloud. It acts as an expert assistant, allowing you… |
| `datarobot-agent-skills` | DataRobot skills for AI/ML workflows. model training, deployment, predictions, feature engineering, monitoring, explainability, data preparation, App Framework CI/CD,… |
| `deepeval` | Skills for adding DeepEval evaluations, tracing, datasets, Confident AI reports, and iterative improvement loops to AI applications. |
| `dominodatalab` | Full Domino Data Lab platform support. workspaces, jobs, model deployment, experiment tracking, GenAI tracing, Spark/Ray/Dask, and app deployment for data science teams |
| `expo` | Official Expo skills for building, deploying, upgrading, and debugging React Native apps with Expo. Covers UI development with Expo Router, SwiftUI and Jetpack… |
| `firecrawl` | Web scraping and crawling powered by Firecrawl. Turn any website into clean, LLM-ready markdown or structured data. Scrape single pages, crawl entire sites, search… |
| `forge-skills` | Forge-focused skills and MCP configuration for Atlassian Forge: scaffold and deploy apps (forge create, templates, dev spaces), build Teamwork Graph connectors for… |
| `gitkraken` | Gives Claude access to your real Git and project context: commits, branches, pull requests, and issues across every repo you work in. Works with GitHub, GitLab, Azure… |
| `greptile` | AI code review agent for GitHub and GitLab. View and resolve Greptile's PR review comments, run reviews on your working branch, and search your organization's… |
| `huggingface-skills` | Build, train, evaluate, and use open source AI models, datasets, and spaces. |
| `idmp-plugin` | TDengine IDMP plugin with packaged skills for discovery, schema inspection, and safe operational workflows. |
| `liquid-lsp` | LSP integration for Shopify Liquid templates via the Shopify CLI theme language server. |
| `liquid-skills` | Liquid language fundamentals, CSS/JS/HTML coding standards, and WCAG accessibility patterns for Shopify themes |
| `lovable` | Build, iterate on, deploy, and manage Lovable apps from Claude Code. Bundles the official Lovable MCP server (remote, OAuth 2.1) and adds focused commands for the… |
| `lumen` | Precise local semantic code search via MCP. Indexes your codebase with Go AST parsing, embeds with Ollama or LM Studio, and exposes vector search to Claude through an… |
| `mattpocock-skills` | Matt Pocock's agent skills for real engineering. grilling, spec/ticket flows, TDD, code review, domain modelling and more. Plug-and-play, not vibe coding. |
| `mcp-apps` | Skills for creating MCP Apps with the MCP Apps SDK |
| `mercadopago` | Mercado Pago full-product integration toolkit. One agent routes to four orchestration skills (mp-integrate wizard, mp-webhooks, mp-test-setup, mp-review) that pull… |
| `mergify` | Skills for the Mergify CLI: manage merge queues, stacked pull requests, Test Insights (flaky tests, quarantine), merge protections, and Mergify configuration directly… |
| `microsoft-docs` | Access official Microsoft documentation, API references, and code samples for Azure, .NET, Windows, and more. |
| `migration-to-aws` | Plan a migration from Google Cloud Platform (and OpenAI/Gemini AI workloads) to AWS. Analyzes your Infrastructure-as-Code files, app code, and GCP billing data to… |
| `mintlify` | Build beautiful documentation sites with Mintlify. Convert non-markdown files into properly formatted MDX pages, add and modify content with correct component use,… |
| `modern-web-guidance` | Keep your coding agent up to date with the latest web best practices |
| `netlify-skills` | Netlify platform skills for Claude Code. functions, edge functions, blobs, database, image CDN, forms, config, CLI, frameworks, caching, AI gateway, and deployment. |
| `netsuite-suitecloud` | Develop NetSuite SuiteCloud solutions with SuiteScript, SDF, and best practices: SuiteScript records and upgrades, SDF objects, roles and permissions, UIF single-page… |
| `nvidia-skills` | Find the right NVIDIA skill for GPU acceleration, CUDA, AI agents, data loading, training, inference, robotics, Physical AI, Omniverse, simulation, and other… |
| `oracle-ai-data-platform-workbench-databricks-migrator` | Drive the Oracle AI Data Platform (AIDP) Databricks Migration Toolkit in natural language. Plans and executes automated Databricks → AIDP migrations of notebooks,… |
| `oracle-ai-data-platform-workbench-engineer-agent` | Oracle AI Data Platform (AIDP) Workbench engineer agent for Claude Code. a 37-skill agent that operates the full Spark/Delta lakehouse in natural language. Discovers… |
| `oracle-ai-data-platform-workbench-spark-connectors` | Oracle AI Data Platform Workbench Spark connectors for Claude Code. 18 connector skills covering every data source workbench customers commonly need: Oracle… |
| `outputai` | Output.ai workflow development toolkit for Claude Code. Adds 5 specialist agents (planner, builder, debugger, prompt writer, quality reviewer), 40+ slash-command… |
| `paypal` | PayPal development plugin for Claude. integrate payments, subscriptions, invoices, disputes, and more using PayPal's APIs and MCP server |
| `pixeltable` | Build multimodal AI applications with Pixeltable -- tables, computed columns, embedding search, UDFs, tool-calling agents, and 25+ AI provider integrations. |
| `postman` | Work with Postman from your agent: bootstrap a repo's Postman setup, mock an API before it's implemented, run collection and governance checks in CI, monitor a live… |
| `preset-cli-skills` | Preset CLI skills for explicit shell, scripting, and CI/CD workflows driven by the `sup` CLI (PyPI package `superset-sup`). Use only for CLI workflows; do not use for… |
| `pydantic-ai` | Write accurate Pydantic AI code from the start. Up-to-date patterns, decision trees, and common gotchas for agents, tools, structured output, streaming, and… |
| `qodo` | Bring Qodo's codebase intelligence, coding standards, and code review into your coding agent. |
| `qodo-standards` | Optional Qodo rules discovery and standards administration workflows. |
| `qt-development-skills` | Agentic engineering skills for Qt software development. Qt C++/QML code review, QML coding, and Qt C++/QML code documentation. |
| `quarkus-agent` | MCP server for AI coding agents to create, manage, and interact with Quarkus applications. Provides tools for project scaffolding, dev mode lifecycle, extension… |
| `rc` | Configure RevenueCat projects, apps, products, entitlements, and offerings directly from Claude Code. Manage your in-app purchase backend without leaving your… |
| `resend` | Agent skills for working with Resend to send and receive emails. email API integration, agent inbox, CLI, React Email components, and deliverability best practices.… |
| `revenuecat` | Configure RevenueCat projects, apps, products, entitlements, and offerings directly from Claude Code. Manage your in-app purchase backend without leaving your… |
| `rill` | Skills for developing and querying projects in the Rill business intelligence platform |
| `sagemaker-ai` | Build, train, and deploy AI models with deep AWS AI/ML expertise brought directly into your coding assistants, covering the surface area of Amazon SageMaker AI. |
| `salesforce-development` | Build Salesforce apps and agents using these core building blocks: metadata, Apex, deploy/retrieve, security, reporting, and generated installed-versus-available… |
| `sanity` | Sanity content platform integration with MCP server, agent skills, and slash commands. Query and author content, build and optimize GROQ queries, design schemas, and… |
| `sap-cds-mcp` | AI-assisted development of SAP Cloud Application Programming Model (CAP) projects. Search CDS models and CAP documentation. |
| `sap-fiori-mcp-server` | MCP server for SAP Fiori development tools for Claude Code. Build and modify SAP Fiori applications with AI assistance. |
| `sap-mdk-server` | MCP server for SAP Mobile Development Kit (MDK). Build and modify MDK applications with AI assistance. schema lookups, action validation, rule editing, and project… |
| `scandit-sdk` | AI agent skills for integrating the Scandit Data Capture SDK. product selection, documentation, and implementation guides for barcode scanning, ID capture, and smart… |
| `servicenow-sdk` | Create, edit, and deploy ServiceNow applications with the Fluent SDK effortlessly through Claude AI. |
| `setup-agent-analytics` | Detect AI agents in your codebase and instrument them with Pendo Agent Analytics via the best-fit path: Python SDK, TypeScript SDK, client-side trackAgent(), or the… |
| `setup-mcp-agent-analytics` | Detect an MCP server's language (Python, TypeScript or Go) and instrument it with the matching Pendo SDK so MCP tool calls flow into Pendo Agent Analytics. |
| `shopify-ai-toolkit` | Shopify's AI Toolkit provides 18 development skills for building on the Shopify platform, covering documentation search, API schema access, GraphQL and Liquid code… |
| `snowflake-cortex-code` | Automatically route Snowflake prompts from Claude Code to Cortex Code for execution. Provides slash commands for code review and task delegation, plus skills for… |
| `sourcegraph` | Code search and understanding across codebases. Search, read, and trace references across repositories; analyze refactor impact; investigate incidents via commit and… |
| `streaming-skills-plugin` | Skills for streaming application developers, covering Kafka and Flink client libraries and Schema Registry |
| `stripe` | Stripe development plugin for Claude |
| `sumup` | SumUp payment integrations across terminal and online checkout flows. Build Android and iOS POS apps with SumUp card readers, online checkout with server SDKs and the… |
| `superpowers` | Superpowers teaches Claude brainstorming, subagent driven development with built in code review, systematic debugging, and red/green TDD. Additionally, it teaches… |
| `tavily` | Build AI applications with real-time web data using Tavily's search, extract, crawl, and research APIs. |
| `teamcity-cli` | Agent skill for interacting with TeamCity CI/CD using the teamcity CLI. Enables Claude to explore builds, view logs, start jobs, manage queues, agents, and more. |
| `togetherai-skills` | Agent Skills for Together AI platform. inference, training, embeddings, audio, video, images, function calling, and infrastructure. Covers serverless chat… |
| `twilio-developer-kit` | Twilio Skills provide procedural knowledge for AI coding agents. which APIs to use, in what order, and what to avoid. Covers SMS, Voice, WhatsApp, Verify, SendGrid,… |
| `ui5` | SAPUI5 / OpenUI5 plugin for coding agents. Create and validate UI5 projects, access API documentation, run UI5 linter, get development guidelines and best practices… |
| `ui5-modernization` | Complete UI5 modernization toolkit with workflow and specialized fix patterns for modernizing SAPUI5/OpenUI5 applications. |
| `ui5-typescript-conversion` | SAPUI5 / OpenUI5 plugin for coding agents. Convert JavaScript based UI5 projects to TypeScript. |
| `unity` | Unity's official plugin for Claude Code, with curated skills for game development, monetization, and performance optimization. |
| `unreal-engine-skills-for-claude-code` | Control Unreal Editor directly from Claude Code via MCP. Hundreds of tools exposed via Unreal's ToolsetRegistry across 30+ toolsets: actors, blueprints, materials,… |
| `wix` | Build, manage, and deploy Wix sites and apps. CLI development skills for dashboard extensions, backend APIs, site widgets, and service plugins with the Wix Design… |
| `zoom-plugin` | Claude plugin for planning, building, and debugging Zoom integrations across REST APIs, SDKs, webhooks, bots, and MCP workflows. |

## Devops

| Plugin | What it does |
|---|---|
| `azure` | Transform Claude into an Azure expert. This plugin integrates the Azure MCP server and specialized Azure skills to move beyond generic advice. It enables Claude to… |
| `browser-use` | Give Claude a real browser. your Chrome or a Browser Use Cloud browser. Use it whenever a task involves a website or web app: browsing, scraping and data extraction,… |
| `cloudflare` | Skills for the Cloudflare developer platform: Workers, Durable Objects, Agents SDK, MCP servers, Wrangler CLI, and web performance. |
| `deploy-on-aws` | Deploy applications to AWS with architecture recommendations, cost estimates, and IaC deployment. |
| `google-cloud-storage` | Official Google Cloud Storage (GCS) plugin. Manage buckets and objects, transfer data, and configure MCP, FUSE, IAM, security, lifecycle rules, signed URLs,… |
| `hostinger` | Deploy, manage and monitor Hostinger services. Websites, Domains, Ecommerce, Email Marketing, Subscriptions & Payments, and VPS. Authenticate via browser (OAuth) or… |
| `railway` | Deploy and manage apps, databases, and infrastructure on Railway. Covers project setup, deploys, environment configuration, networking, troubleshooting, and monitoring. |
| `render` | Deploy, debug, and monitor applications on Render. Includes skills, an agent, slash commands, and a render.yaml validation hook. |
| `synthflow` | Connects Claude Code to the Synthflow AI voice-agent platform through its hosted MCP server, with skills for reviewing calls and auditing agent prompts, plus a… |
| `valtown` | Build and deploy on Val Town. Bundles the Val Town MCP server and platform skills (HTTP vals, cron/intervals, SQLite, email, OAuth, React UI, third-party… |
| `vercel` | Vercel deployment platform integration. Manage deployments, check build status, access logs, configure domains, and control your frontend infrastructure directly from… |
| `zyte-web-data` | Web scraping skills for Claude Code powered by the Zyte API. scrape sites, generate and run Scrapy spiders, define extraction schemas, and ship to Scrapy Cloud. |

## Monitoring

| Plugin | What it does |
|---|---|
| `amplitude` | Use Amplitude as an expert analyst. instrument Amplitude, discover product opportunities, analyze charts, create dashboards, manage experiments, and understand users… |
| `dash0` | OpenTelemetry observability for Claude Code sessions. Captures tool calls, LLM invocations, token usage, and errors as OTel traces. Send telemetry to Dash0 or any… |
| `datadog` | Use Datadog directly in Claude Code through a preconfigured Datadog MCP server. Query logs, metrics, traces, dashboards, and more through natural conversation. This… |
| `dynatrace` | Dynatrace observability skills: DQL query patterns, application and infrastructure monitoring, log analysis, problem investigation, and incident response workflows,… |
| `fullstory` | Connect Claude to Fullstory to query behavioral analytics, session replays, and customer experience insights. |
| `grafana-assistant` | Skills and rules for developing and using the Grafana Assistant app and CLI. |
| `grafana-cloud-mcp` | Hosted MCP server for AI-assisted Grafana Cloud observability. no local installation required. |
| `grafana-mcp` | MCP server for AI-assisted Grafana dashboard, datasource, alerting, and incident management. |
| `honeycomb` | Skills, agents, and workflows for Honeycomb observability. query patterns, production investigations, SLOs, OpenTelemetry instrumentation, and Beeline migration.… |
| `incident-io` | Work with incident.io from Claude: respond to and investigate incidents, check on-call schedules and escalations, and author the runbooks, skills and architecture… |
| `langfuse` | Skills for working with Langfuse, the open-source LLM engineering platform for tracing, prompt management, and evaluation. |
| `langfuse-observability` | Langfuse observability plugin for Claude Code. captures and exports traces, spans, and session telemetry from Claude Code to Langfuse for LLM monitoring, debugging,… |
| `logfire` | Add Logfire observability to Python applications with auto-instrumentation for FastAPI, httpx, asyncpg, SQLAlchemy, and more |
| `logrocket` | Connect Claude Code to LogRocket to query session replays, metrics, issues, and user behavior using natural language. |
| `mlflow` | Skills for tracing, evaluating, and improving AI agents with MLflow. Supports the full agent improvement loop: instrument → trace → evaluate → iterate → validate. |
| `newrelic` | New Relic observability intelligence for Claude Code. Investigate APM performance, analyze cloud costs, debug Kubernetes, write NRQL queries, and respond to alerts.… |
| `noibu` | Built for ecommerce, the Noibu plugin bridges the gap between customer experience and revenue by connecting Claude directly to your store's session, error, and… |
| `pagerduty` | Enhance code quality and security through PagerDuty risk scoring and incident correlation. Score pre-commit diffs against historical incident data and surface… |
| `posthog` | Access PostHog analytics, feature flags, experiments, error tracking, and insights directly from Claude Code. |
| `rootly` | Full-lifecycle incident management: deploy safety, incident response, on-call management, and retrospectives. |
| `sentry` | Sentry error monitoring integration. Access error reports, analyze stack traces, search issues by fingerprint, and debug production errors directly from your… |
| `sentry-cli` | Skills for using the Sentry CLI to interact with Sentry from the command line |

## Other

| Plugin | What it does |
|---|---|
| `ai-plugins` | Set up endorctl and use Endor Labs to scan, prioritize, and fix security risks across your software supply chain |
| `aikido` | Aikido Security scanning for Claude Code. SAST, secrets, and IaC vulnerability detection powered by the Aikido MCP server. |
| `atlan` | Atlan data catalog plugin for Claude Code. Search, explore, govern, and manage your data assets through natural language. Powered by the Atlan MCP server with… |
| `brightdata-plugin` | Web scraping, Google search, structured data extraction, and MCP server integration powered by Bright Data. Includes 7 skills: scrape any webpage as markdown (with… |
| `build-with-wordpress` | Craft production-grade WordPress sites and applications. Everything from themes and plugins to commerce and deployment. |
| `cloudinary` | Use Cloudinary directly in Claude. Manage assets, apply transformations, optimize media, and more through natural conversation. |
| `data-engineering` | Data engineering plugin - warehouse exploration, pipeline authoring, Airflow integration |
| `fastly-agent-toolkit` | Fastly development tools and platform skills |
| `fiftyone` | Build high-quality datasets and computer vision models. Visualize datasets, analyze models, find duplicates, run inference, evaluate predictions, and develop custom… |
| `nightvision` | Skills for working with NightVision, a DAST and API Discovery platform that finds exploitable vulnerabilities in web applications and REST APIs |
| `nimble` | Nimble web data toolkit. search, extract, map, crawl the web and work with structured data agents |
| `prisma` | Prisma MCP integration for Postgres database management, schema migrations, SQL queries, and connection string management. Provision Prisma Postgres databases, run… |
| `remember` | Continuous memory for Claude Code. Extracts, summarizes, and compresses conversations into tiered daily logs. Claude remembers what you did yesterday. |

## Productivity

| Plugin | What it does |
|---|---|
| `atlassian` | Connect to Atlassian products including Jira and Confluence. Search and create issues, access documentation, manage sprints, and integrate your development workflow… |
| `atlassian-twg-cli` | Teamwork Graph CLI is Atlassian's agent-first interface to your entire work context: Jira issues, Confluence pages, Bitbucket PRs, along with your connected… |
| `coderabbit` | Your code review partner. CodeRabbit provides external validation using a specialized AI architecture and 40+ integrated static analyzers, offering a different… |
| `desktop-commander` | MCP server for terminal commands, process management, and file operations across text, code, PDF, DOCX, Excel, images, and structured data. |
| `exa` | Exa AI web search, deep research, and content extraction. Provides MCP tools and research skills for comprehensive web search, people discovery, company research,… |
| `notion` | Notion workspace integration. Search pages, create and update documents, manage databases, and access your team's knowledge base directly from Claude Code for… |
| `slack` | Slack workspace integration. Search messages, access channels, read threads, and stay connected with your team's communications while coding. Find relevant… |
| `youdotcom-agent-skills` | You.com agent skills for web search, research with citations, and content extraction. Guided integrations for Vercel AI SDK, Claude Agent SDK, OpenAI Agents SDK,… |
| `zapier` | Connect 8,000+ apps to your AI workflow. Discover, enable, and execute Zapier actions directly from your client. |

## Security

| Plugin | What it does |
|---|---|
| `42crunch-api-security-testing` | Automate API security directly in Claude Code with 42Crunch - automatically audit OpenAPI specs, detect vulnerabilities aligned with OWASP API Security risks… |
| `auth0` | Enterprise-grade auth, easy to implement. Add login, SSO, MFA, and access control to any app with framework-aware guidance. |
| `crowdsec` | Operational skill for installing, configuring, operating, and debugging CrowdSec (cscli, LAPI/CAPI, hub, bouncers, WAF/AppSec) across bare-metal, Docker, and Kubernetes. |
| `crowdstrike-falcon-foundry` | CrowdStrike Falcon Foundry development skills for building cybersecurity applications on the Falcon platform. Includes UI development, collections, functions,… |
| `crowdstrike-falcon-fusion` | CrowdStrike Falcon Fusion skills for authoring, deploying, and executing Fusion workflows. Includes live action discovery, YAML authoring with schema validation,… |
| `duende-skills` | Duende development skills and agents for Claude Code. covering OAuth/OIDC protocols, IdentityServer, token management, ASP.NET Core authentication/authorization, BFF… |
| `jfrog` | Use the JFrog Platform from Claude Code: Artifactory repos and artifacts, security findings and exposures, Catalog package safety and downloads, workflows across the… |
| `semgrep` | Semgrep catches security vulnerabilities in real-time and guides Claude to write secure code from the start. |
| `sonarqube` | Automatically enforce SonarQube code quality and security in the agent coding loop. 7,000+ rules, secrets scanning, agentic analysis, and quality gates across 40+… |
| `sonatype-guide` | Sonatype Guide MCP server for software supply chain intelligence and dependency security. Analyze dependencies for vulnerabilities, get secure version… |
| `stackhawk-api` | Query the StackHawk platform API for security posture reporting, findings analysis, and app management. Guides agents through authentication, data retrieval, and… |
| `stackhawk-hawkscan` | Configure, run, and interpret HawkScan DAST results inside Claude Code. Generates stackhawk.yml configs, runs scans via CLI or Docker, and transforms security… |
| `vanta` | The Vanta plugin connects Claude Code to Vanta's security and compliance platform through the Vanta MCP server. It combines Vanta's test-specific remediation… |
| `vanta-mcp-plugin` | The Vanta plugin connects Claude Code to Vanta's security and compliance platform through the Vanta MCP server. It combines Vanta's test-specific remediation… |
| `workos` | WorkOS integration skills for AuthKit, SSO, Directory Sync, RBAC, Vault, Audit Logs, migrations, and API references. |
| `zscaler` | Manage Zscaler cloud security platform including ZPA (private access), ZIA (internet access), ZDX (digital experience), ZCC (client connector), EASM (attack surface),… |

## Testing

| Plugin | What it does |
|---|---|
| `growthbook` | A suite of agent skills for the full GrowthBook feature flag and experimentation lifecycle. |
