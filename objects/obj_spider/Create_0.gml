event_inherited()

//Speed
hspd = 0
vspd = 0

spd = 3.1

push_resistance = 1000

//Position
var spr = sprite_index
sprite_sep(spr, true, 1, 0, 1, 0)
x = global.spawn_pos_default
y = random_range(global.ceil_y + sep_top, global.floor_y[0] - sep_bottom)

//Image
auto_side = false

//Attributes
hp = 300

//State
function spider_falling_state()
{
	state = "falling"
	a_start = 1
	a_end = 3
	
	image_spd = .7
}

function spider_uping_state()
{
	state = "uping"
	a_start = 3
	a_end = 5
	
	image_spd = .7
}

function spider_neutral_state()
{
	state = "neutral"
	a_start = 0
	a_end = 1
	
	image_spd = .7
}

//Obstacle type
resistance_type = "destructible"

//Cobweb
var cob = instance_create_layer(x, 0, "Instances_1", obj_cobweb)
cob.mom = self

//Room