extends Node

@onready var mesh = $"../MultiMeshInstance3D" as MultiMeshInstance3D

var cantorDustPoints = []
var third = 0.3333333333333333333
var fileService = FileService.new()
# Called when the node enters the scene tree for the first time.
func _ready():
	KnotInfo.create3dKnot.connect(create3dKnotCallback)
	DrawingExecutor.ParentNode = $".."
	for i in range(1,10):
		cantorDustPoints.append(Vector2(third**i, third**i))
		cantorDustPoints.append(Vector2(2*(third**i), 2*(third**i)))


func create3dKnotCallback(knotPoints: Array):
	var previousPoint = knotPoints[0]
	for point in knotPoints:
		if(!isVerticalLine(previousPoint, point) && !point==knotPoints[0]):
			Draw.line(
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, 0.5),
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, 0.5),
				$"..",
				Util.LineType.VERTICAL
				)
			Draw.line(
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, 0.5),
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, -0.5),
				$"..",
				Util.LineType.ROTATED
				)	
			Draw.line(
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, 0.5),
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, -0.5),
				$"..",
				Util.LineType.ROTATED
				)			
		elif(!point==knotPoints[0]):
			Draw.line(
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, -0.5),
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, -0.5),
				$"..",
				Util.LineType.HORIZONTAL
				)
			Draw.line(
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, -0.5),
				Vector3(previousPoint.gridCoordinateX/9.0 - 0.5, previousPoint.gridCoordinateY/9.0 - 0.5, 0.5),
				$"..",
				Util.LineType.ROTATED
				)		
			Draw.line(
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, -0.5),
				Vector3(point.gridCoordinateX/9.0 - 0.5, point.gridCoordinateY/9.0 - 0.5, 0.5),
				$"..",
				Util.LineType.ROTATED
				)		
		previousPoint = point
		KnotInfo.finishedDrawing.emit()

func getNearestCantorDustPoint(gridPoint : GridCoordinate):
	var nearestPoint = cantorDustPoints[0]
	var currentPoint = Vector2(gridPoint.gridCoordinateX, gridPoint.gridCoordinateY)
	for point in cantorDustPoints:
		if(point.distance_to(currentPoint) < nearestPoint.distance_to(currentPoint)):
			nearestPoint = point
	gridPoint.gridCoordinateX = nearestPoint.x
	gridPoint.gridCoordinateY = nearestPoint.y
	return gridPoint
	

func isVerticalLine(previousPoint : GridCoordinate, currentPoint : GridCoordinate) -> bool:
	return previousPoint.gridCoordinateX == currentPoint.gridCoordinateX
	
