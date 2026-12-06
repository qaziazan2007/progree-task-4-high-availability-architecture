# Network Configuration

## 1. VPC Design
The proposed architecture uses one Virtual Private Cloud (VPC) across two Availability Zones.

## 2. Subnet Design

| Availability Zone | Subnet | Purpose |
|---|---|---|
| AZ A | Public Subnet A | Hosts the load balancer |
| AZ A | Private Subnet A | Hosts EC2 application instances |
| AZ B | Public Subnet B | Hosts the load balancer |
| AZ B | Private Subnet B | Hosts EC2 application instances |

## 3. Internet Gateway
An Internet Gateway provides internet connectivity to resources in public subnets.

## 4. Route Tables
- Public route tables direct internet-bound traffic through the Internet Gateway.
- Private route tables keep application instances from receiving direct inbound internet traffic.
- Private instances may use a NAT Gateway or VPC endpoints when outbound connectivity is required.

## 5. Security Groups
- **Load Balancer Security Group:** Allows approved incoming application traffic, such as HTTPS.
- **EC2 Security Group:** Allows application traffic only from the load balancer security group.
- **Database Security Group:** Allows database traffic only from the EC2 application security group.

## 6. Network Security
Private application instances and database resources are not intended to be directly accessible from the public internet.

**Note:** This document describes a proposed network design. The network resources and security rules have not been deployed or tested in AWS.
