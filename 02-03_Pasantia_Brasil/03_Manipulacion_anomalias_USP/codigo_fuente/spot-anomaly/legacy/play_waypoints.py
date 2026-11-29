#!/usr/bin/env python3
"""
play_waypoints.py  (versión formato-Ana)
Ejecuta una secuencia de acciones definida en un trajectory.yaml, al estilo
del trajectory.py de Ana: move / close_gripper / open_gripper / sleep.

Publica a /joint_command. Con Isaac en Play.

Uso:
    python3 play_waypoints.py --valve valve_a --config trajectory.yaml

Graba en paralelo (en otra terminal) con:
    ros2 bag record -o valve_dataset_1 /joint_command /joint_states
"""
import argparse
import json
import time
from pathlib import Path

import yaml
import rclpy
from sensor_msgs.msg import JointState

# Apertura de los dedos del Franka (metros). 0.04 ~ abierto, 0.0 ~ cerrado.
FINGER_OPEN = 0.04
FINGER_CLOSED = 0.0
FINGER_JOINTS = ["panda_finger_joint1", "panda_finger_joint2"]


def parse_args():
    p = argparse.ArgumentParser()
    p.add_argument("--valve", required=True, help="p.ej. valve_a")
    p.add_argument("--config", default="trajectory.yaml")
    p.add_argument("--waypoint-root", default="data/waypoints")
    return p.parse_args()


def load_waypoint(root, valve, pose_name):
    path = Path(root) / valve / f"{pose_name}.json"
    with path.open("r", encoding="utf-8") as f:
        return json.load(f)


def waypoint_to_msg(wp):
    """Convierte un waypoint JSON (formato-Ana) en un mensaje JointState."""
    msg = JointState()
    names, positions = [], []
    for name, data in wp["arm_joints"].items():
        names.append(name)
        positions.append(data["position"])
    msg.name = names
    msg.position = positions
    return msg


def publish_for(node, pub, msg, duration):
    """Publica el mismo comando repetidamente durante 'duration' segundos."""
    end = time.time() + duration
    while time.time() < end and rclpy.ok():
        msg.header.stamp = node.get_clock().now().to_msg()
        pub.publish(msg)
        time.sleep(0.05)  # ~20 Hz


def set_gripper(node, pub, last_arm_msg, close):
    """Manda los dedos a abierto/cerrado, manteniendo el brazo donde está."""
    target = FINGER_CLOSED if close else FINGER_OPEN
    msg = JointState()
    # Mantiene la última pose del brazo y solo cambia los dedos, para que
    # el brazo no se mueva mientras la pinza se abre/cierra.
    names = list(last_arm_msg.name) if last_arm_msg else []
    positions = list(last_arm_msg.position) if last_arm_msg else []
    for fj in FINGER_JOINTS:
        if fj in names:
            positions[names.index(fj)] = target
        else:
            names.append(fj)
            positions.append(target)
    msg.name = names
    msg.position = positions
    node.get_logger().info(f"{'Cerrando' if close else 'Abriendo'} pinza")
    publish_for(node, pub, msg, 1.5)
    return msg


def main():
    args = parse_args()
    with open(args.config, "r", encoding="utf-8") as f:
        config = yaml.safe_load(f)

    rclpy.init()
    node = rclpy.create_node("waypoint_player")
    pub = node.create_publisher(JointState, "/joint_command", 10)
    time.sleep(1.0)

    last_arm_msg = None

    for step in config["sequence"]:
        action = step["action"]
        if action == "move":
            pose_name = step["pose"]
            duration = float(step.get("duration_sec", 2.0))
            wp = load_waypoint(args.waypoint_root, args.valve, pose_name)
            msg = waypoint_to_msg(wp)
            last_arm_msg = msg
            node.get_logger().info(f"--> Moviendo a pose '{pose_name}'")
            publish_for(node, pub, msg, duration)
        elif action == "close_gripper":
            last_arm_msg = set_gripper(node, pub, last_arm_msg, close=True)
        elif action == "open_gripper":
            last_arm_msg = set_gripper(node, pub, last_arm_msg, close=False)
        elif action == "sleep":
            time.sleep(float(step.get("duration_sec", 1.0)))
        else:
            node.get_logger().warn(f"Accion desconocida: {action}")

    node.get_logger().info("Secuencia completa.")
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
