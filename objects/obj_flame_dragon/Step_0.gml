


event_inherited()

//Image
xscale = -1

//Position
var const_x = room_width - 32
var const_y = global.floor_y[0] / 2
var dist_fraction = .2
var amount = .075
var max_spd = 4
hspd = constant_pos(x, const_x, dist_fraction, amount, max_spd)
vspd = constant_pos(y, const_y, dist_fraction, amount, max_spd)
		
//State Machine
switch(state)
{
	case "normal":
		//Speed
		vspd = 0
		
		//Attack
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else
		{
			f_dragon_attack_state()
			timer_attack = timer_attack_max
		}
		
		break
	
	case "attack":
		//Speed
		hspd = 0
		vspd = 0
		
		if (frame_check(14))
		{
			//Creating attack
			var start_angle = random(360)
			var angle_add = choose(-.7, .7)
			var fb_number = 4 
			for (var i = -1; i < fb_number; i ++)
			{
				var flame = instance_create_layer(x, y, "Instances_3", obj_flame_dragon_fire_ball)
				if (i = -1)
				{
					flame.i_am_pivot = true
					flame.x -= 25
				}
				else
				{
					flame.i_am_pivot = false
					flame.pivot_x = x - 25
					flame.angle_in_pivot = start_angle + i * 360 / fb_number
					flame.angle_add = angle_add
				}
				
				//Push
				push_obj(true, true, 1, attack_push, 0)
			}
		}
		
		//Flying Again
		if (frame_check(a_end))
		{
			f_dragon_normal_state()
		}
		
		break
}