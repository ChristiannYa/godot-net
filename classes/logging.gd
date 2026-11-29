class_name Logging
extends Node

enum LogLevel { INFO, WARN, ERROR }


func log(msg: String):
	var unix_time: float = Time.get_unix_time_from_system()
	var ms: int = (unix_time - int(unix_time)) * 1000
	var time = Time.get_time_string_from_system()
	print("[%s.%03d] %s" % [time, ms, msg])
