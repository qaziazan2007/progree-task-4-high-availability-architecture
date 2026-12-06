```mermaid
flowchart TB
    U["Internet Users"]
    IGW["Internet Gateway"]

    subgraph VPC["Virtual Private Cloud"]
        subgraph AZ1["Availability Zone A"]
            PUB1["Public Subnet A"]
            PRIV1["Private Subnet A"]
            EC2A["EC2 Instance A"]
            DB1["RDS Primary"]
        end

        subgraph AZ2["Availability Zone B"]
            PUB2["Public Subnet B"]
            PRIV2["Private Subnet B"]
            EC2B["EC2 Instance B"]
            DB2["RDS Standby"]
        end

        ALB["Elastic Load Balancer"]
        ASG["Auto Scaling Group"]
        CW["CloudWatch CPU Monitoring"]
        POLICY["Scaling Policy"]
    end

    U --> IGW
    IGW --> ALB
    ALB --> PUB1
    ALB --> PUB2
    PUB1 --> EC2A
    PUB2 --> EC2B

    PRIV1 --- EC2A
    PRIV2 --- EC2B

    ASG --> EC2A
    ASG --> EC2B
    CW --> POLICY
    POLICY --> ASG

    EC2A --> DB1
    EC2B --> DB1
    DB1 -. "Multi-AZ Replication" .-> DB2
```