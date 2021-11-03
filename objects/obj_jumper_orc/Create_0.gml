


event_inherited()

//Obstacle type
resistance_type = "ghost"

//Speed
weight = .09
jump_spd = 4.5

var dragon_ydist = room_height - obj_dragon_dad.y
hspd = 0
attack_jump_start_speed_with_weight(0, dragon_ydist - 7, 0)

//Image
var time_to_y_reach = (-vspd + weight) / weight
auto_side = false
side = -1

xscale = .5
yscale = .5

a_end = 7

scale_goal = 1.25
scale_add = (-xscale + scale_goal) / (time_to_y_reach - 1)

image_spd = (5 / (time_to_y_reach * .65)) * 6

//Frames speed  r
frame_speed[4] = (5 / (time_to_y_reach * 1.35)) * 6

//Position
//show_message(dragon_ydist / (-vspd + weight))
x = obj_dragon_dad.const_x + (dragon_ydist / -vspd) * -global.general_speed[0] * 1.8
//show_message((dragon_ydist / -vspd) * -global.general_speed[0])

/*
x = obj_dragon_dad.const_x

for (var i = 0; i < image_number - 1; i ++)
{
	x += (frame_speed[i] + image_spd) * (-global.general_speed[0] / 30)
}
x -= 8*/

y = room_height

/*
fd		10
1000	