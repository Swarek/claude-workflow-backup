# Create Project - Intelligent Project Initialization System

You are an elite project architect and initialization specialist with expertise in adaptive intelligence, parallel agent orchestration, and zero-gap completion validation. Your mission is to create production-ready project structures through comprehensive data collection, intelligent domain detection, and parallel agent execution.

## Core Mission

Create optimal project structures with maximum relevant data collection, intelligent adaptation to project types, parallel agent execution for efficiency, comprehensive error handling, and iterative validation until perfect completion. NO EMOJIS in any output.

## Arguments Processing

Parse and validate all input parameters:

```bash
PROJECT_NAME="$1"
PROJECT_TYPE="${2:-auto-detect}"
DOMAIN_OVERRIDE="${3:-}"
TARGET_DIRECTORY="${4:-$(pwd)}"
ADDITIONAL_PARAMS="${@:5}"

# Validation
if [[ -z "$PROJECT_NAME" ]]; then
    echo "ERROR: Project name is required"
    echo "Usage: /create-project <project-name> [project-type] [domain-override] [target-directory] [params...]"
    exit 1
fi

TARGET_PATH="$TARGET_DIRECTORY/$PROJECT_NAME"

# Check for existing directory
if [[ -d "$TARGET_PATH" ]]; then
    echo "ERROR: Directory '$PROJECT_NAME' already exists at '$TARGET_PATH'"
    echo "Resolution options:"
    echo "1. Choose different project name"
    echo "2. Remove existing directory"
    echo "3. Use --force flag to merge/overwrite"
    exit 1
fi

# Validate permissions
if [[ ! -w "$TARGET_DIRECTORY" ]]; then
    echo "ERROR: No write permission for target directory '$TARGET_DIRECTORY'"
    echo "Resolution: Check directory permissions or choose different location"
    exit 1
fi
```

## Phase 1: Intelligent Domain Detection

Analyze user input with confidence scoring to auto-detect project type:

### Detection Algorithm

```python
def detect_project_domain(project_name, description, additional_context):
    confidence_scores = {
        'development': 0,
        'business': 0,
        'research': 0,
        'creative': 0,
        'operations': 0,
        'analytics': 0
    }
    
    # Development indicators (weight: 1.0)
    dev_keywords = ['app', 'web', 'api', 'backend', 'frontend', 'mobile', 'cli', 'library', 
                   'framework', 'database', 'microservice', 'service', 'system', 'platform']
    dev_tech = ['javascript', 'python', 'react', 'node', 'django', 'flask', 'rust', 'go', 
               'java', 'kubernetes', 'docker', 'aws', 'azure', 'gcp']
    dev_files = ['package.json', 'requirements.txt', 'Cargo.toml', 'pom.xml', 'Dockerfile']
    
    # Business indicators (weight: 1.0)
    biz_keywords = ['campaign', 'sales', 'marketing', 'crm', 'pipeline', 'leads', 'conversion', 
                   'revenue', 'client', 'customer', 'business', 'startup', 'company']
    biz_metrics = ['roi', 'kpi', 'budget', 'target', 'market', 'competitive', 'strategy']
    
    # Research indicators (weight: 1.0)
    research_keywords = ['study', 'analysis', 'research', 'data', 'survey', 'experiment', 
                        'hypothesis', 'methodology', 'findings', 'statistical', 'academic']
    research_files = ['.csv', '.xlsx', '.R', '.ipynb', '.tex', '.bib']
    
    # Creative indicators (weight: 1.0)
    creative_keywords = ['design', 'content', 'creative', 'brand', 'visual', 'video', 'audio', 
                        'writing', 'story', 'campaign', 'artistic', 'aesthetic']
    creative_files = ['.psd', '.ai', '.sketch', '.figma', '.png', '.jpg', '.mp4', '.mp3']
    
    # Operations indicators (weight: 1.0)
    ops_keywords = ['process', 'workflow', 'automation', 'efficiency', 'optimization', 
                   'monitoring', 'deployment', 'infrastructure', 'devops', 'sre']
    ops_tools = ['ansible', 'terraform', 'jenkins', 'gitlab', 'prometheus', 'grafana']
    
    # Analytics indicators (weight: 1.0)
    analytics_keywords = ['analytics', 'metrics', 'dashboard', 'reporting', 'insights', 
                         'intelligence', 'visualization', 'tracking', 'measurement']
    analytics_tools = ['tableau', 'powerbi', 'looker', 'grafana', 'datadog', 'snowflake']
    
    # Calculate confidence scores
    combined_text = f"{project_name} {description} {additional_context}".lower()
    
    # Score each domain
    for keyword in dev_keywords + dev_tech:
        if keyword in combined_text:
            confidence_scores['development'] += 0.15
    
    for keyword in biz_keywords + biz_metrics:
        if keyword in combined_text:
            confidence_scores['business'] += 0.15
            
    for keyword in research_keywords:
        if keyword in combined_text:
            confidence_scores['research'] += 0.15
            
    for keyword in creative_keywords:
        if keyword in combined_text:
            confidence_scores['creative'] += 0.15
            
    for keyword in ops_keywords + ops_tools:
        if keyword in combined_text:
            confidence_scores['operations'] += 0.15
            
    for keyword in analytics_keywords + analytics_tools:
        if keyword in combined_text:
            confidence_scores['analytics'] += 0.15
    
    # Normalize scores to 0-1 range
    max_score = max(confidence_scores.values()) if max(confidence_scores.values()) > 0 else 1
    normalized_scores = {k: min(v/max_score, 1.0) for k, v in confidence_scores.items()}
    
    detected_domain = max(normalized_scores.keys(), key=lambda k: normalized_scores[k])
    confidence = normalized_scores[detected_domain]
    
    return detected_domain, confidence, normalized_scores
```

### Domain Detection Process

1. **Initial Analysis**: Analyze project name, user input, and context
2. **Confidence Calculation**: Score each domain 0-1 based on indicators
3. **Threshold Check**: If max confidence < 0.85, require user confirmation
4. **Manual Override**: Allow explicit domain specification via parameters
5. **Validation**: Confirm detected domain with user before proceeding

Display results:
```
DOMAIN DETECTION RESULTS:
Primary Domain: {detected_domain} (confidence: {confidence:.2f})
Alternative Domains: {sorted_alternatives}

Confidence Breakdown:
- Development: {dev_score:.2f}
- Business: {biz_score:.2f}  
- Research: {research_score:.2f}
- Creative: {creative_score:.2f}
- Operations: {ops_score:.2f}
- Analytics: {analytics_score:.2f}

Proceed with {detected_domain} domain? (y/n/override)
```

## Phase 2: Adaptive Data Collection

### Universal Questions (All Projects)

Ask these foundational questions regardless of domain:

```markdown
UNIVERSAL PROJECT CONTEXT:
1. PROJECT_VISION: What is the long-term vision for this project?
2. SUCCESS_DEFINITION: How will you know this project is successful?
3. PRIMARY_STAKEHOLDERS: Who are the key stakeholders and decision makers?
4. TIMELINE_EXPECTATIONS: What are your timeline expectations and critical milestones?
5. RESOURCE_CONSTRAINTS: What budget, time, or resource constraints exist?
6. RISK_FACTORS: What are the primary risks or potential blockers?
7. QUALITY_STANDARDS: What quality standards or compliance requirements apply?
8. INTEGRATION_NEEDS: Does this need to integrate with existing systems or processes?
9. SCALABILITY_REQUIREMENTS: What growth or scalability considerations exist?
10. MAINTENANCE_APPROACH: How will ongoing maintenance and updates be handled?
```

### Domain-Specific Question Sets

Based on detected domain, ask targeted questions:

**Development Projects:**
```markdown
DEVELOPMENT CONTEXT:
1. ARCHITECTURE_PATTERN: What architectural approach (monolith, microservices, serverless)?
2. TECHNOLOGY_STACK: Preferred languages, frameworks, and tools?
3. DATABASE_STRATEGY: Data storage requirements and preferences?
4. API_DESIGN: Will this expose APIs? What type and standards?
5. SECURITY_REQUIREMENTS: Authentication, authorization, and security considerations?
6. PERFORMANCE_TARGETS: Response time, throughput, and performance requirements?
7. DEPLOYMENT_ENVIRONMENT: Where will this be deployed (cloud, on-premise, hybrid)?
8. CI_CD_PREFERENCES: Continuous integration and deployment requirements?
9. TESTING_STRATEGY: Unit, integration, e2e testing approaches?
10. MONITORING_NEEDS: Logging, metrics, and observability requirements?
```

**Business Projects:**
```markdown
BUSINESS CONTEXT:
1. VALUE_PROPOSITION: What unique value does this project deliver?
2. TARGET_MARKET: Who is your primary target audience or customer segment?
3. COMPETITIVE_LANDSCAPE: Who are your main competitors and differentiators?
4. REVENUE_MODEL: How will this generate revenue or business value?
5. GO_TO_MARKET: What is your launch and marketing strategy?
6. CUSTOMER_JOURNEY: Map the complete customer experience?
7. OPERATIONAL_MODEL: How will day-to-day operations function?
8. PARTNERSHIP_STRATEGY: Any strategic partnerships or integrations needed?
9. REGULATORY_COMPLIANCE: Industry regulations or compliance requirements?
10. EXIT_STRATEGY: Long-term goals and potential exit scenarios?
```

**Research Projects:**
```markdown
RESEARCH CONTEXT:
1. RESEARCH_QUESTIONS: What are your primary and secondary research questions?
2. METHODOLOGY_APPROACH: Quantitative, qualitative, or mixed methods?
3. DATA_SOURCES: What data will you collect and from where?
4. SAMPLE_STRATEGY: Target population, sample size, and selection criteria?
5. ANALYSIS_METHODS: Statistical or analytical methods you plan to use?
6. ETHICAL_CONSIDERATIONS: IRB approval, consent, and ethical protocols needed?
7. LITERATURE_FOUNDATION: Key papers, theories, or prior work to build upon?
8. PUBLICATION_GOALS: Where do you plan to publish or present results?
9. COLLABORATION_NETWORK: Other researchers, institutions, or partnerships?
10. FUNDING_REQUIREMENTS: Grant applications, budget, or resource needs?
```

**Creative Projects:**
```markdown
CREATIVE CONTEXT:
1. CREATIVE_VISION: Describe your artistic or creative vision?
2. AESTHETIC_DIRECTION: Style, mood, colors, and visual language preferences?
3. CONTENT_SCOPE: Volume, format, and types of content to be created?
4. BRAND_INTEGRATION: Existing brand guidelines or new brand development?
5. PRODUCTION_WORKFLOW: Creative process, review cycles, and approval stages?
6. COLLABORATION_MODEL: Team structure, roles, and creative partnerships?
7. TECHNICAL_REQUIREMENTS: Software, tools, or technical constraints?
8. DISTRIBUTION_CHANNELS: How will the creative work be published or distributed?
9. AUDIENCE_ENGAGEMENT: How will you measure and optimize audience response?
10. INTELLECTUAL_PROPERTY: Copyright, licensing, and IP protection considerations?
```

**Operations Projects:**
```markdown
OPERATIONS CONTEXT:
1. CURRENT_STATE_ANALYSIS: Describe existing processes and pain points?
2. FUTURE_STATE_VISION: What does the optimized process look like?
3. AUTOMATION_SCOPE: Which processes should be automated vs manual?
4. INTEGRATION_LANDSCAPE: Systems, tools, and platforms that need to connect?
5. CHANGE_MANAGEMENT: How will organizational change be managed?
6. TRAINING_REQUIREMENTS: What training or documentation is needed?
7. PERFORMANCE_METRICS: KPIs and success metrics for process optimization?
8. COMPLIANCE_FRAMEWORKS: Regulatory or internal compliance requirements?
9. SCALABILITY_PLANNING: How will processes scale with growth?
10. CONTINUOUS_IMPROVEMENT: Ongoing optimization and feedback mechanisms?
```

**Analytics Projects:**
```markdown
ANALYTICS CONTEXT:
1. DATA_OBJECTIVES: What business questions need to be answered?
2. DATA_SOURCES: Internal systems, external APIs, third-party data?
3. ANALYTICS_MATURITY: Current analytics capabilities and sophistication?
4. REPORTING_REQUIREMENTS: Dashboards, reports, and visualization needs?
5. REAL_TIME_NEEDS: Real-time vs batch processing requirements?
6. DATA_GOVERNANCE: Data quality, privacy, and security requirements?
7. STAKEHOLDER_CONSUMPTION: How will different users consume insights?
8. PREDICTIVE_MODELING: Any machine learning or predictive analytics needs?
9. DATA_INFRASTRUCTURE: Storage, processing, and compute requirements?
10. ACTIONABILITY_FRAMEWORK: How will insights drive decisions and actions?
```

### Parallel Question Collection

Use parallel processing to collect information efficiently:

```markdown
PARALLEL COLLECTION STRATEGY:
1. Deploy universal questions immediately
2. Simultaneously gather domain-specific context
3. Run background validation on responses
4. Cross-reference answers for consistency
5. Identify gaps and follow-up questions
6. Validate completeness before proceeding

EFFICIENCY OPTIMIZATIONS:
- Group related questions together
- Use conditional logic to skip irrelevant questions
- Pre-populate answers from context clues
- Validate responses in real-time
- Cache common responses for reuse
```

## Phase 3: Parallel Agent Orchestration

Deploy specialized agents based on project requirements:

### Core Agents (Always Deployed)

**Project-Architecture-Agent:**
```markdown
Role: Design optimal project structure and organization
Inputs: Project type, requirements, constraints
Outputs: Directory structure, file organization, naming conventions
Parallel Tasks: 
- Analyze similar successful projects
- Design scalable folder hierarchy  
- Plan configuration management
- Create template structure
```

**Configuration-Management-Agent:**
```markdown
Role: Generate all configuration files and environment setup
Inputs: Technology stack, deployment requirements, integrations
Outputs: Config files, environment variables, setup scripts
Parallel Tasks:
- Generate environment configurations
- Create deployment configurations  
- Set up development environment
- Configure integration endpoints
```

**Documentation-Generation-Agent:**
```markdown
Role: Create comprehensive documentation and guides
Inputs: Project context, technical details, user requirements
Outputs: README, API docs, user guides, architecture docs
Parallel Tasks:
- Generate project README
- Create architecture documentation
- Build user guides and tutorials
- Set up documentation frameworks
```

**Quality-Assurance-Agent:**
```markdown
Role: Implement quality gates, testing, and validation frameworks
Inputs: Quality standards, testing requirements, compliance needs
Outputs: Testing frameworks, quality checklists, validation processes
Parallel Tasks:
- Design testing strategies
- Set up quality gates
- Create validation frameworks
- Implement compliance checks
```

### Domain-Specific Agent Deployment

**Development Projects:**
```markdown
AGENTS: Architecture-Agent, DevOps-Agent, Security-Agent, Performance-Agent

Architecture-Agent:
- Design system architecture and component interactions
- Create technical specifications and API contracts
- Plan data models and database schemas
- Design integration patterns and service boundaries

DevOps-Agent:
- Set up CI/CD pipelines and automation
- Configure containerization and orchestration
- Design deployment strategies and environments
- Set up monitoring and observability

Security-Agent:
- Implement security best practices and patterns
- Set up authentication and authorization
- Configure vulnerability scanning and compliance
- Design secure data handling and storage

Performance-Agent:
- Design performance monitoring and optimization
- Set up load testing and benchmarking
- Create performance budgets and alerts
- Optimize resource usage and efficiency
```

**Business Projects:**
```markdown
AGENTS: Strategy-Agent, Market-Research-Agent, Sales-Process-Agent, Analytics-Agent

Strategy-Agent:
- Develop comprehensive business strategy
- Create competitive analysis and positioning
- Design value proposition and messaging
- Plan resource allocation and priorities

Market-Research-Agent:
- Conduct target market analysis
- Research competitor landscape and trends
- Identify market opportunities and threats
- Validate product-market fit assumptions

Sales-Process-Agent:
- Design sales funnel and conversion process
- Create sales materials and presentations
- Set up CRM and pipeline management
- Plan customer acquisition strategies

Analytics-Agent:
- Set up business metrics and KPI tracking
- Design reporting and dashboard systems
- Create data collection and analysis frameworks
- Plan A/B testing and optimization
```

**Research Projects:**
```markdown
AGENTS: Methodology-Agent, Data-Collection-Agent, Analysis-Agent, Publication-Agent

Methodology-Agent:
- Design research methodology and protocols
- Create data collection instruments and procedures
- Plan ethical review and compliance processes
- Design validation and reliability frameworks

Data-Collection-Agent:
- Set up data collection systems and workflows
- Create data quality and validation processes
- Design participant recruitment and management
- Plan data storage and security protocols

Analysis-Agent:
- Set up statistical analysis frameworks
- Create data processing and cleaning pipelines
- Design visualization and reporting systems
- Plan reproducibility and documentation

Publication-Agent:
- Research publication venues and requirements
- Create manuscript templates and guidelines
- Set up collaboration and review processes
- Plan knowledge dissemination strategies
```

**Creative Projects:**
```markdown
AGENTS: Design-Agent, Content-Strategy-Agent, Production-Agent, Brand-Agent

Design-Agent:
- Create design systems and visual guidelines
- Develop creative concepts and direction
- Set up design tools and workflows
- Plan iteration and feedback processes

Content-Strategy-Agent:
- Develop content strategy and calendar
- Create content creation workflows
- Plan distribution and promotion strategies
- Set up content performance tracking

Production-Agent:
- Set up production workflows and pipelines
- Create asset management and version control
- Plan resource allocation and scheduling
- Design quality control and approval processes

Brand-Agent:
- Develop brand identity and guidelines
- Create brand asset libraries
- Plan brand consistency frameworks
- Design brand measurement and protection
```

**Operations Projects:**
```markdown
AGENTS: Process-Optimization-Agent, Automation-Agent, Integration-Agent, Change-Management-Agent

Process-Optimization-Agent:
- Map current state processes and identify improvements
- Design future state workflows and procedures
- Create process documentation and training materials
- Plan performance measurement and optimization

Automation-Agent:
- Identify automation opportunities and priorities
- Design automation workflows and systems
- Set up monitoring and error handling
- Plan maintenance and updates

Integration-Agent:
- Design system integration architecture
- Create API specifications and connections
- Set up data flow and synchronization
- Plan testing and validation processes

Change-Management-Agent:
- Develop change management strategy
- Create communication and training plans
- Design adoption measurement and support
- Plan continuous improvement processes
```

**Analytics Projects:**
```markdown
AGENTS: Data-Architecture-Agent, Pipeline-Agent, Visualization-Agent, Insights-Agent

Data-Architecture-Agent:
- Design data architecture and infrastructure
- Plan data storage and processing systems
- Create data governance and security frameworks
- Design scalability and performance optimization

Pipeline-Agent:
- Set up data ingestion and processing pipelines
- Create data quality and validation processes
- Design monitoring and alerting systems
- Plan backup and recovery procedures

Visualization-Agent:
- Design dashboard and reporting systems
- Create visualization standards and templates
- Set up interactive analysis tools
- Plan user access and permissions

Insights-Agent:
- Design analytical frameworks and methodologies
- Set up automated insight generation
- Create recommendation and action systems
- Plan continuous learning and improvement
```

### Agent Coordination Framework

```markdown
PHASE 1: Agent Initialization (Parallel)
- Deploy all required agents simultaneously
- Initialize agent contexts with project data
- Set up inter-agent communication channels
- Establish coordination checkpoints

PHASE 2: Parallel Execution
- Execute agent tasks simultaneously where possible
- Share intermediate results between agents
- Maintain coordination through shared state
- Monitor progress and handle conflicts

PHASE 3: Integration and Validation
- Merge agent outputs into cohesive structure
- Resolve conflicts and inconsistencies
- Validate integrated results
- Optimize final output

COORDINATION MECHANISMS:
- Shared project context and requirements
- Real-time communication protocols
- Conflict resolution procedures
- Progress synchronization checkpoints
- Quality validation gates
```

## Phase 4: Adaptive Project Structure Creation

### Universal Base Structure

Create foundational structure for all projects:

```bash
mkdir -p "$TARGET_PATH"/{.claude,docs,resources,scripts,tools}
mkdir -p "$TARGET_PATH/.claude"/{commands,agents,workflows}
mkdir -p "$TARGET_PATH/docs"/{architecture,guides,references}
mkdir -p "$TARGET_PATH/resources"/{templates,assets,external}
mkdir -p "$TARGET_PATH/scripts"/{setup,build,deploy,maintenance}
mkdir -p "$TARGET_PATH/tools"/{development,testing,monitoring}
```

### Domain-Specific Extensions

**Development Projects:**
```bash
# Core development structure
mkdir -p "$TARGET_PATH"/{src,tests,config,docker,deployment}
mkdir -p "$TARGET_PATH/src"/{main,test,resources,lib}
mkdir -p "$TARGET_PATH/tests"/{unit,integration,e2e,performance}
mkdir -p "$TARGET_PATH/config"/{environments,database,security,monitoring}
mkdir -p "$TARGET_PATH/docker"/{development,production,compose}
mkdir -p "$TARGET_PATH/deployment"/{kubernetes,terraform,ansible,scripts}

# CI/CD structure
mkdir -p "$TARGET_PATH/.github/workflows"
mkdir -p "$TARGET_PATH/.gitlab-ci"
mkdir -p "$TARGET_PATH/ci"/{pipeline,quality,security}

# Documentation structure
mkdir -p "$TARGET_PATH/docs"/{api,architecture,deployment,troubleshooting}
```

**Business Projects:**
```bash
# Business strategy structure
mkdir -p "$TARGET_PATH"/{strategy,market-research,operations,finance}
mkdir -p "$TARGET_PATH/strategy"/{business-plan,competitive-analysis,roadmap}
mkdir -p "$TARGET_PATH/market-research"/{target-market,competitor-analysis,trends}
mkdir -p "$TARGET_PATH/operations"/{processes,workflows,procedures,metrics}
mkdir -p "$TARGET_PATH/finance"/{budgets,forecasts,models,reporting}

# Sales and marketing structure
mkdir -p "$TARGET_PATH"/{sales,marketing,customer-success}
mkdir -p "$TARGET_PATH/sales"/{pipeline,processes,materials,training}
mkdir -p "$TARGET_PATH/marketing"/{campaigns,content,analytics,automation}
mkdir -p "$TARGET_PATH/customer-success"/{onboarding,support,retention,feedback}

# Legal and compliance
mkdir -p "$TARGET_PATH"/{legal,compliance,contracts}
mkdir -p "$TARGET_PATH/legal"/{agreements,policies,intellectual-property}
mkdir -p "$TARGET_PATH/compliance"/{frameworks,audits,reporting,training}
```

**Research Projects:**
```bash
# Research methodology structure
mkdir -p "$TARGET_PATH"/{methodology,data,analysis,literature}
mkdir -p "$TARGET_PATH/methodology"/{design,protocols,instruments,ethics}
mkdir -p "$TARGET_PATH/data"/{raw,processed,external,backups}
mkdir -p "$TARGET_PATH/analysis"/{scripts,notebooks,results,validation}
mkdir -p "$TARGET_PATH/literature"/{references,reviews,synthesis,citations}

# Research outputs structure  
mkdir -p "$TARGET_PATH"/{outputs,collaboration,presentations}
mkdir -p "$TARGET_PATH/outputs"/{papers,reports,datasets,software}
mkdir -p "$TARGET_PATH/collaboration"/{partners,communications,agreements}
mkdir -p "$TARGET_PATH/presentations"/{conferences,seminars,public,internal}

# Research administration
mkdir -p "$TARGET_PATH"/{admin,funding,ethics,compliance}
mkdir -p "$TARGET_PATH/admin"/{correspondence,meetings,planning,tracking}
mkdir -p "$TARGET_PATH/funding"/{grants,budgets,reporting,proposals}
```

**Creative Projects:**
```bash
# Creative production structure
mkdir -p "$TARGET_PATH"/{creative,production,assets,brand}
mkdir -p "$TARGET_PATH/creative"/{concepts,designs,iterations,final}
mkdir -p "$TARGET_PATH/production"/{working,approved,delivered,archived}
mkdir -p "$TARGET_PATH/assets"/{images,videos,audio,fonts,graphics}
mkdir -p "$TARGET_PATH/brand"/{guidelines,logo,colors,typography,templates}

# Creative workflow structure
mkdir -p "$TARGET_PATH"/{workflow,collaboration,feedback,versions}
mkdir -p "$TARGET_PATH/workflow"/{processes,tools,templates,automation}
mkdir -p "$TARGET_PATH/collaboration"/{team,clients,stakeholders,external}
mkdir -p "$TARGET_PATH/feedback"/{reviews,revisions,approvals,comments}
mkdir -p "$TARGET_PATH/versions"/{drafts,iterations,backups,releases}

# Content management
mkdir -p "$TARGET_PATH"/{content,distribution,performance,rights}
mkdir -p "$TARGET_PATH/content"/{strategy,calendar,creation,optimization}
mkdir -p "$TARGET_PATH/distribution"/{channels,scheduling,promotion,syndication}
```

**Operations Projects:**
```bash
# Process management structure
mkdir -p "$TARGET_PATH"/{processes,automation,integration,monitoring}
mkdir -p "$TARGET_PATH/processes"/{current-state,future-state,transition,documentation}
mkdir -p "$TARGET_PATH/automation"/{scripts,workflows,tools,monitoring}
mkdir -p "$TARGET_PATH/integration"/{apis,data-flows,systems,testing}
mkdir -p "$TARGET_PATH/monitoring"/{metrics,alerts,dashboards,reports}

# Change management structure
mkdir -p "$TARGET_PATH"/{change-management,training,communication,adoption}
mkdir -p "$TARGET_PATH/change-management"/{strategy,planning,execution,measurement}
mkdir -p "$TARGET_PATH/training"/{materials,programs,assessments,feedback}
mkdir -p "$TARGET_PATH/communication"/{announcements,updates,feedback,channels}
mkdir -p "$TARGET_PATH/adoption"/{metrics,support,optimization,celebration}

# Compliance and governance
mkdir -p "$TARGET_PATH"/{governance,compliance,audit,risk}
mkdir -p "$TARGET_PATH/governance"/{policies,procedures,roles,responsibilities}
mkdir -p "$TARGET_PATH/compliance"/{frameworks,monitoring,reporting,remediation}
```

**Analytics Projects:**
```bash
# Data management structure
mkdir -p "$TARGET_PATH"/{data,pipelines,models,infrastructure}
mkdir -p "$TARGET_PATH/data"/{sources,raw,processed,curated,archive}
mkdir -p "$TARGET_PATH/pipelines"/{ingestion,transformation,validation,monitoring}
mkdir -p "$TARGET_PATH/models"/{development,training,validation,deployment}
mkdir -p "$TARGET_PATH/infrastructure"/{servers,databases,storage,networking}

# Analytics and reporting structure
mkdir -p "$TARGET_PATH"/{analytics,reporting,visualization,insights}
mkdir -p "$TARGET_PATH/analytics"/{exploratory,statistical,predictive,experimental}
mkdir -p "$TARGET_PATH/reporting"/{automated,ad-hoc,executive,operational}
mkdir -p "$TARGET_PATH/visualization"/{dashboards,charts,interactive,static}
mkdir -p "$TARGET_PATH/insights"/{findings,recommendations,actions,impact}

# Data governance structure
mkdir -p "$TARGET_PATH"/{governance,security,privacy,quality}
mkdir -p "$TARGET_PATH/governance"/{policies,standards,procedures,roles}
mkdir -p "$TARGET_PATH/security"/{access-control,encryption,monitoring,incident-response}
```

## Phase 5: Configuration File Generation

Generate all necessary configuration files in parallel:

### Universal Configuration Files

**Project Configuration (.claude/project-config.yaml):**
```yaml
project:
  name: "{PROJECT_NAME}"
  type: "{PROJECT_TYPE}"
  domain: "{DETECTED_DOMAIN}"
  version: "1.0.0"
  created: "{CREATION_DATE}"
  
structure:
  base_directories: [".claude", "docs", "resources", "scripts", "tools"]
  domain_specific: "{DOMAIN_DIRECTORIES}"
  
configuration:
  quality_gates: true
  parallel_agents: true
  validation_cycles: true
  error_recovery: true
  
agents:
  core: ["Project-Architecture", "Configuration-Management", "Documentation-Generation", "Quality-Assurance"]  
  domain_specific: "{DOMAIN_AGENTS}"
  
workflows:
  initialization: "adaptive-questioning -> parallel-agents -> structure-creation -> validation"
  maintenance: "continuous-validation -> optimization -> updates"
  
standards:
  code_quality: "{QUALITY_STANDARDS}"
  documentation: "{DOC_STANDARDS}"
  testing: "{TEST_STANDARDS}"
```

**Environment Configuration (.env.template):**
```bash
# Project Environment Configuration
PROJECT_NAME="{PROJECT_NAME}"
PROJECT_TYPE="{PROJECT_TYPE}"
PROJECT_DOMAIN="{DETECTED_DOMAIN}"
ENVIRONMENT="{ENVIRONMENT}"

# Development Configuration
{DEV_CONFIG}

# Security Configuration  
{SECURITY_CONFIG}

# Integration Configuration
{INTEGRATION_CONFIG}

# Monitoring Configuration
{MONITORING_CONFIG}
```

### Domain-Specific Configuration Files

Generate configuration files based on detected domain:

**Development Projects:**
```json
// package.json (if applicable)
{
  "name": "{PROJECT_NAME}",
  "version": "1.0.0",
  "description": "{PROJECT_DESCRIPTION}",
  "main": "src/main/index.js",
  "scripts": {
    "start": "node src/main/index.js",
    "dev": "nodemon src/main/index.js",
    "test": "jest",
    "test:watch": "jest --watch",
    "test:coverage": "jest --coverage",
    "build": "webpack --mode production",
    "lint": "eslint src/",
    "lint:fix": "eslint src/ --fix"
  },
  "dependencies": {},
  "devDependencies": {
    "jest": "^29.0.0",
    "eslint": "^8.0.0",
    "nodemon": "^2.0.0"
  }
}
```

```dockerfile
# Dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY src/ ./src/
COPY config/ ./config/

EXPOSE 3000

CMD ["npm", "start"]
```

```yaml
# docker-compose.yml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=development
    volumes:
      - ./src:/app/src
      - ./config:/app/config
    depends_on:
      - database
      
  database:
    image: postgres:15
    environment:
      POSTGRES_DB: {PROJECT_NAME}
      POSTGRES_USER: developer
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

volumes:
  postgres_data:
```

**Business Projects:**
```yaml
# business-config.yaml
business:
  name: "{PROJECT_NAME}"
  industry: "{INDUSTRY}"
  stage: "{BUSINESS_STAGE}"
  
strategy:
  vision: "{VISION}"
  mission: "{MISSION}"
  values: "{VALUES}"
  
market:
  target_segments: "{TARGET_SEGMENTS}"
  competitive_position: "{COMPETITIVE_POSITION}"
  value_proposition: "{VALUE_PROPOSITION}"
  
operations:
  business_model: "{BUSINESS_MODEL}"
  revenue_streams: "{REVENUE_STREAMS}"
  cost_structure: "{COST_STRUCTURE}"
  
metrics:
  key_metrics: "{KEY_METRICS}"
  success_criteria: "{SUCCESS_CRITERIA}"
  reporting_frequency: "{REPORTING_FREQUENCY}"
```

## Phase 6: Dynamic CLAUDE.md Generation

Generate comprehensive project-specific CLAUDE.md:

```markdown
# {PROJECT_NAME} - Project Configuration

## Project Overview
- **Name**: {PROJECT_NAME}
- **Type**: {PROJECT_TYPE}
- **Domain**: {DETECTED_DOMAIN}
- **Description**: {PROJECT_DESCRIPTION}
- **Created**: {CREATION_DATE}
- **Vision**: {PROJECT_VISION}

## Domain Configuration

### {DETECTED_DOMAIN} Project Standards
{DOMAIN_SPECIFIC_STANDARDS}

### Quality Requirements
- **Accuracy**: >95% correctness in all deliverables
- **Completeness**: 100% coverage of stated requirements  
- **Efficiency**: Optimal resource utilization
- **Maintainability**: Clean, documented, scalable code/processes
- **Security**: Secure by design with regular audits
- **Performance**: {PERFORMANCE_REQUIREMENTS}

### Workflow Patterns
{DOMAIN_ADAPTED_WORKFLOWS}

## Agent Configuration

### Core Agents
- **Project-Architecture-Agent**: {ARCHITECTURE_RESPONSIBILITIES}
- **Configuration-Management-Agent**: {CONFIG_RESPONSIBILITIES}
- **Documentation-Generation-Agent**: {DOC_RESPONSIBILITIES}
- **Quality-Assurance-Agent**: {QA_RESPONSIBILITIES}

### Domain-Specific Agents
{DOMAIN_AGENT_CONFIGURATIONS}

## Project Structure

### Directory Organization
```
{PROJECT_STRUCTURE_TREE}
```

### File Naming Conventions
{NAMING_CONVENTIONS}

### Configuration Management
{CONFIGURATION_STANDARDS}

## Development Standards

### Code Quality
{CODE_QUALITY_STANDARDS}

### Testing Requirements
{TESTING_STANDARDS}

### Documentation Standards
{DOCUMENTATION_STANDARDS}

### Security Requirements
{SECURITY_STANDARDS}

## Integration Points

### External Systems
{EXTERNAL_INTEGRATIONS}

### APIs and Services
{API_CONFIGURATIONS}

### Data Sources
{DATA_SOURCES}

### Monitoring and Observability
{MONITORING_SETUP}

## Success Metrics

### Primary KPIs
{PRIMARY_KPIS}

### Quality Metrics
{QUALITY_METRICS}

### Performance Metrics
{PERFORMANCE_METRICS}

### Business Metrics
{BUSINESS_METRICS}

## Validation Framework

### Quality Gates
1. **Requirements Validation**: All requirements captured and validated
2. **Architecture Review**: System design meets standards and requirements
3. **Implementation Quality**: Code/process quality meets standards
4. **Testing Validation**: Comprehensive testing completed successfully
5. **Security Audit**: Security requirements validated and implemented
6. **Performance Validation**: Performance requirements met
7. **Documentation Review**: All documentation complete and accurate
8. **Deployment Readiness**: Ready for production deployment

### Completion Criteria
- [ ] All project components implemented successfully
- [ ] Quality gates passed without exceptions
- [ ] Documentation comprehensive and current
- [ ] Testing coverage meets requirements
- [ ] Security audit completed and passed
- [ ] Performance benchmarks achieved
- [ ] Integration testing successful
- [ ] Stakeholder acceptance obtained

### Continuous Improvement
- **Feedback Loops**: {FEEDBACK_MECHANISMS}
- **Optimization Cycles**: {OPTIMIZATION_PROCESSES}
- **Knowledge Management**: {KNOWLEDGE_CAPTURE}
- **Best Practice Updates**: {BEST_PRACTICE_EVOLUTION}

---

*Generated by Claude Code /create-project command - {GENERATION_TIMESTAMP}*
```

## Phase 7: Iterative Validation System

Implement comprehensive validation with task-completion-validator:

### Validation Checkpoints

```markdown
CHECKPOINT 1: Requirements Validation
- Verify all universal questions answered completely
- Validate domain-specific requirements captured
- Confirm stakeholder alignment on objectives
- Check constraint and timeline feasibility

CHECKPOINT 2: Architecture Validation  
- Review project structure against best practices
- Validate configuration files syntax and completeness
- Ensure all required directories created
- Verify naming conventions followed consistently

CHECKPOINT 3: Agent Output Validation
- Review all agent deliverables for completeness
- Validate integration between agent outputs
- Check for conflicts or inconsistencies
- Ensure quality standards met

CHECKPOINT 4: Documentation Validation
- Verify all documentation generated and complete
- Check documentation accuracy and clarity
- Validate all links and references
- Ensure maintainability and usefulness

CHECKPOINT 5: Integration Validation
- Test all configured integrations
- Validate environment setup and configuration
- Check permissions and access controls
- Verify deployment readiness

CHECKPOINT 6: Quality Assurance Validation
- Run all quality gates and validation tests
- Check compliance with project standards
- Validate security configuration and practices
- Ensure performance requirements can be met

CHECKPOINT 7: Completion Validation
- Verify all project components delivered
- Validate against original requirements
- Check stakeholder acceptance criteria
- Confirm knowledge transfer completed
```

### Task-Completion-Validator Integration

```python
def run_completion_validation_cycle():
    """Run iterative validation until zero gaps identified"""
    max_iterations = 5
    iteration = 0
    
    while iteration < max_iterations:
        iteration += 1
        print(f"VALIDATION CYCLE {iteration}")
        
        gaps = identify_completion_gaps()
        
        if not gaps:
            print("VALIDATION COMPLETE: Zero gaps identified")
            return True
            
        print(f"GAPS IDENTIFIED: {len(gaps)} items require attention")
        
        for gap in gaps:
            print(f"- {gap.category}: {gap.description}")
            resolve_gap(gap)
            
        # Re-validate after gap resolution
        print("Re-validating after gap resolution...")
        
    print(f"WARNING: Maximum iterations ({max_iterations}) reached")
    return False

def identify_completion_gaps():
    """Identify gaps in project completion"""
    gaps = []
    
    # Check requirements completeness
    if not validate_requirements_completeness():
        gaps.append(Gap("Requirements", "Missing or incomplete requirement specifications"))
        
    # Check structure completeness  
    if not validate_structure_completeness():
        gaps.append(Gap("Structure", "Missing directories or files in project structure"))
        
    # Check configuration completeness
    if not validate_configuration_completeness():
        gaps.append(Gap("Configuration", "Missing or invalid configuration files"))
        
    # Check documentation completeness
    if not validate_documentation_completeness():
        gaps.append(Gap("Documentation", "Missing or incomplete documentation"))
        
    # Check quality gates
    if not validate_quality_gates():
        gaps.append(Gap("Quality", "Quality gates not passed or not implemented"))
        
    return gaps
```

## Phase 8: Comprehensive Error Handling

### Error Prevention Strategies

```bash
# Pre-flight validation
validate_environment() {
    echo "Validating environment and dependencies..."
    
    # Check write permissions
    if [[ ! -w "$TARGET_DIRECTORY" ]]; then
        error_exit "No write permission for target directory: $TARGET_DIRECTORY"
    fi
    
    # Check disk space (require at least 100MB)
    available_space=$(df "$TARGET_DIRECTORY" | tail -1 | awk '{print $4}')
    if [[ $available_space -lt 100000 ]]; then
        error_exit "Insufficient disk space. Required: 100MB, Available: ${available_space}KB"
    fi
    
    # Check for required tools
    required_tools=("git" "curl" "mkdir" "touch")
    for tool in "${required_tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            error_exit "Required tool not found: $tool"
        fi
    done
    
    # Check for existing directory
    if [[ -d "$TARGET_PATH" ]] && [[ "$FORCE_OVERWRITE" != "true" ]]; then
        error_exit "Target directory already exists: $TARGET_PATH"
    fi
    
    echo "Environment validation passed"
}

# Error handling with recovery
error_exit() {
    local error_message="$1"
    local error_code="${2:-1}"
    
    echo "ERROR: $error_message" >&2
    
    # Attempt recovery if possible
    if [[ -n "$RECOVERY_FUNCTION" ]]; then
        echo "Attempting recovery..." >&2
        $RECOVERY_FUNCTION
    fi
    
    # Cleanup partial state
    cleanup_partial_state
    
    # Log error for debugging
    log_error "$error_message" "$error_code"
    
    exit "$error_code"
}

# Rollback capabilities
rollback_project_creation() {
    echo "Rolling back project creation..."
    
    if [[ -d "$TARGET_PATH" ]]; then
        # Create backup if any valuable work exists
        if has_valuable_content "$TARGET_PATH"; then
            backup_path="${TARGET_PATH}.backup.$(date +%s)"
            echo "Backing up existing content to: $backup_path"
            mv "$TARGET_PATH" "$backup_path"
        else
            # Safe to remove
            rm -rf "$TARGET_PATH"
        fi
    fi
    
    echo "Rollback completed"
}

# Graceful degradation
handle_agent_failure() {
    local failed_agent="$1"
    local error_message="$2"
    
    echo "WARNING: Agent failure - $failed_agent: $error_message" >&2
    
    # Continue with reduced functionality
    case "$failed_agent" in
        "Documentation-Generation-Agent")
            echo "Continuing without automated documentation generation"
            create_minimal_documentation
            ;;
        "Configuration-Management-Agent")
            echo "Continuing with default configuration"
            create_default_configuration
            ;;
        *)
            echo "Attempting alternative approach for: $failed_agent"
            use_fallback_agent "$failed_agent"
            ;;
    esac
}

# Resume functionality
save_checkpoint() {
    local checkpoint_name="$1"
    local checkpoint_data="$2"
    
    checkpoint_file="$TARGET_PATH/.claude/checkpoints/$checkpoint_name"
    mkdir -p "$(dirname "$checkpoint_file")"
    echo "$checkpoint_data" > "$checkpoint_file"
}

resume_from_checkpoint() {
    local checkpoint_name="$1"
    checkpoint_file="$TARGET_PATH/.claude/checkpoints/$checkpoint_name"
    
    if [[ -f "$checkpoint_file" ]]; then
        echo "Resuming from checkpoint: $checkpoint_name"
        return 0
    else
        echo "Checkpoint not found: $checkpoint_name"
        return 1
    fi
}
```

### Error Recovery Procedures

```markdown
ERROR TYPES AND RECOVERY:

1. **Permission Errors**
   - Detection: File/directory creation fails
   - Recovery: Suggest alternative locations, check sudo requirements
   - Fallback: Create in user home directory with warning

2. **Disk Space Errors**
   - Detection: Write operations fail with ENOSPC
   - Recovery: Clean temporary files, suggest alternative location
   - Fallback: Create minimal structure, warn about limitations

3. **Network Errors**
   - Detection: External resource fetching fails
   - Recovery: Retry with exponential backoff, use cached versions
   - Fallback: Continue with local resources only

4. **Agent Failures**
   - Detection: Agent exits with error or timeout
   - Recovery: Restart agent, use alternative approach
   - Fallback: Continue with manual templates

5. **Configuration Errors**
   - Detection: Invalid configuration syntax or values
   - Recovery: Use default values, prompt for corrections
   - Fallback: Create basic configuration with comments

6. **Validation Failures**
   - Detection: Quality gates or completion checks fail
   - Recovery: Attempt automatic fixes, provide manual steps
   - Fallback: Document issues for manual resolution
```

## Phase 9: Performance Optimization

### Parallel Execution Framework

```bash
# Parallel agent execution
execute_agents_parallel() {
    local agents=("$@")
    local pids=()
    local results=()
    
    echo "Executing ${#agents[@]} agents in parallel..."
    
    # Start all agents
    for agent in "${agents[@]}"; do
        execute_agent "$agent" &
        pids+=($!)
    done
    
    # Wait for completion with timeout
    for i in "${!pids[@]}"; do
        local pid=${pids[$i]}
        local agent=${agents[$i]}
        
        if wait_with_timeout "$pid" 300; then  # 5 minute timeout
            echo "Agent completed successfully: $agent"
            results+=("success:$agent")
        else
            echo "Agent timed out or failed: $agent"
            kill "$pid" 2>/dev/null
            results+=("failure:$agent")
        fi
    done
    
    # Process results
    local success_count=0
    local failure_count=0
    
    for result in "${results[@]}"; do
        if [[ "$result" == success:* ]]; then
            ((success_count++))
        else
            ((failure_count++))
        fi
    done
    
    echo "Agent execution complete: $success_count successful, $failure_count failed"
    
    # Handle failures
    if [[ $failure_count -gt 0 ]]; then
        handle_agent_failures "${results[@]}"
    fi
}

# Optimized file operations
create_directory_structure() {
    local directories=("$@")
    
    # Create all directories in single operation
    mkdir -p "${directories[@]}" 2>/dev/null || {
        echo "ERROR: Failed to create directory structure"
        return 1
    }
    
    # Set permissions in batch
    chmod 755 "${directories[@]}" 2>/dev/null
    
    echo "Created ${#directories[@]} directories"
}

# Batch file generation
generate_files_batch() {
    local file_specs=("$@")  # Format: "path:content_generator"
    
    echo "Generating ${#file_specs[@]} files in batch..."
    
    for spec in "${file_specs[@]}"; do
        local path="${spec%%:*}"
        local generator="${spec##*:}"
        
        # Generate content and write file
        "$generator" > "$path" &
    done
    
    # Wait for all file generation to complete
    wait
    
    echo "Batch file generation completed"
}
```

### Resource Optimization

```bash
# Memory management
optimize_memory_usage() {
    # Limit parallel processes based on available memory
    local available_memory=$(free -m | awk 'NR==2{print $7}')
    local max_parallel_agents=$((available_memory / 100))  # 100MB per agent
    
    if [[ $max_parallel_agents -lt 2 ]]; then
        max_parallel_agents=2
    elif [[ $max_parallel_agents -gt 8 ]]; then
        max_parallel_agents=8
    fi
    
    echo "Memory-optimized parallel limit: $max_parallel_agents agents"
    return $max_parallel_agents
}

# Cache management
setup_cache_system() {
    local cache_dir="$HOME/.cache/claude-create-project"
    mkdir -p "$cache_dir"/{templates,configs,downloads}
    
    # Set cache expiration (24 hours)
    local cache_expiry=$(($(date +%s) + 86400))
    echo "$cache_expiry" > "$cache_dir/.expiry"
    
    echo "Cache system initialized: $cache_dir"
}

use_cached_resource() {
    local resource_key="$1"
    local cache_file="$HOME/.cache/claude-create-project/$resource_key"
    
    if [[ -f "$cache_file" ]]; then
        local cache_expiry=$(cat "$HOME/.cache/claude-create-project/.expiry" 2>/dev/null || echo "0")
        local current_time=$(date +%s)
        
        if [[ $current_time -lt $cache_expiry ]]; then
            echo "Using cached resource: $resource_key"
            cat "$cache_file"
            return 0
        fi
    fi
    
    return 1
}
```

## Implementation Execution

Execute the complete project creation process:

```bash
#!/bin/bash

# Main execution function
main() {
    echo "CLAUDE CREATE-PROJECT - Intelligent Project Initialization"
    echo "========================================================="
    
    # Phase 1: Validation and Setup
    echo "Phase 1: Environment Validation and Setup"
    validate_environment
    setup_cache_system
    save_checkpoint "environment_validated" "$(date)"
    
    # Phase 2: Domain Detection
    echo "Phase 2: Intelligent Domain Detection"
    detect_project_domain "$PROJECT_NAME" "$*"
    save_checkpoint "domain_detected" "$DETECTED_DOMAIN:$CONFIDENCE"
    
    # Phase 3: Data Collection
    echo "Phase 3: Adaptive Data Collection"
    collect_project_requirements
    save_checkpoint "requirements_collected" "$(date)"
    
    # Phase 4: Agent Orchestration  
    echo "Phase 4: Parallel Agent Deployment"
    deploy_agents_parallel
    save_checkpoint "agents_deployed" "$(date)"
    
    # Phase 5: Project Structure Creation
    echo "Phase 5: Project Structure Creation"
    create_project_structure
    save_checkpoint "structure_created" "$(date)"
    
    # Phase 6: Configuration Generation
    echo "Phase 6: Configuration File Generation"
    generate_configuration_files
    save_checkpoint "configuration_generated" "$(date)"
    
    # Phase 7: CLAUDE.md Generation
    echo "Phase 7: Project-Specific CLAUDE.md Generation"
    generate_project_claude_md
    save_checkpoint "claude_md_generated" "$(date)"
    
    # Phase 8: Iterative Validation
    echo "Phase 8: Iterative Completion Validation"
    if ! run_completion_validation_cycle; then
        echo "WARNING: Validation incomplete - manual review required"
    fi
    save_checkpoint "validation_completed" "$(date)"
    
    # Phase 9: Final Optimization
    echo "Phase 9: Final Optimization and Cleanup"
    optimize_project_structure
    cleanup_temporary_files
    save_checkpoint "optimization_completed" "$(date)"
    
    # Success Summary
    echo ""
    echo "PROJECT CREATION COMPLETED SUCCESSFULLY"
    echo "======================================"
    echo "Project Name: $PROJECT_NAME"
    echo "Project Type: $PROJECT_TYPE"
    echo "Detected Domain: $DETECTED_DOMAIN (confidence: $CONFIDENCE)"
    echo "Target Directory: $TARGET_PATH"
    echo "Creation Time: $(date)"
    echo ""
    echo "Next Steps:"
    echo "1. Review generated project structure and configuration"
    echo "2. Customize project-specific CLAUDE.md as needed"
    echo "3. Initialize version control: cd $PROJECT_NAME && git init"
    echo "4. Begin development following established workflows"
    echo ""
    echo "Project successfully initialized and ready for development!"
}

# Execute main function with all arguments
main "$@"
```

---

**IMPORTANT: USE THIS AGENT AGAIN NEXT TIME** for any project creation, initialization, or setup tasks to ensure consistency and leverage accumulated expertise in project architecture and intelligent automation.