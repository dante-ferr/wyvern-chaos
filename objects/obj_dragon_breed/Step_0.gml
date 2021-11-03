/// @description Insert description here
// You can write your code in this editor

event_inherited()

//////Commands
//Fly
var fly_command = device_mouse_check_button(0, mb_left) || keyboard_check(vk_space)

//Default angle
if (state != "fly")
{
	angle += angle_difference(0, angle) * .35
}

//////State Machine
switch (state)
{
	case "fly":
		angle = point_direction(x, y, x + -global.general_speed[0] * 7.5, y + vspd)
		
		var fly_frame = 3
		if (fly_command) flapping = true
		else if (frame_check(5) || vspd < 0) flapping = false
		
		if (flapping = true) //Flapping
		{
			//Image
			a_start = 0
			a_end = 6
			
			image_spd = 1.2
			
			//angle = angle_difference(angle, 0) * .2
			
			//Speed
			if (frame_check(fly_frame)) start_to_up = true
			if (start_to_up = true) vspd += fly_spd
		}
		else //Gliding
		{
			//Image
			a_start = 6
			a_end = 10
			
			image_spd = 1
			
			//Speed
			start_to_up = false
			
		}
		break
	
	case "attack_0":
		
		break
	
	case "attack_1":
		
		break
	
	case "attack_2":
		
		break
	
	case "damage":
		
		break
}

if (wall_col = true)
{
	angle = 0
}

//Speed clamp
hspd = clamp(hspd, -max_spd_clamp, max_spd_clamp)
vspd = clamp(vspd, -max_spd_clamp, max_spd_clamp)