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

Workshop SDKs provide interface plugs and mounted directories for integration with the host system.
In this Workshop, the required plugs are configured to auto-connect apart from `desktop`,
which must be connected manually for GUI applications such as Gazebo and RViz2.

Connect the desktop interface with:

```bash
workshop connect intel-demo/ros2-desktop:desktop
```

All the connections can be listed with:

```bash
workshop connections --all
```

The SDKs also mount directories to share configuration files and data with the host, for example for OpenCode.
You can inspect the mounted directories with:

```bash
workshop info intel-demo
```

By default, OpenCode mounts are created under the Workshop-managed storage directory.
If you want to remount them to the standard host locations for OpenCode,
remount the directories as follows:

```bash
workshop stop
workshop remount intel-demo/opencode:opencode-data ~/.local/share/opencode
workshop remount intel-demo/opencode:opencode-config ~/.config/opencode/
workshop start
```

### Open a Shell

Once the Workshop is running and interfaces are connected, open a shell with:

```bash
workshop shell
```

This opens a shell session inside the Workshop environment. All subsequent commands should be run from within this shell.

### Connect VS Code to the Workshop

This Workshop includes the `vscode-remote` SDK,
so you can connect your local VS Code instance directly to the running Workshop environment.

First, install the VS Code [Remote Development extension pack](https://code.visualstudio.com/docs/remote/remote-overview) on your local machine.

Then, list the Workshop tasks to see the SSH target exposed by the SDK:

```bash
workshop tasks
```

The output will include a hint similar to:

```text
VS Code -> Open Remote Window -> Connect to Host -> workshop@10.41.49.51
```

This can be opened from the terminal with the following command:

```bash
code --folder-uri vscode-remote://ssh-remote+workshop@10.220.248.231/project
```

For the full workflow, see the Workshop documentation: [How to connect your local VS Code to a Workshop](https://ubuntu.com/workshop/docs/how-to/develop-with-workshops/connect-vscode/).

### Use OpenCode

OpenCode has been added as an SDK to this Workshop, run it with:

```bash
workshop exec intel-demo -- opencode
```

This opens OpenCode inside the Workshop so you can interact with it and submit queries.


### Workshop Actions

The Workshop defines pre-configured actions in `workshop.yaml`. Run them with `workshop run <action>`.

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

Connect the desktop interface
```bash
workshop connect intel-demo/ros2:desktop
```

Then:

```bash
workshop run ros-object-detection
```

This launches the OpenVINO-based object detection demo on CPU (the `ros-jazzy-object-detection-tutorial` package is pre-installed during Workshop setup):

```
ros2 launch object_detection_tutorial openvino_object_detection.launch.py device:=CPU
```

### Typical Workflow

```bash
# 1. Launch the Workshop
workshop launch

# 2. Connect the desktop interface
workshop connect intel-demo/ros2:desktop

# 3. Optionally connect VS Code to the Workshop
workshop tasks

# 4. Open a shell
workshop shell

# 5. Build the ROS 2 packages
workshop run build

# 6. Run the simulation
workshop run simulation
```

## Building Debian Packages (without Workshop)

To build debian packages outside of the Workshop, export `ROS_DISTRO` and run `make package`. Built packages will be available in the `output/` directory.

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
