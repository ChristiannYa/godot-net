class_name PlayerConf
extends RefCounted

var _p: Player


func _init(p: Player):
	_p = p
	_p.ready.connect(_apply)


func _apply():
	_make_local()
	_set_shape()


func _set_shape():
	var shape := _p.collision.shape as CylinderShape3D
	shape.radius = PlayerConsts.radius()
	shape.height = PlayerConsts.height()

	_p.collision.position.y = PlayerConsts.height() / 2.0
	_p.sid_label.position.y = PlayerConsts.height() + 0.4


func _make_local():
	_p.collision.shape = _p.collision.shape.duplicate()
