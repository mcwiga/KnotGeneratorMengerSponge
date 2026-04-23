extends Object
class_name GridCoordinate

var vectorCoordinate: Vector2
var gridCoordinateX: float
var gridCoordinateY: float

func _init(vectorCoordinate: Vector2, x_coord: float, y_coord: float):
	self.vectorCoordinate = vectorCoordinate
	gridCoordinateX = x_coord
	gridCoordinateY = y_coord
