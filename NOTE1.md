# Interface Endpoint & Same Region 
## private_dns_enabled = true & No Custom PHZ
- VPC peering => hub-sg-vpc & spoke1-sg-vpc, hub-sg-vpc & spoke2-sg-vpc

### Interface Endpoints
Set private_dns_enabled = true in vpc interface endpoints. To set PrivateDnsOnlyForInboundResolverEndpoint to true for S3, S3 must have a Gateway endpoint for the service.
```
- hub-ssm-endpoint => com.amazonaws.ap-southeast-1.ssm
- hub-ec2messages-endpoint => com.amazonaws.ap-southeast-1.ec2messages
- hub-ssmmessages-endpoint => com.amazonaws.ap-southeast-1.ssmmessages
- hub-s3-endpoint => com.amazonaws.ap-southeast-1.s3 (false)
```

### Custom Private Hosted Zone & A Record for S3
Associated with spoke1-sg-vpc and spoke2-sg-vpc
```
- s3.ap-southeast-1.amazonaws.com
```

### Verification 
1. Login spoke1-ec2 via SSM
```
aws ssm start-session --target i-08c4bcf3a324349cb

aws: [ERROR]: An error occurred (TargetNotConnected) when calling the StartSession operation: i-08c4bcf3a324349cb is not connected.
```
Connection is not established. 

## private_dns_enabled = false & Custom PHZ

- hub-sg-vpc and spoke1-sg-vpc & spoke2-sg-vpc are associated through Custom PHZ. 
- VPC peering => hub-sg-vpc & spoke1-sg-vpc, hub-sg-vpc & spoke2-sg-vpc

### Interface Endpoints
Set private_dns_enabled = false in interface endpoints.
```
- hub-ssm-endpoint => com.amazonaws.ap-southeast-1.ssm
- hub-ec2messages-endpoint => com.amazonaws.ap-southeast-1.ec2messages
- hub-ssmmessages-endpoint => com.amazonaws.ap-southeast-1.ssmmessages
- hub-s3-endpoint => com.amazonaws.ap-southeast-1.s3
```
### Custom Private Hosted Zone
Associated with spoke1-sg-vpc and spoke2-sg-vpc
```
- ssm.ap-southeast-1.amazonaws.com 
- ssmmessages.ap-southeast-1.amazonaws.com
- ec2messages.ap-southeast-1.amazonaws.com
- s3.ap-southeast-1.amazonaws.com
```

### Custom Private Hosted Record
Add A Record and Associate with related Endpoint
```
s3_vpce = {
      name                     = "s3"
      full_name                = "s3.${var.region}.amazonaws.com"

      type = "A"
      alias = {
        name                   = aws_vpc_endpoint.s3.dns_entry[0].dns_name
        zone_id                = aws_vpc_endpoint.s3.dns_entry[0].hosted_zone_id
        evaluate_target_health = false
      }
    }
```
### Verification 
1. Login EC2 via SSM
```
aws ssm start-session --target i-0312786efd5c4fd00
```
Connection is established. 

2. Check DNS Resolution
```
# Run from EC2

nslookup ssm.ap-southeast-1.amazonaws.com
nslookup ssmmessages.ap-southeast-1.amazonaws.com
nslookup ec2messages.ap-southeast-1.amazonaws.com
nslookup s3.ap-southeast-1.amazonaws.com
```
```
# DNS Resolution is successful. 
$ nslookup ssm.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   ssm.ap-southeast-1.amazonaws.com
Address: 10.0.1.8
Name:   ssm.ap-southeast-1.amazonaws.com
Address: 10.0.3.46
Name:   ssm.ap-southeast-1.amazonaws.com
Address: 10.0.2.9
```
3. Check SSM Agent Status
```
Run from EC2

sudo -u ubuntu -i
sudo systemctrl status amazon-ssm-agent
```
```
# Status is Active 
ubuntu@ip-10-20-1-176:~$ sudo systemctrl status amazon-ssm-agent
sudo: systemctrl: command not found
ubuntu@ip-10-20-1-176:~$ sudo systemctl status amazon-ssm-agent
● amazon-ssm-agent.service - amazon-ssm-agent
     Loaded: loaded (/usr/lib/systemd/system/amazon-ssm-agent.service; enabled; preset: enabled)
     Active: active (running) since Tue 2026-12-08 14:13:08 UTC; 26min ago
   Main PID: 1012 (amazon-ssm-agen)
      Tasks: 31 (limit: 639)
     Memory: 34.8M (peak: 34.8M)
        CPU: 3.132s
     CGroup: /system.slice/amazon-ssm-agent.service
             ├─1012 /usr/bin/amazon-ssm-agent
             ├─1138 /usr/bin/ssm-agent-worker
             ├─1226 /usr/bin/ssm-session-worker aws-master-dx8kaxcfjpag36gzn3lnz2zk9a
             └─1254 sh

4. Check Internet Status
``` Run from EC2

curl -I https://www.google.com
```
Not established. 

## 

![Architecture diagram](assets/Artifect_2.png)