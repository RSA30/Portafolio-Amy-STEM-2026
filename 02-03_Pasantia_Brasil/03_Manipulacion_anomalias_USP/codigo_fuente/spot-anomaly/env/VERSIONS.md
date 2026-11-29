# Frozen environment

## Software
| Component | Version |
|---|---|
| OS | Ubuntu 22.04.5 LTS |
| Kernel | 6.8.0-138-generic |
| NVIDIA driver | 580.178.04 |
| Isaac Sim | 6.0.1-rc.7+release.42383.32955d8d.gl |
| Isaac Sim Python | 3.12.X |
| IsaacSim-ros_workspaces | tag IsaacSim-6.0.1 |
| ROS 2 | Humble |
| System Python (ROS 2) | 3.10.X |

## Hardware
| Component | Value |
|---|---|
| Platform | Shared KVM virtual machine, GPU via passthrough |
| GPU | NVIDIA RTX A2000 12GB |
| CPU | Intel Xeon w3-2435, 8 vCPU |
| RAM | 32 GB |
| Swap | 2 GB |

## Measured
| Item | Value |
|---|---|
| /clock with GUI | ~55 Hz (physics step 1/60 s) |
