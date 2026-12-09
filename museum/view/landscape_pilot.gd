extends "res://museum/view/shared_landscape.gd"
## Compare the three settlements at full model scale from the survey camera.
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const OFFSETS := {
	"eneolithic": Vector2(-95,-44),
	"early_bronze": Vector2(-28,-41),
	"high_medieval": Vector2(0,-27)
}

@export_enum("bare", "eneolithic", "early_bronze", "high_medieval") var epoch := "bare"

func _ready() -> void:
	super()
	if not OFFSETS.has(epoch):
		return
	var world := Loader.load_all(epoch)
	var offset: Vector2 = OFFSETS[epoch]
	for house in world.village.houses:
		var homestead: Dictionary = Schema.load_json(Loader.homestead_path(epoch, "hs-%02d" % int(house.id)))
		var at := Vector2(house.pos[0], house.pos[1]) + offset
		if epoch == "high_medieval":
			for parcel in world.village.parcels:
				if parcel.house_id == house.id:
					var west := float(parcel.corners[0][0])
					at.x += ((west + 37.0) / float(parcel.width_m) - 1.5) * (35.0 - float(parcel.width_m))
		_place(homestead.house.model, at, float(house.yaw_deg))
	if epoch == "eneolithic":
		for item in world.village.structures:
			if str(item.model).begins_with("ENE-PALISADE"):
				_place(item.model, Vector2(item.pos[0],item.pos[1])+offset, float(item.yaw_deg))

func _place(model: String, at: Vector2, yaw_deg: float) -> void:
	var node := Catalogue.instantiate(model)
	node.position = Vector3(at.x, terrain.height_at(at.x,at.y), at.y)
	node.rotation.y = deg_to_rad(yaw_deg)
	add_child(node)
