# AWS SSM Session Manager via Centralized Interface Endpoints & Private Hosted Zones (Same-Region Hub-and-Spoke & Different-Region Hub-and-Spoke)

## Architecture

![Architecture diagram](assets/architecture1.excalidraw.png)

## Deployment 
```text 
1. ami          => build images
2. vpc          => vpc, subnet, route data
3. vpc_peering  => vpc-peering among vpcs
4. endpoints    => interface endpoints, private hosted zone and records
5. instance     => session manager, instances
```

## Verification
### 1. Connect EC2 via SSM
```
aws ssm start-session --target i-xxxxx
```
Connection should be established. 

### 2. Verify Private DNS Resolution
```
# Run from EC2

nslookup ssm.ap-southeast-1.amazonaws.com
nslookup ssmmessages.ap-southeast-1.amazonaws.com
nslookup ec2messages.ap-southeast-1.amazonaws.com
nslookup s3.ap-southeast-1.amazonaws.com
```
Each hostname should resolve to the private IP addresses of your interface endpoints (or expected endpoint targets).

### 3. Check SSM Agent Status
``` Run from EC2

sudo -u ubuntu -i
sudo systemctrl status amazon-ssm-agent
```
The amazon-ssm-agent service should be active (running).

### 4. Check Internet Status
``` Run from EC2

curl -I https://www.google.com
```
Because there is no NGW and IGW, outbound internet access should fail or time out.

#### For detailed same-region Hub-and-Spoke scenarios and test results, see [NOTE1.md](NOTE1.md).


### Useful Commands 
```
# List Route 53 private hosted zones associated with a VPC

aws route53 list-hosted-zones-by-vpc \
  --vpc-id vpc-04c9e2ff2e36a2f32 \
  --vpc-region ap-southeast-1
```


## Reference
- https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-ec2-vpcendpoint.html
- https://docs.aws.amazon.com/vpc/latest/privatelink/privatelink-access-aws-services.html#interface-endpoint-dns-resolution

- [Architecture Diagram on Excalidraw](https://link.excalidraw.com/l/A9XxBZpkel9/4Hqx8jWAytZ)