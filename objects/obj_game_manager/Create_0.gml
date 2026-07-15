depth = -1600

time_current = 0

alpha_boost1 = 2
alpha_boost2 = 2
vezes_restart = 0

update_dialogue_alpha = function()
{
	if(global.letter_alpha < 1 and global.game_state == dialogue)
	{	
		global.letter_alpha+=global.delta_time*1
	
		var _key = gamepad_connect() == true ? max(keyboard_check_pressed(ord("K")),keyboard_check_pressed(ord("X")),gamepad_button_check_pressed(global.gamepad,gp_face1)) : max(keyboard_check_pressed(ord("K")),keyboard_check_pressed(ord("X")))
	
		if(_key) global.letter_alpha = 1
	
		if(global.letter_alpha>=1) global.letter_alpha = 1
	}
	
	if(global.game_state == dialogue){global.status_alpha=0;global.dialog_alpha=lerp(global.dialog_alpha,1,0.3);}
	
	else if(global.game_state == gameplay){global.status_alpha=lerp(global.status_alpha,1,0.2);global.dialog_alpha=lerp(global.dialog_alpha,0,0.2);}
	
	if(global.dialog_name == "player")
	{
		global.npc_nick_alpha = 1
		
		if(global.player_nick_alpha >= 1 or global.player_nick_alpha <= 0) alpha_boost1*=-1
		
		global.player_nick_alpha+=alpha_boost1*global.delta_time
	}
	
	else
	{
		global.player_nick_alpha = 1
		
		if(global.npc_nick_alpha >= 1 or global.npc_nick_alpha <= 0) alpha_boost2*=-1
		
		global.npc_nick_alpha+=alpha_boost2*global.delta_time
	}
}