//Profundidade
depth = 1

//Nome do personagem
nick = "NPC"

//Dialogo
talked_times = 0
current_dialog = 0
dialogs = ["Eu sou um npc :)","Olá"]
dialogs2 = ["Nos ja se falamos uai","Precisa de algo?"]
can_talk = true

//Variavel pra resetar o botão de dialogo pra não acabar pulando
click = false
time_click = 0.5
timer_click = time_click

//Interagir com o player
player_meeting = function()
{
	if(instance_exists(obj_player) and global.game_state != dialogue)
	{
		var _player_distance = distance_to_object(obj_player)
	
		if(_player_distance < 30)
		{
			//Interação :(
			var _key = gamepad_connect() == false ? max(keyboard_check_pressed(ord("C")),keyboard_check_pressed(vk_numpad0),keyboard_check_pressed(ord("K"))) : max(keyboard_check_pressed(ord("C")),keyboard_check_pressed(vk_numpad0),keyboard_check_pressed(ord("K")),gamepad_button_check_pressed(global.gamepad,gp_face2))
			
			if(_key and can_talk)
			{
				click = true
				global.letter_alpha = 0
				global.game_state = dialogue
			}
		}
	}
}

//Fazer o dialogo
dialog = function()
{
	if(global.game_state == dialogue)
	{
		global.name = nick
				
		can_talk = false
		
		if(talked_times<=0)
		{
			global.dialog_ind = current_dialog
			global.cur_dialog = dialogs[current_dialog]
		}
		
		else
		{
			global.dialog_ind = current_dialog
			global.cur_dialog = dialogs2[current_dialog]
		}
			
		var _key = gamepad_connect() == false ? max(keyboard_check_pressed(ord("C")),keyboard_check_pressed(vk_numpad0),keyboard_check_pressed(ord("K"))) : max(keyboard_check_pressed(ord("C")),keyboard_check_pressed(vk_numpad0),keyboard_check_pressed(ord("L")),gamepad_button_check_pressed(global.gamepad,gp_face2))
	
		if(_key and click == false and global.letter_alpha>=1)
		{
			//Troca a opacidade
			global.letter_alpha = 0
			
			//Proximo dialogo
			current_dialog++
			
			//Acaba o dialogo dependendo da condição
			var _condition = talked_times <=0 ? current_dialog > array_length(dialogs) - 1 : current_dialog > array_length(dialogs2) - 1
			
			if(_condition) {talked_times++;global.game_state = gameplay;}		
		}
	}
	
	else {current_dialog = 0;}
	
}