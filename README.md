AI-Assisted DevSecOps Pipeline on AWS EC2







Project Overview

A production-grade AI-Assisted DevSecOps workflow built on AWS EC2. Whenever a developer opens a Pull Request, GitHub Models AI automatically reviews code and security practices and posts feedback directly on the PR. Once merged into main, GitHub Actions builds an OS-patched Docker image, scans it with Trivy and Snyk, tags it with the exact Git Commit SHA, pushes it to Docker Hub, deploys it to AWS EC2, and verifies service health—while Prometheus monitors server metrics in real time.

End-to-End Architecture

Show Code
Download diagram SVG

Tech Stack

• CI/CD & AIOps: GitHub Actions (deploy.yml, ai-review.yml), GitHub Models (gpt-4o-mini via gh-models)
• Container Security (DevSecOps): Trivy, Snyk Container & Code Analysis, Alpine OS patching (apk upgrade)
• Containers & Registry: Docker, Nginx Stable Alpine, Docker Hub (Git SHA versioning)
• Cloud & Observability: AWS EC2 (Ubuntu LTS), Security Groups, Prometheus, Node Exporter
• Automation: Linux Bash scripting (health_check.sh, server_check.sh, cleanup_logs.sh)

Key DevSecOps & AIOps Highlights

• Automated AI Code Reviews: Every Pull Request triggers .github/workflows/ai-review.yml to summarize changes, audit security practices, and post actionable feedback automatically.
• Shift-Left Vulnerability Remediation: Scanned base images with Trivy and Snyk, identified upstream Alpine busybox CVEs, and remediated them via RUN apk upgrade --no-cache to achieve 0 High/Critical vulnerabilities.
• Traceable Version Tagging: Every image is tagged with ${{ github.sha }} alongside :latest for instant version tracking and rollbacks.
• Post-Deploy Verification: Runs an automated curl -f http://localhost:8080 health check after container startup to guarantee live availability.
• Real-Time Telemetry: Monitored EC2 memory, CPU, and uptime using Prometheus (:9090) and Node Exporter (:9100).

Repository Structure

Show Code
Download diagram SVG
