# Highly Available Multi-AZ Cloud Architecture

## Project Overview
This project presents the design of a highly available cloud architecture using AWS architecture concepts. It demonstrates how multiple Availability Zones, load balancing, automatic scaling, and database replication can work together to improve application availability.

## Objectives
- Design a Virtual Private Cloud (VPC).
- Distribute resources across two Availability Zones.
- Organize public and private subnets.
- Design an Elastic Load Balancer for traffic distribution.
- Use an Auto Scaling Group for EC2 instance management.
- Monitor CPU utilization using Amazon CloudWatch.
- Design a Multi-AZ relational database with replication and failover.

## Architecture Components
| Component | Purpose |
|---|---|
| VPC | Isolated network environment |
| Availability Zones | Improve fault tolerance |
| Public Subnets | Host the internet-facing load balancer |
| Private Subnets | Host application instances |
| Elastic Load Balancer | Distribute incoming traffic |
| EC2 Instances | Run the application |
| Auto Scaling Group | Adjust instance capacity |
| CloudWatch | Monitor CPU utilization |
| Multi-AZ Database | Improve database availability |

## Architecture Diagram
See [Architecture Diagram](Architecture/Architecture%20Diagram.md).

## Architecture Explanation
See [Architecture Explanation](Architecture/Architecture%20Explanation.md).

## High Availability Strategy
- Application resources are distributed across two Availability Zones.
- Load balancing distributes incoming traffic.
- Auto Scaling responds to changing application demand.
- Multi-AZ database replication supports database availability and failover.

## Tools and Technologies
- AWS Architecture Concepts
- Amazon VPC
- Amazon EC2
- Elastic Load Balancing
- Auto Scaling
- Amazon CloudWatch
- Amazon RDS
- GitHub
- Mermaid

## Implementation Status
This project currently contains an architecture design and technical documentation. It is not a live AWS deployment.

## Author
Qazi Azan

## Project Type
Cloud Computing Internship Project — Task 4
