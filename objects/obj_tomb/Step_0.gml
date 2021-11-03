


event_inherited()

//Speed
hspd = 0
vspd = 0

switch(state)
{
	case "sleeping":
		//Appearing
		if (x <= room_width / 5 * 4) tomb_appearing_state()
		
		break
	
	case "appearing":
		//Cover
		if (frame_check(a_start)) instance_create_layer(x, y, layer, obj_tomb_cover)
		
		//To idle state
		if (frame_check(a_end)) tomb_normal_state()
		
		break
		
	case "normal":
		//Attacking
		if (timer_attack_start > 0)
		{
			timer_attack_start --
		}
		else
		{
			tomb_attack_state()
			timer_attack_start = timer_attack_start_max
		}
		break
		
	case "attack":
		//Creating obstacles
		if (frame_check(14))
		{
			var obj = choose(obj_bone, obj_mummy_cloth)
			var att = instance_create_depth(x - 29, y - 16, depth + 1, obj)
			if (obj = obj_bone)
			{
				with att
				{
					//Speed
					weight = 0
					var len = 6
					var dir = point_direction(x, y, obj_dragon_dad.const_x, random_range(global.ceil_y, global.floor_y[0]))
					hspd = lengthdir_x(len, dir)
					vspd = lengthdir_y(len, dir)
				}
			}
		}
		
		/*
		if (timer_create_attack > 0)
		{
			timer_create_attack --
		}
		else
		{
			timer_create_attack = timer_create_attack_max
			
			var obj = choose(obj_bone, obj_mummy_cloth)
			var att = instance_create_depth(x, y, depth + 1, obj)
			if (obj = obj_bone)
			{
				with att
				{
					//Attributes
					hp = 100
					
					//Speed
					var xx = obj_dragon_dad.const_x
					var yy = random(global.floor_y[0])
					
					var len = 4
					var dir = point_direction(x, y, xx, yy)
					hspd = lengthdir_x(len, dir)
					vspd = lengthdir_y(len, dir)
					
					//Image
					angle_add = 9
				}
			}
		}*/
		
		//Ending attack
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else
		{
			timer_attack = timer_attack_max
			tomb_normal_state()
		}
		break
}