@tool
extends Plot

func create_plot() -> void:
	for plt in y_values:
		var yi = y_values[plt]
		for xi in range(len(x_values)):
			if yi[xi] == null:
				continue
				
			var point = normalize_point_to_grid(Vector2(x_values[xi], yi[xi]))
			draw_circle(point, 1, plt)
	
