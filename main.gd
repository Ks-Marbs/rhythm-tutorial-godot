extends Node2D

var notes = [
	[16,20,24,24.5,28,30,32,32.3333,32.6666,36,38.3333,38.6666,40,40.25,40.50000,40.75,44.00,45.00,46.00,47.00,48,48.375,48.75,52.000,54],                                         
	[17,22,25,25.5,28.5,30.5,33,33.3333,33.6666,36.3333,36.6666,38,41,41.25,41.5,41.75,44.25,45.25,46.25,47.25,49,49.375,49.75,52.375,53.750,54.375,55.750],
	[18,21,26,26.5,29.5,31.5,34,34.3333,34.6666,37.3333,37.6666,39,42,42.25,42.5,42.75,44.50,45.50,46.50,47.50,50,50.375,50.75,52.750,53.375,54.750,55.375],
	[19,23,27,27.5,29,31,35,35.3333,35.6666,37,39.3333,39.6666,43,43.25,43.50000,43.75,44.75,45.75,46.75,47.75,51,51.375,51.75,53.000,55]
]

var score := 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $Conductor.beat - 0.5:
				lane.pop_front()
			else:
				break


func _draw() -> void:
	for i in 5:
		var start = Vector2(100 * i + 400, 0)
		var end = Vector2(100 * i + 400, 720)
		draw_line(start, end, Color.WHITE)
		if i < 4:
			var label_pos = Vector2(100 * (i+0.5) + 400, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
	
	var judge_start = Vector2(400, 620)
	var judge_end = Vector2(100 * 4 + 400, 620)
	draw_line(judge_start, judge_end, Color.WHITE)
	for k in 5:
		draw_line(judge_start+Vector2(0,k*-150), judge_end+Vector2(0,k*-150), Color(1.0, 1.0, 1.0, 0.631))
	
	
	for i in 4:
		for note in notes[i]:
			var y = 620 + 150 * ($Conductor.beat - note)
			var start = Vector2(100 * i + 400, y)
			var end = Vector2(100 * (i+1) + 400, y)
			match i:
				0:
					draw_line(start, end, Color.DARK_RED, 5)
				1:
					draw_line(start, end, Color.YELLOW, 5)
				2:
					draw_line(start, end, Color.GREEN, 5)
				3:
					draw_line(start, end, Color.BLUE, 5)
	
	draw_string(ThemeDB.fallback_font, Vector2(60, 60), "Score: " + str(score), HORIZONTAL_ALIGNMENT_LEFT, -1, 45)


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed('1'):
		_handle_lane_press(0)
	elif event.is_action_pressed("2"):
		_handle_lane_press(1)
	elif event.is_action_pressed("3"):
		_handle_lane_press(2)
	elif event.is_action_pressed("4"):
		_handle_lane_press(3)


func _handle_lane_press(lane: int) -> void:
	var lane_notes = notes[lane]
	if lane_notes.is_empty():
		return
	
	var note = lane_notes[0]
	
	if abs($Conductor.beat - note) < 0.5:
		lane_notes.pop_front()
		score += 1
