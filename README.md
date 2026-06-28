# Differential Drive Trajectory Tracking Controller

Simulink-based trajectory tracking controllers for a differential drive robot (TurtleBot3), implementing **Lyapunov based kinematic control** and **computed-torque dynamic control**. Tested on TurtleBot3 Burger via ROS2.

---

## Models

| Model | Description |
|---|---|
| `Traj_Ctrl_with_Kinematics_ctrl.slx` | Kinematic controller only — publishes `v`, `ω` directly |
| `Traj_Ctrl_with_Dynamics_ctrl.slx` | Kinematic + dynamic controller — adds computed-torque inner loop |

Both models support two reference trajectories switchable via mask parameters:
- **Circular** path


---

## Control Architecture

```
Reference Trajectory
      │
      ▼
 Pose Error (body frame)
      │  ex, ey, eθ
      ▼
 Lyapunov Kinematic Controller  ──── outer loop
      │  vc, ωc
      ▼
 Dynamic Controller  ── inner loop
      │  Tv, Tω
      ▼
 /cmd_vel Publisher → TurtleBot3
      ▲
      │
 /odom Subscriber (feedback)
```

---

## Requirements

- MATLAB R2025b or later
- Simulink
- ROS2 Toolbox (MathWorks)
- ROS2 Humble (on host machine or WSL2)
- TurtleBot3 Gazebo simulation **or** physical TurtleBot3 Burger

---

[![Watch the Demo](https://img.youtube.com/vi/lg2qaepoEQU/maxresdefault.jpg)](https://www.youtube.com/watch?v=lg2qaepoEQU)

## Instructions to Run

You can either run in Simulation or on read turtlebot.

**1. Start ROS2 and Gazebo**
```bash
# source ROS2
source /opt/ros/humble/setup.bash

# launch TurtleBot3 in empty world
export TURTLEBOT3_MODEL=burger
ros2 launch turtlebot3_gazebo empty_world.launch.py
```

**2. Verify topics are live**
```bash
ros2 topic list
# should see /odom and /cmd_vel
ros2 topic echo /odom --once
```

**3. Open MATLAB and connect to ROS2**
```matlab
% in MATLAB command window
setenv('ROS_DOMAIN_ID', '0')
ros2("node", "list")   % should show Gazebo nodes
```

**4. Open and run the Simulink model**
```matlab
open('Traj_Ctrl_Kinematic.slx')   % or Traj_Ctrl_Dynamic.slx
```
- Open `diff_drive_params.m` to set `R`, `omega_d` for circle 
- Set solver to **Fixed-step, ode4, Ts = 0.001 s**
- Click **Run**

---


## Controller Gains
In `diff_drive_params.m` file, you can find the controller gains for both Kinematics and Dynamics controllers.

---



## References
`Introduction to Mobile Robot Control, Author: Spyros G. Tzafestas`