# Evidence notes

## Capture sequence

1. **AWS console home** — starting point before opening EC2.
2. **EC2 dashboard** — confirms the selected region is US East (Ohio), `us-east-2`, and shows the lab VPC context.
3. **Security group creation** — initial form for the web server security group.
4. **Web security group rules** — HTTP TCP/80 and HTTPS TCP/443 are allowed from Anywhere-IPv4 in this lab evidence.
5. **Running EC2 instance** — instance `novatech-prod-web-01`, type `t2.micro`, and its public IPv4 address are visible.
6. **Security incident simulation** — browser displays the Gexanto red-team-style simulation page at `/exploit-vulnerability-CVE-2017-3506.html`. This is a visual mock-up only.
7. **Security group update** — instance network interface security group association is being changed.
8. **Forensic isolation group** — restrictive group `novatech-prod-web-01-forensic-evidence` is associated with the instance.
9. **Connectivity test** — browser times out when accessing the public IP after restrictive network isolation. This is consistent with the restrictive security group blocking HTTP.
10. **Gexanto homepage** — browser displays the public company landing page.

## Interpretation

The browser timeout in screenshot 09 should be described as an expected network-isolation outcome if the restrictive group is the only attached group and no inbound HTTP rule remains. It should not be described as proof of an Apache failure or proof that an exploit succeeded.

Security groups are additive. If a permissive web security group remains attached alongside the restrictive group, its allow rules can still permit traffic. Verify the complete set of groups attached to the network interface.

## Evidence preservation follow-up

The screenshots supplied here do not show a completed EBS snapshot or EC2 termination. If those tasks are part of the lab, capture additional evidence of:
- the EBS snapshot with the requested description and `Completed` status;
- the EC2 instance state after termination.
