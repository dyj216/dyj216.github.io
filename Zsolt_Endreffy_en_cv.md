# Zsolt Endreffy

**Platform Operations Engineer** · CI/CD · AWS · Kubernetes · Test Automation

- **Location:** Budapest, Hungary
- **E-mail:** <span class="js-email">shown on the web version</span>
- [LinkedIn](https://www.linkedin.com/in/zsolt-endreffy)

---

## Summary

Platform Operations Engineer with 10+ years of experience in test automation, CI/CD and cloud infrastructure.
I maintain the company-wide GitLab CI/CD pipeline library, multi-account AWS infrastructure with Terraform and
four Kubernetes (EKS) clusters for a European EV charging network. My background in building test frameworks
in Kotlin, Python and Java means I care about reliable pipelines and fast feedback for developers.
Experienced in agile teams working with SAFe, Scrum and Kanban.

## Skills

- **Cloud & IaC:** AWS (EKS, VPC, WAF, ALB/NLB, RDS, Lambda, Cognito, S3, IAM), Terraform
- **CI/CD:** GitLab CI/CD, Jenkins, Renovate, SonarQube, Pact
- **Containers:** Kubernetes, Helm, Docker
- **Security:** SBOM, OSS Review Toolkit, Dependency-Track, CVE remediation
- **Observability:** Prometheus, Grafana, Datadog
- **Languages:** Kotlin, Python, Java, Bash, SQL
- **Test automation:** Selenium, Appium, BrowserStack, pytest, Robot Framework, REST API testing, Jira Xray
- **Systems:** Linux, PostgreSQL, network protocols (SSH, RDP, HTTP, VNC)
- **Agile:** SAFe, Scrum, Kanban

---

## Experience

### IONITY

*10/2023 – today* · European EV charging network · 850+ merged MRs in 60+ repositories

#### Platform Operations Engineer · *06/2025 – today*

- Maintain the shared GitLab CI/CD pipeline library used by all service repositories: build, test, code quality, Helm chart publishing, contract testing (Pact) and Terraform deployments
- Introduced SBOM generation and open-source license scanning with OSS Review Toolkit into the shared pipelines, feeding Dependency-Track
- Drove the network hardening of the integration environment: moved ~20 services and the authentication Lambdas behind VPN-only internal gateways, with a new VPC, Transit Gateway attachment and WAF allow-listing for third-party callbacks
- Migrated microservices onto consolidated PostgreSQL clusters across integration, staging and production; manage databases, users and access as code
- Operate four EKS clusters (100+ deployments per environment): Helm charts, ingress gateways, MQTT broker, cluster tooling; introduced Pluto for detecting deprecated Kubernetes APIs
- Keep CI tooling images and GitLab runners (EC2 and Kubernetes) current and free of critical CVEs; automated GitLab token rotation
- Manage AWS infrastructure across multiple accounts with Terraform; set up CI/CD for new services and support developers with platform issues

#### Test Automation Engineer · *10/2023 – 06/2025*

- Member of the SAFe System Team, responsible for the company's whole test automation solution
- Developed and maintained the in-house Kotlin test automation framework, used by five product teams for web (Selenium), mobile (Appium on BrowserStack), REST API and database testing
- Built the test execution service (Spring Boot, Kotlin) that runs regression suites on Kubernetes, reports results to Jira Xray and automatically files bugs
- Redesigned test execution around RabbitMQ work queues, which made the service horizontally scalable; scaled the workers with KEDA based on queue length, and added a dedicated mobile-device queue with delayed requeue and a separate reporting queue
- Maintained a message-sink service that persists RabbitMQ events to a database, so tests can verify asynchronous communication between microservices
- Added test metrics with Prometheus and Grafana dashboards
- Reviewed test code and upheld test automation best practices (linting, versioned framework releases)

### Jumio Corporation

*11/2022 – 06/2023* · **Test Automation Engineer**

- Member of the Quality Excellence Team: provided automation ideas and support to product teams and maintained the shared pytest-based test framework
- Refactored pytest fixture usage across the test suite: fixtures were applied inconsistently and ignored their scope and lifecycle, so setup and teardown were restructured to the correct scopes for predictable, isolated tests
- Tested an AWS-based machine learning product for identity verification

### Commsignia, Hungary

*06/2021 – 11/2022* · **Test Engineer**

- Developed and maintained Java test cases and the test framework for the V2X (vehicle-to-everything) communication stack
- Within the first month, drawing on SSH expertise from Balabit, identified inefficient SSH connection handling in the test framework and reworked it, significantly reducing the duration of every test run
- Wrote Wireshark dissectors in Lua for specific V2X message types, which made network trace captures much faster to evaluate
- Exploratory testing down to bit-level inspection of packets to uncover protocol and encoding defects
- Field testing with real vehicles and devices on closed test tracks, verifying that the hardware and software behaved as expected in real traffic scenarios
- Worked in a Scrum team

### Balabit (One Identity), Hungary

*05/2017 – 05/2021* · **Senior QA Engineer** (from 08/2020), **QA Engineer**

*Acquired by Quest Software's One Identity in 02/2018*

- Tested a network appliance that proxies administrative protocols (SSH, RDP, Telnet, HTTP, VNC, MSSQL) to audit privileged user sessions
- Developed the in-house Python test automation framework for its end-to-end testing: tests configured the product via Selenium (web UI) or REST, then opened connections through the proxy over the supported protocols
- Feature development, including web-based configuration, with XML, PHP, JavaScript, Angular, Python and C
- Maintained test hosts (Windows, Linux, macOS) and the CI system
- Worked in a Kanban team

### EPAM Systems, Hungary

*02/2017 – 05/2017* · **Test Engineer**

- Project for ThyssenKrupp Presta Hungary
- Testing of Electronic Power Steering systems
- Automated testing with Python

### Nokia Solutions and Networks, Hungary

*03/2015 – 02/2017* · **Test Automation Engineer**

- Developed a Python test automation framework with Robot Framework
- Supported test engineers in their work
- Set up the Continuous Integration environment on Jenkins
- Linux domain lead: organised Linux knowledge-sharing and training for the team
- Worked in a Scrum team

### Robert Bosch, Hungary

*11/2013 – 03/2015* · **Intern**

- Developed a desktop GUI application in Python that simplified everyday version control tasks for the team
- Learned Python on the job; it became the core language of the following test automation roles

---

## Education

### Széchenyi István University, Győr, Hungary

*02/2015 – 06/2017* · **MSc**, Faculty of Electrical Engineering, specialization in Telecommunications

- Thesis: *Extracting EPG information from DVB stream*

### Budapest University of Technology and Economics, Hungary

*09/2008 – 01/2015* · **BSc**, Faculty of Electrical Engineering, specialization in Energetics

---

## Certifications

- **ISTQB CTFL** – Certified Tester Foundation Level · 2015
- **ISTQB CTTAE** – Certified Tester Test Automation Engineer · 2022

## Languages

- **Hungarian:** Native
- **English:** Fluent, professional working proficiency
- **German:** Intermediate (language exam), rarely used
