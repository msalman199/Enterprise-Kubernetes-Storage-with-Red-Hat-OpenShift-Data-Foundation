<div align="center">

# 🗃️ Configuring Application Workloads with OpenShift Data Foundation Storage

### Lab 4: Block and File PVCs, MySQL, Shared Storage, Monitoring, and Backup

![OpenShift](https://img.shields.io/badge/OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![OpenShift Data Foundation](https://img.shields.io/badge/OpenShift_Data_Foundation-EE0000?style=for-the-badge&logo=redhat&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Persistent Storage](https://img.shields.io/badge/Persistent-Storage-blue?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [🎯 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🔑 Key Concepts](#-key-concepts)
- [💡 Why This Matters](#-why-this-matters)
- [🚀 Next Steps](#-next-steps)
- [✅ Conclusion](#-conclusion)

---

## 🎯 Overview

This lab covers configuring application workloads with **OpenShift Data Foundation (ODF)** storage. You write application manifests with both block and file storage PVCs, bind the PVCs to pods, and confirm that ODF automatically provisions persistent volumes. You then deploy real-world workloads, a **MySQL database** on block storage and a **web application** on shared file storage, and verify storage functionality through data persistence tests, scaling operations, and cross-pod file sharing. The lab closes with monitoring and backup strategies for data protection and observability.

---

## 🏆 Key Accomplishments

By completing this lab, you:

- 📝 **Created Comprehensive Application Manifests:** Configured both block and file storage PVCs for different application types
- 🔗 **Bound PVCs to Pods:** Verified automatic provisioning of persistent volumes through ODF
- 🚢 **Deployed Real-World Workloads:** Ran a MySQL database on block storage and a web application on shared file storage
- ✅ **Verified Storage Functionality:** Ran data persistence tests, scaling operations, and cross-pod file sharing
- 🛡️ **Implemented Monitoring and Backup Strategies:** Ensured data protection and observability

---

## 🔑 Key Concepts

| Concept | Description |
|---------|-------------|
| **Block Storage PVC** | Claim for block storage, used here by the MySQL database |
| **File Storage PVC** | Claim for shared file storage, used here by the web application |
| **Automatic PV Provisioning** | ODF creating persistent volumes automatically when PVCs bind to pods |
| **MySQL on Block Storage** | Database workload that relies on block storage for persistent data |
| **Shared File Storage** | Storage mounted by multiple pods, enabling cross-pod file sharing |
| **Data Persistence Test** | Verification that data survives pod restarts, scaling events, and node failures |
| **Cross-Pod File Sharing** | Multiple pods reading and writing the same file storage |
| **Monitoring and Backup** | Strategies for observability and data protection of stored data |

---

## 💡 Why This Matters

Understanding how to configure applications with persistent storage is crucial for enterprise Kubernetes deployments:

| Area | Benefit |
|------|---------|
| 🛡️ **Data Persistence** | Applications can survive pod restarts, scaling events, and node failures |
| 🔀 **Storage Flexibility** | Different storage types (block, file, object) serve different application needs |
| 📈 **Scalability** | Shared storage enables horizontal scaling of stateful applications |
| 🏢 **Enterprise Readiness** | Proper storage configuration is essential for production workloads |
| 💰 **Cost Optimization** | Efficient storage usage reduces infrastructure costs |

---

## 🚀 Next Steps

With this foundation, you are prepared to:

- 🧱 Configure more complex multi-tier applications with persistent storage
- 📏 Implement storage policies and quotas for different environments
- 🔄 Set up automated backup and disaster recovery procedures
- 📊 Monitor and optimize storage performance in production environments
- 🎓 Prepare for the **Enterprise Kubernetes Storage with Red Hat OpenShift Data Foundation** certification

---

## ✅ Conclusion

Congratulations! You have successfully completed Lab 4 on configuring application workloads with OpenShift Data Foundation storage. You created application manifests with block and file storage PVCs, bound them to pods with automatic provisioning through ODF, deployed a MySQL database on block storage and a web application on shared file storage, verified data persistence, scaling, and cross-pod file sharing, and implemented monitoring and backup strategies. The skills you developed are directly applicable to real-world enterprise environments where reliable, persistent storage is critical for business applications.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al_Nafi-Cybersecurity_Education-0A66C2?style=for-the-badge)

</div>
