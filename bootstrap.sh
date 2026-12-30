#!/bin/bash
set -e

COMPONENT="$1"
ENVIRONMENT="$2"

if [ -z "$COMPONENT" ]; then
  echo "Usage: $0 <component>"
  echo "Received component: $1"
  exit 1
fi


export ANSIBLE_LOG_PATH=/var/log/ansible.log
sudo -E ansible-pull \
  -d /opt/roboshop/ansible/repo \
  -U "https://github.com/vikasarisela/ansible-roles-multitier.git" \
  -i inventory.ini \
  main.yaml \
  -e "component=$COMPONENT" \
  -e "env=$ENVIRONMENT"
