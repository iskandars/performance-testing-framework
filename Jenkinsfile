pipeline {
    agent any

    environment {
        SONAR_URL = "http://sonarqube:9000"
        SONAR_TOKEN = credentials('sonar-token')
    }

    stages {
        stage('Checkout') {
            steps {
                // In a real scenario, we would pull from VCS
                // checkout scm
                echo "Pulling latest code from VCS..."
            }
        }

        stage('Static Analysis') {
            steps {
                echo "Running SonarQube analysis..."
                // sonar-scanner -Dsonar.projectKey=performance-framework -Dsonar.sources=. -Dsonar.host.url=${SONAR_URL} -Dsonar.login=${SONAR_TOKEN}
            }
        }

        stage('UI Testing') {
            steps {
                echo "Running Playwright UI tests..."
                dir('playwright') {
                    sh 'npm install'
                    sh 'npx playwright install chromium'
                    sh 'npm test'
                }
            }
        }

        stage('Load Testing - k6') {
            steps {
                echo "Running k6 load tests..."
                sh 'k6 run k6/sample_test.js'
            }
        }

        stage('Load Testing - Locust') {
            steps {
                echo "Running Locust load tests..."
                sh 'pip3 install locust'
                sh 'locust -f locust/locustfile.py --headless --users 10 --spawn-rate 2 -t 1m'
            }
        }

        stage('Load Testing - JMeter') {
            steps {
                echo "Running JMeter load tests..."
                // Logic to trigger JMeter container
                sh 'docker exec jmeter /usr/local/apache-jmeter-5.4.1/bin/jmeter -n -t /var/lib/jmeter-scenarios/demo_scenario.jmx -l /var/jenkins_home/workspace/results.jtl'
            }
        }
    }

    post {
        always {
            echo "Archiving results..."
            archiveArtifacts artifacts: '**/*.jtl, **/playwright-report/**', allowEmptyArchive: true
        }
    }
}
