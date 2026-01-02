extends Plot


func create_plot() -> void:
	for plt in y_values:
		var yi = y_values[plt]
		var last = null
		
		for xi in range(len(x_values)):
			if yi[xi] == null:
				push_warning("[line_plot.gd] y has some null values in x!")
				continue
				
			if last == null:
				last = normalize_point_to_grid(Vector2(x_values[xi], yi[xi]))
				continue
			
			var curr = normalize_point_to_grid(Vector2(x_values[xi], yi[xi]))
			draw_line(curr, last, plt)
			last = curr
