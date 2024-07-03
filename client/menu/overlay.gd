class_name Overlay
extends PanelContainer

const LABEL_SCALE: Vector2 = Vector2(1.5, 1.5)

var failed: int = 0
var completed: int = 0
var points: int = 0

@onready var failed_label: Label = $Score/Paper/Margin/Lines/Line2/Failed
@onready var completed_label: Label = $Score/Paper/Margin/Lines/Line1/Completed
@onready var points_label: Label = $Score/Paper/Margin/Lines/Line3/Points
@onready var timer: Timer = $Timer
@onready var seconds_label: Label = $Time/Paper/Line/Seconds
@onready var decimals_label: Label = $Time/Paper/Line/Decimals

func update(failed_: int, completed_: int, points_: int, time: float):
	show()
	if failed_ - failed:
		failed_label.text = str(failed_)
		failed_label.scale = LABEL_SCALE
		failed = failed_
	if completed_ - completed:
		completed_label.text = str(completed_)
		completed_label.scale = LABEL_SCALE
		completed = completed_
	if points_ - points:
		points_label.text = str(points_)
		points_label.scale = LABEL_SCALE
		points = points_
	timer.wait_time = time

	if timer.is_stopped():
		timer.start()

func reset():
	hide()
	timer.stop()

func _process(delta):
	failed_label.scale = Global.interpolate(failed_label.scale, Vector2(1, 1), delta * 4.)
	completed_label.scale = Global.interpolate(completed_label.scale, Vector2(1, 1), delta * 4.)
	points_label.scale = Global.interpolate(points_label.scale, Vector2(1, 1), delta * 4.)
	var seconds: float = floor(timer.time_left)
	seconds_label.text = str(int(seconds))
	decimals_label.text = "%01d" % int((timer.time_left - seconds) * 10)
