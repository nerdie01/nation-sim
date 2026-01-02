extends Node

@export var plot: Plot
var xvals: PackedFloat32Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	xvals = range(0,1000).map(func(i): return float(i)/100)
	
func _process(delta: float) -> void:
	var yvals: PackedFloat32Array = Array(xvals).map(func(i): return sin(10*i + delta*Time.get_ticks_msec()))
	plot.set_data(xvals, {Color.BLUE: yvals})
