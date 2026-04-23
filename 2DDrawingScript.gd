extends Node2D

@export var gridSize = 10
@export var knot = Line2D.new()
var gridPoints = []
var isGridVisible = false

var fileSaveSerive = FileService.new()
# Called when the node enters the scene tree for the first time.
var cantorDustPoints = [0, 0.6666666, 2.3333333, 3, 6, 6.66666666, 8.33333333, 9]
func _ready():
	get_tree().get_root().add_child.call_deferred(knot)
		
func _draw():
	if (isGridVisible):
		var viewPort = get_viewport().get_visible_rect().size/2 - Vector2(270, 225)
		var gridBg = Rect2(viewPort.x - 20, viewPort.y - 20, 500, 490)
		draw_rect(gridBg, Color.DARK_GREEN)
		for y in cantorDustPoints:
			for x in cantorDustPoints:
				var coordinate = Vector2(viewPort.x + 50*x, viewPort.y + 50*y)
				gridPoints.append(GridCoordinate.new(coordinate + Vector2(8, 0), x, y))
				draw_circle(coordinate, 4, Color.BLACK)

func _input(event):
	if (event.is_action_pressed("LeftClick")):
		var nearestCoord = _getNearestGridPoint(event.position)
		if(nearestCoord):
			knot.add_point(nearestCoord.vectorCoordinate)
			knot.width = 4
			knot.closed = false
			KnotInfo.gridPoints.append(GridCoordinate.new(nearestCoord.vectorCoordinate, nearestCoord.gridCoordinateX, nearestCoord.gridCoordinateY))

func _getNearestGridPoint(clickPosition: Vector2):
	var closestCoord = GridCoordinate.new(Vector2.ZERO, 0, 0)
	for coord in gridPoints:
		if (clickPosition.distance_to(coord.vectorCoordinate) <= clickPosition.distance_to(closestCoord.vectorCoordinate)):
			closestCoord = coord
	if(!clickPosition.distance_to(closestCoord.vectorCoordinate) > 30):
		return closestCoord
	else:
		return null
	

func saveKnotDiagram(knotDiagram : Array, fileNameKey : String):
	var save_array = []
	for point in KnotInfo.gridPoints:
		save_array.append(Vector2(point.gridCoordinateX, point.gridCoordinateY))
	fileSaveSerive.save_array_vector(save_array, Util.fileNames[fileNameKey])
	

func _on_confirm_grid_pressed():
	knot.visible = false
	isGridVisible = false
	#saveKnotDiagram(KnotInfo.gridPoints, 'eight')
	KnotInfo.destroyOldKnot.emit()
	KnotInfo.create3dKnot.emit(KnotInfo.gridPoints)
	queue_redraw()


func _on_show_grid_toggled(toggled_on):
	isGridVisible = toggled_on
	if(isGridVisible):
		KnotInfo.gridPoints = []
	queue_redraw() # Replace with function body.
