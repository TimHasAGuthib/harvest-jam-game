extends CanvasLayer

func transition(fade: String):
	if fade == "out":
		$AnimationPlayer.play("fade_out")
	if fade == "in":
		$AnimationPlayer.play("fade_in")
