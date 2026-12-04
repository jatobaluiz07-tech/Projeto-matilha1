class_name MobileJoystick
extends Control

signal vector_changed(value: Vector2)

var _direction := Vector2.ZERO
var _touch_index := -1
var _mouse_held := false
var _radius := 62.0

func _ready() -> void:
	custom_minimum_size = Vector2(172, 172)
	mouse_filter = Control.MOUSE_FILTER_STOP
	queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _touch_index == -1:
			_touch_index = event.index
			_update_from_position(make_canvas_position_local(event.position))
		elif not event.pressed and event.index == _touch_index:
			_touch_index = -1
			_reset_direction()
	elif event is InputEventScreenDrag and event.index == _touch_index:
		_update_from_position(make_canvas_position_local(event.position))
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_mouse_held = event.pressed
		if _mouse_held:
			_update_from_position(make_canvas_position_local(event.position))
		else:
			_reset_direction()
	elif event is InputEventMouseMotion and _mouse_held:
		_update_from_position(make_canvas_position_local(event.position))

func _update_from_position(point: Vector2) -> void:
	var offset := point - size * 0.5
	if offset.length() > _radius:
		offset = offset.normalized() * _radius
	_direction = offset / _radius
	queue_redraw()
	vector_changed.emit(_direction)

func _reset_direction() -> void:
	_direction = Vector2.ZERO
	queue_redraw()
	vector_changed.emit(_direction)

func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, _radius + 12.0, Color(0.05, 0.08, 0.07, 0.42))
	draw_circle(center, _radius, Color(0.72, 0.82, 0.72, 0.22))
	draw_circle(center + _direction * _radius, 31.0, Color(0.86, 0.91, 0.80, 0.78))
