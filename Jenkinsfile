
pipeline {
    agent any

    stages {

        stage('Install API Testing Tools') {
            steps {
                bat 'npm install -g newman newman-reporter-htmlextra'
            }
        }

        stage('Verify Environment') {
            steps {
                bat 'node --version'
                bat 'npm --version'
                bat 'newman --version'
            }
        }

        stage('Execute API Tests') {
            steps {
                bat 'scripts\\run-api-tests.bat'
            }
        }
    }

    post {
        always {
            publishHTML(target: [
                reportDir: 'reports',
                reportFiles: 'api-test-report.html',
                reportName: 'API Automation Test Report',
                keepAll: true,
                alwaysLinkToLastBuild: true,
                allowMissing: true
            ])
        }
    }
}
