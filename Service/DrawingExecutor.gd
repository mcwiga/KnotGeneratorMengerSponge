extends Node


var points:Array
var lines:Array

var mouse_line: MeshInstance3D
var ParentNode: Node

		
func _draw_point_and_line(position: Vector3)->void:
	if position != null:
		var pos_V3:Vector3 = position
		points.append(await Draw.point(pos_V3, 0.01, ParentNode))
		
		#If there are at least 2 points...
		if points.size() > 1:
			#Draw a line from the position of the last point placed to the position of the second to last point placed
			var point1 = points[points.size()-1]
			var point2 = points[points.size()-2]
			var line = await Draw.line(point1.position, point2.position, ParentNode)
			lines.append(line)

func _clear_points_and_lines()->void:
	for p in points:
		p.queue_free()
	points.clear()
		
	for l in lines:
		l.queue_free()
	lines.clear()
