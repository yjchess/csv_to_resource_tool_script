class_name Gatherable_Building_Stats 
extends Building_Stats

@export var has_phases: bool          = true
@export var max_phase:  int           = 2

@export var phases: Dictionary= {
	0:{"gatherable_resources" :{"food":0, "gold":0}, "phase_sprite": "farm.png"},
	1:{"gatherable_resources" :{"food":0, "gold":0}, "phase_sprite": "farm_seeded.png"},
	2:{"gatherable_resources" :{"food":10, "gold":0}, "phase_sprite": "farm_cropped.png"}
	}

@export var gatherable_resources      = {"food":0, "gold":0}

func _init(enum_value = building_enum, food_cost = cost.food, gold_cost = cost.food, hp = health, description = self.description, abilities_enums = abilities, phases = null, food_gain = [], gold_gain = []):
	super(enum_value, food_cost, gold_cost, hp, description, abilities_enums)
	max_phase = len(phases)
	if len(phases) > 1:
		has_phases = true
		max_phase = len(phases) - 1
		self.phases = {}
		for i in range(0,max_phase):
			self.phases[i] = {"gatherable_resources": {"food":food_gain[i], "gold":gold_gain[i], "phase_sprite": phases[i]}}
	else:
		gatherable_resources.food = food_gain
		gatherable_resources.gold = gold_gain
		
