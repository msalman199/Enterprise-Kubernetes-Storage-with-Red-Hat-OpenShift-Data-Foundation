<div align="center">

# 💾 Storage Health Monitoring with Prometheus & Grafana

### Node Exporter · Textfile Collector · Alerting Rules · Dashboard-as-Code

![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Observability](https://img.shields.io/badge/Observability-0A66C2?style=for-the-badge)
![Al Nafi](https://img.shields.io/badge/Al%20Nafi-Lab-1F8A70?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [📖 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🧠 Key Concepts](#-key-concepts)
- [🌍 Real-World Applications](#-real-world-applications)
- [🚀 Next Steps](#-next-steps)
- [🏁 Conclusion](#-conclusion)

---

## 📖 Overview

> 🖥️ **Lab Environment:** Al Nafi cloud machine (Linux) with Prometheus, Node Exporter, and Grafana.

In this lab, you build a complete **storage health monitoring stack** from the ground up. Prometheus scrapes metrics from Node Exporter, a custom textfile-collector script publishes additional inode-level metrics, alerting rules watch for disk space, I/O wait, and disk error conditions, and a provisioned Grafana dashboard visualizes everything in real time. The pipeline is then validated end to end by generating real disk load and watching an alert move through its states, rather than simply trusting a static configuration.

---

## 🏆 Key Accomplishments

By completing this lab, you:

- ✅ Configured **Prometheus** to scrape metrics from **Node Exporter**
- ✅ Published additional **inode-level metrics** with a custom **textfile-collector** script
- ✅ Authored **alerting rules** covering **disk space**, **I/O wait**, and **disk errors**
- ✅ Deployed a **provisioned Grafana dashboard** that visualizes the stack in real time
- ✅ Validated the pipeline end to end by generating **real disk load** and observing an alert move through its states

### 🛠️ Skills Practiced

| 🎯 Skill | 📝 Description |
|----------|----------------|
| 🔌 Exporter Configuration | Scraping Node Exporter and extending it with a custom textfile-collector script |
| 📐 PromQL Rule Authoring | Writing alerting rules for disk space, I/O wait, and disk errors |
| 📦 Dashboard-as-Code Provisioning | Deploying a Grafana dashboard through provisioning rather than manual setup |
| 🔬 Live Alert Verification | Generating real disk load to confirm alerts transition through their states |

---

## 🧠 Key Concepts

| 💡 Concept | 📘 Description |
|------------|----------------|
| **Node Exporter** | Exporter that exposes host-level metrics, including disk and I/O statistics, for Prometheus to scrape |
| **Textfile Collector** | Node Exporter mechanism for publishing custom metrics written by a script, used here for inode-level metrics |
| **Inode Metrics** | Additional storage-health metrics published by the custom script alongside the standard disk metrics |
| **Alerting Rule** | A PromQL-based rule that Prometheus evaluates to raise alerts on disk space, I/O wait, and disk errors |
| **Alert States** | The stages an alert moves through, which you observed live by generating real disk load |
| **Dashboard-as-Code Provisioning** | Defining Grafana dashboards through provisioning so they are deployed reproducibly |
| **Recording Rules** | Precomputed PromQL expressions that reduce query load on long time ranges (suggested next step) |
| **AlertManager** | Component that routes Prometheus alerts to channels such as email or Slack (suggested next step) |

---

## 🌍 Real-World Applications

The skills practiced in this lab (exporter configuration, PromQL rule authoring, dashboard-as-code provisioning, and live alert verification) are directly transferable to **production observability work**. Verifying alerts against real load, rather than trusting a static configuration, is the same discipline used to confirm that monitoring will actually catch storage problems before they cause outages.

---

## 🚀 Next Steps

- 📧 **Deploy AlertManager** to route these alerts to email or Slack
- 🐍 **Write a custom Prometheus exporter in Python** for an application-specific metric
- ⚡ **Extend the rule set with recording rules** to reduce query load on long time ranges

---

## 🏁 Conclusion

In this lab, you built a complete storage health monitoring stack from the ground up: Prometheus scraping metrics from Node Exporter, a custom textfile-collector script publishing additional inode-level metrics, a set of alerting rules covering disk space, I/O wait, and disk errors, and a provisioned Grafana dashboard visualizing all of it in real time. You also validated the pipeline end to end by generating real disk load and observing an alert move through its states rather than just trusting a static configuration. The skills practiced here — exporter configuration, PromQL rule authoring, dashboard-as-code provisioning, and live alert verification — are directly transferable to production observability work. As a next step, consider deploying AlertManager to route these alerts to email or Slack, writing a custom Prometheus exporter in Python for an application-specific metric, or extending the rule set with recording rules to reduce query load on long time ranges.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Powered%20by-Al%20Nafi-1F8A70?style=for-the-badge)

**Happy Monitoring! 💾📊**

</div>
