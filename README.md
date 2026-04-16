# techx-aws-alb-assignment

# TechX Internship Assignment - Load Balancing on AWS

## Objective
Demonstrate practical understanding of EC2 instances, Application Load Balancer routing, health checks, and basic failover reliability.

## Architecture
- 2 EC2 instances running Amazon Linux
- Nginx installed on both instances
- Instance 1 serves `Server 1`
- Instance 2 serves `Server 2`
- 1 Application Load Balancer (ALB)
- 1 target group using HTTP on port 80
- Health check path: `/health`

## Files
- `server1-user-data.sh`
- `server2-user-data.sh`

## Setup Steps
1. Launched two EC2 instances in the same VPC.
2. Installed Nginx on both instances.
3. Configured each instance to return different content:
   - Server 1
   - Server 2
4. Created a target group on HTTP port 80.
5. Configured the target group health check path as `/health`.
6. Registered both EC2 instances in the target group.
7. Created an internet-facing Application Load Balancer.
8. Added an HTTP listener on port 80.
9. Forwarded listener traffic to the target group.
10. Verified both targets became healthy.
11. Stopped one EC2 instance and verified traffic still worked through the ALB using the remaining healthy instance.

## Result
The ALB successfully routed traffic to healthy targets and continued serving requests during one-instance failover.

## Submission
- ALB DNS URL: `http://techx-alb-1005536848.us-east-1.elb.amazonaws.com`
- Screen recording: `PASTE_VIDEO_LINK_HERE`

## Notes
- Health check path used: `/health`
- Target type: `Instances`
- Listener: `HTTP : 80`