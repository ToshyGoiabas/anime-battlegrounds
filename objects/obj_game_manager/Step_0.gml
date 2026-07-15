//Controlando vibração do gamepad
gamepad_control_vibration()

time_current++

//Fazendo o efeito de slow motion
if(global.motion < 1 && global.game_state != dialogue)
{
	global.slow_motion_seconds-=global.delta_time
	
	if(global.slow_motion_seconds <= 0) 
	global.motion = global.slow_motion_insta == false ? lerp(global.motion,1,0.2) : 1
}

else 
{
	//"Reseta" as variaveis
	global.motion = 1
	global.slow_motion_seconds = 0
}

//Debug de slow motion
if(keyboard_check_pressed(vk_alt)) slow_motion(0.4,0.1,true)

//Atualiza a opacidade das letras
update_dialogue_alpha()

//Resetando coisas do dialogo
if(global.game_state != dialogue)
{
	global.cur_dialog = undefined
	global.name = undefined
	global.dialog_ind = 0
	global.dialog_name = undefined
	global.sprite_npc = undefined
	global.sprite_npc_defined = false
}

//Pegando/atualizando a GUI a todo momento
global.gui_width = display_get_gui_width()
global.gui_height = display_get_gui_height()

//Pegando o tamanho da camera a todo momento
global.camera_width = camera_get_view_width(view_camera[0])
global.camera_height = camera_get_view_height(view_camera[0])

//Pegando o delta time
global.delta_time = delta_time/1000000

//Debug de restart
if(keyboard_check_pressed(ord("R")) or (gamepad_connect() and gamepad_button_check_pressed(global.gamepad,gp_start))) room_restart()	


if(keyboard_check_pressed(vk_tab) or (gamepad_connect() and gamepad_button_check_pressed(global.gamepad,gp_select))) global.language = global.language == en ? ptbr : en