# Auto Scaling Configuration

## 1. Purpose
The Auto Scaling Group maintains the required number of EC2 instances and adjusts capacity according to application demand.

## 2. Proposed Configuration

| Setting | Proposed Value |
|---|---|
| Minimum instances | 2 |
| Desired instances | 2 |
| Maximum instances | 4 |
| Availability Zones | 2 |
| Scaling metric | Average CPU Utilization |
| Scaling threshold | 70% |
| Scale-out action | Add an EC2 instance |
| Scale-in action | Remove an EC2 instance when demand decreases |

## 3. Scaling Behavior

**Scale Out:**
When average CPU utilization remains above 70% for the configured evaluation period, the scaling policy increases the number of EC2 instances.

**Scale In:**
When CPU utilization remains low for the configured evaluation period, the scaling policy can reduce the number of instances while respecting the minimum capacity.

## 4. Monitoring
Amazon CloudWatch monitors CPU utilization and provides metrics to the Auto Scaling policy.

## 5. High Availability
The Auto Scaling Group distributes instances across two Availability Zones to reduce dependence on a single zone.

**Note:** These are proposed design settings, not settings applied to a live AWS environment.
