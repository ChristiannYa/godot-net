extends Node

@onready var player: PlayerSelf = self.get_parent()

# The counter now lives and dies with the node, while prev_edges lives in
# UdpLocalSim on the global. If the node were ever recreated, the counter would
# restart at 0 while prev_edges holds the old value. Both client and server
# would see a change and fire one phantom jump.
# It's harmless today, because  the node is spawned once per session
# (_spawned in spwan.gd) and never dies
var _oneshot_ctr := UdpOneShotCounter.new()


func _physics_process(_delta: float):
	_handle_intent_send()


func _input(event: InputEvent):
	if event.is_action_pressed("m_jump"):
		_oneshot_ctr.reg("jump")


func _handle_intent_send():
	var jump_ct: Variant = _oneshot_ctr.ct("jump")
	if jump_ct == null:
		return

	var mv: Vector2 = Input.get_vector("m_left", "m_right", "m_fwd", "m_back")
	var cam_yaw: float = player.cam_yaw()
	var is_crouching: bool = Input.is_action_pressed("m_crouch")

	var seq: int = UdpClient.sender.intent_seq()
	UdpClient.sender.intent(mv, cam_yaw, is_crouching, jump_ct)
	UdpClient.locsim.tick(seq, mv.x, mv.y, cam_yaw, is_crouching, jump_ct)

	_apply_predicted_pose()


func _apply_predicted_pose():
	# Cover the frames between the scene being added and seed running in the
	# spawn handler
	if !UdpClient.locsim.is_seeded():
		return

	var pos: Vector3 = UdpClient.locsim.render_pos()
	(
		player
		. set_pose(
			(
				Player
				. Pose
				. new(
					pos.x,
					pos.y,
					pos.z,
					0.0,
					UdpClient.locsim.is_crouching(),
				)
			),
			Player.YawSource.LOCAL
		)
	)
