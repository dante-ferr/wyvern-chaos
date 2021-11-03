event_inherited()

xscale = -1

hspd = constant_pos(x, const_x, .2, .075, 4)

//State Machine
switch(state)
{
	case "flying":
		//Speed
		vspd = lerp(vspd, fly_dir * fly_spd, .2)
		
		if ((y > global.floor_y[0] - 13 && fly_dir = 1) ||
		(y < global.ceil_y && fly_dir = -1))
		{
			fly_dir = -fly_dir
		}
		
		//Attack
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else
		{
			brown_d_attack()
			timer_attack = timer_attack_max
		}
		
		break
	
	case "attack":
		//Speed
		vspd = 0
		
		//Attacking
		if (frame_check(8))
		{
			push_obj(true, true, 1, attack_push, 0)
			var shot = instance_create_layer(x, y, layer, obj_brown_dragon_attack)
			shot.shooter = self
		}
		
		//Flying again
		if (frame_check(a_end))
		{
			brown_d_flying()
		}
		
		break
}