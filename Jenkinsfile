
pipeline {
    agent any

    triggers {
        pollSCM('H/5 * * * *')
        cron('H 2 * * *')
    }

    stages {
        stage('Verify Environment') {
            steps {
                bat 'node --version'
                bat 'npm --version'
            }
        }

        stage('Install Dependencies') {
            steps {
                bat 'npm ci'
            }
        }

        stage('Smoke API Tests') {
            steps {
                bat 'npm run test:api:smoke:report'
            }
        }

        stage('Nightly Regression API Tests') {
            when {
                triggeredBy 'TimerTrigger'
            }
            steps {
                bat 'npm run test:api:regression:report'
            }
        }
    }

    post {
        success {
            echo 'API AUTOMATION PIPELINE PASSED'
            echo 'All configured API tests executed successfully.'
        }

        failure {
            echo 'API AUTOMATION PIPELINE FAILED'
            echo 'Please investigate the failed API tests.'
        }

        always {
            publishHTML(target: [
                reportDir: 'reports',
                reportFiles: 'smoke-report.html',
                reportName: 'Smoke API Test Report',
                keepAll: true,
                alwaysLinkToLastBuild: true,
                allowMissing: true
            ])

            publishHTML(target: [
                reportDir: 'reports',
                reportFiles: 'regression-report.html',
                reportName: 'Regression API Test Report',
                keepAll: true,
                alwaysLinkToLastBuild: true,
                allowMissing: true
            ])

            echo 'API automation pipeline execution finished.'
        }
    }
}
