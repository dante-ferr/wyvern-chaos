event_inherited()

//Position
y = global.floor_y[0]

//Image
auto_side = false

//Speed
push_resistance = 1000

//Attributes
hp = 160

//Obstacle type
resistance_type = "destructible"

//Smoke
timer_create_smoke_max = [7, 16]
timer_create_smoke = random_range(timer_create_smoke_max[0], timer_create_smoke_max[1])
smoke_create_sep = 10
smoke_start_y = y - 13

var smo_ars = global.floor_y[0] / 2
smo_up = 1.5

var time_reach_top = smoke_start_y / smo_up
var tcs = round(timer_create_smoke_max[0] + timer_create_smoke_max[1] / 2)
repeat(round(time_reach_top / tcs))
{
	var xx = random_range(x - smoke_create_sep, x + smoke_create_sep)
	var yy = random_range(0, smoke_start_y)
	
	var smo = instance_create_depth(xx, yy, depth + 1, obj_campfire_smoke)
	smo.up_addition = smo_up
	smo.dad = self

	if (yy < smo_ars)
	{
		smo.image_alpha = 1 - round((smo_ars - yy) / abs(smo.up_addition)) * abs(smo.alpha_reduction)
	}
}