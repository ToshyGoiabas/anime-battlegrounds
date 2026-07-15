image_speed = 1 * global.motion	

//Controlar profundidade
mob_control_depth()

//Timer que evita click indesejado
if(click = true)
{
	timer_click-=global.delta_time

	if(timer_click <= 0) click = false
}

var _player_distance = distance_to_object(obj_player)

if(can_talk == false)
{
	if(!(_player_distance < 30)) can_talk = true
}

//Interagir com o player
player_meeting()

global.dialog_ind = current_dialog

//Dialogar
dialog()
