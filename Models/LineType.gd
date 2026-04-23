extends Node
class_name Util
enum LineType {
	VERTICAL,
	HORIZONTAL,
	ROTATED
}

static var fileNames = {
	"unknot": "unknot.json",
	"trefoil": "trefoil.json",
	"eight": "eight.json"
}

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

static func getFileNames():
	return fileNames
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
