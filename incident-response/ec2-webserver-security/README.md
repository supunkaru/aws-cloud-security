# Gexanto | AWS EC2 Web Server Security & Incident Response

A hands-on AWS cloud security lab documenting the deployment of a public Apache web server, security group configuration, a clearly labelled incident-response simulation page, and network isolation of a test EC2 instance.

> **Scope and safety:** The incident page is a visual simulation only. It does not exploit CVE-2017-3506, send malicious XML, create a backdoor, or open a reverse shell. The terminal-style messages are illustrative UI text, not evidence of a successful compromise.

## Project overview

| Item | Details |
|---|---|
| Cloud platform | Amazon Web Services (AWS) |
| Service | Amazon EC2 |
| Region shown in evidence | US East (Ohio), `us-east-2` |
| Operating system | Amazon Linux (the supplied User Data uses `yum`) |
| Web server | Apache HTTP Server (`httpd`) |
| Instance name shown | `novatech-prod-web-01` |
| Website identity | Gexanto |
| Web ports | HTTP 80 and HTTPS 443 |
| Main page | `/` |
| Simulation page | `/exploit-vulnerability-CVE-2017-3506.html` |

The EC2 instance name and website brand are intentionally different because that is what the captured console and browser evidence show. The public IPv4 address is not hard-coded here because EC2 public addresses can change when an instance is stopped and started unless an Elastic IP is used.

## Objectives

1. Deploy an Apache web server using EC2 User Data.
2. Publish a fictional Gexanto company homepage.
3. Publish a separate animated, harmless incident-simulation page.
4. Configure a security group for web access.
5. Verify the instance and website from a browser.
6. Demonstrate network isolation by associating a restrictive security group.
7. Document the resulting loss of web connectivity.
8. Preserve forensic evidence with an EBS snapshot before terminating the test instance, where required by the lab workflow.

## Architecture

```text
Internet
   |
   | HTTP :80 / HTTPS :443
   v
EC2 Security Group (web access)
   |
   v
Amazon EC2: novatech-prod-web-01
   |
   +-- Apache httpd
   |
   +-- /var/www/html/index.html
   |
   +-- /var/www/html/exploit-vulnerability-CVE-2017-3506.html
   |
   +-- Attached EBS volume
          |
          +-- EBS snapshot for evidence preservation
```

During the isolation demonstration, the web-access security group is replaced by or removed in favour of a restrictive security group. With no inbound HTTP/HTTPS rule, the public website is expected to stop responding.

## Repository structure

```text
aws-cloud-security/
└── incident-response/
    └── ec2-webserver-security/
        ├── README.md
        ├── scripts/
        │   └── user-data.sh
        ├── screenshots/
        │   ├── 01-aws-console-home.webp
        │   ├── 02-ec2-dashboard.webp
        │   ├── 03-security-group-creation.webp
        │   ├── 04-web-security-group-rules.webp
        │   ├── 05-ec2-instance-running.webp
        │   ├── 06-security-incident-simulation.webp
        │   ├── 07-instance-security-group-update.webp
        │   ├── 08-forensic-isolation-group.webp
        │   ├── 09-website-connectivity-test.webp
        │   └── 10-gexanto-homepage.webp
        └── evidence/
            └── evidence-notes.md
```

## Implementation

### 1. Create the web security group

Create a security group in the same VPC as the EC2 instance.

Recommended inbound rules:

| Type | Protocol | Port | Source |
|---|---|---:|---|
| HTTP | TCP | 80 | `0.0.0.0/0` for a public demo |
| HTTPS | TCP | 443 | `0.0.0.0/0` for a public demo |
| SSH | TCP | 22 | Your trusted public IP only, if SSH is required |

For a real production workload, restrict access further, use HTTPS, and avoid exposing administrative ports to the internet. The screenshots show HTTP and HTTPS open to Anywhere-IPv4 for this lab.

### 2. Launch the EC2 instance

- Select an Amazon Linux AMI compatible with `yum`.
- Select an instance type suitable for the lab.
- Select the correct VPC and subnet.
- Attach the web security group.
- Enable a public IPv4 address if browser access from the internet is required.
- Paste `scripts/user-data.sh` into **Advanced details → User data**.
- Launch the instance and wait for cloud-init to finish.

### 3. Verify Apache and the pages

On the instance, run:

```bash
sudo systemctl status httpd
sudo ls -l /var/www/html/
sudo curl -I http://localhost/
sudo curl -I http://localhost/exploit-vulnerability-CVE-2017-3506.html
```

Both `curl` requests should return an HTTP success response, normally `200 OK`.

In a browser, use the instance's current public IPv4 address:

```text
http://<EC2-PUBLIC-IP>/
http://<EC2-PUBLIC-IP>/exploit-vulnerability-CVE-2017-3506.html
```

### 4. Demonstrate network isolation

The screenshots show a restrictive security group named:

```text
novatech-prod-web-01-forensic-evidence
```

Its description says it blocks inbound and outbound access. When this group is the only security group associated with the instance, HTTP/HTTPS traffic is blocked. A browser timeout is therefore an expected result of this isolation step; it does not, by itself, prove that Apache has failed.

**Important:** Security groups are additive. If the original web security group remains attached, its allow rules still apply. To isolate the instance, remove the web-access group and leave only the restrictive group, or otherwise ensure no attached group permits the traffic being blocked.

Use isolation deliberately. If you need to continue testing the website, restore the web security group after the isolation demonstration.

### 5. Preserve forensic evidence

For a forensic-preservation workflow:

1. Identify the EBS volume attached to the test EC2 instance.
2. Create an EBS snapshot of that volume.
3. Use a clear description, for example `gexanto-webserver-forensic-evidence`.
4. Confirm the snapshot reaches `Completed`.
5. Only then terminate the disposable test instance if the lab requires termination.

A snapshot preserves the volume data at a point in time. It does not preserve volatile memory or all instance configuration. Record relevant instance, volume, snapshot, security-group and timestamp details separately.

## User Data script

The supplied `scripts/user-data.sh` installs Apache, enables the service, and creates both pages. The simulation uses the same URL path as the browser evidence:

`/exploit-vulnerability-CVE-2017-3506.html`

The page is intentionally non-functional as an exploit. It only displays animated text for a security-awareness demonstration.

## Evidence and screenshots

| Screenshot | What it documents |
|---|---|
| `01-aws-console-home.webp` | AWS console starting point |
| `02-ec2-dashboard.webp` | EC2 dashboard and lab region |
| `03-security-group-creation.webp` | Initial security group creation form |
| `04-web-security-group-rules.webp` | HTTP and HTTPS inbound rules |
| `05-ec2-instance-running.webp` | Running EC2 instance and public IPv4 |
| `06-security-incident-simulation.webp` | Browser view of the simulated incident page |
| `07-instance-security-group-update.webp` | Security group association page |
| `08-forensic-isolation-group.webp` | Restrictive security group association |
| `09-website-connectivity-test.webp` | Browser timeout after network isolation |
| `10-gexanto-homepage.webp` | Gexanto public homepage |

## Troubleshooting

### Website does not load

Check:

```bash
sudo systemctl status httpd
sudo journalctl -u httpd --no-pager -n 50
sudo tail -n 80 /var/log/cloud-init-output.log
sudo ss -lntp | grep ':80'
```

Then verify:
- The instance is running and has a public IPv4 address.
- The subnet route table has a route to an internet gateway.
- The attached security groups allow inbound TCP/80.
- Network ACLs do not block the traffic.
- Apache is listening on port 80.

### Homepage works but simulation page returns 404

Check the exact file name:

```bash
ls -l /var/www/html/
```

The URL and file name must match exactly:

```text
exploit-vulnerability-CVE-2017-3506.html
```

### Website times out after isolation

This is expected if the restrictive security group is the only attached group and does not allow inbound HTTP/HTTPS. Reattach the web security group only when you intend to restore public web access.

## GitHub publication workflow

From the root of your local `aws-cloud-security` repository:

```bash
git status
git add incident-response/ec2-webserver-security/
git commit -m "Add EC2 web server security and incident response lab"
git push origin main
```

If you have not cloned the repository yet:

```bash
git clone https://github.com/<YOUR-USERNAME>/aws-cloud-security.git
cd aws-cloud-security
```

Copy the `incident-response` folder into the repository, then run the add, commit and push commands above.

### Suggested GitHub repository description

`Hands-on AWS cloud security labs covering EC2 hardening, security groups, web server deployment, network isolation and forensic evidence preservation.`

### Suggested topics

`aws` `aws-ec2` `cloud-security` `incident-response` `security-groups` `apache` `ebs-snapshots` `forensics` `amazon-linux`

## Disclaimer

This repository is for authorised learning and demonstration in a controlled AWS lab. The security incident page is a visual simulation only. No real exploitation, persistence, credential collection, reverse shell, or malicious payload transmission is performed by the included web page.
