# CartForge Jenkins Project

## 1. Project Overview

The CartForge Jenkins Project demonstrates the implementation of a Continuous Integration (CI) environment using Jenkins, AWS EC2, Ubuntu, and GitHub.

The project focuses on automating application builds, testing, artifact packaging, and deployment-related workflows using Jenkins Pipeline.

## 2. Project Objective

The main objective is to implement an automated CI pipeline that integrates GitHub with Jenkins.

Whenever code changes are pushed to GitHub, Jenkins automatically triggers the pipeline and performs the required build and testing operations.

## 3. Tools & Technologies Used

- AWS EC2
- Ubuntu Linux
- Jenkins 2.580.3
- Java 21
- Git
- GitHub
- Node.js
- npm
- Jenkins Pipeline
- GitHub Webhooks

## 4. Jenkins Architecture

The project uses a Jenkins Controller-Agent architecture.

**Jenkins Controller:**
- Manages Jenkins jobs and pipelines.
- Controls build execution.
- Manages Jenkins configuration.
- Stores build history and artifacts.

**Jenkins Agent:**
- Executes assigned builds remotely.
- Connects with the Jenkins Controller using SSH.
- Provides distributed build execution.

## 5. Jenkins Installation Steps

1. Launch an Ubuntu EC2 instance on AWS.
2. Install Java 21.
3. Install Jenkins.
4. Start and enable Jenkins service.
5. Access Jenkins Dashboard.
6. Complete initial configuration.
7. Create an Administrator account.

## 6. Jenkins Configuration

The following configurations were implemented:

- Jenkins Administrator account.
- GitHub repository integration.
- Freestyle project configuration.
- Jenkins Pipeline configuration.
- Jenkins Agent configuration.
- SSH authentication.
- Jenkins backup directory.
- GitHub Webhook integration.

## 7. Pipeline Workflow

The Jenkins Pipeline contains the following stages:

1. Clone Source Code
2. Install Dependencies
3. Build Application
4. Run Tests
5. Package Application
6. Deliver Artifact

### Pipeline Execution

- GitHub repository is connected to Jenkins.
- Jenkins retrieves the Jenkinsfile.
- Dependencies are installed using npm.
- Application is built.
- Automated tests are executed.
- Application files are packaged.
- Jenkins archives the generated artifact.

## 8. GitHub Webhook Integration

GitHub Webhook is configured to trigger Jenkins automatically whenever code is pushed to the repository.

**Workflow:**

GitHub Code Push → GitHub Webhook → Jenkins Pipeline → Build → Test → Artifact Generation

Webhook integration was successfully tested using a README.md change.

## 9. Build Execution Results

Latest verified build details:

| Parameter | Result |
|---|---|
| Build Number | #2 |
| Build Status | SUCCESS |
| Trigger | GitHub Push |
| Branch | main |
| Execution Time | 10 Seconds |
| Test Suites | 1 Passed |
| Tests | 1 Passed |
| Failed Tests | 0 |
| Artifact | cartforge-artifact.tar.gz |

## 10. Jenkins Backup

Jenkins backup was created successfully.

- Backup Directory:  /opt/jenkins-backup
- Backup File: jenkins-backup.tar.gz
- Backup Size: 142 MB
- Backup Verification: Successful

## 11. Commands Used

**Check Java Version**

java -version


**Check Jenkins Status**

sudo systemctl status jenkins


**Check Git Version**

git --version


**Check Node.js Version**

node -v


**Check npm Version**

npm -v


**Install Dependencies**

npm install


**Build Application**

npm run build


**Run Tests**

npm test -- --runInBand


**Package Application**

tar -czf cartforge-artifact.tar.gz dist/

## 12. Folder Structure

CartForge-Jenkins-Project/
│
├── README.md
├── Jenkinsfile
├── pipeline-report.txt
│
├── scripts/
│   ├── install-jenkins.sh
│   └── backup.sh
│
├── screenshots/
│   ├── jenkins-dashboard.png
│   ├── freestyle-job.png
│   ├── pipeline-stage-view.png
│   ├── agent-online.png
│   └── webhook-trigger.png
│
└── documentation/
    └── Project_Report.pdf

## 13. Challenges Faced

During project implementation, the following challenges were encountered:

- Jenkins installation and initial configuration.
- Java installation and compatibility.
- SSH authentication between Jenkins Controller and Agent.
- Connecting Jenkins with GitHub.
- Configuring Jenkins Pipeline stages.
- Setting up automatic builds using GitHub Webhooks.
- Creating and verifying Jenkins backups.

These challenges were resolved during project implementation.

## 14. Learning Outcomes

Through this project, I gained practical knowledge of:

- Jenkins installation and administration.
- CI/CD fundamentals.
- Git and GitHub integration.
- Freestyle and Pipeline jobs.
- Jenkins Controller-Agent architecture.
- SSH authentication.
- Jenkinsfile implementation.
- Automated build and testing.
- GitHub Webhook integration.
- Artifact packaging.
- Jenkins backup and monitoring.

## 15. Conclusion

The CartForge Jenkins Project successfully demonstrates the implementation of a Continuous Integration environment using Jenkins and GitHub.

The pipeline automatically triggers on GitHub code pushes, executes application builds and tests, and generates build artifacts.

This project provided valuable hands-on experience with Jenkins administration, automation, and CI/CD practices.



**Project By:** Nitin Mishra

**Batch Code:** A530

**GitHub:** [nitinmishra181203-arch](https://github.com/nitinmishra181203-arch)

**Project:** CartForge Jenkins CI Project
