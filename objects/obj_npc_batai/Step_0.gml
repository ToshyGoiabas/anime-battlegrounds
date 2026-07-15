//Pega os trem (:
event_inherited();

if(global.game_state == dialogue)
{
	if(talked_times<=0)
	{
		global.dialog_name = name_dialogs[current_dialog]
		
		global.expression = expression_dialogs[current_dialog]
	}

	else
	{
		global.dialog_name = name_dialogs2[current_dialog]
		
		global.expression = expression_dialogs2[current_dialog]
	}
}