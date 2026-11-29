#!/usr/bin/env python3
"""
capture_waypoint.py  (versión formato-Ana)
Graba la pose actual del Franka desde /joint_states, guardando
position + velocity + effort por articulación (igual que los A.json de Ana).

Uso:
    python3 capture_waypoint.py --valve valve_a --pose A
    python3 capture_waypoint.py --valve valve_a --pose B --notes "contacto con volante"
"""
import argparse
import json
from pathlib import Path

import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState


def parse_args():
    p = argparse.ArgumentParser()
    p.add_argument("--valve", required=True, help="p.ej. valve_a")
    p.add_argument("--pose", required=True, help="p.ej. A, B, C, D, E")
    p.add_argument("--notes", default="")
    p.add_argument("--output-root", default="data/waypoints")
    return p.parse_args()


class WaypointCapturer(Node):
    def __init__(self, args):
        super().__init__("waypoint_capturer")
        self.args = args
        self.captured = False
        self.sub = self.create_subscription(
            JointState, "/joint_states", self.callback, 10
        )
        self.get_logger().info("Esperando /joint_states...")

    def callback(self, msg):
        if self.captured:
            return
        self.captured = True

        # Un diccionario por articulacion, al estilo de Ana:
        # cada articulacion -> {position, velocity, effort}
        arm_joints = {}
        for i, name in enumerate(msg.name):
            arm_joints[name] = {
                "position": msg.position[i] if i < len(msg.position) else 0.0,
                "velocity": msg.velocity[i] if i < len(msg.velocity) else 0.0,
                "effort":   msg.effort[i]   if i < len(msg.effort)   else 0.0,
            }

        payload = {
            "valve_id": self.args.valve,
            "pose_name": self.args.pose,
            "notes": self.args.notes,
            "timestamp": {
                "seconds": msg.header.stamp.sec,
                "nanos": msg.header.stamp.nanosec,
            },
            "arm_joints": arm_joints,
        }

        out_path = Path(self.args.output_root) / self.args.valve / f"{self.args.pose}.json"
        out_path.parent.mkdir(parents=True, exist_ok=True)
        with out_path.open("w", encoding="utf-8") as f:
            json.dump(payload, f, indent=2, sort_keys=False)

        self.get_logger().info(f"Waypoint guardado en {out_path}")
        self.get_logger().info(f"Articulaciones: {list(msg.name)}")
        self.get_logger().info(f"Posiciones: {[round(p, 3) for p in msg.position]}")


def main():
    args = parse_args()
    rclpy.init()
    node = WaypointCapturer(args)
    while rclpy.ok() and not node.captured:
        rclpy.spin_once(node, timeout_sec=1.0)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
