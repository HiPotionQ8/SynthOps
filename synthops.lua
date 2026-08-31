_addon.name     = 'synthops'
_addon.author   = 'Anokata'
_addon.version  = '1.0'
_addon.commands = {'synthops'}

packets = require('packets')
local texts = require('texts')
res = require('resources')

-------------------------------------------------
-- Defaults
-------------------------------------------------
textbox_x 			= 10
textbox_y 			= 400
text_language 		= "en" 	-- en / ja
print_to_chat 		= true 	-- print the recipe in chat log (default: true)
show_textbox 		= true 	-- show recipe textbox ui (defaulkt: true)
------------------------------------------------

textbox = texts.new()
textbox:bold(true)
textbox:bg_alpha(200)
textbox:draggable(true)
textbox:font("Consolas")
textbox:pad(2)
textbox:pos(textbox_x, textbox_y)
textbox:size(10)

windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
	if id == 0x031 then -- Synth list packet
		local parseddata = packets.parse('incoming', data)
		local requested_items = {
			{id = parseddata['Field 5'], count = 1}, -- crystal field
			{id = parseddata['Field 7'], count = parseddata['Field 15']}, -- item 1
			{id = parseddata['Field 8'], count = parseddata['Field 16']}, -- item 2
			{id = parseddata['Field 9'], count = parseddata['Field 17']}, -- item 3
			{id = parseddata['Field 10'], count = parseddata['Field 18']}, -- item 4
			{id = parseddata['Field 11'], count = parseddata['Field 19']}, -- item 5
			{id = parseddata['Field 12'], count = parseddata['Field 20']}, -- item 6
			{id = parseddata['Field 13'], count = parseddata['Field 21']}, -- item 7
			{id = parseddata['Field 14'], count = parseddata['Field 22']}, -- item 8
		}
		textbox:text('Items: ')
		for tbl, item in ipairs(requested_items) do
			if item.id > 0 then
				local lang = text_language == "ja" and "ja" or "en"
				textbox:appendline(res.items[item.id][lang] .. '   x' .. item.count)
				if print_to_chat then
					windower.add_to_chat(207, res.items[item.id][lang] .. '   x' .. item.count)
				end
			end
		end
		if show_textbox then
			textbox:show()
		end
	end
	if id == 0x052 then -- npc release packet
		textbox:hide()
	end
end)

windower.register_event('addon command', function(...)
    if arg[1] == 'show' then
		textbox:show()
	elseif arg[1] == 'hide' then
		textbox:hide()
	end
end)