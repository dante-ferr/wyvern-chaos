


event_inherited()

//Frames speed
frame_speed[11] = 1.1

//Speed
hspd = 0
vspd = 0

start_to_up = false
max_spd_clamp = 5
fly_spd = -.75
weight = .275

//State machine
function change_dragon_state(new_state) {
	state = new_state
	switch (state)
	{
	case "fly":
		//Image
			//Animation range is defined in step
		
		break
	
	case "attack_0":
		//Image
		image_spd = .75
		
		a_start = 10
		a_end = 13
		break
	
	case "attack_1":
		//Image
		a_start = 10
		a_end = 13
		
		break
	
	case "attack_2":
		//Image
		a_start = 13
		a_end = 22
		
		break
	
	case "damage":
		//Image
		a_start = 22
		a_end = image_number - 1
		
		break
	}
}
change_dragon_state("fly")

//Fire ball
timer_attack_max = 41
timer_attack = 0

//Fly
flapping = false