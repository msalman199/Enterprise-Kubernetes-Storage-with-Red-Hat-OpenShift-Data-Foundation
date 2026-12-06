# 📊 OpenShift Data Foundation – Ceph Storage Performance Monitoring and Tuning

![Red Hat OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![ODF](https://img.shields.io/badge/OpenShift-Data%20Foundation-blue?style=for-the-badge)
![Ceph](https://img.shields.io/badge/Ceph-Storage-red?style=for-the-badge)
![Prometheus](https://img.shields.io/badge/Prometheus-Monitoring-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-Dashboards-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![FIO](https://img.shields.io/badge/FIO-Performance%20Benchmarking-green?style=for-the-badge)

## 📌 Project Overview

This hands-on lab focuses on monitoring, benchmarking, and optimizing **Ceph storage performance** in a Red Hat OpenShift Data Foundation (ODF) environment.

The project integrates Prometheus and Grafana to collect, query, visualize, and analyze real Ceph storage metrics. It also uses FIO (Flexible I/O Tester) to generate reproducible storage workloads against Ceph RBD volumes.

The lab applies a set of Ceph, StorageClass, and client-cache tuning changes and validates their impact through identical before-and-after FIO benchmark tests.

Finally, the results are collected into a timestamped performance report, providing a structured approach to storage performance analysis.

## 🎯 Objectives

- 📊 Configure Prometheus to monitor Ceph storage metrics.
- 📈 Integrate Grafana for storage performance visualization.
- 🔍 Analyze Ceph metrics using PromQL queries.
- 💾 Monitor Ceph RBD storage performance.
- ⚙️ Generate reproducible storage workloads using FIO.
- 🚀 Apply Ceph and StorageClass performance tuning.
- 🔧 Configure client-cache optimization settings.
- 📉 Compare original and tuned storage performance.
- 📋 Capture before-and-after performance snapshots.
- 📝 Generate timestamped performance reports.
- 🧪 Validate tuning changes through repeatable benchmarking.

## 🏗️ Architecture

```text
                 OpenShift Cluster
                        |
             OpenShift Data Foundation
                        |
                   Ceph Cluster
                        |
              +---------+---------+
              |                   |
           Ceph RBD           Ceph Metrics
              |                   |
        Persistent Volumes         |
              |                   |
         FIO Workloads             |
              |                   |
              +---------+---------+
                        |
                   Prometheus
                        |
                   PromQL Queries
                        |
                     Grafana
                        |
                Performance Dashboard
                        |
             Storage Performance Analysis
                        |
                Ceph / StorageClass
                  Tuning Changes
                        |
                Benchmark Comparison
                        |
             Timestamped Performance Report
```

## 🛠️ Technologies Used

- Red Hat OpenShift
- OpenShift Data Foundation (ODF)
- Ceph Distributed Storage
- Ceph RADOS Block Device (RBD)
- Prometheus
- Grafana
- PromQL
- FIO (Flexible I/O Tester)
- Kubernetes StorageClasses
- Persistent Volume Claims (PVCs)
- Linux
- Bash Scripting
- OpenShift CLI (`oc`)

## 📚 Lab Implementation

### 🔹 Task 1: Configure Prometheus for Ceph Monitoring

**Objective:** Monitor real Ceph storage metrics from the OpenShift Data Foundation cluster.

Prometheus collects time-series metrics that help administrators understand storage performance, cluster health, and resource utilization.

Key activities:

- Configured Prometheus monitoring for Ceph.
- Identified relevant Ceph metrics.
- Verified metric availability.
- Queried storage performance information.
- Correlated Prometheus metrics with Ceph cluster status.

Useful commands:

```bash
# Check Prometheus-related pods
oc get pods -A | grep -i prometheus

# Check monitoring services
oc get services -n openshift-monitoring

# Check ODF pods
oc get pods -n openshift-storage
```

Example PromQL queries:

```promql
# Monitor Ceph cluster health
ceph_health_status

# Monitor available storage capacity
ceph_cluster_total_bytes

# Monitor used storage capacity
ceph_cluster_total_used_bytes
```

> Metric availability and names depend on the installed Ceph and ODF versions and monitoring configuration. Verify the actual exposed metrics in Prometheus before using them in dashboards.

### 🔹 Task 2: Configure Grafana Dashboards

**Objective:** Visualize Ceph storage metrics through Grafana.

Grafana provides dashboards that help administrators analyze storage performance and identify potential bottlenecks.

Key activities:

- Configured Grafana monitoring.
- Connected the Prometheus data source.
- Created storage monitoring panels.
- Visualized Ceph cluster metrics.
- Analyzed performance trends.

Example dashboard metrics:

| Metric | Purpose |
|---|---|
| Cluster Health | Monitor overall Ceph health |
| Storage Capacity | Track total storage capacity |
| Used Capacity | Monitor consumed storage |
| Available Capacity | Track remaining storage |
| Read Operations | Analyze storage read activity |
| Write Operations | Analyze storage write activity |
| IOPS | Measure input/output operations |
| Latency | Analyze storage response time |
| Throughput | Monitor data transfer performance |

Example PromQL queries:

```promql
# Ceph cluster health
ceph_health_status

# Total storage capacity
ceph_cluster_total_bytes

# Used storage capacity
ceph_cluster_total_used_bytes

# Storage utilization percentage
100 *
ceph_cluster_total_used_bytes
/
ceph_cluster_total_bytes
```

### 🔹 Task 3: Analyze Ceph Cluster Status

**Objective:** Correlate Prometheus monitoring data with raw Ceph cluster information.

Ceph provides command-line tools for inspecting cluster health, placement groups, storage utilization, and daemon status.

Useful commands:

```bash
# Identify Ceph tools pod
oc get pods -n openshift-storage | grep rook-ceph-tools

# Check Ceph cluster status
oc exec -n openshift-storage <ceph-tools-pod> -- ceph status

# Display detailed cluster health
oc exec -n openshift-storage <ceph-tools-pod> -- ceph health detail

# Check OSD status
oc exec -n openshift-storage <ceph-tools-pod> -- ceph osd status

# Check cluster utilization
oc exec -n openshift-storage <ceph-tools-pod> -- ceph df
```

Key information analyzed:

- Overall cluster health.
- OSD availability.
- Placement group status.
- Storage utilization.
- Cluster capacity.
- Performance-related warnings.

**Important:** The Ceph tools pod name can change after restarts or upgrades. Always retrieve its current name rather than relying on a hard-coded pod name.

### 🔹 Task 4: Generate Storage Workloads Using FIO

**Objective:** Benchmark Ceph RBD storage performance using reproducible synthetic workloads.

FIO is a flexible benchmarking tool used to generate different types of storage workloads.

It helps evaluate:

- Read performance.
- Write performance.
- Random I/O operations.
- Sequential I/O operations.
- IOPS.
- Throughput.
- Latency.

Example FIO command:

```bash
fio --name=ceph-storage-test \
    --filename=/mnt/data/testfile \
    --size=1G \
    --rw=randrw \
    --rwmixread=70 \
    --bs=4k \
    --iodepth=16 \
    --numjobs=4 \
    --runtime=60 \
    --time_based \
    --group_reporting
```

Example benchmark output metrics:

| Metric | Description |
|---|---|
| Read IOPS | Number of read operations per second |
| Write IOPS | Number of write operations per second |
| Read Bandwidth | Read throughput |
| Write Bandwidth | Write throughput |
| Average Latency | Average I/O response time |
| P95 Latency | 95th percentile response time |
| P99 Latency | 99th percentile response time |

**Important:** Run benchmarks against dedicated test PVCs. Use the same FIO parameters, test size, runtime, and workload conditions for both baseline and tuned tests.

### 🔹 Task 5: Configure Ceph Storage Performance Tuning

**Objective:** Apply performance optimization changes to the Ceph storage environment.

The lab applied a concrete set of Ceph tuning changes to improve storage performance.

Key activities:

- Reviewed Ceph cluster configuration.
- Identified relevant storage performance settings.
- Applied selected Ceph tuning parameters.
- Evaluated storage behavior after configuration changes.
- Verified cluster health after tuning.

Useful commands:

```bash
# Inspect Ceph configuration
ceph config dump

# Inspect a specific configuration option
ceph config get <daemon-or-type> <option>

# Review Ceph cluster health
ceph health detail

# Check OSD status
ceph osd status
```

> In OpenShift Data Foundation, use supported Red Hat and Rook-Ceph configuration mechanisms. Avoid changing operator-managed Ceph settings directly unless the documented procedure supports it. An unsupported configuration change can be overwritten or affect cluster stability.

### 🔹 Task 6: Optimize StorageClass and Client-Cache Settings

**Objective:** Apply storage configuration and client-cache tuning changes.

StorageClass configuration influences how persistent volumes are provisioned and accessed.

Client-cache behavior can also affect storage performance depending on workload patterns and application requirements.

Key activities:

- Reviewed the original StorageClass.
- Applied selected StorageClass tuning changes.
- Adjusted supported client-cache settings.
- Compared original and tuned configurations.
- Verified that storage workloads remained functional.

Inspect available StorageClasses:

```bash
oc get storageclass
```

Describe a StorageClass:

```bash
oc describe storageclass <storageclass-name>
```

Inspect persistent volume claims:

```bash
oc get pvc -A
```

Example StorageClass inspection:

```bash
oc get storageclass <storageclass-name> -o yaml
```

**Important:** Existing PVCs do not necessarily inherit changes made to a StorageClass afterward. For a fair comparison, provision separate test PVCs using the original and tuned StorageClasses.

### 🔹 Task 7: Perform Before-and-After FIO Benchmarking

**Objective:** Validate performance tuning changes using identical workloads.

The lab executed the same FIO workload against:

1. The original storage configuration.
2. The newly tuned storage configuration.

This comparison helps identify the impact of configuration changes.

#### Baseline Benchmark

- Used the original StorageClass.
- Provisioned a Ceph RBD volume.
- Mounted the volume into the test workload.
- Executed the FIO benchmark.
- Captured performance results.

#### Tuned Benchmark

- Used the newly tuned StorageClass.
- Provisioned a separate Ceph RBD volume.
- Applied the same test conditions.
- Executed the identical FIO benchmark.
- Captured the updated results.

Example comparison:

| Performance Metric | Original Storage | Tuned Storage |
|---|---|---|
| Read IOPS | Baseline result | Tuned result |
| Write IOPS | Baseline result | Tuned result |
| Read Throughput | Baseline result | Tuned result |
| Write Throughput | Baseline result | Tuned result |
| Average Latency | Baseline result | Tuned result |
| P95 Latency | Baseline result | Tuned result |
| P99 Latency | Baseline result | Tuned result |

**Note:** Actual performance values should be taken from your FIO output. No improvement percentage is assumed here.

### 🔹 Task 8: Capture Performance Snapshots

**Objective:** Record storage metrics before and after tuning.

Performance snapshots provide a reference for evaluating the impact of configuration changes.

Key activities:

- Captured the original storage performance state.
- Recorded Ceph cluster metrics.
- Captured tuned storage performance.
- Compared monitoring data.
- Organized benchmark results.

Example snapshot commands:

```bash
# Capture current Ceph status
ceph status > ceph-status-before.txt

# Capture storage utilization
ceph df > ceph-df-before.txt
```

After tuning:

```bash
# Capture updated Ceph status
ceph status > ceph-status-after.txt

# Capture updated storage utilization
ceph df > ceph-df-after.txt
```

Use equivalent snapshots for the tuned environment, ensuring timestamps and test configurations are recorded.

### 🔹 Task 9: Generate Timestamped Performance Reports

**Objective:** Assemble benchmark and monitoring results into a single performance report.

The lab used shell scripting to collect before-and-after results and generate a timestamped report.

Key activities:

- Collected benchmark output.
- Captured Ceph status information.
- Recorded before-and-after metrics.
- Used shell variables in report-generation scripts.
- Handled variable substitution inside heredocs.
- Generated a consolidated timestamped report.

Example Bash report:

```bash
#!/bin/bash

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT="ceph-performance-report-${TIMESTAMP}.txt"

{
    echo "======================================"
    echo " Ceph Storage Performance Report"
    echo "======================================"
    echo "Generated: $(date)"
    echo

    echo "========== BEFORE TUNING =========="
    cat ceph-status-before.txt
    cat ceph-df-before.txt
    echo

    echo "========== AFTER TUNING =========="
    cat ceph-status-after.txt
    cat ceph-df-after.txt
    echo

    echo "========== FIO RESULTS =========="
    echo "Baseline and tuned FIO results should be included here."
} > "$REPORT"

echo "Performance report generated: $REPORT"
```

Example execution:

```bash
chmod +x generate-report.sh
./generate-report.sh
```

**Expected Outcome:**

A single timestamped report containing the collected before-and-after Ceph performance information.

## 📊 Performance Analysis

The most important performance metrics to evaluate include:

| Metric | What It Measures | Why It Matters |
|---|---|---|
| IOPS | I/O operations per second | Measures operation rate |
| Throughput | Data transferred per second | Measures storage bandwidth |
| Latency | Time required to complete an I/O | Indicates storage responsiveness |
| P95 Latency | 95th percentile response time | Helps identify slower operations |
| P99 Latency | 99th percentile response time | Highlights high-latency events |
| Read/Write Ratio | Distribution of read and write operations | Helps match workload characteristics |
| Cluster Health | Overall Ceph cluster condition | Helps identify infrastructure issues |
| Storage Utilization | Used versus available capacity | Helps prevent capacity-related problems |

### 📈 Performance Improvement Calculation

Use the following formulas to compare the original and tuned configurations.

**IOPS Improvement:**

```text
((Tuned IOPS - Original IOPS) / Original IOPS) × 100
```

**Throughput Improvement:**

```text
((Tuned Throughput - Original Throughput) / Original Throughput) × 100
```

**Latency Reduction:**

```text
((Original Latency - Tuned Latency) / Original Latency) × 100
```

A positive latency reduction means response time decreased.

## 🔍 Verification and Monitoring Commands

```bash
# Check OpenShift nodes
oc get nodes

# Check ODF pods
oc get pods -n openshift-storage

# Check StorageClasses
oc get storageclass

# Check PVCs
oc get pvc -A

# Check Ceph tools pods
oc get pods -n openshift-storage | grep rook-ceph-tools

# Check Ceph cluster health
ceph status

# Check Ceph storage capacity
ceph df

# Check Ceph OSD status
ceph osd status

# Inspect Ceph configuration
ceph config dump
```

Ceph commands should be executed from an authorized Ceph tools environment or through the documented OpenShift procedure.

## ⚠️ Troubleshooting

| Issue | Possible Cause | Recommended Solution |
|---|---|---|
| Prometheus metrics unavailable | Monitoring configuration or exporter issue | Verify metric targets and monitoring pods |
| Grafana dashboard empty | Incorrect Prometheus data source or query | Check data source and PromQL syntax |
| Ceph health warning | OSD, capacity, or placement group issue | Inspect `ceph health detail` |
| PVC remains Pending | StorageClass or provisioning problem | Inspect PVC events and storage provisioner |
| FIO benchmark fails | Incorrect mount path or volume permissions | Check PVC mount and workload configuration |
| Low IOPS | Workload or storage bottleneck | Review FIO parameters and Ceph metrics |
| High latency | Cluster contention or storage bottleneck | Correlate FIO results with Ceph performance metrics |
| Tuning has no measurable effect | Workload does not benefit from selected settings | Reassess configuration against representative workloads |
| Ceph tools pod changed | Pod restart or replacement | Retrieve the active pod name dynamically |
| Shell variables missing in report | Incorrect heredoc quoting or variable expansion | Review heredoc delimiter quoting and shell variables |

## 🏢 Enterprise Use Cases

### 1. Enterprise Storage Monitoring

Use Prometheus and Grafana to monitor storage health, utilization, and performance trends across production clusters.

### 2. Cloud-Native Application Optimization

Benchmark persistent storage to understand application I/O requirements and identify storage bottlenecks.

### 3. Database Performance Management

Evaluate storage behavior for database workloads that depend on predictable IOPS and low latency.

### 4. DevOps and SRE Operations

Establish repeatable performance tests and monitoring workflows to support reliability engineering.

### 5. Capacity Planning

Use historical monitoring data to understand storage utilization and plan infrastructure expansion.

## 🚀 Why This Lab Matters

Storage performance directly affects application responsiveness, infrastructure reliability, and user experience.

This lab demonstrates how to combine:

- 📊 **Prometheus:** Collect and query Ceph performance metrics.
- 📈 **Grafana:** Visualize storage health and performance trends.
- 💾 **Ceph RBD:** Provide persistent block storage for workloads.
- ⚙️ **FIO:** Generate reproducible storage benchmarks.
- 🔧 **Storage Tuning:** Apply and evaluate configuration changes.
- 🐚 **Bash Automation:** Collect metrics and generate reports.
- 📋 **Performance Analysis:** Compare baseline and tuned configurations.

These practices provide a repeatable foundation for storage performance management in enterprise OpenShift environments.

## 📈 Future Improvements

Explore these advanced storage performance topics:

- 📅 Schedule automated FIO benchmarking.
- 📊 Store historical benchmark results in Grafana.
- 🚨 Configure Prometheus alerting for storage latency and health.
- ⚙️ Automate performance reports using Bash or Ansible.
- 🔍 Monitor individual Ceph OSD performance.
- 📉 Track long-term IOPS, throughput, and latency trends.
- 🧪 Benchmark representative database and application workloads.
- 📦 Integrate performance validation into CI/CD workflows.
- 📈 Develop storage capacity and performance forecasting.

## 🎓 Skills Gained

After completing this lab, the following practical skills were developed:

- OpenShift Data Foundation performance monitoring.
- Ceph storage administration and performance analysis.
- Prometheus configuration and PromQL queries.
- Grafana dashboard monitoring.
- Ceph RBD performance benchmarking.
- FIO workload generation.
- StorageClass configuration and optimization.
- Ceph performance tuning concepts.
- Client-cache optimization concepts.
- Before-and-after performance comparison.
- Bash scripting and report automation.
- Enterprise storage troubleshooting.

## 🏁 Conclusion

Successfully completed a hands-on OpenShift Data Foundation performance monitoring and tuning lab.

Configured Prometheus and Grafana to monitor real Ceph storage metrics, generated reproducible FIO-based workloads against Ceph RBD volumes, and applied Ceph, StorageClass, and client-cache tuning changes.

Validated the configuration changes by executing identical benchmark workloads against the original and tuned storage classes, capturing before-and-after performance snapshots, and generating a consolidated timestamped performance report.

Also strengthened practical skills in PromQL monitoring, Ceph cluster analysis, dynamic identification of active manager pods, and Bash scripting with correct variable substitution inside heredocs.

This lab provides valuable experience in enterprise storage performance management, monitoring, benchmarking, troubleshooting, and optimization.

**Production Best Practice:** Schedule performance tests periodically, track historical results through Grafana, and validate tuning changes against representative application workloads before applying them cluster-wide.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**  
Cloud DevOps Engineer & Linux Administrator

- 🐙 GitHub: [github.com/msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

## 🏷️ Tags

`OpenShift` `OpenShiftDataFoundation` `ODF` `Ceph` `CephRBD` `Prometheus` `Grafana` `PromQL` `FIO` `StoragePerformance` `PerformanceTuning` `StorageMonitoring` `Kubernetes` `Linux` `BashScripting` `DevOps` `SRE` `CloudNative` `RedHat`
