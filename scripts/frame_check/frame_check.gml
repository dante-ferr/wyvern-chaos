function frame_check(frame){
	//if (image_spd_mult != 0)
	//{
		if (frame = a_end)
		{
			return image_index >= frame - frame_add && image_index <= frame
		}
		else
		{
			return image_index >= frame && image_index < frame + frame_add
		}
	//}
}