class_name UTime


static func now_s() -> float:
	return Time.get_ticks_usec() / 1_000_000.0


static func stamp() -> String:
	var ms := int(fmod(Time.get_unix_time_from_system(), 1.0) * 1000.0)
	return "[%s.%03d]" % [Time.get_time_string_from_system(), ms]
