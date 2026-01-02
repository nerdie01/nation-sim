@tool
class_name Plot extends Control

@export_category("Appearance")
@export_group("Spacing")
@export var plot_size: Vector2 = Vector2(500.0, 300.0)
@export var axis_margin: Vector2 = Vector2(30.0, 20.0)
@export_subgroup("Ticks")
@export var n_ticks: Vector2i = Vector2i(10, 10)
@export var tick_size: float = 5.0
@export var x_tick_label_offset = Vector2(-10.0, 10.0)
@export var y_tick_label_offset = Vector2(-25.0, 0.0)
@export_group("Color")
@export var bg_color: Color = Color.WHITE
@export var axis_color: Color = Color.BLACK

@export_category("Data")
@export_group("Values")
@export var x_values: PackedFloat32Array
@export var y_values: Dictionary[Color, PackedFloat32Array]
@export_group("Bounds")
@export var x_bounds: Vector2 = Vector2(0.0, 10.0)
@export var y_bounds: Vector2 = Vector2(0.0, 1.0)

var xbar_start: Vector2
var xbar_end: Vector2
var ybar_start: Vector2
var ybar_end: Vector2

# unused
func range_from_set(s: PackedFloat32Array, n: int) -> PackedFloat32Array:
	var s_min: float = min(s)
	var s_max: float = max(s)
	var s_range: PackedFloat32Array = range(n).map(func(i): return float(i)/float(n) * (s_max + s_min) - s_min)
	return s_range

func range_from_bounds(bounds: Vector2, n: int) -> PackedFloat32Array:
	var s_range: PackedFloat32Array = range(1,n+1).map(func(i): return float(i)/float(n) * (bounds[1] - bounds[0]) + bounds[0])
	return(s_range)

func draw_ticks_x(offset: Vector2) -> void:
	xbar_start = Vector2(axis_margin.x - offset.x, offset.y - axis_margin.y)
	xbar_end = Vector2(-axis_margin.x + offset.x, xbar_start.y)
	draw_line(xbar_start, xbar_end, axis_color)
	
	for j in range(n_ticks.x):
		var tick_start: Vector2 = Vector2((1 - 2*float(j+1)/float(n_ticks.x))*(axis_margin.x - offset.x), xbar_start.y - 0.5*tick_size)
		var tick_end: Vector2 = Vector2(tick_start.x, xbar_start.y + 0.5*tick_size)
		
		draw_line(tick_start, tick_end, axis_color)
		
		var x_range = range_from_bounds(x_bounds, n_ticks.x)
		draw_string(ThemeDB.fallback_font, tick_end + x_tick_label_offset, var_to_str(x_range[j]), HORIZONTAL_ALIGNMENT_CENTER, -1, 12, axis_color)
		
func draw_ticks_y(offset: Vector2) -> void:
	ybar_start = Vector2(axis_margin.x - offset.x, offset.y - axis_margin.y)
	ybar_end = Vector2(ybar_start.x, axis_margin.y - offset.y)
	draw_line(ybar_start, ybar_end, axis_color)
	
	for j in range(n_ticks.y):
		var tick_start: Vector2 = Vector2(ybar_start.x - 0.5*tick_size, (2*float(j+1)/float(n_ticks.y) - 1)*(axis_margin.y - offset.y))
		var tick_end: Vector2 = Vector2(ybar_start.x + 0.5*tick_size, tick_start.y)
		
		draw_line(tick_start, tick_end, axis_color)
		
		var y_range = range_from_bounds(y_bounds, n_ticks.y)
		draw_string(ThemeDB.fallback_font, tick_end + y_tick_label_offset, var_to_str(y_range[j]), HORIZONTAL_ALIGNMENT_CENTER, -1, 12, axis_color)

func normalize_point_to_grid(point: Vector2) -> Vector2:
	var n_point: Vector2 = Vector2(
		(point.x - x_bounds[0]) / (x_bounds[1] - x_bounds[0]),
		(point.y - y_bounds[0]) / (y_bounds[1] - y_bounds[0])
	)
	return Vector2(
		(n_point.x) * (xbar_end.x - xbar_start.x) + xbar_start.x,
		(n_point.y) * (ybar_end.y - ybar_start.y) + ybar_start.y
	)

func create_graph_base() -> void:
	var back_rect: Rect2 = Rect2(Vector2(0.0,0.0) - 0.5*plot_size, plot_size)
	draw_rect(back_rect, bg_color)
	draw_ticks_x(0.5*plot_size)
	draw_ticks_y(0.5*plot_size)

func create_plot() -> void:
	pass

func _draw() -> void:
	create_graph_base()
	create_plot()

func set_data(x: PackedFloat32Array, y: Dictionary[Color, PackedFloat32Array]) -> void:
	x_values = x
	y_values = y
	queue_redraw()

func _process(delta: float) -> void:
	pass
	#if not Engine.is_editor_hint():
		#queue_redraw()
