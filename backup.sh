#!/bin/bash

# Create backup directory
sudo mkdir -p /opt/jenkins-backup

# Create Jenkins backup
sudo tar -czf /opt/jenkins-backup/jenkins-backup.tar.gz /var/lib/jenkins

# Verify backup
if [ -f /opt/jenkins-backup/jenkins-backup.tar.gz ]; then
    echo "Jenkins Backup Created Successfully"
else
    echo "Backup Failed"
    exit 1
fi
