pipeline {
  agent any

  options {
    timestamps()
    ansiColor('xterm')
  }

  environment {
    // Ejecutar Chrome en modo headless desde tus keywords (ver parche más abajo)
    HEADLESS = '1'
    // Si tu Jenkins usa proxy, descomenta y ajusta:
    // HTTP_PROXY  = 'http://usuario:clave@proxy:3128'
    // HTTPS_PROXY = 'http://usuario:clave@proxy:3128'
    // REQUESTS_CA_BUNDLE = 'C:\\certs\\ca-proxy.pem'
    // SSL_CERT_FILE      = 'C:\\certs\\ca-proxy.pem'
  }

  stages {
    stage('Checkout') {
      steps { checkout scm }
    }

    stage('Python venv') {
      steps {
        bat '''
        py -m venv .venv
        call .venv\\Scripts\\activate
        python -m pip install -U pip
        pip install -U robotframework robotframework-seleniumlibrary selenium
        pip install -U robotframework-requests robotframework-databaselibrary
        '''
      }
    }

    stage('Run tests') {
      steps {
        bat '''
        call .venv\\Scripts\\activate
        robot -d results tests
        '''
      }
    }
  }

  post {
    always {
      archiveArtifacts artifacts: 'results/**/*', fingerprint: true
      // Publica resultados bonitos si tienes instalado el plugin "Robot Framework"
      // (Manage Jenkins -> Plugins -> "Robot Framework")
      robot outputPath: 'results', outputFileName: 'output.xml'
    }
  }
}
