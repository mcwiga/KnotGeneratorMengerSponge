extends Node

var fileService = FileService.new()
var availableKnots = ["trefoil", "unknot", "eight"]
var index = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	addSpongeToScene() # Replace with function body.
	KnotInfo.destroyOldKnot.connect(onDestroyKnot)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func addSpongeToScene():
	var cropScene = load("res://sponge_root_scene.tscn") as Resource
	var newCrop = cropScene.instantiate() as Node
	add_child(newCrop)
	newCrop.name = "SpongeRootScene"


func _on_next_knot_pressed():
	KnotInfo.destroyOldKnot.emit()
	var currentKnot = availableKnots[index % availableKnots.size()]
	var knotPoints = fileService.load_array(Util.getFileNames()[currentKnot])
	KnotInfo.create3dKnot.emit(knotPoints)
	index += 1

func onDestroyKnot():
	addSpongeToScene()
