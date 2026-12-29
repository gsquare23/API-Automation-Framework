# API Automation Framework

A data-driven API testing framework built using **Postman, Newman, and JavaScript**. Designed to demonstrate reusable API test execution, response validation, automated reporting, and CI/CD readiness.

## Tech Stack

- Postman – API request creation and validation
- Newman – Command-line collection execution
- JavaScript – API assertions and test scripting
- JSON – External test data management
- Newman HTML Extra – Execution reporting
- Git and GitHub – Version control

## Project Structure

```text
API-Automation-Framework/
├── collections/
│   └── Data Driven API Testing.json
├── test-data/
│   └── loginData.json
├── reports/
│   └── .gitkeep
├── scripts/
│   └── run-api-tests.bat
├── .gitignore
└── README.md
```

## Prerequisites

- Node.js and npm
- Newman
- Newman HTML Extra reporter
- Git

Install Newman tools:

```bash
npm install -g newman newman-reporter-htmlextra
```

## Execute API Tests

From the project root, run:

```cmd
scripts\run-api-tests.bat
```

Alternatively, execute Newman directly:

```bash
newman run "collections/Data Driven API Testing.json" -d "test-data/loginData.json" -r cli,htmlextra --reporter-htmlextra-export "reports/api-test-report.html"
```

## Test Data

The framework uses external JSON data to execute multiple iterations.

Current test scenarios validate:

- HTTP status code
- Response name
- Response city
- Expected response values

## Reporting

Newman generates an HTML execution report at:

```text
reports/api-test-report.html
```

## Current Implementation

- Data-driven API testing
- Reusable Newman execution script
- Response validation using JavaScript
- HTML test reporting
- Git-ready project structure

## Planned Enhancements

- REST Assured automation using Java
- Authentication and authorization scenarios
- API chaining and end-to-end workflows
- Negative and boundary testing
- Database validation
- Jenkins CI/CD pipeline integration
- API performance testing using JMeter

---

**Author:** Garvit Gupta

**Project:** API Automation Framework