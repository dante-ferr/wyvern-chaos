


event_inherited()

var part = particles_spawn(obj_poison_particles, 1, 18, x, y, 7)
for (var i = 0; i < array_length(part); i ++)
{ 
	part[i].image_blend = make_color_rgb(52, 115, 14)
}

/*if (set_att_spd = true)
{
	attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, y - obj_dragon_dad.y, 5)
	
	set_att_spd = false
}*/

image_angle = point_direction(x, y, x + hspd, y + vspd)