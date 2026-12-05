class_name Player
extends CharacterBody3D

enum YawSource { SERVER, LOCAL }


class Pose:
	var x: float
	var y: float
	var z: float
	var yaw: float

	func _init(x_: float, y_: float, z_: float, yaw_: float):
		x = x_
		y = y_
		z = z_
		yaw = yaw_


@onready var _body: Node3D = $Body
@onready var collision: CollisionShape3D = $Collision
@onready var sid_label: Label3D = $SidLabel

var utils: PlayerUtils
var conf: PlayerConf

var sid: int = -1

# Debug: drawn moves faster than this (m/s) count as jump. 1.5x SPEED
const _JUMP_SPEED := 9.0
var _last_pos := Vector3.INF
var _last_move_t := 0.0


func _init():
	utils = PlayerUtils.new(self)
	conf = PlayerConf.new(self)


## `LOCAL` is for `PlayerLocal` because the camera already turns the body
## instantly. Applying the server's yaw would snap it back to an old value
## each snapshot.
func set_pose(pose: Player.Pose, yaw_src: Player.YawSource):
	var pos := Vector3(pose.x, pose.y, pose.z)
	if pos != _last_pos:
		var now := UTime.now_s()
		if _last_pos != Vector3.INF:
			var dist := (
				Vector2(pos.x - _last_pos.x, pos.z - _last_pos.z).length()
			)
			var speed := dist / maxf(now - _last_move_t, 0.001)
			if speed > _JUMP_SPEED:
				PlayerLog.line(
					"JUMP sid=%d dist=%.3f speed=%.1f" % [sid, dist, speed]
				)
		_last_pos = pos
		_last_move_t = now

	global_position.x = pose.x
	global_position.y = pose.y
	global_position.z = pose.z

	if yaw_src == Player.YawSource.SERVER:
		set_yaw(pose.yaw)


## Turns the visible body, not the root, so that children of the root (like
## the camera on PlayerLocal) don't inherit the rotation
func set_yaw(yaw: float):
	_body.rotation.y = yaw
