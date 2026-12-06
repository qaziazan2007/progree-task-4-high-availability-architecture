# Multi-AZ Database Configuration

## 1. Purpose
The database architecture is designed to maintain data availability during infrastructure or Availability Zone failures.

## 2. Proposed Database Design

| Setting | Configuration |
|---|---|
| Database service | Amazon RDS |
| Database type | Managed relational database |
| Deployment model | Multi-AZ |
| Primary database | Availability Zone A |
| Standby database | Availability Zone B |
| Replication | Synchronous replication, where supported by the selected RDS engine and deployment type |
| Failover | Managed automatic failover |

## 3. Primary Database
The primary database handles application read and write operations.

## 4. Standby Database
A standby database is maintained in a separate Availability Zone to support availability during a primary database failure.

## 5. Replication
Database changes are replicated to the standby environment to support recovery and failover.

## 6. Automatic Failover
If the primary database becomes unavailable, Amazon RDS can automatically promote the standby database, subject to the selected deployment configuration.

Applications should use the database endpoint provided by RDS rather than relying on a fixed database server address.

## 7. High Availability Benefits
- Reduces database downtime.
- Supports recovery from an Availability Zone failure.
- Reduces the need for manual database recovery.

**Note:** This is a proposed configuration design. No actual RDS database has been deployed or tested.
