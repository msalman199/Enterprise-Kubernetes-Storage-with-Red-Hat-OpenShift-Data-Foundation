# 🚀 OpenShift Data Foundation Storage Automation Toolkit

![Red Hat OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Automation-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift-Data%20Foundation-orange?style=for-the-badge)
![Bash](https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Administration-black?style=for-the-badge&logo=linux&logoColor=white)
![DevOps](https://img.shields.io/badge/Domain-Cloud%20DevOps-blue?style=for-the-badge&logo=devops&logoColor=white)

---

## 📌 Overview

This lab focuses on building a complete **Storage Automation Toolkit for Red Hat OpenShift Data Foundation (ODF)** using Bash scripting, Kubernetes resources, automated snapshots, backup scheduling, and monitoring.

The objective is to simplify storage administration by automating repetitive operations such as PersistentVolumeClaim (PVC) provisioning, storage validation, snapshot creation, retention-based cleanup, and backup execution.

Throughout this hands-on lab, I developed reusable automation scripts, implemented configuration-driven backup workflows, scheduled automated operations using Linux cron, and created monitoring scripts to detect storage-related issues.

This project demonstrates how Bash scripting and Kubernetes automation can improve storage management, operational reliability, and efficiency in enterprise OpenShift environments.

---

## 🎯 Lab Objectives

The primary objectives of this lab are:

- ⚙️ Automate PersistentVolumeClaim provisioning using Bash.
- 🔍 Validate PVC configurations and storage availability.
- 📸 Automate Kubernetes volume snapshot creation.
- 🧹 Implement retention-based snapshot cleanup.
- 💾 Build configuration-driven backup workflows.
- ⏰ Schedule automated backups using Linux cron.
- 📊 Monitor PVC health and snapshot readiness.
- 🚨 Detect recent backup failures automatically.
- 🛠️ Troubleshoot common storage automation issues.
- 🤖 Develop reusable storage administration scripts.

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Red Hat OpenShift | Enterprise Kubernetes platform |
| OpenShift Data Foundation | Persistent storage management |
| Kubernetes | Container orchestration |
| Bash Scripting | Storage automation |
| Linux | Script execution and scheduling |
| PersistentVolume (PV) | Persistent storage resources |
| PersistentVolumeClaim (PVC) | Storage provisioning |
| VolumeSnapshot | Storage snapshot management |
| VolumeSnapshotClass | Snapshot configuration |
| Cron | Automated task scheduling |
| OpenShift CLI (`oc`) | Cluster administration |
| Kubernetes CLI (`kubectl`) | Resource management |
| Logging | Automation monitoring and troubleshooting |

---

## 🏗️ Architecture Overview

This lab demonstrates an automated storage management workflow for OpenShift Data Foundation.

```text
              ┌────────────────────────────┐
              │     OpenShift Cluster      │
              │                            │
              │  ┌──────────────────────┐  │
              │  │ OpenShift Data       │  │
              │  │ Foundation (ODF)     │  │
              │  └──────────┬───────────┘  │
              │             │              │
              │  ┌──────────▼───────────┐  │
              │  │ PVC Provisioning     │  │
              │  │ Bash Automation     │  │
              │  └──────────┬───────────┘  │
              │             │              │
              │  ┌──────────▼───────────┐  │
              │  │ Snapshot Automation │  │
              │  │ Retention Cleanup   │  │
              │  └──────────┬───────────┘  │
              │             │              │
              │  ┌──────────▼───────────┐  │
              │  │ Backup Workflow     │  │
              │  │ Configuration Based │  │
              │  └──────────┬───────────┘  │
              │             │              │
              │  ┌──────────▼───────────┐  │
              │  │ Cron Scheduler       │  │
              │  └──────────┬───────────┘  │
              │             │              │
              │  ┌──────────▼───────────┐  │
              │  │ Monitoring & Logging │  │
              │  │ Health Checks        │  │
              │  └──────────────────────┘  │
              │                            │
              └────────────────────────────┘
```

---

## 📚 Lab Implementation

### 🔹 Task 1: Automate PVC Provisioning

- Developed Bash scripts for PersistentVolumeClaim provisioning.
- Automated PVC creation using predefined configurations.
- Validated PVC resource specifications.
- Checked PVC binding and storage availability.
- Improved consistency in storage provisioning operations.

**Key Concepts:**

- Bash Automation
- PersistentVolumeClaim
- StorageClass
- Dynamic Provisioning
- PVC Validation

### 🔹 Task 2: Automate Snapshot Creation

- Developed scripts for automated volume snapshot creation.
- Integrated Kubernetes snapshot resources into the workflow.
- Validated snapshot creation operations.
- Checked snapshot readiness.
- Improved storage protection through automated snapshots.

**Key Concepts:**

- VolumeSnapshot
- VolumeSnapshotClass
- Snapshot Automation
- Data Protection
- Storage
