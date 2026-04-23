extends Node3D

var SegmentScene = preload("res://menger_sponge.tscn")
var rotate_speed = Vector3(1, 0, 0)
var isDrawingFinished = false
var isPausedRotate = true

# Called when the node enters the scene tree for the first time.
func _input(event):
	if(event.is_action_pressed("Pause")):
		isPausedRotate = !isPausedRotate
		
func _ready():
	set_process(true)
	KnotInfo.finishedDrawing.connect(_finishedDraw)
	KnotInfo.destroyOldKnot.connect(destroySelf)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#Rotate
	var rotate_amount = rotate_speed * 0.15 * delta
	if (!isPausedRotate): 
		$MengerSponge.rotation += rotate_amount


func _on_button_pressed():
	$MengerSponge.subdivide()
	
func _finishedDraw():
	isDrawingFinished = true
	
func destroySelf():
	self.queue_free()
	


func _on_show_grid_pressed():
	pass # Replace with function body.
