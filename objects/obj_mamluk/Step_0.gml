


event_inherited()

//Position
if (abs((const_x_medium + const_x_sep * sign(const_x_spd)) - const_x) < abs(const_x_spd))
{
	const_x_spd *= -1
}

const_x += const_x_spd

//Speed
hspd = constant_pos(x, const_x, .2, .075, run_spd)

//Sword
if (launched_sword != noone)
{
	if (place_meeting(x, y, launched_sword) && launched_sword.can_be_catched = true)
	{
		instance_destroy(launched_sword)
		
		with_sword = true
		launched_sword = noone
	}
}

//State machine
switch(state)
{
	case "normal":
		//Attacking
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else if (abs(const_x - x) < 8 && with_sword = true)
		{
			mamluk_attack_state()
			timer_attack = timer_attack_max
		}
		break
		
	case "attack":
		//Attack
		if (frame_check(a_start + 4))
		{
			var swo = instance_create_layer(x, y, layer, obj_mamluk_sword)
			swo.dad = self
			launched_sword = swo
			with_sword = false
		}
		
		//Returning to normal
		if (frame_check(a_end))
		{
			mamluk_normal_state()
		}
		break
}