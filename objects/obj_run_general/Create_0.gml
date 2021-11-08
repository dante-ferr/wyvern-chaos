randomize()
                                                                                                                                                                                 
//End clearing
function end_clearing()
{
	//ds_list_destroy(global.zones_name)
	ds_list_destroy(obs_possible_spawn_locations)
	ds_list_destroy(wall_existence)

	ds_list_destroy(active_paths)
	for (var i = 0; i < global.max_paths; i ++)
	{
		ds_list_destroy(global.path_hist_y[i])
		ds_list_destroy(global.path_hist_size[i])
	}

	surface_free(global.path_surface)
}

//Speed
min_gspeed = -1.3
max_gspeed = -4.2

minu_to_max_spd = .1

global.general_speed = [min_gspeed, -.75, -.2]
global.general_speed_add = 0
gs_add = (max_gspeed - min_gspeed) / (minu_to_max_spd * 60 * room_speed)

//Images
global.default_fps = 1 / 6

//Room positions
global.floor_y = [room_height - 8, room_height - 16]
global.ceil_y = 8

global.room_disappear_pos_default = -200

//Obstacles

//Target
global.target_rot_add = 3

//Surface
//surface_resize(application_surface, camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]))

//////////////////// UI ////////////////////
#region UI
//Joysticks
/*var joy_num = 3
for (var i = 0; i < joy_num; i ++)
{
	var joy_size = sprite_get_width(spr_joystick)
	var joy_sep = 0//joy_size * .75
	var xx = room_width + (i - joy_num) * (joy_size + joy_sep)
	var yy = room_height - joy_size / 2 - joy_sep//(i + 1) * joy_sep
	var joystick = instance_create_layer(xx, yy, "User_Interface", obj_joystick)
	joystick.joystick_id = i
}*/
#endregion

//////////////////// ZONES ////////////////////
#region zones

global.current_zone = "Medieval City"

global.zones_names = ["Fields", "Orcs Outpost", "Medieval City", "Caves", "Dungeon", "Volcano",
"Desert", "Pyramid", "Desert City"]

global.zones = ds_grid_create(array_length(zones_names), 8)
for (var i = 0; i < array_length(zones_names); i ++)
{
	global.zones[# i, 0] = zones_names[i]
}

//Walls
global.walls = array_create(4, -1)//ds_grid_create(zones_number, 4)

//Obstacles
global.obstacles = array_create(2, -1)//ds_grid_create(zones_number, 2)
global.simultaneous_pb_max = 0
global.simultaneous_pb = 0

obj_gargoyle = "abacate"

///// ZONES INFO
function get_obstacles_info(zone) {
	switch (zone)
	{
		#region FIELDS AREA
		case "Fields":
			//Obstacles
			global.obstacles[0] = [obj_hawk, obj_bee, obj_well, obj_tree, obj_orc, obj_pigeon]
			global.obstacles[1] = [.2, .3, .05, .15, .1, .2]
			global.obstacles[2] = []
			
			global.simultaneous_pb_max = 4
			
			break

		case "Orcs Outpost":
			//Obstacles
			global.obstacles[0] = [obj_orc, obj_warrior_orc, obj_jumper_orc, obj_campfire, obj_wall_obstacles, obj_spider]
			global.obstacles[1] = [.25, .3, .25, .085, .4, .175]
			
			global.simultaneous_pb_max = 4
			
			break

		case "Medieval City":
			//Obstacles
			global.obstacles[0] = [obj_well, obj_knight, /*obj_catapult,*/ obj_archer, obj_crane, obj_tree, obj_pigeon]
			global.obstacles[1] = [.13, .06, /*.13,*/ .35, .15, .0175, .275]
			
			global.simultaneous_pb_max = 4
			
			break
			
		#endregion

		#region CAVES AREA
		case "Caves":
			//Obstacles
			global.obstacles[0] = [obj_stala, obj_brown_dragon, obj_bat, obj_screamer_bat, obj_spider]
			global.obstacles[1] = [.4, .05, .275, .175, .175]
			
			global.simultaneous_pb_max = 4
			
			break

		case "Dungeon":
			//Obstacles
			global.obstacles[0] = [obj_gargoyle, obj_bat, obj_spider, obj_skeleton, obj_thorns_trap, obj_saw, obj_fire_wizard]
			global.obstacles[1] = [.2, .25, .175, .075, .43, 1.2, .02]
			
			global.simultaneous_pb_max = 4
			
			break

		case "Volcano":
			//Obstacles
			global.obstacles[0] = [obj_fire_wizard, obj_stala, obj_lava_stone_hole, obj_lava_golem, obj_flame_dragon, obj_lava_bat]
			global.obstacles[1] = [.05, .0855, .0575, .05, .05, .1875]
			
			global.simultaneous_pb_max = 4
			
			break

		#endregion

		#region DESERT AREA
		case "Desert":
			//Obstacles
			global.obstacles[0] = [obj_snake, obj_monster_cactus, obj_cactus, obj_desert_warrior, obj_hawk, obj_mummy]
			global.obstacles[1] = [.2, .1, .5, .075, .2, .18]
			
			global.simultaneous_pb_max = 4
			
			break

		case "Pyramid":
			//Obstacles
			global.obstacles[0] = [obj_mummy, obj_spider, obj_scorpion, obj_tomb, obj_jar_monster, obj_saw]
			global.obstacles[1] = [.175, .075, 1, .05, .1, .2]
			
			global.simultaneous_pb_max = 4
			
			break

		case "Desert City":
			//Obstacles
			global.obstacles[0] = [obj_desert_warrior, obj_pigeon, obj_desert_mage, obj_palm_tree, obj_hawk]
			global.obstacles[1] = [.085, .2, .066, 0/*.325*/, .15]
			
			global.simultaneous_pb_max = 4
			
			break

		#endregion
	}
}

function get_zone_info(zone) {
	//Zone name
	global.zones[0] = ds_list_find_value(global.zones_names, zone)
	
	///// DEFAULTS
	//Not a main zone as default
	global.zones[2] = false
	
	//No walls as default
	global.walls[2] = 0
	
	///// CALLING INFO GET FUNCTIONS
	get_obstacles_info(zone)
	
	///// ZONES UNIQUE CHARACTERISTICS
	switch (zone)
	{
		#region FIELDS AREA
		case "Fields":
			//Zones
			global.zones[1] = 0 //Region
			global.zones[2] = true //I'm the main zone
			
			break

		case "Orcs Outpost":
			//zones
			global.zones[1] = 0 //Region

			//Wall
			//Wall frames
			global.walls[0] = 0
			global.walls[1] = 1

			global.walls[2] = 10 //Chance create wall
			global.walls[3] = 15 //Chance abort wall
			
			break

		case "Medieval City":
			//zones
			global.zones[1] = 0 //Region
			
			break
			
		#endregion

		#region CAVES AREA
		case "Caves":
			//zones
			global.zones[1] = 1 //Region
			global.zones[2] = true //I'm the main zone
			
			break

		case "Dungeon":
			//zones
			global.zones[1] = 1 //Region
			
			//Wall
			//Wall frames
			global.walls[0] = 0
			global.walls[1] = 1

			global.walls[2] = 20 //Chance create wall
			global.walls[3] = 0//15 //Chance abort wall
			
			break

		case "Volcano":
			//zones
			global.zones[1] = 1 //Region
			
			break

		#endregion

		#region DESERT AREA
		case "Desert":
			//zones
			global.zones[1] = 2 //Region
			global.zones[2] = true //I'm the main zone
			
			break

		case "Pyramid":
			//zones
			global.zones[1] = 2 //Region

			//Wall
			//Wall frames
			global.walls[0] = 0
			global.walls[1] = 1

			global.walls[2] = 30 //Chance create wall
			global.walls[3] = 5 //Chance abort wall
			
			break

		case "Desert City":
			//zones
			global.zones[1] = 2 //Region
			
			break

		#endregion
	}
}
get_zone_info(global.current_zone)

#endregion

//////////////////// DRAGONS, POWERUPS AND COINS ////////////////////
global.current_dragon = obj_wyler

//////////////////// OBSTACLE GENERATION SYSTEM ////////////////////
////////// PATH
#region Path
#region Path characteristics
//Multiple paths
global.max_paths = 1
active_paths = ds_list_create()
for (var i = 0; i < global.max_paths; i ++)
{
	ds_list_add(active_paths, i)
	paths[i] = true
}

chance_merge = 20
merge_path = noone

chance_create_path = 10

//Path x
global.path_x = room_width + 450
global.spawn_pos_default = room_width + 200

//Path y and path size
path_goal_dist_var = 2
path_softness = .1
space_to_path_goal_average = 215
space_to_path_goal_var = 90

path_size_softness = .35
path_size_average = 50
path_size_var = 0//19
space_to_path_size_max = 43

function reset_path (path_id) {
	path_spd[path_id] = 0
	path_goal_y[path_id] = room_height / 2
	space_to_path_goal_max[path_id] = space_to_path_goal_average
	space_to_path_goal[path_id] = space_to_path_goal_average
	merge_path[path_id] = noone
	global.path_y[path_id] = global.floor_y[0] / 2
	
	path_size_goal[path_id] = path_size_average
	path_size_spd[path_id] = 0
	space_to_path_size[path_id] = space_to_path_size_max
	global.path_size[path_id] = path_size_average
}

for (var i = 0; i < global.max_paths; i ++)
{
	reset_path(i)
}
#endregion

//Path history
#region Path History
global.draw_p = true
//global.path_surface = surface_create(room_width, room_height)
global.path_surface = surface_create(room_width, room_height)

global.path_hist_sep = 30//abs(max_gspeed)
timer_switch_hist_chunk = 0
restart_tshc = false

function reset_path_hist(path_id) {
	ds_list_clear(global.path_hist_y[path_id])
	ds_list_clear(global.path_hist_size[path_id])
	for (var j = 0; j < round(global.path_x / global.path_hist_sep); j ++)
	{
		ds_list_add(global.path_hist_y[path_id], noone)
		ds_list_add(global.path_hist_size[path_id], noone)
	}
}

for (var i = 0; i < global.max_paths; i ++)
{
	global.path_hist_y[i] = ds_list_create()
	global.path_hist_size[i] = ds_list_create()
	reset_path_hist(i)
}

#endregion
#endregion

////////// WALLS
#region Walls
wall_width = sprite_get_width(spr_wall)
wall_existence = ds_list_create()

function clear_wall_existence() {
	ds_list_clear(wall_existence)
	for (var i = 0; i < ceil(global.path_x / wall_width); i ++)
	{
		ds_list_add(wall_existence, false)
	}
}
clear_wall_existence()

wall_start_sep = global.path_x - floor(global.path_x / wall_width) * wall_width

timer_switch_wall_chunk = 0

active_wall = false
active_wall_num = 0
min_wall_num = 2

instance_create_layer(x, y, "Walls", obj_walls)
#endregion

////////// OBSTACLES
#region Obstacles
last_obs[0] = [noone, noone]

/*//General functions
function not_spawned_check() {
	if (obs = noone) not_spawned = so_chance
}*/

///// Follower obstacle
#region Follower obstacle
follower_obstacles = ds_list_create()
ds_list_add(follower_obstacles, obj_archer, obj_brown_dragon, obj_monster_cactus, obj_campfire, obj_catapult,
obj_desert_warrior, obj_desert_mage, obj_fire_wizard, obj_hawk, obj_jumper_orc, obj_knight, obj_flame_dragon,
obj_lava_golem, obj_mummy, obj_orc, obj_skeleton, obj_slime, obj_spider, obj_tomb, obj_jar_monster)

//Follower obstacle generation
function fo_spawn(obj/*, max_fellows*/) {
	if (instance_number(obj) < 1 /*max_fellows*/ && global.simultaneous_pb < global.simultaneous_pb_max)
	{
		last_obs[0] = instance_create_layer(-1000, -1000, "Instances_2", obj)
		last_obs[0].follower_obstacle = true
	}
}

#endregion

///// Stable obstacles
#region Stable Obstacles
obs_possible_spawn_locations = ds_list_create()
global.psl_step = 2
obs_psl_area_ystart = global.ceil_y
obs_psl_area_yend = global.floor_y[0]

//General functions
global.last_campfire = noone
last_saw = noone

#endregion

///// Spawn
function chance_gspeed_alteration(chances) {
	var a_len = array_length(chances)
	var ch = array_create(a_len, -4)
	for (var i = 0; i < a_len; i ++)
	{
		ch[i] = chances[i] * abs(global.general_speed[0])
	}
	return ch
}

#region Obstacles Functions
function under_path_jump_x(jump_height, jumper_spd, jumper_attack_is, jumper_attack_frames, jumper_spawn_x) {
	var jump_frames = 1.6 * jumper_attack_is * jumper_attack_frames //Number of GAME frames used to attack
	var gs = global.general_speed[0] //Current gs
	var jump_distance = 0
	
	var i = 0 //Loop index
	while (i < jump_frames)
	{
		i ++
		jump_distance += abs(gs + jumper_spd)
		if (gs > max_gspeed)
		{
			gs += global.general_speed_add * 10
		}
	}
	//jump_distance = jump_frames * abs(gs + jumper_spd)
	
	var jump_x = obj_dragon_dad.const_x + 5 + jump_distance
	var jump_dist = jumper_spawn_x - jump_x
	var future_path_x = jump_x + dist_to_frames(jump_dist, jumper_spd) * -global.general_speed[0]
	var max_jump_height = global.floor_y[0] - jump_height - path_size_average
	
	for (var i = 0; i < global.max_paths; i ++)
	{
		if (path_y_from_x(i, future_path_x) > max_jump_height)
		{
			return "cannot_spawn"
			break
		}
	}
	
	return jump_x
}

//Common obstacle functions
function obs_with_hspd(obs, hspd = -1) {		
	//var spr = object_get_sprite(obj)
	//var sep_left = sprite_get_xoffset(spr) - sprite_get_bbox_left(spr)
	var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
	
	var obs_hspd = abs(hspd + global.general_speed[0])
	var space = (spawn_x - obj_dragon_dad.const_x) / obs_hspd
	var spawn_y = obs_psl(spawn_x - (space + space * -global.general_speed_add), object_get_sprite(obs), obs_psl_area_ystart, obs_psl_area_yend) //Getting possible spawn locations
	
	if (spawn_y != noone)
	{
		last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_2", obs)
	}
}

function wall_obs(obs) {
	var spr = object_get_sprite(obs)
	sprite_sep(spr, true, 0, 0, 0, 1)
	
	var sx = (room_width + sep_left + 1)
	var spawn_x = global.path_x - (ceil((global.path_x - sx) / wall_width) - 1) * wall_width + timer_switch_wall_chunk - wall_width / 4
	var spawn_y = obs_psl(spawn_x, object_get_sprite(obs), obs_psl_area_ystart, obs_psl_area_yend) //Getting possible spawn locations
	
	if (spawn_y != noone)
	{
		var w_index = round(spawn_x / wall_width) + 1
		var previous_wall = ds_list_find_value(wall_existence, w_index - 1)
		var wall = ds_list_find_value(wall_existence, w_index)
		//var next_wall = ds_list_find_value(wall_existence, w_index + 1)
		if (previous_wall = true && wall = true)
		{
			last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_1", obs)
		}
	}
}

function static_obs(obs, obs_y) {		
	sprite_sep(object_get_sprite(obs), true, 0, 0, 0, 1)
	var spawn_x = room_width + sep_left
	
	var spawn_y
	if (obs_y = "random")
	{ 
		var spawn_y = obs_psl(spawn_x, object_get_sprite(obs), obs_psl_area_ystart, obs_psl_area_yend)
		show_message(spawn_y)
	}
	else spawn_y = obs_y
	
	if (spawn_y != noone)
	{
		last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_2", obs)
	}
}

#endregion

function obstacle_spawn(obs) {
	switch (obs)
	{
		#region Unique Obstacles
		#region Tree
		case obj_tree:
			sprite_sep(spr_tree, true, 1, 1, 1, 1)
			var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
	
			var root_height = 16
			var log_height = 32
	
			if (path_meeting(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left) = false)
			{
				//Getting possible tree sizes
				var possible_tree_sizes = ds_list_create()
				for (var i = 1; i < floor((global.floor_y[0] - global.ceil_y - root_height) / log_height); i ++)
				{
					var yy = global.floor_y[0] - root_height - (i) * log_height
					if (path_meeting(spawn_x, yy, sep_top, sep_bottom, sep_right, sep_left) = false &&
						square_collision(spawn_x, yy, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone)
					{
						ds_list_add(possible_tree_sizes, i)
					}
				}
				var list_size = ds_list_size(possible_tree_sizes)
				trunk_pieces_n = ds_list_find_value(possible_tree_sizes, irandom(list_size - 1))
	
				//Building tree
	
				if (list_size > 0)
				{
					last_obs[0] = instance_create_layer(spawn_x, global.floor_y[0], "Instances", obj_tree)
					last_obs[0].trunk_pieces_number = trunk_pieces_n
				}
			}
			break
		#endregion
		
		#region Warrior Orc
		case obj_warrior_orc:
			var spr = spr_warrior_orc
			sprite_sep(spr, true, 1, 1, 1, 1)
			var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
			var spawn_y = global.floor_y[0] - sep_bottom
	
			var wo_run_spd = -1
			var wo_jump_height = global.floor_y[0] / 2.5
			var wo_attack_is = 2
	
			//var space = (spawn_x - obj_dragon_dad.const_x) / abs(wo_run_spd + global.general_speed[0])
			//var future_chunk_x = spawn_x - (space + space * -global.general_speed_add) - 9
	
			var jump_x = under_path_jump_x(wo_jump_height, wo_run_spd, wo_attack_is, 12, spawn_x)
			if (jump_x != "cannot_spawn" &&
			square_collision(spawn_x, spawn_y, sep_top, sep_bottom, sep_right * 3, sep_left * 3, obj_warrior_orc) = noone)
			{
				last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_2", obj_warrior_orc)
				last_obs[0].jump_x = jump_x
				last_obs[0].jump_height = wo_jump_height
				last_obs[0].run_spd = wo_run_spd
				last_obs[0].attack_is = wo_attack_is
			}
			break
		#endregion
		
		#region Campfire
		case obj_campfire:
			sprite_sep(spr_campfire, true, 1, 1, 1, 1)
			var last_campfire_dist = 590
			var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
	
			if (global.last_campfire = noone || !instance_exists(global.last_campfire) || (instance_exists(global.last_campfire) && spawn_x - global.last_campfire.x > last_campfire_dist))
			{
				if ((square_collision(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone) &&
					(path_meeting(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left) = false)) //I'm not colliding with another obstacle or path
				{
					last_obs[0] = instance_create_layer(spawn_x, global.floor_y[0], "Instances", obj_campfire)
					global.last_campfire = last_obs[0]
				}
			}
			break
		#endregion
		
		#region Crane
		case obj_crane:
			//Some crane rope characteristics
			var cr_block_rope_sep = -5
			sprite_sep(spr_crane, true, 0, 0, 0, 1)
	
			//Spawn position
			var crane_spawn_y = 0
			var spawn_x = room_width + sep_left
			var sy_start = crane_spawn_y + 20
			var sy_end = crane_spawn_y + sprite_get_height(spr_crane) - (sprite_get_bbox_bottom(spr_crane_blocks) - sprite_get_yoffset(spr_crane_blocks))
			var available_space = obs_psl(spawn_x, spr_crane_blocks, sy_start, sy_end)
			if (available_space != noone/* && square_collision(spawn_x, crane_spawn_y, sep_top, sep_bottom, sep_right, sep_left, obj_crane) = false*/)
			{
				var spawn_y = random_range(sy_start + 5, sy_end - 5)
		
				//Creating objects and inserting information inside them
				var crane = instance_create_layer(spawn_x, crane_spawn_y, "Instances", obj_crane) //Creating crane
				var rope = instance_create_layer(spawn_x, y, "Instances_1", obj_crane_rope) //Creating rope
				rope.block_rope_sep = cr_block_rope_sep
				rope.sy_start = sy_start
				rope.sy_end = sy_end
				crane.rope = rope
				rope.tip_y = spawn_y - cr_block_rope_sep
			}
			break
		#endregion
		
		#region Screamer Bat
		case obj_screamer_bat:
			var spawn_x = global.spawn_pos_default //room_width + sep_left * 2 + 1
			var spawn_y = obs_psl(spawn_x, spr_screamer_bat_scream, obs_psl_area_ystart, obs_psl_area_yend) //Getting possible spawn locations
	
			if (spawn_y != noone)
			{
				last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_2", obj_screamer_bat)
			}
			break
		#endregion
		
		#region Stala
		case obj_stala:
			var chance = random(100)
			var ch_to_stala = 20
			var near_p = -1
	
			var spr = spr_stala
			sprite_sep(spr, true, 1, 1, 1, 1)
			var stala_height = sprite_get_height(spr)
	
			var np_check_pos = [room_height, 0]
	
			if (square_collision(global.spawn_pos_default, -stala_height, 0, room_height + stala_height * 2, sep_right, sep_left, obj_obstacles_dad) = noone)
			{
				for (var i = 0; i < 2; i ++)
				{
					var near_p = nearest_path(global.spawn_pos_default, np_check_pos[i])
					if (!(chance > ch_to_stala * i && chance < ch_to_stala * (i + 1)) &&
					near_p != noone)
					{
						var py = path_y_from_x(near_p, global.spawn_pos_default)
						
						var min_sep = path_size_average / 1.75
						var sep_var = 75
						//var spawn_y =	[clamp(random_range(py + ps, py + ps + max_path_sep) + sep_top, room_height - sep_top, room_height + sep_bottom),
						//				clamp(random_range(py - ps - max_path_sep, py - ps) - sep_top, -sep_top, sep_bottom)]
						var spawn_y =	[clamp(py + min_sep + sep_top + random_range(0, sep_var), room_height, 100000),
										clamp(py - min_sep - random_range(0, sep_var), 0, sep_top)]
						
						last_obs[0] = instance_create_layer(global.spawn_pos_default, spawn_y[i], "Instances_1", obj_stala)
						last_obs[0].image_index = i
					}
				}
			}
			break
		#endregion
		
		#region Thorns Trap
		case obj_thorns_trap:
			//Some info
			var spawn_x = round(global.spawn_pos_default / wall_width) * wall_width
			var spawn_y = global.floor_y[1]
	
			var spr = spr_thorns_trap
			sprite_sep(spr, false, 1, 1, 1, 1)
			var block_sep_top = 23
			var block_sep_bottom = 0
			var block_sep_right = sep_right
			var block_sep_left = sep_left
	
			//Checking obstacle collision and path collision with blocks
			if (square_collision(spawn_x, spawn_y, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone &&
			(instance_exists(last_saw) = false || last_saw.x < spawn_x - sep_left - last_saw.circle_radius - sprite_get_width(spr_saw)) &&
			path_meeting(spawn_x, spawn_y - sprite_get_height(spr) + block_sep_top, block_sep_top, block_sep_bottom, block_sep_right, block_sep_left) = false &&
			wall_collision(spawn_x, sep_right, sep_left) = true)
			{
				var tt_timer_thorns_max = 110
				var spr = spr_thorns_trap_spike
				/*var f_to_end = sprite_get_number(spr) / (6.666 * global.default_fps)
				var end_spd = -global.general_speed[0] + (f_to_end * -global.general_speed_add)
				var space_to_aend = (((-global.general_speed[0] + end_spd) * f_to_end) / 2)
				//show_debug_message(f_to_end)*/
				var spr = object_get_sprite(global.current_dragon)
				var dragon_x = [obj_dragon_dad.const_x + (sprite_get_bbox_right(spr) - sprite_get_xoffset(spr))/* + space_to_aend*/ + 20,
								obj_dragon_dad.const_x - (sprite_get_xoffset(spr) - sprite_get_bbox_left(spr))/* - space_to_aend*/ - 20]
			
				//Getting possible timer thorns
				var max_div = 3
				var possible_tt = ds_list_create()
				for (var i = 0; i < tt_timer_thorns_max / max_div; i ++)
				{
					var ptt_add = true
					for (var j = 0; j < 2; j ++)
					{
						for (var k = 0; k < 2; k ++)
						{
							var steps_to_dragon = dist_to_frames(spawn_x - dragon_x[k], 0)
							if (path_meeting(spawn_x, spawn_y - (sprite_get_height(spr_thorns_trap) * j), sep_top, sep_bottom, sep_right, sep_left) = true)
							{
								var tt_timer = i * max_div + (j * (tt_timer_thorns_max / 2))
								var ttad = tt_timer + steps_to_dragon
								var tt_at_dragon = ttad - floor(ttad / tt_timer_thorns_max) * tt_timer_thorns_max
								//Checking collision with path while the thorns are activated and at dragon_x
								//show_debug_message(j)
								if (tt_at_dragon >= tt_timer_thorns_max / 2)
								{
									ptt_add = false
									break
								}
							}
						}
					}
					if (ptt_add = true)
					{
						ds_list_add(possible_tt, i * max_div)
					}
				}
		
				//Finally creating the trap
				var list_size = ds_list_size(possible_tt)
				if (list_size > 0)
				{
					randomize()
					last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances", obj_thorns_trap)
					last_obs[0].timer_thorns_max = tt_timer_thorns_max
					last_obs[0].timer_thorns = ds_list_find_value(possible_tt, irandom(list_size - 1))
				}
				ds_list_destroy(possible_tt)
			}
			break
		#endregion
		
		#region Saw
		case obj_saw:
			//Some info
			var s_path_size = sprite_get_height(spr_saw_path)
	
			var s_circle_radius = random_range(global.floor_y[0] / 3, global.floor_y[0] / 2.2)
			var s_circle_angle = irandom(360)
			var s_circle_center_x = room_width + s_circle_radius
			var s_circle_center_y = random_range(global.ceil_y + s_circle_radius, global.floor_y[0] - s_path_size - s_circle_radius)
	
			sprite_sep(spr_saw, true, 1, 1, 1, 1)
	
			var s_max_aspd = 2.65
	
			var w_index = round(s_circle_center_x / wall_width)
			ds_list_find_value(wall_existence, w_index)
			var s_circle_sep = sprite_get_width(spr_saw) / 2 + s_circle_radius
	
			//Without collision with other saw or wall
			var obstacle = square_collision(s_circle_center_x, s_circle_center_y, s_circle_sep, s_circle_sep, s_circle_sep, s_circle_sep, obj_thorns_trap)
			var obstacle_existence = instance_exists(obstacle)
			var obstacle_conditions = obstacle_existence = true && (obstacle.layer != "Instances" && obstacle.resistance_type != "indestructible")
			var last_saw_existence = instance_exists(last_saw)
			var last_saw_distance = last_saw_existence && (last_saw.x < s_circle_center_x - s_circle_radius - last_saw.circle_radius - sprite_get_width(spr_saw) * 1.75)
			var wall_contact = wall_collision(s_circle_center_x, s_circle_sep, s_circle_sep)
	
			if ((last_saw_existence = false || last_saw_distance = true) &&
			(obstacle_existence = false || (obstacle_conditions = true)) &&
			wall_contact = true)
			{
				//Getting x of paths inside the circle perimeter
				var px_inside_border = ds_list_create()
				var max_div = 25
				var pm = false
				for (var i = 0; i < 360 / max_div; i ++)
				{
					var ang = i * max_div
					var lenx = lengthdir_x(s_circle_radius, ang)
					var leny = lengthdir_y(s_circle_radius, ang)
			
					var sep = sep_right
					if (path_meeting(s_circle_center_x + lenx, s_circle_center_y + leny, sep, sep, sep, sep) = true)
					{
						pm = true
						ds_list_add(px_inside_border, s_circle_center_x + lenx)
					}
				}
		
				//Getting possible speeds
				var possible_spd = ds_list_create()
				var spd_possibilities = 30
				for (var i = -s_max_aspd; i < s_max_aspd; i += s_max_aspd * 2 / spd_possibilities)
				{
					var spd_is_possible = true
					var list_size = ds_list_size(px_inside_border)
					for (var j = 0; j < list_size; j ++) //Using px_inside_border to define my contact with dragon
					{
						for (var k = 0; k < 1; k ++) //Checking borders too
						{
							var pxib = ds_list_find_value(px_inside_border, j)
							var saw_x = [pxib]//[pxib - sep_left, pxib + sep_right]
							//var spr = object_get_sprite(global.current_dragon)
							var dragon_x = [obj_dragon_dad.const_x] //[obj_dragon_dad.const_x + (sprite_get_bbox_right(spr) - sprite_get_xoffset(spr)),
											//obj_dragon_dad.const_x - (sprite_get_xoffset(spr) - sprite_get_bbox_left(spr))]
							var dist = saw_x[k] - dragon_x[k]
							var fto_dragon
							if (global.general_speed[0] > max_gspeed)
							{
								fto_dragon = dist_to_frames(dist, 0)
							}
							else
							{
								fto_dragon = dist / -global.general_speed[0]
							}
					
							var future_angle = s_circle_angle + (i * fto_dragon)
					
							var lenx = lengthdir_x(s_circle_radius, future_angle)
							var leny = lengthdir_y(s_circle_radius, future_angle)
							var sep = sep_right * 1.1
							if (path_meeting(s_circle_center_x + lenx, s_circle_center_y + leny, sep, sep, sep, sep) = true ||
							abs(i) < .75)
							{
								spd_is_possible = false
							}
						}
					}
			
					//Adding i to possible_spd
					if (spd_is_possible = true)
					{
						ds_list_add(possible_spd, i)
					}
				}
		
		
				//Finally creating the saw
				var list_size = ds_list_size(possible_spd)
				if (list_size > 0)
				{
					var xx = s_circle_center_x + lengthdir_x(s_circle_radius, s_circle_angle)
					var yy = s_circle_center_y + lengthdir_y(s_circle_radius, s_circle_angle)
			
					last_obs[0] = instance_create_layer(xx, yy, "Instances_1", obj_saw)
					last_obs[0].circle_radius = s_circle_radius
					last_obs[0].circle_angle = s_circle_angle
					last_obs[0].circle_center_x = s_circle_center_x
					last_obs[0].circle_center_y = s_circle_center_y
					last_obs[0].spd = ds_list_find_value(possible_spd, irandom(list_size - 1))
			
					last_saw = last_obs[0]
				}
				ds_list_destroy(possible_spd)
				ds_list_destroy(px_inside_border)
			}
			break
		#endregion
		
		#region Cactus
		case obj_cactus:
			//Some info
			var spr = spr_cactus
			sprite_sep(spr, true, 1, 1, 1, 1)
			var cactus_height = sprite_get_height(spr)
	
			var spawn_x = room_width + sep_right
			var min_y = global.floor_y[0]
			var max_y = global.floor_y[0] + cactus_height / 5 * 4
			var near_p = nearest_path(spawn_x, global.floor_y[0])
			//if (near_p != noone) show_debug_message(ds_list_find_value(global.path_hist_y[near_p], round(spawn_x / global.path_hist_sep)))
	
			if (square_collision(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left, obj_cactus) = noone &&
			near_p != noone && path_y_from_x(near_p, spawn_x) < max_y)
			{
				//Getting possible y
				var y_possibilities = 20
				var possible_y = ds_list_create()
		
				for (var i = 0; i < y_possibilities; i ++)
				{
					var yy = min_y + (max_y - min_y) / y_possibilities * i
					//show_message(yy)
					if (path_meeting(spawn_x, yy, sep_top, sep_bottom, sep_right, sep_left) = false)
					{
						//show_message(yy)
						ds_list_add(possible_y, yy)
					}
				}
		
				//Spawning
				var list_size = ds_list_size(possible_y)
		
				if (list_size > 0)
				{
					var spawn_y = ds_list_find_value(possible_y, irandom(list_size - 1))
					last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_1", obj_cactus)
				}
				ds_list_destroy(possible_y)
			}
			break
		#endregion
		
		#region Snake
		case obj_snake:
			var spr = spr_snake
			sprite_sep(spr, true, 1, 1, 1, 1)
			var s_attack_y = global.floor_y[0] / 10 * 6
			var s_attack_x = obj_dragon_dad.const_x + 250
			var s_run_speed = -.1
			var spawn_x = room_width + sep_left
			var spawn_y = global.floor_y[0] - sep_bottom
	
			var dragon_attack_contact_x = spawn_x - (s_attack_x - obj_dragon_dad.const_x)
			var near_p = nearest_path(dragon_attack_contact_x, global.floor_y[0])
			var py
			if (near_p != noone) py = path_y_from_x(near_p, dragon_attack_contact_x)
			else py = 1000
			var ps = path_size_average
	
			if (square_collision(spawn_x, spawn_y, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone &&
			py + ps < s_attack_y)
			{
				last_obs[0] = instance_create_layer(spawn_x, global.floor_y[0] - sep_bottom, "Instances_2", obj_snake)
				last_obs[0].attack_y = s_attack_y
				last_obs[0].attack_x = s_attack_x
				last_obs[0].run_spd = s_run_speed
			}
			break
		#endregion
		
		#region Scorpion
		case obj_scorpion:
			//Some info
			var s_tail_sep = 34
			sprite_sep(spr_scorpion, true, 1, 1, 1, 1)
	
			var spawn_x = room_width + sep_left
	
			//Creating a sprite and getting possible spawn locations using tail size
			var surf_w = sep_left + sep_right + s_tail_sep
			var surf_h = sep_bottom + sep_top + s_tail_sep * 2
			var scorpion_surf = surface_create(surf_w, surf_h)
			surface_set_target(scorpion_surf)
			draw_clear(c_white)
			surface_reset_target()
			var scorpion_spr = sprite_create_from_surface(scorpion_surf, 0, 0, surf_w, surf_h, false, false, surf_w / 2, surf_h / 2)
	
			var spawn_y = obs_psl(spawn_x, scorpion_spr, obs_psl_area_ystart, obs_psl_area_yend)
			surface_free(scorpion_surf)
			sprite_delete(scorpion_spr)
	
			//Creating the scorpion
			if (spawn_y != noone && wall_collision(spawn_x, sep_right, sep_left) = true)
			{
				last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances", obj_scorpion)
				last_obs[0].tail_sep = s_tail_sep
			}
			break
		#endregion
		
		#region Wall Trap
		case obj_wall_trap:
			/*
			var spr = spr_wall_trap
			sprite_sep(spr, false, 1, 1, 1, 1)
	
			var spawn_x = room_width + sep_left
			var spawn_y = global.ceil_y
	
			var obs = noone
	
			//Checking obstacle collision and path collision with blocks
			if (square_collision(spawn_x, spawn_y, sep_top, sep_bottom, sep_right, sep_left, obj_wall_trap) = noone &&
			wall_collision(spawn_x, sep_right, sep_left) = true)
			//&& !instance_exists(obj_wall_trap))
			{
				var wt_timer_smash_max = 400
				var dragon_spr = object_get_sprite(global.current_dragon)
				var dragon_x = [obj_dragon_dad.const_x + (sprite_get_bbox_right(dragon_spr) - sprite_get_xoffset(dragon_spr)) + 1,
								obj_dragon_dad.const_x - (sprite_get_xoffset(dragon_spr) - sprite_get_bbox_left(dragon_spr)) - 1]
				var my_contact_x = [spawn_x - sep_left, spawn_x + sep_right]
		
				var wall_number = 4
			
				//Getting possible timer thorns
				var max_div = 3
				var possible_wtt = ds_list_create()
				for (var i = 0; i < wt_timer_smash_max / max_div; i ++) //Timer possibility
				{
					var wt_timer_add = true
					for (var j = 0; j < wall_number; j ++) //Number of walls
					{
						for (var k = 0; k < 2; k ++) //Right and left sides
						{
							var steps_to_dragon = dist_to_frames(my_contact_x[k] - dragon_x[k], 0)
							if (path_meeting(spawn_x, spawn_y + (sprite_get_height(spr) * j), sep_top, sep_bottom, sep_right, sep_left) = true)
							{
								var tt_timer = i * max_div + j * (wt_timer_smash_max / wall_number)
								var ttad = tt_timer + steps_to_dragon
								var tt_at_dragon = ttad - floor(ttad / wt_timer_smash_max) * wt_timer_smash_max
						
								//Checking collision with path while the trap is activated and at dragon_x
								if (tt_at_dragon < wt_timer_smash_max / 4)
								{
									wt_timer_add = false
									break
								}
							}
						}
					}
					if (wt_timer_add = true)
					{
						ds_list_add(possible_wtt, i * max_div)
					}
				}
			
				//Finally creating the trap
				var list_size = ds_list_size(possible_wtt)
			
				if (list_size > 0)
				{
					randomize()
					obs = instance_create_layer(spawn_x, spawn_y, "Instances", obj_wall_trap)
					obs.timer_smash_max = wt_timer_smash_max
					obs.timer_smash = ds_list_find_value(possible_wtt, irandom(list_size - 1))
				}
				ds_list_destroy(possible_wtt)
			}
			if (obs = noone) not_spawned = so_chance*/
			break
		#endregion
		
		#region Warrior Cat
		case obj_warrior_cat:
			var spr = spr_warrior_cat
			sprite_sep(spr, true, 1, 1, 1, 1)
			var spawn_x = room_width + sep_left
			var spawn_y = global.floor_y[0] - sep_bottom
	
			var c_attack_x = room_width / 10 * 7
			var c_min_attack_y = global.floor_y[0] / 2
			var c_run_spd = -1
			var attack_x_chunk = spawn_x + c_run_spd * dist_to_frames(spawn_x - c_attack_x, c_run_spd)
			//show_message(c_run_spd * dist_to_frames(spawn_x - c_attack_x, c_run_spd))
	
			if (square_collision(spawn_x, spawn_y, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone)
			{
				var can_spawn = true
				var y_can_spawn = global.floor_y[0] - c_min_attack_y
				for (var i = 0; i < global.max_paths; i ++)
				{
					if (path_y_from_x(i, attack_x_chunk) + path_size_average > y_can_spawn)
					{
						can_spawn = false
						break
					}
				}
		
				if (can_spawn = true)
				{
					last_obs[0] = instance_create_layer(spawn_x, spawn_y, "Instances_2", obj_warrior_cat)
					last_obs[0].run_spd = c_run_spd
					last_obs[0].attack_x = c_attack_x
					last_obs[0].min_attack_y = c_min_attack_y
				}
			}
			break
		#endregion
		
		#region Column
		case obj_column:
			sprite_sep(spr_column, true, 1, 1, 1, 1)
			var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
	
			var col_chunk_height = sep_top
	
			if (path_meeting(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left) = false)
			{
				//Getting possible tree sizes
				var possible_column_sizes = ds_list_create()
				for (var i = 1; i < floor((global.floor_y[0] - global.ceil_y) / col_chunk_height); i ++)
				{
					var yy = global.floor_y[0] - i * col_chunk_height
					if (path_meeting(spawn_x, yy, sep_top, sep_bottom, sep_right, sep_left) = false &&
						square_collision(spawn_x, yy, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone)
					{
						ds_list_add(possible_column_sizes, i)
					}
				}
				var list_size = ds_list_size(possible_column_sizes)
				var col_height = ds_list_find_value(possible_column_sizes, irandom(list_size - 1))
	
				//Building column
				if (list_size > 0)
				{
					last_obs[0] = instance_create_layer(spawn_x, global.floor_y[0], "Instances", obj_column)
					last_obs[0].col_height = col_height
				}
			}
			break
		#endregion
		#endregion
		
		
		#region Common Obstacles
		#region Obs With Hspd
			case obj_bee: case obj_pigeon: case obj_bat: case obj_gargoyle:
				obs_with_hspd(obs, -1)
				break
		#endregion
		
		#region Wall Obstacles
			case obj_wall_obstacles:
				wall_obs(obs)
				break
		#endregion
		
		#region Static Obstacles
			case obj_thorns_balloon:
				static_obs(obs, "random")
				break
			
			case obj_lava_stone_hole: case obj_well:
				static_obs(obs, global.floor_y[0])
				break
		#endregion
		#endregion
		
		//Follower Obstacles
		default:
			fo_spawn(obs)
			break
	}
}

function obs_spawn()
{
	/*
	switch(global.current_zone)
	{
		case -1:
			
			break
		
		#region Fields
		case 0:
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.16, .3, .2, .15, .05]))
			switch (so_chance)
			{
				//case 0: static_obs(obj_thorns_balloon, "random") break
				case 1: obs_with_hspd(obj_bee, bee_hspd) break
				case 2: obs_with_hspd(obj_pigeon, bee_hspd) break
				case 3: tree_sgen() break
				case 4: ground_obs(obj_well)
					break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 2
			switch (follower_obstacle_choose([.1, .2]))
			{
				case 0:
					fo_spawn(obj_orc, global.simultaneous_pb_max)
					break
				
				case 1:
					fo_spawn(obj_hawk, global.simultaneous_pb_max)
					break
			}
			break
		#endregion
	
		#region Orcs Outpost
		case 1: 
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.17, .4, 0.3, .085]))
			switch (so_chance)
			{
				case 0: static_obs(obj_thorns_balloon, "random") break
				case 1: wall_obs(obj_wall_obstacles) break
				case 2: warrior_orc_sgen() break
				case 3: campfire_sgen() break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 3
			switch (follower_obstacle_choose([.25, .25]))
			{
				case 0: fo_spawn(obj_orc, global.simultaneous_pb_max) break
				case 1: fo_spawn(obj_jumper_orc, 1) break
			}
			break
		#endregion
		
		#region Medieval City
		case 2:
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([0.2, .13, .0175, .275, .15]))
			switch (so_chance)
			{
				case 0: static_obs(obj_thorns_balloon, "random") break
				case 1: ground_obs(obj_well) break
				case 2: tree_sgen() break
				case 3: obs_with_hspd(obj_pigeon, bee_hspd) break
				case 4: crane_sgen() break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 3
			switch (follower_obstacle_choose([.06, .13, .35]))
			{
				case 0: fo_spawn(obj_knight, 1) break
				case 1: fo_spawn(obj_catapult, global.simultaneous_pb_max) break
				case 2: fo_spawn(obj_archer, global.simultaneous_pb_max) break
			}
			break
		#endregion
		
		#region Caves
		case 3:
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.4, .275, .175]))
			switch (so_chance)
			{
				case 0: stala_sgen() break
				case 1: obs_with_hspd(obj_bat, bee_hspd) break
				case 2: screamer_b_sgen() break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 3
			switch (follower_obstacle_choose([.05, .22]))
			{
				case 0: fo_spawn(obj_brown_dragon, 2) break
				case 1: fo_spawn(obj_slime, global.simultaneous_pb_max) break
			}
			break
		#endregion
		
		#region Dungeon
		case 4:
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.25, .43, 1.2]))
			switch (so_chance)
			{
				case 0: obs_with_hspd(obj_bat, bee_hspd) break
				case 1: thorns_t_sgen() break
				case 2: saw_sgen()
					break
			}

			//Follower obstacle
			global.simultaneous_pb_max = 3
			switch (follower_obstacle_choose([.2, .175, .075, .02]))
			{
				case 0: fo_spawn(obj_slime, global.simultaneous_pb_max) break
				case 1: fo_spawn(obj_spider, global.simultaneous_pb_max)break
				case 2: fo_spawn(obj_skeleton, global.simultaneous_pb_max) break
				case 3: fo_spawn(obj_fire_wizard, 1) break
			}
			break
		#endregion
		
		#region Volcano
		case 5:
			//[obj_fire_wizard, obj_stala, obj_lava_stone_hole, obj_lava_golem, obj_flame_dragon, obj_lava_bat]
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.0855, .0575, .1875]))
			switch (so_chance)
			{
				case 0: stala_sgen() break
				case 1: static_obs(obj_lava_stone_hole, global.floor_y[0]) break
				case 2: obs_with_hspd(obj_lava_bat, bee_hspd) break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 3
			switch (follower_obstacle_choose([.05, .05, .05]))
			{
				case 0: fo_spawn(obj_lava_golem, 1) break
				case 1: fo_spawn(obj_flame_dragon, 1) break
				case 2: fo_spawn(obj_fire_wizard, global.simultaneous_pb_max) break
			}
			break
		#endregion
		
		#region Desert
		case 6:
			//[obj_snake, obj_monster_cactus, obj_cactus, obj_desert_warrior, obj_hawk, obj_mummy]
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.5, .2]))
			switch (so_chance)
			{
				case 0: cactus_sgen() break
				case 1: snake_sgen() break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 4
			switch (follower_obstacle_choose([.1, .075, .2, .18]))
			{
				case 0: fo_spawn(obj_monster_cactus, 2) break
				case 1: fo_spawn(obj_desert_warrior, 1) break
				case 2: fo_spawn(obj_hawk, 2) break
				case 3: fo_spawn(obj_mummy, global.simultaneous_pb_max) break
			}
			break
		#endregion
		
		#region Pyramid
		case 7:
			//[obj_mummy, obj_spider, obj_scorpion, obj_tomb, obj_jar_monster, obj_wall_trap, obj_saw]
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([1, .2, .2]))
			switch (so_chance)
			{
				case 0: scorpion_sgen() break
				case 1: thorns_t_sgen() break
				case 2: saw_sgen() break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 4
			switch (follower_obstacle_choose([.175, .1, .075, .05]))
			{
				case 0: fo_spawn(obj_mummy, global.simultaneous_pb_max) break
				case 1: fo_spawn(obj_jar_monster, global.simultaneous_pb_max) break
				case 2: fo_spawn(obj_spider, 2) break
				case 3: fo_spawn(obj_tomb, 1) break
			}
			break
		#endregion
		
		#region Desert City
		case 8:
			//[obj_desert_warrior, obj_pigeon, obj_mamluk, obj_warrior_cat, obj_palm_tree, obj_hawk]
			//Stable obstacles
			so_chance = draw_with_chance(chance_gspeed_alteration([.2, .325]))
			switch (so_chance)
			{
				case 0: obs_with_hspd(obj_pigeon, bee_hspd) break
				case 1: w_cat_sgen() break
				case 2: /*palm_t_sgen()*//* break
			}
		
			//Follower obstacle
			global.simultaneous_pb_max = 4
			switch (follower_obstacle_choose([.085, .066, .15]))
			{
				case 0: fo_spawn(obj_desert_warrior, 1) break
				case 1: fo_spawn(obj_mamluk, 1) break
				case 2: fo_spawn(obj_hawk, 2) break
			}
			break
		#endregion
	}*/
	
	/*if (not_spawned != noone)
	{
		obs_spawn()
	}*/
}
#endregion

/*else if (ds_list_find_index(ground_obs, obs)) //I am a ground obstacle
{
	var spr = object_get_sprite(obj)
	sprite_sep(spr, true, 1, 1, 1, 1)
	var spawn_x = global.spawn_pos_default//room_width + sep_left * 2 + 1
	
	if ((square_collision(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone) &&
		(path_meeting(spawn_x, global.floor_y[0], sep_top, sep_bottom, sep_right, sep_left) = false)) //I'm not colliding with another obstacle or path
	{
		last_obs[0] = instance_create_layer(spawn_x, global.floor_y[0], "Instances", obs)
	}
}*/