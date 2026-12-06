# 🔐 OpenShift Data Foundation Security with RBAC and SELinux

![OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift-Data%20Foundation-blue?style=for-the-badge)
![RBAC](https://img.shields.io/badge/RBAC-Access%20Control-green?style=for-the-badge)
![SELinux](https://img.shields.io/badge/SELinux-Security-red?style=for-the-badge&logo=linux&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Container%20Security-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)

## 📌 Project Overview

This hands-on lab focuses on implementing comprehensive security controls for **Red Hat OpenShift Data Foundation (ODF)** using Role-Based Access Control (RBAC), Security-Enhanced Linux (SELinux), security context configurations, Network Policies, and Pod Security Standards.

The lab demonstrates how to protect enterprise storage environments by managing user permissions, enforcing least-privilege access, isolating workloads, and validating security configurations.

By combining Kubernetes-native access controls with Linux security mechanisms, administrators can build a more secure and controlled storage environment for enterprise applications.

## 🎯 Objectives

- 🔐 Configure RBAC for OpenShift Data Foundation resources.
- 👥 Create custom roles for administrators, users, and viewers.
- ⚙️ Configure service accounts and role bindings.
- 🛡️ Understand SELinux security and its role in workload isolation.
- 🔒 Configure security contexts for storage workloads.
- 🌐 Implement Network Policies for storage isolation.
- 📋 Apply and validate Pod Security Standards.
- 🧪 Test access permissions and security policy enforcement.
- 🔍 Perform security audits and troubleshoot configuration issues.

## 🏗️ Security Architecture

```text
                OpenShift Cluster
                       |
             OpenShift Data Foundation
                       |
             +---------+---------+
             |                   |
           RBAC                SELinux
             |                   |
      +------+------+      +-----+------+
      |      |      |      |            |
    Admin  User  Viewer  Security    Workload
                          Contexts   Isolation
             |                   |
       Service Accounts    Pod Security
       Role Bindings       Standards
             |                   |
             +---------+---------+
                       |
                Network Policies
                       |
               Secure Storage
                 Workloads
                       |
               Security Auditing
```

## 🛠️ Technologies Used

- Red Hat OpenShift
- OpenShift Data Foundation (ODF)
- Kubernetes
- Role-Based Access Control (RBAC)
- Security-Enhanced Linux (SELinux)
- Security Context Constraints (SCC)
- Service Accounts
- RoleBindings and ClusterRoleBindings
- Network Policies
- Pod Security Standards
- OpenShift CLI (`oc`)
- Linux command-line utilities

## 📚 Lab Implementation

### 🔹 Task 1: Configure RBAC for Storage Access

**Objective:** Control access to OpenShift Data Foundation resources through custom roles and permissions.

RBAC allows administrators to assign permissions according to user responsibilities.

The lab implemented three access levels:

| Role | Access Level | Responsibilities |
|---|---|---|
| Admin | Administrative | Manage authorized storage resources and configurations |
| User | Standard | Access and use permitted storage resources |
| Viewer | Read-only | View resources and inspect configurations |

#### Key Activities

- Created custom roles for different storage access levels.
- Defined permissions for storage-related resources.
- Assigned roles to users and service accounts.
- Tested permissions to verify access restrictions.

Example: Inspect available roles.

```bash
oc get roles -n openshift-storage
oc get clusterroles
```

Inspect role bindings:

```bash
oc get rolebindings -n openshift-storage
oc get clusterrolebindings
```

Check a user's permissions:

```bash
oc auth can-i get pods -n openshift-storage
oc auth can-i create pods -n openshift-storage
```

### 🔹 Task 2: Configure Service Accounts and User Bindings

**Objective:** Provide controlled identities for applications and users accessing storage resources.

Service accounts allow workloads to interact with Kubernetes and OpenShift APIs using assigned permissions.

Example service account:

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: storage-app
  namespace: openshift-storage
```

Apply the configuration:

```bash
oc apply -f storage-service-account.yaml
```

Verify the service account:

```bash
oc get serviceaccounts -n openshift-storage
```

Example RoleBinding:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: storage-viewer-binding
  namespace: openshift-storage
subjects:
  - kind: ServiceAccount
    name: storage-app
    namespace: openshift-storage
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: storage-viewer
```

Apply and verify:

```bash
oc apply -f storage-viewer-binding.yaml
oc get rolebindings -n openshift-storage
```

### 🔹 Task 3: Configure SELinux Security for Storage Workloads

**Objective:** Understand and apply SELinux security mechanisms to help isolate storage workloads.

SELinux provides mandatory access control for Linux systems. It helps restrict processes and containers to authorized operations based on security policies.

Key concepts:

- **Security Context:** Defines security-related attributes for a container or pod.
- **SELinux Label:** Identifies the security domain and type associated with a process or resource.
- **Mandatory Access Control:** Enforces access restrictions independently of traditional user permissions.
- **Process Isolation:** Helps prevent unauthorized access between workloads.

Check SELinux status on a node where you have authorized access:

```bash
getenforce
sestatus
```

Inspect SELinux contexts:

```bash
ls -Z
ps -eZ
```

> OpenShift manages SELinux labels and container security through its platform configuration. Avoid manually changing SELinux labels on ODF-managed storage paths or nodes unless following an approved Red Hat procedure.

### 🔹 Task 4: Configure Security Contexts and SCC

**Objective:** Enforce security requirements for storage workloads.

OpenShift uses Security Context Constraints (SCC) to control the permissions and security settings available to pods.

Security-related settings can include:

- Running containers as non-root users.
- Restricting privileged containers.
- Controlling Linux capabilities.
- Restricting host access.
- Applying SELinux context requirements.
- Controlling privilege escalation.

Inspect available SCC resources:

```bash
oc get scc
```

Describe a security context constraint:

```bash
oc describe scc restricted-v2
```

Inspect pod security configuration:

```bash
oc get pods -n openshift-storage -o wide
```

Example pod security context:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secure-storage-app
  namespace: storage-apps
spec:
  securityContext:
    runAsNonRoot: true
    seccompProfile:
      type: RuntimeDefault
  containers:
    - name: application
      image: registry.access.redhat.com/ubi9/ubi-minimal
      command: ["sleep", "3600"]
      securityContext:
        allowPrivilegeEscalation: false
        capabilities:
          drop:
            - ALL
```

**Important:** This is a generic example. The image, namespace, user ID, volume permissions, and SCC requirements must be adjusted for the actual application. ODF components may require platform-managed privileges and should not be forced into restrictive settings without checking vendor support.

### 🔹 Task 5: Implement Network Policies for Storage Isolation

**Objective:** Restrict network communication between workloads and improve storage security.

Network Policies define which pods can communicate with selected workloads.

Example Network Policy:

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: storage-workload-isolation
  namespace: storage-apps
spec:
  podSelector:
    matchLabels:
      app: storage-client
  policyTypes:
    - Ingress
    - Egress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: authorized-client
  egress:
    - to:
        - podSelector:
            matchLabels:
              app: authorized-database
```

Apply the policy:

```bash
oc apply -f storage-network-policy.yaml
```

Verify configured policies:

```bash
oc get networkpolicy -n storage-apps
oc describe networkpolicy storage-workload-isolation -n storage-apps
```

**Important:** This example is illustrative. Production ODF network policies must preserve required communication between storage components, monitoring services, and cluster infrastructure. Validate the required ports and traffic flows before enforcing isolation.

### 🔹 Task 6: Apply and Validate Pod Security Standards

**Objective:** Enforce security requirements for application workloads.

Pod Security Standards provide security profiles for Kubernetes workloads.

Common profiles include:

| Profile | Description |
|---|---|
| Privileged | Least restrictive; permits broad workload permissions |
| Baseline | Prevents known privilege escalations |
| Restricted | Applies stronger security requirements |

Example: Apply the restricted enforcement profile to an application namespace.

```bash
oc label namespace storage-apps \
  pod-security.kubernetes.io/enforce=restricted \
  --overwrite
```

Inspect namespace labels:

```bash
oc get namespace storage-apps --show-labels
```

> Apply Pod Security Standards carefully. OpenShift system and ODF namespaces may require platform-specific permissions and should not be modified indiscriminately.

### 🔹 Task 7: Validate Security Policies and Access Controls

**Objective:** Confirm that RBAC, SELinux, security contexts, and network policies are working as expected.

Validation activities:

- Tested administrator, user, and viewer permissions.
- Verified service account access.
- Checked workload security configurations.
- Inspected SELinux contexts.
- Reviewed Network Policy configurations.
- Tested compliant and non-compliant workload behavior.
- Audited security settings and investigated configuration issues.

Useful commands:

```bash
# Check ODF pods
oc get pods -n openshift-storage

# Check storage-related resources
oc get all -n openshift-storage

# Check RBAC roles
oc get roles -n openshift-storage

# Check role bindings
oc get rolebindings -n openshift-storage

# Check service accounts
oc get serviceaccounts -n openshift-storage

# Check security context constraints
oc get scc

# Check network policies
oc get networkpolicies -A

# Check recent events
oc get events -A --sort-by=.metadata.creationTimestamp
```

Check permissions:

```bash
oc auth can-i list pods -n openshift-storage
oc auth can-i create pods -n openshift-storage
oc auth can-i delete pvc -n openshift-storage
```

## 🔍 Security Validation Summary

| Security Component | Validation | Expected Result |
|---|---|---|
| RBAC Admin | Test authorized administrative operations | Permitted operations succeed |
| RBAC User | Test standard storage permissions | Only assigned permissions work |
| RBAC Viewer | Test read-only access | Viewing allowed; unauthorized changes denied |
| Service Accounts | Verify assigned permissions | Access follows role bindings |
| SELinux | Inspect security labels and contexts | Expected labels and enforcement are present |
| SCC | Inspect workload security requirements | Pods follow assigned constraints |
| Network Policies | Review permitted and restricted traffic | Traffic follows configured policy |
| Pod Security | Deploy compliant and non-compliant workloads | Enforcement behaves as configured |

## ⚠️ Troubleshooting

| Issue | Possible Cause | Recommended Solution |
|---|---|---|
| Permission denied | Missing RBAC permissions | Inspect Roles and RoleBindings |
| Service account cannot access resources | Incorrect or missing binding | Verify service account and RoleBinding |
| Pod rejected by SCC | Workload violates security requirements | Inspect SCC and pod security context |
| SELinux access denied | Incorrect or unsupported security context | Review SELinux labels and audit logs |
| Application communication blocked | Network Policy restrictions | Review selectors and required traffic |
| Pod rejected by security policy | Pod violates enforced security standards | Inspect pod configuration and namespace labels |
| ODF workload unavailable | Storage component configuration or connectivity issue | Inspect ODF pods, events, and operator status |

Useful troubleshooting commands:

```bash
# Inspect a pod
oc describe pod <pod-name> -n <namespace>

# Inspect namespace events
oc get events -n <namespace> \
  --sort-by=.metadata.creationTimestamp

# Check pod logs
oc logs <pod-name> -n <namespace>

# Inspect SCC
oc describe scc <scc-name>

# Check user permissions
oc auth can-i --list -n <namespace>

# Inspect node SELinux status (authorized node access)
getenforce
sestatus
```

## 🏢 Enterprise Use Cases

### 1. Financial Services
Protect sensitive financial records through granular storage permissions and workload isolation.

### 2. Healthcare Environments
Restrict access to sensitive healthcare information and apply security controls to storage workloads.

### 3. Enterprise Cloud Platforms
Enforce consistent access policies across development, staging, and production environments.

### 4. DevSecOps Environments
Integrate security validation into deployment workflows to identify misconfigurations before production.

### 5. Compliance and Governance
Support enterprise security requirements through access control, security auditing, and workload isolation.

## 🚀 Why This Lab Matters

Enterprise storage environments require more than basic authentication. They need multiple layers of security to protect sensitive information.

This lab demonstrates how to combine:

- 🔐 **RBAC:** Control who can access and manage storage resources.
- 🛡️ **SELinux:** Enforce mandatory access controls at the Linux level.
- ⚙️ **Security Contexts and SCC:** Restrict workload privileges.
- 🌐 **Network Policies:** Isolate storage-related workloads.
- 📋 **Pod Security Standards:** Enforce secure workload configurations.
- 🔍 **Security Auditing:** Validate access permissions and policy enforcement.

Together, these mechanisms support a defense-in-depth approach to protecting enterprise Kubernetes storage environments.

## 📈 Future Improvements

Explore advanced security topics to strengthen your OpenShift Data Foundation environment:

- 🔑 Integrate external identity providers and centralized authentication.
- 📊 Configure monitoring and alerting for security events.
- 📝 Implement centralized audit logging and security reporting.
- 🔐 Integrate external key management solutions.
- 🛡️ Implement advanced network segmentation.
- ⚙️ Automate RBAC configuration using Ansible.
- 🚨 Integrate security scanning into CI/CD pipelines.
- 📦 Develop automated security compliance checks.

## 🎓 Skills Gained

By completing this lab, the following practical skills were developed:

- OpenShift Data Foundation security management.
- Kubernetes Role-Based Access Control.
- Custom roles and role bindings.
- Service account management.
- SELinux security fundamentals.
- OpenShift Security Context Constraints.
- Container and pod security contexts.
- Kubernetes Network Policies.
- Pod Security Standards.
- Security validation and troubleshooting.
- Enterprise storage access management.

## 🏁 Conclusion

Successfully completed a hands-on security lab focused on protecting OpenShift Data Foundation through RBAC and SELinux.

Configured custom storage access roles for administrators, users, and viewers; implemented service accounts and user bindings; and explored security contexts, workload isolation, Network Policies, and Pod Security Standards.

Validated the security configuration through permission testing, policy enforcement, and security auditing.

These skills are essential for managing secure enterprise Kubernetes storage environments, enforcing least-privilege access, protecting sensitive data, and maintaining compliance with organizational security requirements.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**  
Cloud DevOps Engineer & Linux Administrator

- 🐙 GitHub: [github.com/msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags

`OpenShift` `OpenShiftDataFoundation` `ODF` `Kubernetes` `RBAC` `SELinux` `SecurityContextConstraints` `SCC` `NetworkPolicies` `PodSecurityStandards` `DevSecOps` `CloudSecurity` `StorageSecurity` `LinuxSecurity` `RedHat` `EnterpriseKubernetes`
