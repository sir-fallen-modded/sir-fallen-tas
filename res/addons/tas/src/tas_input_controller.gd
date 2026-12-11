extends RefCounted
const TASInputRecord = preload("res://addons/tas/src/tas_input_record.gd")

## Reads .tas file and stores input records

## Header line naming the scene the movie was recorded in, e.g.
##   #level res://levels/challenges/challenge_3.tscn
## Movies recorded before this existed simply have no header and load with
## level_path == "", which callers treat as "whatever scene is loaded now".
const LEVEL_HEADER := "#level "

var file_path: String = "user://tas/SirFallen.tas"
## Scene path from the header, or "" if the movie doesn't name one.
var level_path: String = ""
var records: Array[TASInputRecord] = []
var index: int = 0
var frame_to_next: int = 0
var current_frame: int = 0
var current: TASInputRecord
var previous: TASInputRecord

func reload_from_disk() -> bool:
	records.clear()
	level_path = ""
	index = 0
	frame_to_next = 0
	current_frame = 0
	current = null
	previous = null

	if not FileAccess.file_exists(file_path):
		return false

	var fh = FileAccess.open(file_path, FileAccess.READ)
	if fh == null:
		return false

	# line_no counts every line, headers included, so "Line N" in the overlay
	# matches what a text editor shows.
	var line_no := 0
	while not fh.eof_reached():
		line_no += 1
		var line = fh.get_line()
		var trimmed := line.strip_edges()
		if trimmed.begins_with("#"):
			if trimmed.begins_with(LEVEL_HEADER):
				level_path = trimmed.substr(LEVEL_HEADER.length()).strip_edges()
			continue
		var rec = TASInputRecord.new(line_no, line)
		if rec.frames != 0:
			records.append(rec)
	fh.close()

	if records.size() > 0:
		current = records[0]
		frame_to_next = current.frames
	return records.size() > 0

func initialize_playback() -> void:
	current_frame = 0
	index = 0
	if records.size() == 0:
		return
	current = records[0]
	frame_to_next = current.frames
	previous = null

func can_playback() -> bool:
	return index < records.size()

func playback_tick() -> void:
	if not can_playback():
		return
	current_frame += 1
	if current_frame >= frame_to_next:
		if index + 1 >= records.size():
			index += 1
			return
		previous = current
		index += 1
		current = records[index]
		frame_to_next += current.frames

func reload_playback_at(frame_number: int) -> void:
	initialize_playback()
	current_frame = frame_number
	while current_frame > 0 and current_frame >= frame_to_next and index + 1 < records.size():
		previous = current
		index += 1
		current = records[index]
		frame_to_next += current.frames

func actions_at(frame_number: int) -> Array[bool]:
	# Actions held on an absolute frame number, or empty if out of range
	var empty: Array[bool] = []
	if frame_number < 0:
		return empty
	var total := 0
	for rec in records:
		total += rec.frames
		if frame_number < total:
			return rec.actions.duplicate()
	return empty

func current_actions() -> Array[bool]:
	if current == null:
		return []
	return current.actions.duplicate()

func current_pressed_actions() -> Array[bool]:
	if current == null:
		return []
	var prev := previous
	if prev == null:
		return current.actions.duplicate()
	var pressed: Array[bool] = []
	pressed.resize(TASInputRecord.Actions.size())
	for i in range(pressed.size()):
		pressed[i] = (not prev.actions[i]) and current.actions[i]
	return pressed

func current_released_actions() -> Array[bool]:
	if current == null:
		return []
	var prev := previous
	if prev == null:
		var none: Array[bool] = []
		none.resize(TASInputRecord.Actions.size())
		return none
	var released: Array[bool] = []
	released.resize(TASInputRecord.Actions.size())
	for i in range(released.size()):
		released[i] = prev.actions[i] and (not current.actions[i])
	return released
