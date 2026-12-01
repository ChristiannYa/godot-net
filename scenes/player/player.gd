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


func _init():
	utils = PlayerUtils.new(self)
	conf = PlayerConf.new(self)


## `LOCAL` is for `PlayerLocal` because the camera already turns the body
## instantly. Applying the server's yaw would snap it back to an old value
## each snapshot.
func set_pose(pose: Player.Pose, yaw_src: Player.YawSource):
	global_position.x = pose.x
	global_position.y = pose.y
	global_position.z = pose.z

	if yaw_src == Player.YawSource.SERVER:
		set_yaw(pose.yaw)


## Turns the visible body, not the root, so that children of the root (like
## the camera on PlayerLocal) don't inherit the rotation
func set_yaw(yaw: float):
	_body.rotation.y = yaw
