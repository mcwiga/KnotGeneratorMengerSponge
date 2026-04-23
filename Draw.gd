extends Node

func line(pos1: Vector3, pos2: Vector3, parentNode: Node, lineType = Util.LineType.VERTICAL, color = Color.WHITE_SMOKE, persist_ms = 0):
	# Settings
	var lineRadius = 0.007
	var lineRes = 180
	
	var csgPolygon = CSGPolygon3D.new()
	var pathNodeDude = Path3D.new()
	var curve = Curve3D.new()
	var material = ORMMaterial3D.new()
	
	if(lineType == Util.LineType.VERTICAL):
		material.albedo_color = Color.RED
	elif(lineType == Util.LineType.HORIZONTAL):
		material.albedo_color = Color.GREEN
	else:
		material.albedo_color = Color.BLACK
	
	parentNode.add_child(pathNodeDude)
	
	curve.add_point(pos1)
	curve.add_point(pos2)
	pathNodeDude.curve = curve
	csgPolygon.set_mode(CSGPolygon3D.MODE_PATH)
	csgPolygon.material = material
	csgPolygon.path_node = pathNodeDude.get_path()
	
	var circle = PackedVector2Array()
	for degree in lineRes:
		var x = lineRadius * sin(PI *2 * degree / lineRes)
		var y = lineRadius * cos(PI *2 * degree / lineRes)
		var coords = Vector2(x, y)
		circle.append(coords)
	csgPolygon.polygon = circle
	parentNode.add_child(csgPolygon)
	
	
	#immediate_mesh.surface_add_vertex(pos1)
	#immediate_mesh.surface_add_vertex(pos2)
	#immediate_mesh.surface_end()

func point(pos: Vector3, radius,  parentNode: Node, color = Color.WHITE_SMOKE, persist_ms = 0):
	var mesh_instance := MeshInstance3D.new()
	var sphere_mesh := SphereMesh.new()
	var material := ORMMaterial3D.new()

	mesh_instance.mesh = sphere_mesh
	mesh_instance.position = pos

	sphere_mesh.radius = radius
	sphere_mesh.height = radius*2
	sphere_mesh.material = material

	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = color

	return await final_cleanup(mesh_instance, persist_ms, parentNode)

## 1 -> Lasts ONLY for current physics frame
## >1 -> Lasts X time duration.
## <1 -> Stays indefinitely
func final_cleanup(mesh_instance: MeshInstance3D, persist_ms: float, parentNode: Node):
	parentNode.add_child(mesh_instance)
	if persist_ms == 1:
		await get_tree().physics_frame
		mesh_instance.queue_free()
	elif persist_ms > 0:
		await get_tree().create_timer(persist_ms).timeout
		mesh_instance.queue_free()
	else:
		return mesh_instance
