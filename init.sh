#!/bin/bash -ex
# Update packages
yum -y update
yum -y upgrade
# Install and start Docker
yum install -y docker
systemctl enable docker
systemctl start docker
usermod -aG docker ec2-user
# Run the container
docker run -d --restart unless-stopped -p 80:80 <your-dockerhub-username>/vatcal:latest
