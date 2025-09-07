extends Node2D

func _ready():
	import_resources_data()

	var example_dict = {}

func import_resources_data():

	var file = FileAccess.open( "res://Data/human_buildings.csv", FileAccess.READ)
	
	file.get_csv_line() #skip first line as it is the titles line
	while !file.eof_reached():
		var csv = file.get_csv_line()
		if csv[0] == "":
			break
		
		var enum_value                := int(csv[0])
		var food_cost                 := int(csv[2])
		var gold_cost                 := int(csv[3])
		var hp                        := int(csv[4])
		var description               := str(csv[5])
		var abilities           :Array = str_to_var(csv[7]) if csv[7] != "" else []
		var food_gain                  = str_to_var(csv[8])
		var gold_gain                  = str_to_var(csv[9])
		var phases              :Array = parse_string_array(csv[10]) if csv[10] != "" else []
		
		var building_stat
		if food_gain == null and gold_gain == null:
			building_stat = Building_Stats.new(enum_value, food_cost, gold_cost, hp, description, abilities)			
		else:
			building_stat = Gatherable_Building_Stats.new(enum_value, food_cost, gold_cost, hp, description, abilities, phases, food_gain, gold_gain)
		
		var building_name = Enums.human_buildings.find_key(enum_value).to_lower()
		var path = "res://resources/"+building_name+".tres"
		building_stat.take_over_path(path)
		ResourceSaver.save(building_stat, "res://resources/"+building_name+".tres")
		
	file.close()

func parse_string_array(input: String) -> Array:
	var content = input.trim_suffix("]").trim_prefix("[")
	return content.split(", ", true)
