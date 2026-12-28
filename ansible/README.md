# Ansible Server Configuration & Reusable Webserver Role

## Project Overview

This project demonstrates infrastructure automation using Ansible to configure an Ubuntu Linux server and deploy a custom Nginx website.

The project uses a direct Ansible playbook and a reusable Ansible role to demonstrate automation, configuration management, and code reusability.

## Objectives

- Configure a remote Ubuntu server using Ansible.
- Install and manage the Nginx web server.
- Deploy a custom website using Jinja2 templates.
- Create a reusable Ansible role.
- Use handlers to restart services when configuration changes.
- Demonstrate idempotency through repeated playbook execution.

## Technologies Used

- Ansible
- Ubuntu 24.04
- Multipass
- macOS
- SSH
- YAML
- Jinja2
- Nginx
- Git and GitHub

## Project Structure

```text
ansible/
├── inventory/
│   └── lab/
│       └── hosts.ini
├── playbooks/
│   ├── configure-server.yml
│   └── site.yml
├── roles/
│   └── webserver/
│       ├── defaults/
│       ├── handlers/
│       ├── tasks/
│       └── templates/
└── README.md
```

## Implementation

### 1. Server Provisioning

Created an Ubuntu 24.04 virtual machine using Multipass.

### 2. SSH Configuration

Configured SSH authentication between the Mac control node and Ubuntu managed server.

### 3. Ansible Inventory

Created an inventory file to identify and connect to the managed Ubuntu server.

### 4. Playbook Automation

Developed a playbook to install Nginx, deploy a custom HTML page, and ensure the service is running.

### 5. Reusable Ansible Role

Created a `webserver` role containing:

- Default variables
- Tasks
- Handlers
- Jinja2 templates

The role separates configuration logic into reusable components and reduces repetition.

## Validation and Testing

The following tests were performed:

- Verified Ansible connectivity using the ping module.
- Validated playbook syntax.
- Successfully executed the server configuration playbook.
- Successfully executed the reusable webserver role.
- Executed the role a second time and observed zero changes, demonstrating idempotency.

## Skills Demonstrated

- Linux server administration
- Infrastructure automation
- Configuration management
- SSH connectivity
- YAML and Jinja2 templating
- Ansible playbooks and roles
- Service management
- Idempotent automation
- Git version control

## Future Enhancements

- Add automated testing with Ansible Molecule.
- Integrate security scanning into a CI/CD pipeline.
- Expand the role to support additional Linux distributions.
- Automate infrastructure provisioning using Terraform.

## Project Status

Completed – Initial Ansible server configuration and reusable webserver role implemented and tested.

## Deployment Screenshot

The screenshot below shows the custom website successfully deployed
to an Ubuntu server using the Ansible webserver role.

![Ansible Nginx Deployment](screenshots/nginx-deployment.png)