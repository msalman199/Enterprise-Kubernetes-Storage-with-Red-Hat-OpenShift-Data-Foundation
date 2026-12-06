# 🚨 Lab 18: Implement Disaster Recovery for OpenShift Data Foundation

![Red Hat OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift-Data%20Foundation-blue?style=for-the-badge)
![OADP](https://img.shields.io/badge/OADP-Disaster%20Recovery-green?style=for-the-badge)
![MinIO](https://img.shields.io/badge/MinIO-Backup%20Storage-C72E49?style=for-the-badge&logo=minio&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Backup%20%26%20Restore-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)

## 📌 Project Overview

This hands-on lab focuses on implementing a comprehensive Disaster Recovery (DR) solution for **Red Hat OpenShift Data Foundation (ODF)** using **OpenShift API for Data Protection (OADP)** and MinIO as the backup storage backend.

The lab demonstrates how to protect OpenShift applications, persistent data, and Kubernetes resources through automated backup schedules, retention policies, and recovery procedures.

It also explores real-world disaster scenarios, including application deletion and data corruption, to validate backup and restoration capabilities.

The primary objective is to establish a reliable disaster recovery strategy that improves data protection, reduces downtime, and supports business continuity in enterprise OpenShift environments.

## 🎯 Objectives

- 🚀 Install and configure the OADP Operator.
- 💾 Configure MinIO as the backup storage backend.
- 🔄 Implement automated daily, weekly, and monthly backups.
- 📅 Configure backup retention policies.
- 🚨 Simulate disaster recovery scenarios.
- ♻️ Restore deleted applications and persistent data.
- ⏪ Perform point-in-time recovery.
- 🎯 Execute selective resource restoration.
- 📊 Monitor backup and restore operations.
- 🧪 Validate backup integrity and recovery success.

## 🏗️ Disaster Recovery Architecture

```text
                  OpenShift Cluster
                         |
              OpenShift Data Foundation
                         |
                Application Workloads
                         |
               Kubernetes Resources
                         |
                         ▼
                 OADP Operator
                         |
                  Backup Storage
                         |
                    MinIO S3
                         |
          +--------------+--------------+
          |              |              |
       Daily          Weekly         Monthly
      Backups         Backups         Backups
          |              |              |
          +--------------+--------------+
                         |
                  Retention Policies
                         |
                  Disaster Scenario
                         |
                  Recovery Process
                         |
               OADP Restore Operation
                         |
          +--------------+--------------+
          |              |              |
      Full Restore   Selective Restore  PITR
          |              |              |
          +--------------+--------------+
                         |
               Application Validation
```

## 🛠️ Technologies Used

- Red Hat OpenShift
- OpenShift Data Foundation (ODF)
- OpenShift API for Data Protection (OADP)
- OADP Operator
- MinIO Object Storage
- S3-Compatible Object Storage
- Kubernetes
- Persistent Volume Claims (PVCs)
- Backup and Restore Resources
- YAML
- OpenShift CLI (`oc`)
- Shell Scripting

## 📚 Lab Implementation

### 🔹 Task 1: Configure Backup Infrastructure

**Objective:** Establish the backup infrastructure required for OpenShift disaster recovery.

The OADP Operator provides backup and restore capabilities for Kubernetes and OpenShift resources. MinIO is configured as an S3-compatible object storage backend for storing backup data.

Key activities:

- Installed the OADP Operator.
- Configured the backup storage infrastructure.
- Deployed and configured MinIO.
- Established the connection between OADP and MinIO.
- Prepared the environment for backup and restoration operations.

Verify OADP-related resources:

```bash
oc get pods -A | grep -i oadp
```

Check backup storage configuration:

```bash
oc get backupstoragelocations -A
```

Inspect the OADP namespace:

```bash
oc get all -n openshift-adp
```

**Expected Outcome:**

A functioning backup infrastructure capable of storing OpenShift backup data in MinIO.

### 🔹 Task 2: Configure MinIO as Backup Storage

**Objective:** Use MinIO as an S3-compatible object storage backend.

MinIO provides object storage that can be used to store backup archives and related backup metadata.

Key activities:

- Configured MinIO storage.
- Prepared an S3 bucket for backup operations.
- Configured credentials for storage access.
- Connected OADP to the MinIO backend.
- Verified backup storage availability.

Inspect BackupStorageLocation resources:

```bash
oc get backupstoragelocations -n openshift-adp
```

Describe the configured location:

```bash
oc describe backupstoragelocation <bsl-name> -n openshift-adp
```

**Important:** Keep MinIO credentials in Kubernetes Secrets or an approved secret-management system. Do not store access keys directly in Git repositories or public YAML files.

### 🔹 Task 3: Implement Automated Backup Schedules

**Objective:** Configure automated backups to protect critical OpenShift workloads.

The lab implemented multiple backup schedules to provide different levels of data protection.

| Backup Type | Frequency | Purpose |
|---|---|---|
| Daily | Every day | Protect recent application changes |
| Weekly | Once per week | Provide longer-term recovery points |
| Monthly | Once per month | Support long-term recovery and retention |

Key activities:

- Created daily backup schedules.
- Configured weekly backup schedules.
- Implemented monthly backup schedules.
- Applied appropriate retention policies.
- Verified scheduled backup execution.

Inspect backup schedules:

```bash
oc get schedules -n openshift-adp
```

Inspect backup resources:

```bash
oc get backups -n openshift-adp
```

Check backup details:

```bash
oc describe backup <backup-name> -n openshift-adp
```

**Example Cron Expressions:**

| Schedule | Cron Expression | Description |
|---|---|---|
| Daily | `0 1 * * *` | Every day at 01:00 |
| Weekly | `0 2 * * 0` | Every Sunday at 02:00 |
| Monthly | `0 3 1 * *` | First day of every month at 03:00 |

Actual backup timing and retention should be selected according to business requirements, recovery objectives, and available storage capacity.

### 🔹 Task 4: Configure Backup Retention Policies

**Objective:** Control how long backup data is retained.

Retention policies help organizations balance recovery requirements, storage capacity, and compliance obligations.

Key activities:

- Configured retention periods.
- Defined backup lifecycle requirements.
- Managed daily, weekly, and monthly backup retention.
- Reviewed backup storage usage.
- Ensured important recovery points remain available.

Example retention planning:

| Backup Type | Example Retention |
|---|---|
| Daily | 7 days |
| Weekly | 4 weeks |
| Monthly | 12 months |

**Note:** These are example retention values. Configure actual retention through the supported OADP/Velero backup schedule settings and align them with organizational policies.

### 🔹 Task 5: Simulate Disaster Recovery Scenarios

**Objective:** Test the recovery infrastructure against realistic failure scenarios.

The lab simulated disaster scenarios to verify that applications and their data could be recovered.

#### Scenario 1: Application Deletion

- Identified an application and its associated resources.
- Created a backup before performing the test.
- Deleted the application resources.
- Initiated a restore operation.
- Verified that the application was recovered.

Example commands:

```bash
oc get deployments,pods,pvc -n <namespace>
```

Delete a test application:

```bash
oc delete deployment <deployment-name> -n <namespace>
```

Restore the application using the appropriate OADP restore resource.

#### Scenario 2: Data Corruption

- Identified application data requiring protection.
- Ensured a valid backup was available.
- Simulated a controlled data-loss scenario.
- Restored the required data.
- Verified application functionality and data integrity.

**Expected Outcome:**

Applications and protected data can be recovered from available backups.

> ⚠️ Perform destructive recovery tests only in a dedicated test namespace or lab environment. Never delete production workloads or modify production data to simulate a disaster.

### 🔹 Task 6: Perform Point-in-Time Recovery

**Objective:** Restore applications and data to a selected recovery point.

Point-in-time recovery provides flexibility when an application needs to return to an earlier known-good state.

Key activities:

- Identified available recovery points.
- Selected the appropriate backup.
- Initiated the recovery operation.
- Restored the required resources.
- Validated the restored application state.

Inspect available backups:

```bash
oc get backups -n openshift-adp
```

Inspect a selected backup:

```bash
oc describe backup <backup-name> -n openshift-adp
```

**Important:** Restoring from an earlier backup is not automatically equivalent to database-native point-in-time recovery. Exact recovery capabilities depend on the application's consistency mechanisms, backup configuration, storage integration, and whether transaction logs or database-native backups are available.

### 🔹 Task 7: Execute Selective Resource Restoration

**Objective:** Restore only the resources required instead of restoring an entire application environment.

Selective restoration reduces unnecessary recovery operations and allows administrators to recover specific resources.

Examples of resources that may be selected for restoration:

- Deployments
- Services
- Persistent Volume Claims
- ConfigMaps
- Secrets
- Namespaces
- Application-related Kubernetes resources

Key activities:

- Identified the required resources.
- Selected the appropriate backup.
- Configured resource selection for restoration.
- Executed the restore operation.
- Verified the restored resources.

Inspect restore resources:

```bash
oc get restores -n openshift-adp
```

Describe a restore operation:

```bash
oc describe restore <restore-name> -n openshift-adp
```

**Expected Outcome:**

Only the intended resources are restored according to the configured selection criteria.

### 🔹 Task 8: Implement Backup Monitoring and Validation

**Objective:** Monitor backup operations and verify recovery readiness.

Backup monitoring is essential for ensuring that scheduled protection tasks complete successfully.

Key activities:

- Monitored backup execution status.
- Reviewed failed and completed backups.
- Checked restore operation status.
- Created validation procedures.
- Verified restored application availability.
- Checked persistent storage and application functionality.

Useful commands:

```bash
# Check backup schedules
oc get schedules -n openshift-adp

# Check backups
oc get backups -n openshift-adp

# Check restore operations
oc get restores -n openshift-adp

# Check backup storage locations
oc get backupstoragelocations -n openshift-adp

# Inspect OADP pods
oc get pods -n openshift-adp

# Check recent events
oc get events -n openshift-adp \
  --sort-by=.metadata.creationTimestamp
```

Verify application recovery:

```bash
oc get deployments,pods,services,pvc -n <namespace>
```

## 🔍 Disaster Recovery Validation

| Test | Validation Activity | Expected Result |
|---|---|---|
| Backup Infrastructure | Inspect OADP and MinIO connectivity | Backup backend available |
| Daily Backup | Verify scheduled backup | Backup completes successfully |
| Weekly Backup | Inspect weekly schedule | Recovery point created |
| Monthly Backup | Inspect monthly schedule | Long-term recovery point created |
| Application Deletion | Delete and restore test application | Application recovered |
| Data Corruption | Restore protected application data | Data integrity verified |
| Point-in-Time Recovery | Restore selected recovery point | Earlier application state recovered |
| Selective Restoration | Restore selected resources | Required resources recovered |
| Backup Monitoring | Inspect backup and restore status | Failures can be identified |

## ⚠️ Troubleshooting

| Issue | Possible Cause | Recommended Solution |
|---|---|---|
| OADP Operator not ready | Installation or configuration issue | Inspect Operator status and events |
| BackupStorageLocation unavailable | Incorrect MinIO endpoint or credentials | Verify endpoint, bucket, and Secret |
| Backup fails | Storage connectivity or permissions issue | Inspect backup logs and storage configuration |
| Schedule not executing | Incorrect schedule configuration | Review schedule and Cron expression |
| Restore fails | Missing backup data or incompatible resources | Inspect restore details and backup availability |
| PVC not restored | Storage integration or volume snapshot issue | Check ODF, CSI, and snapshot configuration |
| Application does not start | Missing configuration or dependencies | Inspect pod events, logs, and application resources |
| Backup data unavailable | Object storage access or retention issue | Verify MinIO bucket and retention settings |

Useful troubleshooting commands:

```bash
# Inspect OADP pods
oc get pods -n openshift-adp

# Check OADP deployment resources
oc get all -n openshift-adp

# Inspect backup details
oc describe backup <backup-name> -n openshift-adp

# Inspect restore details
oc describe restore <restore-name> -n openshift-adp

# Inspect storage location
oc describe backupstoragelocation <bsl-name> -n openshift-adp

# Inspect pod logs
oc logs <pod-name> -n openshift-adp

# Review events
oc get events -n openshift-adp \
  --sort-by=.metadata.creationTimestamp
```

## 🏢 Enterprise Use Cases

### 1. Business Continuity

Organizations can recover critical applications after accidental deletion, infrastructure failure, or other disruptive events.

### 2. Financial Services

Financial applications require reliable data protection and recovery procedures to minimize operational disruption.

### 3. Healthcare Environments

Healthcare platforms need dependable backup and restoration strategies to protect critical application information.

### 4. Enterprise Kubernetes Platforms

Organizations running production workloads on OpenShift can use automated backups and recovery procedures to improve operational resilience.

### 5. Compliance and Data Governance

Backup retention and recovery validation help organizations support data protection policies and internal compliance requirements.

## 📊 Disaster Recovery Planning

Two important measurements help organizations design effective disaster recovery strategies:

| Metric | Meaning |
|---|---|
| RPO (Recovery Point Objective) | Maximum acceptable amount of data loss measured in time |
| RTO (Recovery Time Objective) | Maximum acceptable time required to restore a service |

For example:

- An RPO of 1 hour means the organization aims to limit data loss to approximately one hour of changes.
- An RTO of 4 hours means the organization aims to restore the service within four hours.

Actual RPO and RTO depend on backup frequency, application consistency, storage performance, network availability, and recovery procedures.

## 🚀 Why This Lab Matters

Disaster recovery is a critical part of production OpenShift Data Foundation deployments.

This lab demonstrates how to combine:

- 💾 **Automated Backups:** Protect applications and Kubernetes resources.
- ☁️ **MinIO Object Storage:** Store backup data using an S3-compatible backend.
- 📅 **Backup Scheduling:** Automate daily, weekly, and monthly protection.
- ♻️ **Application Recovery:** Restore deleted workloads and protected data.
- ⏪ **Point-in-Time Recovery:** Recover to an appropriate earlier recovery point.
- 🎯 **Selective Restoration:** Recover only the required resources.
- 📊 **Monitoring and Validation:** Verify backup operations and recovery readiness.

These capabilities help organizations minimize downtime, protect business-critical data, and improve infrastructure resilience.

## 📈 Future Improvements

Explore these advanced disaster recovery topics:

- 🌍 Configure cross-cluster disaster recovery.
- ☁️ Integrate external S3-compatible backup storage.
- 🔐 Encrypt backup data and protect encryption keys.
- 📊 Implement centralized backup monitoring and alerting.
- ⚙️ Automate backup validation using Bash or Ansible.
- 🔄 Develop automated recovery workflows.
- 🗄️ Implement database-native backup and transaction-log recovery.
- 🧪 Perform regular disaster recovery drills.
- 📋 Document recovery procedures and operational runbooks.

## 🎓 Skills Gained

After completing this lab, the following practical skills were developed:

- OpenShift Data Foundation disaster recovery.
- OADP Operator installation and configuration.
- MinIO S3-compatible object storage integration.
- Kubernetes backup and restoration.
- Automated backup scheduling.
- Backup retention management.
- Disaster recovery scenario testing.
- Point-in-time recovery concepts.
- Selective resource restoration.
- Backup monitoring and validation.
- Enterprise data protection and business continuity.

## 🏁 Conclusion

Successfully completed **Lab 18: Implement Disaster Recovery for OpenShift Data Foundation**.

Configured the OADP Operator with MinIO as the backup storage backend and implemented automated daily, weekly, and monthly backup schedules with retention policies.

Tested disaster recovery scenarios involving application deletion and data corruption, performed recovery operations, explored point-in-time recovery, and implemented selective resource restoration.

Also established monitoring and validation procedures to verify backup integrity and recovery success.

This lab strengthened practical knowledge of enterprise backup infrastructure, Kubernetes data protection, and disaster recovery operations. These skills are essential for building resilient OpenShift environments, protecting critical workloads, minimizing downtime, and maintaining business continuity.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**  
Cloud DevOps Engineer & Linux Administrator

- 🐙 GitHub: [github.com/msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags

`OpenShift` `OpenShiftDataFoundation` `ODF` `OADP` `DisasterRecovery` `MinIO` `Kubernetes` `BackupAndRestore` `DataProtection` `CloudNative` `BusinessContinuity` `PointInTimeRecovery` `DevOps` `RedHat` `StorageManagement` `EnterpriseKubernetes`
