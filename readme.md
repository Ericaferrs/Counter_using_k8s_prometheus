== MY APP ON KUBERNETES WITH MONITORING ==

Simple project to demonstrate skills with Docker, Kubernetes, Prometheus, and Git. A containerized web application, deployed on a Kubernetes cluster with basic monitoring.

== ABOUT THE PROJECT ==

Simple web application (HTML page with a click counter) that is:

Containerized with Docker
Orchestrated on Kubernetes (Kind)
Monitored with Prometheus
Versioned with Git
What the project demonstrates:

Creation of Docker images
Deployment on Kubernetes (Deployment, Service, Namespace)
Scalability (2 replicas)
Monitoring with Prometheus
Clear and organized documentation

== TECHNOLOGIES ==

Docker -> Application containerization
Kubernetes -> Container orchestration
Kind -> Local Kubernetes cluster
Prometheus -> Metrics collection
Git -> Version control

== PREREQUISITES ==

Before running, make sure you have installed:

Docker
Kind
kubectl
Git

== HOW TO RUN ==

Clone the repository:
git clone https://github.com/Ericaferrs/Counter_using_k8s_prometheus
cd meu-app-k8s

Create the Kind cluster:
kind create cluster --name kind

Run the deployment:
chmod +x deploy.sh
./deploy.sh

The script will:

Remove old resources (if they exist)
Build the Docker image
Load the image into Kind
Apply Kubernetes manifests
Show pod status
Access the application:
POD_NAME=kubectlgetpods−nmeu−app−lapp=meu−app−ojsonpath= 
′
 .items[0].metadata.name 
′
 )kubectlport−forward−nmeu−apppod/POD_NAME --address 0.0.0.0 8080:80

Open in browser: http://localhost:8080

Access Prometheus:
kubectl port-forward -n meu-app service/prometheus-service --address 0.0.0.0 9090:9090

Open in browser: http://localhost:9090

== MONITORING ==

Prometheus is configured to collect application metrics automatically.

Available metrics:

Pod status
CPU and memory usage
Custom application metrics
Visualization: Access Prometheus via port-forward and explore metrics in the console.

== ABOUT THE COUNTER ==

The visit counter is currently stateless:

Each pod has its own memory
The counter resets when reloading the page
Each user has their own counter

== NEXT STEPS ==

Implement Redis for shared counter
Use Persistent Volume for persistence
Create Grafana dashboard
Configure Prometheus alerts
CI/CD with GitHub Actions

== Made by Érica Ferreira ==
