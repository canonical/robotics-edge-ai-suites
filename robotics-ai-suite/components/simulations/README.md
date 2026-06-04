<!--
Copyright (C) 2025 Intel Corporation

SPDX-License-Identifier: Apache-2.0
-->

# Simulations

## Overview

A collection of ROS 2 simulation packages and tutorials for robotics applications, including TurtleSim tutorials, RealSense camera simulations, and Pick & Place demonstrations using Gazebo. These simulations provide a comprehensive environment for testing and developing autonomous mobile robot (AMR) applications.

## Get Started with Workshop

This project uses [Canonical Workshop](https://canonical-workshop.readthedocs-hosted.com/) to provide a reproducible development environment with ROS 2 Jazzy, Gazebo, Intel APT repositories, and all required dependencies pre-configured.

### Prerequisites

Use the provided setup script to install and initialize LXD and install the Workshop CLI:

```bash
bash install.sh
```

### Launch the Workshop

From the project root directory (where `workshop.yaml` is located), run:

```bash
workshop launch
```

This will create an Ubuntu 24.04 container with:

- ROS 2 Jazzy
- Gazebo Harmonic
- Intel ECI/AMR APT repositories
- Intel OpenVINO runtime and ROS packages
- Intel RealSense camera SDK and ROS packages
- OpenCode agent

The initial setup may take several minutes as it installs all dependencies.

### Connect Interface Plugs

The ROS 2 SDK provides `desktop` and `gpu` interface plugs that must be connected to enable GUI applications (Gazebo, RViz2, etc.) and GPU acceleration.

Connect the desktop interface (required for any GUI application):

```bash
workshop connect intel-demo/ros2-desktop:desktop
```

Connect the GPU interface (required for hardware-accelerated rendering):

```bash
workshop connect intel-demo/ros2-desktop:gpu
```

Connect the OpenCode interfaces to persist configuration and data across workshop updates:

```bash
workshop connect intel-demo/opencode:opencode-config
workshop connect intel-demo/opencode:opencode-data
```

You can verify the connections with:

```bash
workshop connections
```

### Open a Shell

Once the workshop is running and interfaces are connected, open a shell with:

```bash
workshop shell
```

This opens a shell session inside the workshop environment. All subsequent commands should be run from within this shell.

### Workshop Actions

The workshop defines pre-configured actions in `workshop.yaml`. Run them with `workshop run <action>`.

#### Build the project

```bash
workshop run build
```

This runs `colcon build` inside the workspace to compile all ROS 2 packages from source.

#### Launch the Pick & Place simulation

```bash
workshop run simulation
```

This sources the built workspace and launches the Pick & Place warehouse simulation in Gazebo:

```
source /home/workshop/workspace/install/setup.bash
QT_QPA_PLATFORM=xcb ros2 launch picknplace warehouse.launch.py
```

#### Run the Object Detection tutorial

First download the model with:

```bash
workshop run download-model
```

Then:

```bash
workshop run ros-object-detection
```

This launches the OpenVINO-based object detection demo on CPU (the `ros-jazzy-object-detection-tutorial` package is pre-installed during workshop setup):

```
ros2 launch object_detection_tutorial openvino_object_detection.launch.py device:=CPU
```

### Typical Workflow

```bash
# 1. Launch the workshop
workshop launch

# 2. Connect desktop, GPU, and OpenCode interfaces
workshop connect intel-demo/ros2-desktop:desktop
workshop connect intel-demo/ros2-desktop:gpu
workshop connect intel-demo/opencode:opencode-config
workshop connect intel-demo/opencode:opencode-data

# 3. Open a shell
workshop shell

# 4. Build the ROS 2 packages
workshop run build

# 5. Run the simulation
workshop run simulation
```

## Building Debian Packages (without Workshop)

To build debian packages outside of the workshop, export `ROS_DISTRO` and run `make package`. Built packages will be available in the `output/` directory.

```bash
ROS_DISTRO=jazzy make package
```

To clean all build artifacts:

```bash
make clean
```

### Test

To run unit tests with `colcon`:

```bash
ROS_DISTRO=jazzy make test
```

### Development

Run code linters:

```bash
make lint
```

Or individually: `make lint-bash`, `make lint-clang`, `make lint-python`, `make lint-yaml`, `make lint-json`, `make lint-markdown`, `make lint-githubactions`.

Run license compliance validation:

```bash
make license-check
```

See all available targets with `make help`.

## Documentation

Comprehensive documentation on this component is available here: [dev guide](https://docs.openedgeplatform.intel.com/2026.0/edge-ai-suites/robotics-ai-suite/robotics/dev_guide/tutorials_amr/simulation/index.html).

## License

``simulations`` is licensed under [Apache 2.0 License](./LICENSES/Apache-2.0.txt).
