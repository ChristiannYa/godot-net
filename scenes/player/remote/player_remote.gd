class_name PlayerRemote
extends Player


func _process(_delta: float):
	var ss := UdpClient.state.remote_pose(sid, UTime.now_s())
	utils.net.movement.apply_ss(ss, Player.YawSource.SERVER)
