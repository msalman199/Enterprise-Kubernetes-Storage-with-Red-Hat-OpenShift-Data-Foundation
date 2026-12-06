# 🚀 OpenShift External Storage Integration with Rook & Ceph

![OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Container%20Orchestration-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Ceph](https://img.shields.io/badge/Ceph-Distributed%20Storage-orange?style=for-the-badge&logo=ceph&logoColor=white)
![Rook](https://img.shields.io/badge/Rook-Storage%20Orchestration-blue?style=for-the-badge)
![DevOps](https://img.shields.io/badge/Domain-Cloud%20DevOps-success?style=for-the-badge&logo=devops&logoColor=white)

## 📌 Overview

This lab focuses on integrating **external Ceph storage with Red Hat OpenShift using the Rook operator** to provide scalable, reliable, and persistent storage for containerized applications.

The practical exercises demonstrate how to connect OpenShift clusters to external Ceph storage infrastructure, configure block and file storage classes, deploy applications using external storage, and implement monitoring and alerting for storage operations.

By completing this lab, you gain practical experience managing enterprise-grade storage infrastructure for Kubernetes and OpenShift environments.

---

## 🎯 Objectives

The primary objectives of this lab are:

- 🔗 Integrate external Ceph storage with OpenShift using the Rook operator.
- ⚙️ Configure storage classes for block and file storage.
- 💾 Deploy database applications using external block storage.
- 📂 Deploy web applications using shared file storage.
- 📊 Implement monitoring and alerting for external storage systems.
- 🔍 Monitor storage health and operational performance.
- 🔄 Test data persistence and storage expansion.
- 🛡️ Understand enterprise storage availability and disaster recovery.

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Red Hat OpenShift | Enterprise Kubernetes platform |
| Kubernetes | Container orchestration |
| Rook Operator | Storage orchestration |
| Ceph | Distributed storage platform |
| RBD | Block storage |
| CephFS | Shared file storage |
| StorageClass | Dynamic storage provisioning |
| PersistentVolume (PV) | Persistent storage resource |
| PersistentVolumeClaim (PVC) | Application storage request |
| Prometheus | Storage monitoring |
| Alertmanager | Monitoring alerts |
| Grafana | Monitoring visualization |

---

## 🏗️ Architecture Overview

The lab demonstrates an external storage architecture in which OpenShift applications consume storage services provided by an external Ceph cluster.

```text
             ┌──────────────────────────┐
             │    OpenShift Cluster     │
             │                          │
             │     ┌──────────────┐     │
             │     │ Rook Operator│     │
             │     └──────┬───────┘     │
             │            │             │
             │     ┌──────▼───────┐     │
             │     │ StorageClass │     │
             │     └──────┬───────┘     │
             │            │             │
             │     ┌──────▼───────┐     │
             │     │ PVC / PV     │     │
             │     └──────┬───────┘     │
             │            │             │
             └────────────┼─────────────┘
                          │
                 External Storage
                          │
             ┌────────────▼─────────────┐
             │       Ceph Cluster       │
             │                          │
             │   ┌────────┐ ┌────────┐  │
             │   │  RBD   │ │ CephFS │  │
             │   │ Block  │ │  File  │  │
             │   └────────┘ └────────┘  │
             │                          │
             └──────────────────────────┘
```

---

## 📚 Lab Implementation

### 🔹 Task 1: Configure External Storage Integration

- Integrated external Ceph storage with OpenShift.
- Used the Rook operator for storage orchestration.
- Established connectivity between OpenShift and the external Ceph infrastructure.
- Prepared storage resources for application workloads.

**Key Concepts:**
- Rook Operator
- External Ceph Integration
- OpenShift Storage Architecture
- Distributed Storage

### 🔹 Task 2: Configure Block Storage

- Configured storage classes for block storage.
- Integrated Ceph RBD storage.
- Created persistent storage resources for database workloads.
- Tested dynamic volume provisioning.

**Key Concepts:**
- Ceph RBD
- Block Storage
- StorageClass
- PersistentVolumeClaim
- Dynamic Provisioning

### 🔹 Task 3: Configure Shared File Storage

- Configured file storage using CephFS.
- Created storage classes for shared file storage.
- Deployed web applications using shared persistent storage.
- Tested file sharing between application instances.

**Key Concepts:**
- CephFS
- Shared File Storage
- ReadWriteMany (RWX)
- Persistent Storage
- Application Data Sharing

### 🔹 Task 4: Deploy Applications Using External Storage

- Deployed database workloads using block storage.
- Connected database applications to persistent volumes.
- Deployed web applications using shared file storage.
- Verified application access to external storage resources.

**Key Concepts:**
- Stateful Applications
- Database Persistence
- Containerized Workloads
- Persistent Application Data

### 🔹 Task 5: Implement Monitoring and Alerting

- Configured monitoring for external storage infrastructure.
- Monitored storage health and resource utilization.
- Implemented alerting for storage-related conditions.
- Improved operational visibility into storage systems.

**Key Concepts:**
- Prometheus
- Alertmanager
- Grafana
- Storage Monitoring
- Operational Observability

### 🔹 Task 6: Test Storage Functionality

- Verified persistent data availability.
- Tested shared file storage functionality.
- Tested storage expansion capabilities.
- Validated storage behavior during application operations.

**Key Concepts:**
- Data Persistence
- Volume Expansion
- Shared Storage
- Storage Validation
- Enterprise Reliability

---

## 💻 Important OpenShift & Kubernetes Commands

### 1️⃣ Check OpenShift Cluster Status

```bash
oc get nodes
oc get clusterversion
oc cluster-info
```

### 2️⃣ Check Installed Operators

```bash
oc get operators -A
```

### 3️⃣ Check Rook Operator Pods

```bash
oc get pods -A | grep rook
```

### 4️⃣ Check Storage Classes

```bash
oc get storageclass
```

### 5️⃣ Check Persistent Volumes

```bash
oc get pv
```

### 6️⃣ Check Persistent Volume Claims

```bash
oc get pvc -A
```

### 7️⃣ Describe Storage Class

```bash
oc describe storageclass <storage-class-name>
```

### 8️⃣ Check Application Pods

```bash
oc get pods -A
```

### 9️⃣ Check Storage Events

```bash
oc get events -A --sort-by=.metadata.creationTimestamp
```

### 🔟 Check Storage Resources

```bash
oc get pv,pvc,sc -A
```

**Note:** These are general inspection commands. Exact Rook, Ceph, and CSI configuration commands depend on the deployed operator version and external Ceph cluster configuration.

---

## 📊 Block Storage vs File Storage

| Feature | Block Storage (RBD) | File Storage (CephFS) |
|---|---|---|
| Storage Type | Block | File |
| Common Workloads | Databases | Web applications |
| Access Pattern | Block device | Shared filesystem |
| Typical Access Mode | RWO | RWX |
| Technology | Ceph RBD | CephFS |
| Main Advantage | Database-oriented storage | Shared file access |

---

## 🌟 Why External Storage Integration Matters

### 💾 1. Scalable Storage Solutions
External Ceph storage allows organizations to expand storage capacity independently of their OpenShift compute infrastructure.

### 🔐 2. Data Persistence
Separating storage from compute infrastructure helps preserve application data across cluster upgrades and node failures, subject to the storage system's availability and recovery design.

### ⚡ 3. Flexible Workload Support
Block and file storage support different application requirements, including database workloads and applications requiring shared filesystem access.

### 🔄 4. Disaster Recovery
Separating compute and storage layers can simplify backup, replication, and disaster recovery strategies.

### 💰 5. Cost Optimization
Organizations can leverage existing storage infrastructure investments instead of deploying entirely new storage systems.

### 📊 6. Operational Visibility
Monitoring and alerting help administrators identify storage problems and maintain reliable infrastructure.

---

## 🎓 Key Learning Outcomes

After completing this lab, I gained practical knowledge of:

- External Ceph storage integration with OpenShift.
- Rook operator-based storage orchestration.
- Block storage configuration using Ceph RBD.
- Shared file storage configuration using CephFS.
- StorageClass and PersistentVolumeClaim management.
- Deploying stateful applications with external storage.
- Monitoring and alerting for storage infrastructure.
- Persistent data management and volume expansion.
- Enterprise Kubernetes storage architecture.

---

## 🏆 Certification Relevance

This hands-on lab strengthens practical knowledge relevant to:

**Enterprise Kubernetes Storage with Red Hat OpenShift Data Foundation**

It provides valuable experience with enterprise storage concepts, including:

- External storage integration.
- Rook and Ceph architecture.
- Block and file storage provisioning.
- Persistent storage management.
- Application storage integration.
- Storage monitoring and troubleshooting.
- Enterprise storage scalability and availability.

These concepts are valuable when designing, deploying, and managing production-grade OpenShift storage solutions.

---

## 🎯 Conclusion

Successfully completed this comprehensive hands-on lab on **External Storage Integration with Red Hat OpenShift using Rook and Ceph**.

Throughout this lab, I gained practical experience integrating external Ceph storage infrastructure with OpenShift, configuring block and file storage classes, deploying database and web applications using external storage, and implementing monitoring and alerting for storage operations.

I also explored storage persistence, shared access, volume expansion, and enterprise storage management practices.

This experience strengthened my understanding of enterprise Kubernetes storage architecture and prepared me to work with scalable, reliable, and high-performance storage solutions in production environments.

🚀 **Continuous Learning | Hands-on Practice | Cloud-Native Innovation**

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

💻 Cloud DevOps Engineer & Linux Administrator

🐙 GitHub: [msalman199](https://github.com/msalman199)

💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags & Technologies

`RedHat` `OpenShift` `Kubernetes` `Rook` `Ceph` `CephRBD` `CephFS` `OpenShiftDataFoundation` `ODF` `ExternalStorage` `BlockStorage` `FileStorage` `StorageClass` `PersistentVolume` `PersistentVolumeClaim` `Prometheus` `Grafana` `Alertmanager` `DevOps` `CloudNative` `ContainerStorage` `EnterpriseStorage`
