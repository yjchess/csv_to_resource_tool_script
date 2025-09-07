extends Resource
class_name Building_Stats

@export var building_types: Array[Building_Type] = [Building_Type.NORMAL]
@export var building_enum:                   int = 0
@export var building_name:                String = "barracks"
@export var cost:                     Dictionary = {"food": 0, "gold": 0}
@export var health:                          int = 15
@export var base_path:                    String = "res://assets/human/buildings/"
@export var description:                  String = "The training facility for melee soldiers."
@export var sprite_scale:                Vector2 = Vector2(1,1)
@export var sprite_offset:               Vector2 = Vector2(0,0)
@export var abilities:                     Array =  [2]

enum Building_Type {
		NORMAL,
		GATHERABLE,
		TRAINABLE
	}

func _init(enum_value = building_enum, food_cost = cost.food, gold_cost = cost.food, hp = health, description = self.description, abilities_enums = abilities):
	building_enum = enum_value
	cost.food = food_cost
	cost.gold = gold_cost
	health = hp
	self.description = description
	abilities = abilities_enums
