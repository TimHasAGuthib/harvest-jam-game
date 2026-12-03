extends CanvasLayer

func transition(fade: String):
	if fade == "out":
		$AnimationPlayer.play("fade_out")
		await $AnimationPlayer.animation_finished
		$ColorRect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if fade == "in":
		$AnimationPlayer.play("fade_in")
		$ColorRect.mouse_filter = Control.MOUSE_FILTER_STOP
		
