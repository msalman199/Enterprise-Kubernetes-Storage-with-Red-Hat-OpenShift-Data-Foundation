# 🚀 Lab 12: Create and Manage Virtual Machines with OpenShift Data Foundation

![Red Hat OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![OpenShift Virtualization](https://img.shields.io/badge/OpenShift-Virtualization-red?style=for-the-badge&logo=redhat&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift-Data%20Foundation-orange?style=for-the-badge)
![Linux](https://img.shields.io/badge/Linux-Fedora-black?style=for-the-badge&logo=linux&logoColor=white)
![DevOps](https://img.shields.io/badge/Domain-Cloud%20DevOps-success?style=for-the-badge&logo=devops&logoColor=white)

---

## 📌 Overview

This lab focuses on deploying, creating, and managing virtual machines using **Red Hat OpenShift Virtualization and OpenShift Data Foundation (ODF)**.

OpenShift Virtualization enables organizations to run traditional virtual machines alongside containerized applications on a unified Kubernetes-based platform.

Throughout this hands-on lab, I explored the installation of the OpenShift Virtualization Operator, HyperConverged cluster configuration, Linux and Windows virtual machine deployment, persistent storage integration, VM snapshots, monitoring, live migration, and high availability.

The lab demonstrates how enterprises can modernize traditional virtualization infrastructure while maintaining support for existing VM-based applications.

---

## 🎯 Lab Objectives

The primary objectives of this lab are:

- ⚙️ Install and configure the OpenShift Virtualization Operator.
- 🏗️ Deploy and configure a HyperConverged cluster.
- 🐧 Create and manage Fedora Linux virtual machines.
- 🪟 Deploy and configure Windows virtual machines.
- 💾 Integrate OpenShift Data Foundation persistent storage.
- 📸 Create and manage virtual machine storage snapshots.
- 📊 Monitor virtual machine resource utilization.
- 🔔 Configure monitoring and alerting.
- 🔄 Implement virtual machine live migration.
- 🛡️ Configure high availability for virtual machine workloads.

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Red Hat OpenShift | Enterprise Kubernetes platform |
| OpenShift Virtualization | Virtual machine management |
| OpenShift Data Foundation | Persistent storage infrastructure |
| KubeVirt | Kubernetes-native virtualization |
| HyperConverged Operator | Virtualization infrastructure management |
| Fedora Linux | Linux virtual machine operating system |
| Windows | Windows virtual machine operating system |
| PersistentVolume (PV) | Persistent storage |
| PersistentVolumeClaim (PVC) | VM storage requests |
| StorageClass | Dynamic storage provisioning |
| Prometheus | Monitoring and metrics |
| Alertmanager | Alert management |
| Grafana | Monitoring visualization |
| `oc` CLI | OpenShift cluster administration |
| `virtctl` | Virtual machine management CLI |

---

## 🏗️ Architecture Overview

This lab demonstrates a converged infrastructure architecture where virtual machines and containerized applications run on the same OpenShift platform.

```text
                ┌─────────────────────────────┐
                │      OpenShift Cluster      │
                │                             │
                │  ┌───────────────────────┐  │
                │  │ OpenShift Virtualization│ │
                │  │       Operator        │  │
                │  └───────────┬───────────┘  │
                │              │              │
                │  ┌───────────▼───────────┐  │
                │  │  HyperConverged       │  │
                │  │  Cluster              │  │
                │  └───────────┬───────────┘  │
                │              │              │
                │      Virtual Machines      │
                │                             │
                │  ┌──────────┐ ┌──────────┐  │
                │  │ Fedora VM│ │Windows VM│  │
                │  └────┬─────┘ └────┬─────┘  │
                │       │            │        │
                │  ┌────▼────────────▼─────┐  │
                │  │ Persistent Storage    │  │
                │  │ PV / PVC / StorageClass│ │
                │  └───────────┬───────────┘  │
                │              │              │
                │  ┌───────────▼───────────┐  │
                │  │ OpenShift Data        │  │
                │  │ Foundation (ODF)      │  │
                │  └───────────────────────┘  │
                │                             │
                │  Monitoring & Alerting      │
                │  Prometheus / Grafana       │
                └─────────────────────────────┘
```

---

## 📚 Lab Implementation

### 🔹 Task 1: Install OpenShift Virtualization

- Installed the OpenShift Virtualization Operator.
- Configured virtualization components.
- Deployed the HyperConverged cluster.
- Verified operator installation and cluster readiness.
- Prepared OpenShift for hosting virtual machine workloads.

**Key Concepts:**

- OpenShift Virtualization Operator
- HyperConverged Cluster
- KubeVirt
- Kubernetes-Native Virtualization

### 🔹 Task 2: Create Fedora Linux Virtual Machines

- Created Fedora Linux virtual machines.
- Configured VM resources and operating system settings.
- Deployed virtual machine workloads.
- Verified VM startup and operational status.
- Explored virtual machine management through OpenShift.

**Key Concepts:**

- Linux Virtualization
- Fedora
- VirtualMachine Resources
- VM Lifecycle Management

### 🔹 Task 3: Create Windows Virtual Machines

- Created Windows virtual machines.
- Configured virtual machine resources.
- Explored Windows VM deployment methods.
- Verified virtual machine operation.
- Compared Linux and Windows VM deployment approaches.

**Key Concepts:**

- Windows Virtualization
- VM Operating Systems
- Virtual Hardware
- VM Deployment

### 🔹 Task 4: Integrate OpenShift Data Foundation Storage

- Connected persistent block storage to virtual machines.
- Configured storage classes.
- Created and attached PersistentVolumeClaims.
- Verified persistent storage availability.
- Explored storage allocation for VM workloads.

**Key Concepts:**

- OpenShift Data Foundation
- PersistentVolume
- PersistentVolumeClaim
- Block Storage
- StorageClass
- Persistent VM Disks

### 🔹 Task 5: Implement Storage Snapshots

- Created storage snapshots for virtual machine disks.
- Explored snapshot management.
- Reviewed storage protection capabilities.
- Tested advanced storage operations.

**Key Concepts:**

- VolumeSnapshots
- Data Protection
- Storage Recovery
- Snapshot Management

### 🔹 Task 6: Implement Monitoring and Alerting

- Monitored virtual machine resource consumption.
- Created monitoring scripts.
- Reviewed CPU and memory utilization.
- Configured alerting rules.
- Improved visibility into VM infrastructure.

**Key Concepts:**

- Prometheus
- Grafana
- Alertmanager
- Resource Monitoring
- Infrastructure Observability

### 🔹 Task 7: Configure Live Migration

- Explored virtual machine live migration.
- Tested migration capabilities between cluster nodes.
- Reviewed VM availability during migration.
- Examined migration requirements.

**Key Concepts:**

- Live Migration
- VM Mobility
- Cluster Nodes
- Workload Availability

### 🔹 Task 8: Configure High Availability

- Explored VM high availability capabilities.
- Reviewed VM scheduling and recovery behavior.
- Examined infrastructure availability.
- Learned how to improve VM workload resilience.

**Key Concepts:**

- High Availability (HA)
- VM Recovery
- Workload Resilience
- Enterprise Virtualization

---

## 💻 Important OpenShift Commands

### 1️⃣ Check OpenShift Cluster

```bash
oc get nodes
oc get clusterversion
oc cluster-info
```

### 2️⃣ Check OpenShift Virtualization Operator

```bash
oc get csv -A | grep virtualization
```

### 3️⃣ Check HyperConverged Resources

```bash
oc get hyperconverged -n openshift-cnv
```

### 4️⃣ Check Virtualization Pods

```bash
oc get pods -n openshift-cnv
```

### 5️⃣ List Virtual Machines

```bash
oc get vm -A
```

### 6️⃣ List Running Virtual Machine Instances

```bash
oc get vmi -A
```

### 7️⃣ Describe a Virtual Machine

```bash
oc describe vm <vm-name> -n <namespace>
```

### 8️⃣ Start a Virtual Machine

```bash
virtctl start <vm-name> -n <namespace>
```

### 9️⃣ Stop a Virtual Machine

```bash
virtctl stop <vm-name> -n <namespace>
```

### 🔟 Restart a Virtual Machine

```bash
virtctl restart <vm-name> -n <namespace>
```

### 1️⃣1️⃣ Access Virtual Machine Console

```bash
virtctl console <vm-name> -n <namespace>
```

### 1️⃣2️⃣ Check Storage Resources

```bash
oc get storageclass
oc get pv
oc get pvc -A
```

### 1️⃣3️⃣ Check VM Snapshots

```bash
oc get volumesnapshots -A
```

### 1️⃣4️⃣ Check VM Migration

```bash
oc get virtualmachineinstancemigrations -A
```

**Note:** These commands provide general inspection and management examples. Some operations require additional permissions, configured storage capabilities, and compatible VM resources.

---

## 📊 Key Concepts: OpenShift Virtualization

| Component | Description |
|---|---|
| OpenShift Virtualization | Runs VMs on OpenShift |
| KubeVirt | Provides Kubernetes-native VM functionality |
| HyperConverged | Manages virtualization infrastructure |
| VirtualMachine (VM) | Defines a virtual machine |
| VirtualMachineInstance (VMI) | Represents a running VM |
| PersistentVolume | Provides persistent storage |
| PersistentVolumeClaim | Requests persistent storage |
| StorageClass | Defines storage provisioning |
| VolumeSnapshot | Captures storage snapshots |
| Live Migration | Moves running VMs between nodes |

---

## 🌟 Why OpenShift Virtualization Matters

### 1. 🔧 Unified Management

Manage traditional virtual machines and modern containerized applications using a single OpenShift platform.

### 2. ⚡ Resource Efficiency

Improve infrastructure utilization by running different workloads on shared cluster infrastructure.

### 3. 🔄 Application Modernization

Organizations can gradually modernize applications without immediately migrating every workload from virtual machines to containers.

### 4. 💾 Persistent Storage

OpenShift Data Foundation provides persistent storage capabilities for virtual machine disks and application workloads.

### 5. 🛡️ High Availability

Virtualization and storage capabilities help organizations build resilient infrastructure and improve workload availability.

### 6. 💰 Cost Optimization

Converged infrastructure can reduce the operational complexity and cost associated with maintaining separate virtualization and container platforms.

---

## 📈 Key Learning Outcomes

After completing this lab, I gained practical knowledge of:

- OpenShift Virtualization installation and configuration.
- HyperConverged cluster deployment.
- Fedora and Windows VM creation.
- Kubernetes-native virtualization using KubeVirt.
- OpenShift Data Foundation integration.
- Persistent block storage management.
- Virtual machine storage snapshots.
- Monitoring and alerting configuration.
- VM live migration.
- High availability concepts.
- Enterprise virtualization administration.

---

## 🌐 Real-World Applications

The skills developed in this lab are applicable to:

| Use Case | Application |
|---|---|
| Hybrid Cloud | Running VMs and containers together |
| Application Modernization | Gradual migration of legacy workloads |
| Development Environments | Providing VM and container resources |
| Disaster Recovery | Implementing VM backup and recovery |
| Enterprise Infrastructure | Managing production virtualization |
| Compliance | Supporting controlled VM configurations |
| Infrastructure Automation | Automating VM provisioning |

---

## 🚀 Next Steps

To further improve OpenShift Virtualization and storage management skills:

- 📦 Explore VM Templates for standardized deployments.
- 🔐 Implement Network Policies for VM security.
- 💾 Configure VM backup and restore procedures.
- 🏢 Implement multi-tenancy and resource quotas.
- ⚙️ Integrate VM provisioning with CI/CD pipelines.
- 📊 Explore advanced monitoring and observability.
- 🔄 Practice VM migration and disaster recovery scenarios.

---

## 🏆 Certification Relevance

This lab supports preparation for the:

**Enterprise Kubernetes Storage with Red Hat OpenShift Data Foundation**

Certification learning path.

It provides practical exposure to:

- OpenShift Data Foundation storage integration.
- Persistent storage for virtual machines.
- Storage classes and volume management.
- Storage snapshots and data protection.
- OpenShift Virtualization.
- Enterprise workload availability.
- Monitoring and storage administration.

These skills are valuable for professionals working with enterprise Kubernetes, cloud infrastructure, virtualization, and storage platforms.

---

## 🎓 Conclusion

Successfully completed **Lab 12: Create and Manage Virtual Machines with OpenShift Data Foundation**.

Throughout this comprehensive hands-on lab, I gained practical experience installing OpenShift Virtualization, configuring HyperConverged infrastructure, creating Fedora and Windows virtual machines, and integrating persistent block storage using OpenShift Data Foundation.

I also explored advanced virtualization operations, including storage snapshots, monitoring and alerting, live migration, and high availability.

This lab strengthened my understanding of converged infrastructure, Kubernetes-native virtualization, enterprise storage management, and hybrid cloud environments.

The knowledge gained will help me design, deploy, and manage modern enterprise infrastructure where traditional virtual machines and cloud-native applications operate together.

**🚀 Learn | Build | Automate | Innovate**

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer & Linux Administrator

- 🐙 GitHub: [msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags & Technologies

`RedHat` `OpenShift` `OpenShiftVirtualization` `OpenShiftDataFoundation` `ODF` `Kubernetes` `KubeVirt` `VirtualMachines` `Fedora` `WindowsServer` `HyperConverged` `Virtualization` `PersistentStorage` `StorageClass` `PersistentVolume` `VolumeSnapshots` `LiveMigration` `HighAvailability` `Prometheus` `Grafana` `Alertmanager` `DevOps` `CloudComputing` `HybridCloud` `EnterpriseStorage`
