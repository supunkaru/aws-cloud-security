# AWS EC2 Web Server Security & Incident Response

**Project:** Gexanto – Web Server Security and Incident Response  
**Category:** AWS Cloud Security | Infrastructure Security | Incident Response  
**Platform:** Amazon Web Services (AWS)  
**Region:** US East (Ohio) – `us-east-2`  
**Repository:** [aws-cloud-security](https://github.com/supunkaru/aws-cloud-security)

---

## 1. Project Overview

This project demonstrates the deployment and security management of a public-facing web server hosted on Amazon Elastic Compute Cloud (Amazon EC2).

The project focuses on establishing a web server environment, configuring network access controls, simulating a security incident, and demonstrating how network isolation can be applied during an incident response process.

A fictional technology company, **Gexanto**, is used as the application context for the web server.

The implementation includes an Apache HTTP Server deployment, a custom-designed corporate website, and a separate animated security incident simulation page.

The security exercise also demonstrates how an EC2 instance can be isolated through security group modifications to restrict network connectivity.

The final stage of the incident response workflow considers forensic evidence preservation through Amazon Elastic Block Store (Amazon EBS) snapshots before instance termination.

### Key objectives

- Deploy and configure an Amazon EC2 web server.
- Automate Apache installation using EC2 User Data.
- Host a custom corporate website.
- Develop a simulated security incident interface.
- Configure AWS Security Groups to control network traffic.
- Demonstrate network isolation during an incident response scenario.
- Understand the importance of preserving forensic evidence.
- Document infrastructure configuration and security decisions.

---

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Amazon EC2 | Cloud-based web server infrastructure |
| Amazon EBS | Persistent block storage |
| AWS Security Groups | Network traffic access control |
| Amazon Linux | EC2 operating system |
| Apache HTTP Server | Web server hosting |
| Bash | Deployment automation |
| HTML5 | Web page structure |
| CSS3 | Website styling and interface design |
| JavaScript | Animated incident simulation |
| Git & GitHub | Source code and project documentation |

---

## 3. Infrastructure Architecture

The solution uses an Amazon EC2 instance to host a publicly accessible web application.

The EC2 instance operates within an AWS Virtual Private Cloud (VPC), with a security group controlling permitted inbound and outbound network traffic.

### Architecture overview

```text
                  Internet
                     |
                     |
              Public IPv4
                     |
                     |
             AWS Security Group
               |           |
             HTTP         HTTPS
            TCP 80       TCP 443
               |           |
               +-----+-----+
                     |
                     |
                Amazon EC2
              (Amazon Linux)
                     |
                     |
              Apache HTTPD
                     |
          +----------+----------+
          |                     |
          |                     |
      index.html         Incident Simulation
          |                     |
     Gexanto Website    Security Monitoring Page
                     |
                     |
                 Amazon EBS
                     |
                     |
              Forensic Snapshot
```

### EC2 instance configuration

| Configuration | Value |
|---|---|
| Instance name | `novatech-prod-web-01` |
| Instance type | `t2.micro` |
| AWS Region | `us-east-2` |
| Operating system | Amazon Linux |
| Web server | Apache HTTPD |
| Web root | `/var/www/html/` |
| Public access | IPv4 |
| Application ports | 80 and 443 |

*Note: HTTPS access requires a configured TLS certificate and HTTPS listener. Opening port 443 alone does not configure HTTPS.*

---

## 4. Automated Web Server Deployment

The Apache web server is deployed using EC2 User Data.

This allows the required installation and configuration commands to execute automatically during the instance's initial boot process.

### Deployment script

The script performs the following operations:

1. Installs Apache HTTP Server.
2. Starts the Apache service.
3. Configures Apache to start automatically after system reboots.
4. Creates the corporate homepage.
5. Creates the simulated security incident page.
6. Applies appropriate file ownership and permissions.
7. Restarts Apache.

### Apache installation

```bash
#!/bin/bash

yum install -y httpd

systemctl start httpd

systemctl enable httpd
```

### Website deployment

The web application files are stored in:

```text
/var/www/html/
```

The deployed application contains:

```text
/var/www/html/
│
├── index.html
│
└── exploit-vulnerability-CVE-2017-3506.html
```

The homepage represents the fictional Gexanto technology company.

The second page provides a terminal-style security incident simulation with animated status messages.

### File permissions

```bash
chown -R apache:apache /var/www/html

chmod 644 /var/www/html/index.html

chmod 644 /var/www/html/exploit-vulnerability-CVE-2017-3506.html

systemctl restart httpd
```

### Deployment verification

The following commands can be used to verify the Apache service and deployed web pages:

```bash
sudo systemctl status httpd

sudo ls -l /var/www/html/

sudo curl -I http://localhost/

sudo curl -I http://localhost/exploit-vulnerability-CVE-2017-3506.html
```

Expected HTTP response:

```text
HTTP/1.1 200 OK
```

---

## 5. Web Application Implementation

Two separate web pages are hosted on the EC2 instance.

### 5.1 Gexanto Corporate Homepage

The homepage represents a fictional technology company providing digital and technology services.

The interface includes:

- Corporate branding and navigation.
- Responsive website layout.
- Technology service sections.
- Company information.
- Careers and location sections.

The website uses HTML, CSS and JavaScript to provide a modern interface.

**Access:**

```text
http://<EC2-PUBLIC-IP>/
```

### 5.2 Security Incident Simulation

A separate web page provides an animated security incident simulation.

The interface represents a fictional security assessment environment and displays illustrative security-related activity.

The simulation includes:

- Security monitoring interface.
- Target system identification.
- Simulated vulnerability assessment messages.
- Animated status updates.
- Incident response notification.

**Access:**

```text
http://<EC2-PUBLIC-IP>/exploit-vulnerability-CVE-2017-3506.html
```

**Security clarification:** This page is a visual simulation only. Although its filename references CVE-2017-3506, it does not execute the vulnerability, transmit malicious XML, establish a backdoor, or create a reverse shell.

---

## 6. AWS Security Group Configuration

AWS Security Groups act as virtual firewalls associated with EC2 network interfaces.

They control permitted inbound and outbound traffic based on configured rules.

For this deployment, a dedicated web server security group was created.

### Inbound security rules

| Type | Protocol | Port | Source |
|---|---|---|---|
| HTTP | TCP | 80 | Anywhere IPv4 |
| HTTPS | TCP | 443 | Anywhere IPv4 |

These rules allow public clients to access the web server over HTTP and HTTPS.

For production deployments, administrative access should be restricted to trusted IP addresses, and HTTPS should be configured with a valid TLS certificate.

### Outbound security rules

The default outbound rule permits all traffic.

Outbound access should be restricted according to the application's actual operational requirements in a production environment.

---

## 7. Incident Response: Network Isolation

A key part of this exercise is demonstrating how an EC2 instance can be isolated by modifying its associated security groups.

A second security group was created:

```text
novatech-prod-web-01-forensic-evidence
```

Description:

```text
Block all inbound and outbound access
```

The restrictive security group was associated with the EC2 instance to demonstrate the effect of network access restrictions.

### Isolation procedure

1. Identify the EC2 instance.
2. Review its currently associated security groups.
3. Create a restrictive security group.
4. Configure the restrictive access policy.
5. Associate the restrictive security group with the instance.
6. Remove the original web-access security group if full isolation is intended.
7. Test connectivity from an external browser.

### Expected result

When the restrictive security group is the only attached group and has no applicable inbound HTTP or HTTPS allow rules, the public website becomes inaccessible.

The browser may display:

```text
ERR_CONNECTION_TIMED_OUT
```

This is an expected result of network isolation.

**Important technical consideration:** AWS Security Groups are additive. If a permissive security group remains attached to the same network interface, its allow rules continue to apply. Therefore, complete isolation requires reviewing all attached security groups.

This exercise demonstrates how network-level access restrictions can interrupt communication with a potentially compromised cloud workload.

---

## 8. Forensic Evidence Preservation

Preserving evidence is an important consideration during cloud incident response.

Before terminating a compromised EC2 instance, the associated EBS volume should be considered for forensic preservation.

An EBS snapshot provides a point-in-time copy of the volume that can support subsequent investigation.

### Evidence preservation procedure

1. Identify the affected EC2 instance.
2. Locate its attached EBS volume.
3. Create an EBS snapshot of the volume.
4. Apply an appropriate forensic snapshot description.
5. Verify that the snapshot reaches the `Completed` state.
6. Record the relevant instance, volume and snapshot identifiers.
7. Terminate the disposable instance only after evidence preservation is confirmed, if termination is required by the exercise.

### Why snapshot preservation matters

An EBS snapshot can help investigators:

- Preserve volume data.
- Review filesystem contents.
- Examine relevant application files.
- Investigate potentially suspicious configuration changes.
- Retain a copy for further analysis.

A snapshot does not preserve volatile memory. Additional evidence collection may be necessary depending on the investigation requirements.

---

## 9. Testing and Validation

The following validation activities are relevant to the deployment.

| Test | Validation method | Expected outcome |
|---|---|---|
| EC2 deployment | EC2 console | Instance reaches Running |
| Apache service | `systemctl status httpd` | Active |
| Homepage | Browser | Gexanto homepage loads |
| Incident simulation | Browser | Animated page loads |
| HTTP access | Security group review | TCP/80 permitted |
| HTTPS access | Security group review | TCP/443 permitted |
| Network isolation | External browser | Access blocked when isolated |
| Snapshot preservation | EC2 Snapshots | Completed |
| Instance termination | EC2 console | Terminated |

*Evidence status: The supplied screenshots demonstrate the running instance, security group configuration, website rendering, simulation page and network isolation. A completed EBS snapshot and final termination state require separate verification evidence.*

---

## 10. Troubleshooting

### Apache is not running

Check the service:

```bash
sudo systemctl status httpd
```

Restart if necessary:

```bash
sudo systemctl restart httpd
```

### Website does not load

Check the following:

- EC2 instance state.
- Public IPv4 address.
- Security group inbound rules.
- Subnet route table and Internet Gateway.
- Network ACL configuration.
- Apache service status.

### Incident simulation page returns 404

Verify the file:

```bash
ls -l /var/www/html/
```

Check that the browser URL matches the actual filename.

### Website times out after isolation

Review all security groups associated with the EC2 network interface.

If the restrictive group is the only attached group and does not allow inbound HTTP traffic, the timeout is expected.

---

## 11. Security Considerations and Best Practices

The lab demonstrates several important cloud security principles.

**Network access control**

- Apply least-privilege network rules.
- Avoid unrestricted administrative access.
- Review inbound and outbound security group rules.
- Use dedicated security groups for different workloads.

**Infrastructure security**

- Keep operating system packages updated.
- Monitor system and application logs.
- Use appropriate IAM permissions.
- Avoid embedding credentials in User Data scripts.
- Apply secure configuration and access controls.

**Incident response**

- Identify and contain affected workloads.
- Preserve relevant forensic evidence.
- Maintain an investigation record.
- Verify evidence preservation before terminating resources.
- Restore normal connectivity only after the isolation exercise or investigation is complete.

**Production considerations**

This exercise uses a public HTTP endpoint for demonstration. Production environments should use HTTPS, a valid TLS certificate, appropriate monitoring, secure administrative access and additional protective controls such as AWS WAF where applicable.

---

## 12. Skills Demonstrated

This project provides practical exposure to:

- AWS EC2 provisioning and administration.
- Amazon Linux server management.
- Apache HTTP Server deployment.
- EC2 User Data and Bash automation.
- AWS Security Group configuration.
- Inbound and outbound network traffic control.
- Cloud workload isolation.
- Security incident response concepts.
- EBS snapshot-based evidence preservation.
- Web server troubleshooting.
- Technical documentation and GitHub version control.

---

## 13. Project Screenshots

The screenshots below document the infrastructure deployment, website implementation and security activities.

### AWS infrastructure

| Screenshot | Description |
|---|---|
| `01-aws-console-home.webp` | AWS Management Console |
| `02-ec2-dashboard.webp` | Amazon EC2 dashboard |
| `03-security-group-creation.webp` | Security group creation |
| `04-web-security-group-rules.webp` | HTTP and HTTPS inbound rules |
| `05-ec2-instance-running.webp` | Running EC2 instance |

### Web application and incident simulation

| Screenshot | Description |
|---|---|
| `06-security-incident-simulation.webp` | Animated incident simulation |
| `10-gexanto-homepage.webp` | Gexanto corporate homepage |

### Incident response and isolation

| Screenshot | Description |
|---|---|
| `07-instance-security-group-update.webp` | Security group association changes |
| `08-forensic-isolation-group.webp` | Restrictive security group |
| `09-website-connectivity-test.webp` | Browser connectivity test following isolation |

---

## 14. Repository Structure

```text
aws-cloud-security/
│
└── incident-response/
    │
    └── ec2-webserver-security/
        │
        ├── README.md
        │
        ├── scripts/
        │   └── user-data.sh
        │
        ├── screenshots/
        │
        └── evidence/
            └── evidence-notes.md
```

---

## 15. Conclusion

This project demonstrates the practical application of AWS infrastructure deployment, web server configuration, network access control and incident response concepts.

By deploying an Apache web server on Amazon EC2, configuring security groups and implementing a controlled network isolation exercise, the project illustrates how cloud infrastructure can be managed and secured during a simulated security incident.

The forensic preservation component highlights the importance of retaining relevant storage evidence before terminating affected infrastructure.

The overall objective is to develop practical cloud security engineering skills through hands-on implementation, validation and technical documentation.

---

## Disclaimer

This project was developed for educational purposes in a controlled AWS environment.

The security incident webpage is a visual simulation. It does not perform actual vulnerability exploitation or establish unauthorised access to any system.

All infrastructure testing should be conducted within environments for which appropriate authorisation has been obtained.
