class_name PlayerUtilsVisuals
extends PlayerUtilsProvider


func _init(player: Player):
	super(player)
	p.ready.connect(_refresh)


func _refresh():
	apply_sid_label()


func apply_sid_label():
	p.sid_label.text = "#%d" % (p.sid + 1)
