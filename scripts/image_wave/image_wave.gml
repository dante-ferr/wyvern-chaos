// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function image_wave(){
	shader_set(shd_wave)
	shader_set_uniform_f(uTime, current_time)
	var tex = sprite_get_texture(sprite_index, image_index)
	shader_set_uniform_f(uTexel, texture_get_texel_width(tex), texture_get_texel_height(tex))
	draw_self()
	shader_reset()
}