# 🔐 Kubernetes Storage Security with OpenEBS and LUKS Encryption

![Kubernetes](https://img.shields.io/badge/Kubernetes-Storage%20Security-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![OpenEBS](https://img.shields.io/badge/OpenEBS-Storage-orange?style=for-the-badge)
![LUKS](https://img.shields.io/badge/LUKS-Encryption-green?style=for-the-badge)
![Linux](https://img.shields.io/badge/Linux-System%20Security-black?style=for-the-badge&logo=linux&logoColor=white)
![RBAC](https://img.shields.io/badge/RBAC-Access%20Control-blue?style=for-the-badge)
![Network Policies](https://img.shields.io/badge/Network-Policies-purple?style=for-the-badge)

## 📌 Project Overview

This hands-on lab focuses on securing persistent storage in Kubernetes using **OpenEBS and LUKS encryption**. It demonstrates how to protect sensitive data at rest while implementing multiple layers of Kubernetes security through Pod Security Standards, Role-Based Access Control (RBAC), Network Policies, and Resource Quotas.

The lab also validates security configurations by deploying compliant and non-compliant workloads and observing how Kubernetes enforces the defined policies.

The goal is to understand how enterprise Kubernetes environments can protect persistent data, restrict unauthorized access, control network communication, and prevent excessive resource consumption.

## 🎯 Objectives

- 🔐 Configure persistent volume encryption using LUKS.
- 💾 Integrate encrypted storage with OpenEBS.
- 🛡️ Implement Kubernetes Pod Security Standards.
- 👥 Configure Role-Based Access Control (RBAC).
- 🌐 Restrict workload communication using Network Policies.
- 📊 Configure Resource Quotas to control resource consumption.
- 🧪 Test security policies using compliant and non-compliant workloads.
- 🏢 Understand enterprise storage security and compliance requirements.

## 🏗️ Security Architecture

```text
                 Kubernetes Cluster
                         |
          +--------------+--------------+
          |              |              |
     Pod Security      RBAC       Resource Quotas
      Standards     Access Control   Resource Limits
          |              |              |
          +--------------+--------------+
                         |
                  Application Pods
                         |
                  Persistent Volumes
                         |
                      OpenEBS
                         |
                   LUKS Encryption
                         |
                  Encrypted Storage
                         |
                  Data at Rest
```

### 🔒 Security Layers

| Security Layer | Technology | Purpose |
|---|---|---|
| Storage Encryption | LUKS | Protects data at rest |
| Persistent Storage | OpenEBS | Provides Kubernetes storage |
| Pod Security | Pod Security Standards | Enforces workload security requirements |
| Access Control | RBAC | Restricts unauthorized access |
| Network Security | Network Policies | Controls pod-to-pod communication |
| Resource Management | Resource Quotas | Limits namespace resource consumption |

## 🛠️ Technologies Used

- Kubernetes
- OpenEBS
- Linux
- LUKS (Linux Unified Key Setup)
- Device Mapper
- Pod Security Standards (PSS)
- Role-Based Access Control (RBAC)
- Kubernetes Network Policies
- Resource Quotas
- YAML
- kubectl

## 📚 Lab Implementation

### 🔹 Task 1: Configure LUKS Encryption for Persistent Volumes

**Objective:** Protect persistent storage by encrypting data at rest.

Key activities:

- Prepare the storage device or volume for encryption.
- Configure LUKS encryption.
- Initialize and manage the encrypted storage device.
- Integrate the encrypted storage with the OpenEBS storage workflow.
- Verify that the persistent storage uses the intended encryption configuration.

**Important concepts:**

- LUKS provides disk-level encryption.
- Encryption protects stored data when the underlying storage is accessed without the required decryption credentials.
- Encryption keys must be protected and managed securely.

Example command to inspect block devices:

```bash
lsblk
```

Check LUKS device information:

```bash
sudo cryptsetup luksDump /dev/sdX
```

> ⚠️ Replace `/dev/sdX` with the correct lab device. LUKS initialization can destroy existing data. Never run encryption commands against a production disk without verified backups and explicit authorization.

### 🔹 Task 2: Implement Pod Security Standards

**Objective:** Enforce security requirements for Kubernetes workloads.

Pod Security Standards help prevent insecure container configurations.

Common security requirements include:

- Preventing privileged containers.
- Restricting privilege escalation.
- Avoiding unnecessary Linux capabilities.
- Requiring non-root execution where appropriate.
- Restricting host namespace access.

Example namespace configuration:

```bash
kubectl label namespace secure-apps \
  pod-security.kubernetes.io/enforce=restricted \
  --overwrite
```

Verify the namespace labels:

```bash
kubectl get namespace secure-apps --show-labels
```

### 🔹 Task 3: Configure Role-Based Access Control (RBAC)

**Objective:** Control access to Kubernetes resources.

RBAC defines which users and service accounts can perform specific actions within a cluster or namespace.

Core RBAC components:

- **Role:** Defines permissions within a namespace.
- **ClusterRole:** Defines cluster-wide or reusable permissions.
- **RoleBinding:** Assigns a Role or ClusterRole to a subject within a namespace.
- **ClusterRoleBinding:** Assigns cluster-level permissions.

Example Role:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: storage-reader
  namespace: secure-apps
rules:
  - apiGroups: [""]
    resources: ["persistentvolumeclaims", "pods"]
    verbs: ["get", "list", "watch"]
```

Apply the configuration:

```bash
kubectl apply -f storage-reader-role.yaml
```

Verify RBAC permissions:

```bash
kubectl get roles -n secure-apps
kubectl get rolebindings -n secure-apps
```

### 🔹 Task 4: Configure Kubernetes Network Policies

**Objective:** Restrict network communication between workloads.

Network Policies help control ingress and egress traffic for selected pods.

Example policy allowing ingress only from pods labeled `app=frontend`:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
  namespace: secure-apps
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: frontend
```

Apply the policy:

```bash
kubectl apply -f network-policy.yaml
```

Verify the policy:

```bash
kubectl get networkpolicies -n secure-apps
```

> Note: Network Policies require a network plugin that supports their enforcement. A policy object alone does not guarantee traffic isolation.

### 🔹 Task 5: Configure Resource Quotas

**Objective:** Prevent excessive resource consumption within Kubernetes namespaces.

Resource Quotas help administrators control the total resource usage of workloads.

Example ResourceQuota:

```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: storage-resource-quota
  namespace: secure-apps
spec:
  hard:
    requests.cpu: "2"
    requests.memory: 4Gi
    limits.cpu: "4"
    limits.memory: 8Gi
    persistentvolumeclaims: "10"
    requests.storage: 50Gi
```

Apply the quota:

```bash
kubectl apply -f resource-quota.yaml
```

Check quota usage:

```bash
kubectl describe resourcequota storage-resource-quota -n secure-apps
```

### 🔹 Task 6: Test Security Policy Enforcement

**Objective:** Validate security controls using compliant and non-compliant workloads.

Testing activities:

- Deploy a workload that follows the configured security requirements.
- Attempt to deploy a workload that violates the Pod Security Standards.
- Verify that unauthorized resource operations are denied by RBAC.
- Test permitted and restricted network communication.
- Attempt to exceed configured resource quotas.
- Review Kubernetes events and workload status.

Useful commands:

```bash
kubectl get pods -n secure-apps
kubectl get events -n secure-apps --sort-by=.metadata.creationTimestamp
kubectl describe pod <pod-name> -n secure-apps
kubectl auth can-i list persistentvolumeclaims -n secure-apps
```

**Expected results:**

| Test | Expected Behavior |
|---|---|
| Compliant workload | Allowed by configured Pod Security Standards |
| Non-compliant workload | Rejected when it violates enforced standards |
| Authorized user | Allowed to perform permitted operations |
| Unauthorized user | Denied restricted operations |
| Allowed network traffic | Permitted by Network Policy |
| Restricted network traffic | Blocked when policy enforcement applies |
| Resource quota exceeded | Additional resource allocation rejected |

## 🔍 Verification and Troubleshooting

Useful commands for checking the security configuration:

```bash
# Check Kubernetes nodes
kubectl get nodes

# Check OpenEBS components
kubectl get pods -A | grep -i openebs

# Check StorageClasses
kubectl get storageclass

# Check PersistentVolumeClaims
kubectl get pvc -A

# Check PersistentVolumes
kubectl get pv

# Check Network Policies
kubectl get networkpolicies -A

# Check Resource Quotas
kubectl get resourcequotas -A

# Check RBAC roles
kubectl get roles,rolebindings -A

# Check recent cluster events
kubectl get events -A --sort-by=.metadata.creationTimestamp
```

### ⚠️ Common Issues

| Issue | Possible Cause | Troubleshooting |
|---|---|---|
| PVC remains Pending | StorageClass or provisioning issue | Inspect PVC events and OpenEBS components |
| LUKS device unavailable | Incorrect device mapping or encryption setup | Inspect devices with `lsblk` and `cryptsetup` |
| Pod rejected | Pod Security Standards violation | Review pod security settings |
| Permission denied | Missing RBAC permissions | Inspect Roles and RoleBindings |
| Network traffic blocked | Network Policy restrictions | Review selectors and ingress/egress rules |
| Resource creation rejected | ResourceQuota exceeded | Inspect quota usage and limits |

## 🏢 Enterprise Use Cases

These security practices are important in enterprise Kubernetes environments.

### 1. Financial Services
Protect sensitive financial records using encryption and strict access controls.

### 2. Healthcare Systems
Secure patient information and restrict unauthorized access to persistent storage.

### 3. Cloud-Native Applications
Protect application databases, configuration data, and persistent workloads.

### 4. Enterprise DevOps Platforms
Apply consistent security policies across development, testing, and production environments.

### 5. Compliance and Governance
Support organizational security requirements through encryption, access restrictions, and resource governance.

## 🚀 Why This Lab Matters

Enterprise Kubernetes environments require multiple layers of security to protect sensitive data.

This lab demonstrates how to combine:

- 🔐 **Encryption:** Protect data stored on persistent volumes.
- 👥 **Access Control:** Restrict access to storage and Kubernetes resources.
- 🛡️ **Pod Security:** Prevent insecure workload configurations.
- 🌐 **Network Isolation:** Control communication between applications.
- 📊 **Resource Governance:** Prevent resource abuse and uncontrolled consumption.
- 🧪 **Policy Validation:** Test security configurations before production deployment.

Together, these controls provide defense in depth and help organizations reduce the risk of unauthorized access, data exposure, and resource misuse.

## 📈 Future Improvements and Next Steps

Explore these advanced Kubernetes storage security topics:

- 💾 Implement automated storage backup and disaster recovery policies.
- 📊 Configure monitoring and alerting for storage security events.
- 🔑 Integrate external Key Management Systems (KMS).
- 🛡️ Implement Data Loss Prevention (DLP) policies.
- 🔍 Configure audit logging for storage access and administrative operations.
- 🔐 Improve encryption key rotation and lifecycle management.
- 🚨 Integrate security monitoring tools into DevSecOps pipelines.

## 🎓 Skills Gained

After completing this lab, the following practical skills were developed:

- Kubernetes persistent storage security.
- OpenEBS storage management.
- LUKS encryption concepts and configuration.
- Kubernetes Pod Security Standards.
- Role-Based Access Control.
- Network Policy implementation.
- Resource Quota management.
- Security policy testing and validation.
- Enterprise Kubernetes security practices.

## 🏁 Conclusion

Successfully completed a hands-on Kubernetes storage security lab covering encrypted persistent volumes with OpenEBS and LUKS, along with comprehensive Kubernetes security policies.

Implemented and tested multiple security layers, including Pod Security Standards, RBAC, Network Policies, and Resource Quotas.

This lab strengthened practical knowledge of protecting data at rest, controlling access to storage resources, restricting network communication, and enforcing workload security policies.

These skills are valuable for building secure, reliable, and compliant enterprise Kubernetes environments.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**  
Cloud DevOps Engineer & Linux Administrator

- 🐙 GitHub: [github.com/msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags

`Kubernetes` `OpenEBS` `LUKS` `StorageSecurity` `PersistentVolumes` `ContainerSecurity` `RBAC` `PodSecurityStandards` `NetworkPolicies` `ResourceQuotas` `Linux` `DevSecOps` `CloudNative` `DataEncryption` `CloudSecurity`
