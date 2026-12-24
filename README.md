Automated CI/CD Pipeline with GitHub Actions, Docker & AWS EC2





Project Overview

An end-to-end automated CI/CD pipeline that eliminates manual server deployments. Whenever code is pushed or merged via a Pull Request into the main branch, GitHub Actions automatically builds a lightweight Nginx Docker image, pushes it to Docker Hub, and deploys it to an AWS EC2 Ubuntu server over SSH with zero manual intervention.

Architecture & Workflow

Show Code
Download diagram SVG

Tech Stack

• Version Control & CI/CD: Git, GitHub, GitHub Actions (.github/workflows/deploy.yml)
• Containerization & Registry: Docker, Nginx Alpine, Docker Hub
• Cloud Infrastructure: AWS EC2 (Ubuntu LTS), AWS Security Groups
• Automation & Scripting: Linux Bash (health_check.sh, server_check.sh, cleanup_logs.sh)

Key Features Implemented

• Zero-Touch Deployments: Merging a Pull Request to main automatically builds and updates the live application within ~25 seconds.
• Secure Credential Management: All sensitive values (DOCKER_USERNAME, DOCKER_PASSWORD, EC2_HOST, EC2_SSH_KEY) are encrypted using GitHub Repository Secrets—zero hardcoded credentials in code.
• Idempotent Container Rollout: Uses docker rm -f web1 || true in the deployment script so initial deployments and subsequent updates run cleanly without port conflicts.
• Lightweight Production Image: Built on nginx:alpine to minimize image size, build duration, and memory footprint on EC2.

Repository Structure

Show Code
Download diagram SVG

How to Reproduce This Setup

1. Launch AWS EC2: Provision an Ubuntu EC2 instance, install docker.io, and open inbound ports 22 (SSH) and 8080 (HTTP).
2. Configure GitHub Secrets: Add DOCKER_USERNAME, DOCKER_PASSWORD (Repo Read & Write PAT), EC2_HOST, and EC2_SSH_KEY under Settings → Secrets and variables → Actions.
3. Trigger Pipeline: Open a Pull Request and merge changes into main to trigger an automated build and deployment to http://<EC2_PUBLIC_IP>:8080.
