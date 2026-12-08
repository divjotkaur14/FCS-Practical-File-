#!/bin/bash
# Practical 10 - Basic Concepts of Cloud Computing: Service Models and Deployment Models
# Name: Divjot Kaur | Roll No: 2610990249
# Hands-on activity: classifying commonly used services by service model and deployment model

echo "================ CLOUD SERVICE MODELS ================"
echo "IaaS - Infrastructure as a Service : Amazon EC2, Google Compute Engine, Azure Virtual Machines"
echo "PaaS - Platform as a Service       : Google App Engine, Heroku, AWS Elastic Beanstalk"
echo "SaaS - Software as a Service       : Gmail, Google Docs, Microsoft 365, Dropbox"
echo

echo "============== CLOUD DEPLOYMENT MODELS ==============="
echo "Public cloud    : shared by many customers over the Internet"
echo "Private cloud   : used by a single organisation"
echo "Hybrid cloud    : combination of public and private clouds"
echo "Community cloud : shared by organisations with common requirements"
echo

echo "========== HANDS-ON ACTIVITY: CLASSIFICATION ==========="
printf "%-55s %-8s %-10s\n" "Service used" "Model" "Deployment"
printf "%-55s %-8s %-10s\n" "Gmail (e-mail in the browser)" "SaaS" "Public"
printf "%-55s %-8s %-10s\n" "Google Drive (file storage)" "SaaS" "Public"
printf "%-55s %-8s %-10s\n" "Amazon EC2 (virtual server)" "IaaS" "Public"
printf "%-55s %-8s %-10s\n" "Google App Engine (host a web app)" "PaaS" "Public"
printf "%-55s %-8s %-10s\n" "University data centre used only by its departments" "IaaS" "Private"
printf "%-55s %-8s %-10s\n" "On-premises server plus Azure for extra load" "IaaS" "Hybrid"
echo

# Check that a SaaS service is reachable over the network (broad network access)
curl -sI https://mail.google.com | head -n 1
