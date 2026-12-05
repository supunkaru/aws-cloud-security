# GitHub upload guide

1. Create or open your GitHub repository named `aws-cloud-security`.
2. Download and extract `gexanto-aws-cloud-security.zip`.
3. Upload the `incident-response` folder and this guide to the repository root.
4. Commit with the message: `Add EC2 web server security and incident response lab`.
5. Check that the README renders and that all ten screenshots display.

Alternatively, from a local clone:

```bash
git clone https://github.com/<YOUR-USERNAME>/aws-cloud-security.git
cd aws-cloud-security
# Copy the incident-response folder from the extracted package into this directory.
git add incident-response/ec2-webserver-security GITHUB-UPLOAD-GUIDE.md
git commit -m "Add EC2 web server security and incident response lab"
git push origin main
```

Replace `<YOUR-USERNAME>` with your GitHub username. Do not commit AWS access keys, private keys, passwords, account IDs, or other secrets.
