class_name PlayerRemote
extends Player


func _process(_delta: float):
	var ss := UdpClient.players.sample(
		sid, UdpClient.state.render_t(UTime.now_s())
	)
	utils.net.movement.apply_ss(ss, Player.YawSource.SERVER)
