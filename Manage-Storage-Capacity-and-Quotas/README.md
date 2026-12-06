# 🚀 Kubernetes Storage Quota Management & Dynamic Provisioning

![Kubernetes](https://img.shields.io/badge/Kubernetes-Storage%20Management-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Storage](https://img.shields.io/badge/Storage-Resource%20Quotas-blue?style=for-the-badge&logo=databricks&logoColor=white)
![DevOps](https://img.shields.io/badge/Domain-DevOps-orange?style=for-the-badge&logo=devops&logoColor=white)
![Cloud Native](https://img.shields.io/badge/Cloud-Native-success?style=for-the-badge&logo=cloudnative&logoColor=white)

## 📌 Overview

This lab focuses on implementing **Kubernetes Storage Quota Management and Dynamic Storage Provisioning** to ensure efficient storage allocation, resource governance, and capacity management across multiple Kubernetes namespaces.

The practical exercises demonstrate how Kubernetes administrators can control storage consumption, monitor capacity utilization, enforce resource limits, and dynamically provision storage volumes based on application requirements.

These techniques are essential for managing enterprise Kubernetes clusters and preparing for advanced storage solutions such as **Red Hat OpenShift Data Foundation (ODF)**.

---

## 🎯 Objectives

By completing this lab, you will learn how to:

- 📦 Configure storage quotas across multiple Kubernetes namespaces.
- 🔍 Monitor storage consumption and capacity utilization.
- ⚙️ Implement dynamic storage provisioning using custom StorageClasses.
- 📈 Configure automatic volume creation and storage expansion.
- 🛡️ Test ResourceQuota enforcement and prevent storage overconsumption.
- 🔧 Adjust storage capacity according to application requirements.
- 🏗️ Apply enterprise storage governance and resource management practices.

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Kubernetes | Container orchestration |
| ResourceQuota | Namespace-level resource management |
| StorageClass | Dynamic storage provisioning |
| PersistentVolume (PV) | Cluster storage resource |
| PersistentVolumeClaim (PVC) | Storage request by applications |
| kubectl | Kubernetes cluster administration |
| Bash Scripting | Storage monitoring automation |
| OpenShift Data Foundation | Enterprise storage management |

---

## 📚 Lab Implementation

### 🔹 Task 1: Configure Storage Quotas

- Created ResourceQuota objects for multiple Kubernetes namespaces.
- Defined storage consumption limits.
- Restricted storage allocation to prevent resource exhaustion.
- Applied namespace-level storage governance.

**Key Concepts:**
- ResourceQuota
- Namespace Resource Management
- Storage Capacity Limits

### 🔹 Task 2: Monitor Storage Usage

- Monitored storage consumption across multiple namespaces.
- Created monitoring scripts to track storage utilization.
- Reviewed PersistentVolumeClaim allocation.
- Identified storage capacity requirements.

**Key Concepts:**
- Storage Monitoring
- Capacity Utilization
- Bash Automation
- Resource Tracking

### 🔹 Task 3: Implement Dynamic Storage Provisioning

- Created custom Kubernetes StorageClasses.
- Configured dynamic volume provisioning.
- Tested automatic PersistentVolume creation.
- Explored storage expansion capabilities.

**Key Concepts:**
- StorageClass
- PersistentVolume
- PersistentVolumeClaim
- Dynamic Provisioning
- Volume Expansion

### 🔹 Task 4: Test Quota Enforcement

- Attempted to exceed configured storage limits.
- Observed Kubernetes quota enforcement.
- Verified that additional storage requests were restricted.
- Tested resource allocation behavior.

**Key Concepts:**
- Quota Enforcement
- Resource Governance
- Storage Restrictions
- Kubernetes Validation

### 🔹 Task 5: Adjust Storage Capacity

- Reviewed storage monitoring results.
- Evaluated namespace storage requirements.
- Adjusted storage capacity according to changing requirements.
- Improved storage allocation and resource utilization.

**Key Concepts:**
- Capacity Planning
- Storage Optimization
- Resource Allocation
- Infrastructure Management

---

## 💻 Important Kubernetes Commands

### 1️⃣ Check Kubernetes Nodes

```bash
kubectl get nodes -o wide
```

### 2️⃣ List Namespaces

```bash
kubectl get namespaces
```

### 3️⃣ View Resource Quotas

```bash
kubectl get resourcequota --all-namespaces
```

### 4️⃣ Describe Resource Quota

```bash
kubectl describe resourcequota -n <namespace>
```

### 5️⃣ Check Storage Classes

```bash
kubectl get storageclass
```

### 6️⃣ List Persistent Volumes

```bash
kubectl get pv
```

### 7️⃣ List Persistent Volume Claims

```bash
kubectl get pvc --all-namespaces
```

### 8️⃣ Check Storage Usage

```bash
kubectl describe pvc -n <namespace>
```

### 9️⃣ Monitor Namespace Resources

```bash
kubectl get resourcequota --all-namespaces
```

### 🔟 Watch Storage Resources

```bash
kubectl get pv,pvc,sc --all-namespaces -w
```

---

## 📊 Key Learning Outcomes

| Area | Skills Acquired |
|---|---|
| Storage Management | Namespace-level storage quotas |
| Monitoring | Storage usage tracking |
| Automation | Bash-based monitoring |
| Dynamic Provisioning | Custom StorageClasses |
| Volume Management | PV and PVC administration |
| Resource Governance | Quota enforcement |
| Capacity Planning | Storage optimization |
| Enterprise Storage | OpenShift Data Foundation concepts |

---

## 🌐 Why Kubernetes Storage Management Matters

### 💰 1. Cost Control
Storage quotas prevent unlimited storage consumption and help organizations avoid unexpected infrastructure and cloud expenses.

### 📊 2. Resource Planning
Administrators can allocate storage resources efficiently across different teams, namespaces, and applications.

### ⚡ 3. Performance Optimization
Proper storage allocation helps maintain balanced resource utilization and supports application performance.

### 🔐 4. Compliance & Governance
Storage quotas support organizational resource governance policies and help implement controlled infrastructure environments.

### 🏢 5. Enterprise Infrastructure
These techniques are valuable for managing production Kubernetes clusters and enterprise storage platforms.

---

## 🔗 Related Enterprise Technologies

The knowledge gained from this lab is applicable to:

- ☸️ Kubernetes Storage Management
- 🔴 Red Hat OpenShift
- 💾 OpenShift Data Foundation (ODF)
- 📦 Persistent Storage Management
- ⚙️ Dynamic Volume Provisioning
- 📊 Infrastructure Monitoring
- 🔐 Enterprise Resource Governance
- ☁️ Cloud-Native Infrastructure

---

## 🎓 Conclusion

Successfully completed this comprehensive hands-on lab on **Kubernetes Storage Quota Management and Dynamic Storage Provisioning**.

Throughout this practical exercise, I gained experience configuring namespace-level storage quotas, monitoring storage consumption, implementing dynamic provisioning through custom StorageClasses, testing quota enforcement, and adjusting storage capacity according to infrastructure requirements.

This lab strengthened my understanding of Kubernetes storage administration, resource governance, capacity planning, and enterprise infrastructure management.

The skills developed through these exercises are directly applicable to production Kubernetes environments and enterprise storage platforms, including **Red Hat OpenShift Data Foundation**.

🚀 Continuous learning and hands-on practice are essential for building reliable, scalable, and cost-effective cloud-native infrastructure.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer | Linux Administrator

🌐 GitHub: [msalman199](https://github.com/msalman199)

💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags

`Kubernetes` `StorageManagement` `ResourceQuota` `StorageClass` `PersistentVolume` `PersistentVolumeClaim` `DynamicProvisioning` `OpenShift` `ODF` `DevOps` `CloudNative` `Linux` `InfrastructureManagement` `ContainerOrchestration` `CloudComputing`
