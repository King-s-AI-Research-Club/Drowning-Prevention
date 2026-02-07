# Underwater Drowning Detection

A computer vision project focused on enhancing public pool safety using side-wall mounted camera feeds. This system aims to provide an automated "second pair of eyes" for lifeguards by identifying distress patterns through pose analysis.

## The Concept

The core logic shifts away from simple motion detection to **Temporal Pose Stability**. By leveraging **YOLOv11** (or comparable pose models), the system monitors the relationship between a swimmer's keypoints over time.

### Detection Logic (Subject to Change)

* **Static Pose Analysis:** Tracking whether relative body points remain stationary in the water column for an atypical duration.
* **Visual Pre-processing:** Enhancing incoming video feeds to mitigate the clarity issues common in underwater public pool environments (bubbles, glare, and turbidity).
* **Escalation Pipeline:** * **Level 1 (Warning):** A yellow bounding box highlights a swimmer showing early signs of inactivity or lack of progression.
* **Level 2 (Critical):** If the state persists beyond a safety threshold, the system triggers a red alert for immediate intervention.



## Planned Architecture

The project is being designed with a modular approach to allow for easy pivoting as testing begins:

* **Inference Engine:** Utilizing YOLO-based architectures for high-speed pose estimation.
* **Processing Pipeline:** A flexible feed handler capable of processing recorded files for benchmarking or scaling to live RTSP streams.
* **Monitoring Interface:** A planned frontend dashboard intended for pool-deck use, allowing staff to view processed feeds in real-time.

## Current Objectives

* [ ] Develop the stability algorithm to differentiate between "floating" and "distress."
* [ ] Establish a performance benchmark using gathered test footage.
* [ ] Refine pre-processing filters to maintain high detection confidence in crowded public pools.
* [ ] Prototype a web-based UI for centralized monitoring.

---

> **Note:** This project is currently in the research and development phase. Logic, thresholds, and implementation details are subject to iterative changes based on testing results.

---