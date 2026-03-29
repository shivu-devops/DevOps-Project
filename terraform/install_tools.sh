# #!/bin/bash

# # update packages
# apt-get update -y

# # install docker
# apt-get install docker.io -y

# systemctl start docker
# systemctl enable docker

# # allow ubuntu user to run docker
# usermod -aG docker ubuntu

# # install java
# apt-get install openjdk-17-jdk -y

# # --------------------
# # install jenkins
# # --------------------

# curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
# | tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null

# echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
# https://pkg.jenkins.io/debian-stable binary/ \
# | tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# apt-get update -y
# apt-get install jenkins -y

# systemctl start jenkins
# systemctl enable jenkins


# # --------------------
# # run SonarQube container
# # --------------------

# docker pull sonarqube:lts-community

# docker volume create sonarqube_data

# docker run -d \
# --name sonarqube \
# -p 9000:9000 \
# -v sonarqube_data:/opt/sonarqube/data \
# sonarqube:lts-community


# # --------------------
# # verification (non-interactive)
# # --------------------

# docker --version
# java --version

# echo "jenkins status:"
# systemctl is-active jenkins

# echo "running containers:"
# docker ps

#!/bin/bash
# For Ubuntu 22.04
# Intsalling Java
sudo apt update -y
sudo apt install openjdk-17-jdk -y
java --version

# Installing Jenkins
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update -y
sudo apt install -y jenkins

#Start jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Installing Docker 
sudo apt update
sudo apt install docker.io -y
sudo usermod -aG docker jenkins
sudo usermod -aG docker ubuntu
sudo systemctl restart docker
sudo chmod 777 /var/run/docker.sock

# If you don't want to install Jenkins, you can create a container of Jenkins
# docker run -d -p 8080:8080 -p 50000:50000 --name jenkins-container jenkins/jenkins:lts

# Run Docker Container of Sonarqube
docker run -d  --name sonar -p 9000:9000 sonarqube:lts-community

