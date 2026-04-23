extends Node

class_name FileService

var PATH_PREFIX = "C:/Users/mcwig/OneDrive/Desktop/Temp/"

func save_array_vector(points : Array, path : String):
	var file = FileAccess.open(PATH_PREFIX + path, FileAccess.WRITE)
	var vectorToSave = []
	for point in points:
		vectorToSave.append([point.x, point.y])
	var json_string = JSON.stringify(vectorToSave)  # Convert array to JSON string
	file.store_line(json_string)  # Save data
	print("Saving Array")
	file.close()
	
func load_array(path : String):
	print(PATH_PREFIX + path)
	if not FileAccess.file_exists(PATH_PREFIX + path):
		return []  # Return an empty array if file doesn't exist

	var file = FileAccess.open(PATH_PREFIX + path, FileAccess.READ)
	var json_string = file.get_line()
	file.close()
	
	var json = JSON.new()
	var error = json.parse(json_string)
	
	if error == OK:
		var returnVector = []
		for point in json.data:	
			returnVector.append(GridCoordinate.new(Vector2(point[0], point[1]), point[0], point[1]))
		return returnVector  # Return the loaded array
	else:
		print("Error Loading Array")
		return []
