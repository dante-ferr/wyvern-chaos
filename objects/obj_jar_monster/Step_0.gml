event_inherited()

//Constant x
if (abs(const_x - cx_centre) > cx_variation) cx_dir *= -1
const_x += cx_spd * cx_dir

hspd = constant_pos(x, const_x, .2, .075, run_spd)

//Spawning treasure
if (abs(x - const_x) < 40)
{
	if (timer_spawn_treasure > 0) timer_spawn_treasure --
	else
	{
		timer_spawn_treasure = timer_spawn_treasure_max
		sprite_sep(sprite_index, true, 1, 0, 0, 0)
		var trea_spawn_y = y - sep_top
		
		sprite_sep(spr_jar_monster_treasure, true, 1, 1, 1, 1)
		var trea = instance_create_layer(x, trea_spawn_y, layer, obj_jar_monster_treasure)
		trea.goal_x = room_width / 9 * 8
		trea.goal_y = obs_psl(trea.goal_x, sprite_index, global.ceil_y, y - sep_top)
		
		var explo = instance_create_layer(x, trea_spawn_y, "Particles", obj_explosion_2)
		explo.image_yscale = -1
	}
}