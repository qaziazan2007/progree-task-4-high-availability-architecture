# Architecture Explanation

## 1. Virtual Private Cloud (VPC)
The VPC provides an isolated network environment for hosting the application and its resources.

## 2. Availability Zones
The architecture uses two Availability Zones to improve availability and reduce the risk of service interruption if one zone becomes unavailable.

## 3. Public and Private Subnets
- **Public Subnets:** Host the internet-facing Elastic Load Balancer.
- **Private Subnets:** Host EC2 application instances, keeping them separate from direct public internet access.

## 4. Elastic Load Balancer (ELB)
The load balancer distributes incoming application traffic across EC2 instances in both Availability Zones.

## 5. Auto Scaling Group (ASG)
The Auto Scaling Group manages the EC2 instances and maintains the required application capacity across both Availability Zones.

## 6. CloudWatch CPU Monitoring
CloudWatch monitors CPU utilization and provides metrics used by the scaling policy.

## 7. Dynamic Scaling Policy
The scaling policy adjusts the number of EC2 instances according to CPU utilization and configured scaling thresholds.

## 8. Multi-AZ Relational Database
The managed relational database uses a primary database and a standby database in separate Availability Zones. Replication and automatic failover help maintain database availability.

## 9. High Availability
Combining multiple Availability Zones, load balancing, automatic scaling, and database failover helps reduce single points of failure and improves application availability.

**Project Status:** Architecture design and documentation. This diagram represents a proposed cloud architecture; it does not indicate that AWS resources have been deployed.
