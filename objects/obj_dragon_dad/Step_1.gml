/// @description Insert description here
// You can write your code in this editor

event_inherited()

hspd = constant_pos(x, const_x, .2, .075, 4)

//Attacks	
var attack_change_command =	[keyboard_check_pressed(ord("Q")),
							keyboard_check_pressed(ord("W")),
							keyboard_check_pressed(ord("E"))]
var attack_command = mouse_check_button_pressed(mb_left)

for (var i = 0; i < 3; i ++)
{
	if (attack_change_command[i] = true)
	{
		current_attack = i
		break
	}
}

if (attack_command = true && busy = false) change_dragon_state("attack_" + string(current_attack))//change_state("attack_" + string(current_attack + 1))