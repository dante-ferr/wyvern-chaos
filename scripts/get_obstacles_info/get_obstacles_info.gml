// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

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
			var obj_gargoyle = "abacate"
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