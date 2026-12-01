class_name PlayerUtilsNetMovement
extends PlayerUtilsProvider


## Moves the player to the pose in `ss`.
## Does nothing unless it holds a full pose (it's empty until one is
## received).
func apply_ss(ss: PackedFloat32Array, yaw_src: Player.YawSource):
	if ss.size() != PlayerPoseIdx.STRIDE:
		return

	p.set_pose(
		Player.Pose.new(
			ss[PlayerPoseIdx.X],
			ss[PlayerPoseIdx.Y],
			ss[PlayerPoseIdx.Z],
			ss[PlayerPoseIdx.YAW]
		),
		yaw_src
	)
