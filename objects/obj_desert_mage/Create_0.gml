event_inherited()

//Position
const_x = room_width / 5 * 4
const_y = room_height / 2

sprite_sep(sprite_index, false, 0, 0, 0, 1)
x = -sep_left
y = const_y

//Speed
following_dragon_hspeed = true
push_resistance = .2

//Image
auto_side = false

//Attributes
hp = 500

//State	
state = "normal"

//Obstacle type
resistance_type = "destructible"
follower_obstacle = true

//Attack
timer_attack_max = 120
timer_attack = timer_attack_max

shot_number = 2
shot_goal_x = -30
shot_goal_y = []
shot_sep = 30

shot_laser = false
timer_create_laser_explosion_max = 20
timer_create_laser_explosion = timer_create_laser_explosion_max
sl_alpha = 0

attack_frame = 14

//Room
room_disappear_pos = global.room_disappear_pos_default
plane = 0

function change_desert_m_state(new_state) {
	state = new_state
	switch(state)
	{
		case "appearing":
			//Image
			a_start = 17
			a_end = 19
			image_spd = .8
			
			side = 1
			
			//Obstacle
			resistance_type = "indestructible"
			
			break
	
		case "idle":
			//Image
			a_start = 0
			a_end = 8
			image_spd = 1
			
			side = -1
			
			//Obstacle
			resistance_type = "destructible"
			
			break
	
		case "attack":
			//Image
			a_start = 8
			a_end = 17
			image_spd = 1
			
			side = -1
			
			break
	}
}

change_desert_m_state("appearing")