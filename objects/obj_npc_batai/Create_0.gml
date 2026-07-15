event_inherited()

nick = "Batai"

dialogs = []
dialogs2 = []

name_dialogs = []
name_dialogs2 = []

expression_dialogs = []
expression_dialogs2 = []

var _text = load_text(global.language)

for(var i = 0; i < array_length(_text.npc_batai.normal1); i++)
{
	array_push(dialogs,_text.npc_batai.normal1[i].ctext)
}

for(var i = 0; i < array_length(_text.npc_batai.normal2); i++)
{
	array_push(dialogs2,_text.npc_batai.normal2[i].ctext)	
}

//Pega os nome
for(var i = 0; i < array_length(_text.npc_batai.normal1); i++)
{
	array_push(name_dialogs,_text.npc_batai.normal1[i].dname)
}

for(var i = 0; i < array_length(_text.npc_batai.normal2); i++)
{
	array_push(name_dialogs2,_text.npc_batai.normal2[i].dname)
}

//Pega as expressoes
for(var i = 0; i < array_length(_text.npc_batai.normal1); i++)
{
	array_push(expression_dialogs,_text.npc_batai.normal1[i].expression)
}

for(var i = 0; i < array_length(_text.npc_batai.normal2); i++)
{
	array_push(expression_dialogs2,_text.npc_batai.normal2[i].expression)
}