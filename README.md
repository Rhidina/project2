# Company Landing Page

## Project Overview
A professional and responsive company landing page created using HTML5 and CSS3. The application is deployed using Docker, Nginx, and Jenkins CI/CD pipeline.

## Technologies Used
- HTML5
- CSS3
- AWS EC2
- Git & GitHub
- Docker
- Docker Hub
- Jenkins
- Nginx

## Project Structure

company-website/
│
├── index.html
├── style.css
├── Dockerfile
├── Jenkinsfile
└── README.md

## Application Features
- Professional navigation bar
- Hero section
- About Us section
- Services section
- Why Choose Us section
- Contact section
- Responsive design

## Docker Configuration
- Uses official Nginx image.
- Copies HTML and CSS files into Nginx directory.
- Exposes container port 80.

## CI/CD Pipeline

1. Fetch source code from GitHub.
2. Build Docker image on Build Server.
3. Login to Docker Hub using Jenkins Credentials.
4. Push Docker image to Docker Hub.
5. Pull Docker image on Deployment Server.
6. Stop and remove previous container.
7. Run new container on port 9090.
8. Verify application deployment.

## Server Architecture

### Jenkins Controller
Manages the Jenkins pipeline.

### Build Server
Builds Docker images and pushes them to Docker Hub.

### Deployment Server
Pulls Docker images and runs application containers.

## Application Deployment

Application runs using Docker and Nginx.

- Host Port: 9090
- Container Port: 80

## Application URL

http://DEPLOYMENT_SERVER_PUBLIC_IP:9090

## Expected Result
Successfully deploy a responsive company website using an automated Jenkins CI/CD pipeline.
