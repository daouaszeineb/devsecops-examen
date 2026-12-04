# devsecops-examen : Gestionnaire de taches (Java / Spring Boot / Maven)

Application web simple : ajouter, cocher et supprimer des taches (API REST + page HTML).

Pipeline : Gitleaks -> Build Maven -> SonarCloud -> Docker build/test -> Trivy -> Docker Hub
Supervision : Actuator + Prometheus + Grafana (metrique perso : tasks_created_total)

## En local
    mvn clean package
    java -jar target/devsecops-examen-0.0.1-SNAPSHOT.jar     # http://localhost:8080
    # ou : mvn spring-boot:run

## API
    GET    /api/tasks
    POST   /api/tasks              {"title":"ma tache"}
    PUT    /api/tasks/{id}/toggle
    DELETE /api/tasks/{id}

## Docker
    docker build -t USERNAME/devsecops-examen:latest .
    docker run -p 8080:8080 USERNAME/devsecops-examen:latest

## Supervision (application lancee avant)
    cd monitoring
    docker compose up -d
- Metriques  : http://localhost:8080/actuator/prometheus
- Prometheus : http://localhost:9090
- Grafana    : http://localhost:3001  (admin / admin, dashboard 11378)

## Secrets GitHub a creer
DOCKERHUB_USERNAME, DOCKERHUB_TOKEN, SONAR_TOKEN, SONAR_ORGANIZATION, SONAR_PROJECT_KEY
