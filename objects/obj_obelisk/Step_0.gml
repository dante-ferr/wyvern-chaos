


event_inherited()

//State machine
switch(state)
{
	case "normal":
		//Being knocked
		if (damage_maker != noone)
		{
			/*var dist = sqrt(abs(sqr(dm_x - x)) + abs(sqr(dm_y - y)))
			var tor = (dist / 175) * (damage_maker.damage / 175)
			angle_add = -tor*/
			
			//state = "knocked"
			
			var dist = sqrt(abs(sqr(dm_x - x)) + abs(sqr(dm_y - y)))
			var tor = (dist / 30) * (damage_maker.damage / 175)
			//angle -= tor
			angle_add = -tor
 		}
		var fall_angle = 30
		var stable_angle
		if (abs(angle) < fall_angle) stable_angle = 0
		else stable_angle = 180
		
		angle += angle_add
		angle = clamp(angle, -90, 90)
		
		angle_add = angle_difference(angle_add, angle_difference(angle, stable_angle)) * .075
		break
	
	/*case "knocked":
		if (angle > -90)
		{
			//Angle
			//if (angle < -30) angle_add = lerp(angle_add, 5 * global.general_speed[0] / 2, .0065)
			//else angle_add = lerp(angle_add, 6, .001)
			if (angle < -30) angle_add -= 2
			else angle_add
			
			angle += angle_add
			
			//Speed
			hspd = angle / 75
		}
		else
		{
			//Speed
			hspd = 0
			
			//Shake
			if (fall_shake = true)
			{
				fall_shake = false
			
				camera_shake(4, 6)
			}
		}*/
		break
}