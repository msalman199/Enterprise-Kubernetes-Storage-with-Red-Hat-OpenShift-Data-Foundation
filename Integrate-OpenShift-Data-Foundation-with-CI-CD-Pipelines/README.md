<div align="center">

# 🔁 Jenkins CI/CD Pipelines with OpenShift Data Foundation Storage

### Provision, Deploy, Validate, and Roll Back Stateful Workloads on ODF-Backed Storage

![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=for-the-badge&logo=jenkins&logoColor=white)
![OpenShift](https://img.shields.io/badge/OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift_Data_Foundation-EE0000?style=for-the-badge&logo=redhat&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Pipeline-4CAF50?style=for-the-badge&logo=jenkins&logoColor=white)

</div>

---

## 📑 Table of Contents

- [📖 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🔑 Key Concepts](#-key-concepts)
- [🧹 Cleanup Before Moving On](#-cleanup-before-moving-on)
- [🌍 Real-World Applications](#-real-world-applications)
- [🚀 Next Steps](#-next-steps)
- [🏁 Conclusion](#-conclusion)

---

## 📖 Overview

In this lab, you built **three progressively more complete Jenkins pipelines** that integrate **OpenShift Data Foundation (ODF)** storage into a CI/CD workflow. Each pipeline adds a layer of capability on top of the previous one, moving from isolated storage provisioning to a fully parameterized, multi-environment delivery process.

| 🧩 Pipeline | 🎯 Purpose |
|-------------|-----------|
| **Pipeline 1** | Provisions and validates a PVC in isolation |
| **Pipeline 2** | Deploys a stateful application against that storage and verifies data can be written |
| **Pipeline 3** | Adds multi-environment parameterization, mount-level validation, a post-deployment health check, automatic rollback on failure, and environment-aware cleanup |

> 💡 **Lab Environment:** Throughout the lab you verified storage class and PVC state directly with `oc`, confirming that pipeline logic matches actual cluster state rather than trusting pipeline output alone.

---

## 🏆 Key Accomplishments

- ✅ Built a Jenkins pipeline that **provisions and validates a PVC** in isolation
- ✅ Built a pipeline that **deploys a stateful application** against ODF storage and **verifies data can be written**
- ✅ Added **multi-environment parameterization** to a single pipeline
- ✅ Implemented **mount-level validation** of the storage inside the running workload
- ✅ Added a **post-deployment health check**
- ✅ Implemented **automatic rollback on failure**
- ✅ Implemented **environment-aware cleanup**
- ✅ Verified **storage class and PVC state directly with `oc`**, confirming pipeline logic matches actual cluster state

---

## 🔑 Key Concepts

| 🧠 Concept | 📝 Description |
|-----------|----------------|
| **OpenShift Data Foundation (ODF)** | The storage layer integrated into the CI/CD workflow in this lab |
| **PersistentVolumeClaim (PVC)** | The storage request provisioned and validated by the pipelines |
| **Storage Class** | The class of storage verified directly with `oc` during the lab |
| **Stateful Application Deployment** | Deploying an application that depends on persistent storage and confirming data can be written |
| **Multi-Environment Parameterization** | Driving a single pipeline across environments through parameters |
| **Mount-Level Validation** | Confirming the storage is actually mounted in the deployed workload |
| **Post-Deployment Health Check** | A verification stage that runs after the deployment completes |
| **Automatic Rollback** | Reverting a deployment automatically when a stage fails |
| **Environment-Aware Cleanup** | Cleaning up resources according to the environment being targeted |
| **Cluster-State Verification** | Using `oc` to confirm pipeline results against actual cluster state |

---

## 🧹 Cleanup Before Moving On

> ⚠️ **Important:** Before moving on, make sure your cluster is left clean.

- 🗑️ Delete the `storage-staging` project as shown in **Subtask 3.2**
- 🔍 Confirm no `storage-demo` resources remain from **Tasks 1 and 2**

```bash
# 🗑️ Remove the storage-demo project if it is still present
oc delete project storage-demo
```

---

## 🌍 Real-World Applications

- 🏭 **Stateful workload delivery:** Automating the provisioning and validation of persistent storage as part of application deployment pipelines
- 🔀 **Multi-environment promotion:** Using one parameterized pipeline across environments instead of duplicating pipeline logic
- 🛡️ **Safer releases:** Health checks and automatic rollback reduce the impact of failed deployments
- ✔️ **Trustworthy automation:** Verifying actual cluster state with `oc` rather than relying on pipeline output alone

---

## 🚀 Next Steps

- 🔐 Extend the multi-environment pipeline with a real **`prod` configuration guarded by manual approval**
- 📊 Add **automated storage capacity alerts**
- 🔗 Wire these pipelines into a **Git-triggered webhook** for true continuous deployment

---

## 🏁 Conclusion

In this lab, you built three progressively more complete Jenkins pipelines that integrate OpenShift Data Foundation storage into a CI/CD workflow: one that provisions and validates a PVC in isolation, one that deploys a stateful application against that storage and verifies data can be written, and one that adds multi-environment parameterization, mount-level validation, a post-deployment health check, automatic rollback on failure, and environment-aware cleanup. Along the way you practiced verifying storage class and PVC state directly with `oc`, confirming that pipeline logic matches actual cluster state rather than trusting pipeline output alone.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al_Nafi-Cybersecurity_Education-0A66C2?style=for-the-badge)

**Made with ❤️ by [Al Nafi](https://alnafi.com)**

</div>
