event_inherited()
randomize()

treasure_type = irandom(2)

//Speed
spd = 8
following_dragon_hspeed = false

//Image
image_spd = .75
auto_side = false

angle = random(360)
angle_spd = random_range(1, 6)
angle_dir = choose(1, -1)

switch (treasure_type)
{
	case 0:
		a_start = 0
		a_end = 4
		break
	
	case 1:
		a_start = 4
		a_end = 12
		break
	
	case 2:
		a_start = 12
		a_end = 16
		break
}

//Goal position
goal_x = 0
goal_y = 0