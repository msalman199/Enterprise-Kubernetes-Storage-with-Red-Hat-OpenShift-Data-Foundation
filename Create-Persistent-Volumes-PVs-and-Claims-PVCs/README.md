<div align="center">

# 💽 Persistent Volumes and Claims

### Lab 3: PVs, PVCs, StorageClasses, Dynamic Provisioning, and Volume Expansion

![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![OpenShift](https://img.shields.io/badge/OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![OpenShift Data Foundation](https://img.shields.io/badge/OpenShift_Data_Foundation-EE0000?style=for-the-badge&logo=redhat&logoColor=white)
![Persistent Storage](https://img.shields.io/badge/Persistent-Storage-blue?style=for-the-badge)
![StatefulSets](https://img.shields.io/badge/StatefulSets-Workloads-green?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [🎯 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🔑 Key Concepts](#-key-concepts)
- [💡 Why This Matters](#-why-this-matters)
- [🌍 Real-World Applications](#-real-world-applications)
- [✅ Conclusion](#-conclusion)

---

## 🎯 Overview

This lab covers **Persistent Volumes (PVs)** and **Persistent Volume Claims (PVCs)**. You create and manage PVs for both file and block storage, request storage with PVCs, and attach persistent storage to workloads including Pods and StatefulSets. You then configure and test dynamic volume provisioning with **StorageClasses**, verify that data persists across Pod restarts and deletions, and finish with advanced storage operations such as volume expansion and monitoring.

---

## 🏆 Key Accomplishments

By completing this lab, you:

- 📦 **Created and Managed Persistent Volumes:** Worked with both file and block storage types
- 📝 **Implemented Persistent Volume Claims:** Requested storage resources through PVCs
- 🔌 **Attached Persistent Storage to Workloads:** Used it with Pods and StatefulSets
- ⚙️ **Configured Dynamic Provisioning:** Set up and tested dynamic volume provisioning using StorageClasses
- 🔁 **Verified Data Persistence:** Confirmed data survives Pod restarts and deletions
- 📈 **Performed Advanced Storage Operations:** Practiced volume expansion and monitoring

---

## 🔑 Key Concepts

| Concept | Description |
|---------|-------------|
| **Persistent Volume (PV)** | Cluster storage resource that exists independently of any Pod |
| **Persistent Volume Claim (PVC)** | Request for storage that a workload uses to consume a PV |
| **File Storage** | Shared file-based storage type used for PVs in this lab |
| **Block Storage** | Raw block storage type used for PVs in this lab |
| **StorageClass** | Definition that enables dynamic volume provisioning |
| **Dynamic Provisioning** | Automatic storage allocation that reduces manual administrative overhead |
| **StatefulSet** | Workload type that uses persistent storage for stateful applications |
| **Data Persistence** | Data surviving Pod restarts, deletions, and rescheduling |
| **Volume Expansion** | Growing a volume's capacity after it has been created |

---

## 💡 Why This Matters

| Area | Benefit |
|------|---------|
| 🛡️ **Data Persistence** | Ensures application data survives Pod restarts and rescheduling |
| 🧩 **Storage Abstraction** | Understanding PVs and PVCs separates storage concerns from application deployment |
| ⚡ **Dynamic Provisioning** | Enables automatic storage allocation, reducing manual administrative overhead |
| 🏢 **Enterprise Readiness** | Essential for production Kubernetes deployments where data persistence is critical |

---

## 🌍 Real-World Applications

These skills apply directly to:

- 🗄️ **Database deployments** requiring persistent data storage
- 📰 **Content management systems** needing file storage
- 📜 **Log aggregation systems** requiring persistent log storage
- 💾 **Backup and disaster recovery solutions**

---

## ✅ Conclusion

Congratulations! You have successfully completed Lab 3 on Persistent Volumes and Claims. You created and managed PVs for file and block storage, implemented PVCs, attached persistent storage to Pods and StatefulSets, configured dynamic provisioning with StorageClasses, verified data persistence across Pod restarts and deletions, and performed volume expansion and monitoring. This lab has prepared you with fundamental storage management skills that are crucial for the **Enterprise Kubernetes Storage with Red Hat OpenShift Data Foundation** certification and real-world Kubernetes operations.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al_Nafi-Cybersecurity_Education-0A66C2?style=for-the-badge)

</div>
