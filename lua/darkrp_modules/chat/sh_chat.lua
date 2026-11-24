-- [yue]: darkrp_modules\chat\sh_chat.yue
if not Chat then -- 2
	Chat = { } -- 2
end -- 2
local _obj_0 = Chat -- 3
_obj_0.list = _obj_0.list or { } -- 3
local _obj_1 = Chat -- 4
_obj_1.commands = _obj_1.commands or { } -- 4
local _obj_2 = Chat -- 5
_obj_2.aliases = _obj_2.aliases or { } -- 5
local _obj_3 = Chat -- 6
_obj_3.console_commands = _obj_3.console_commands or { } -- 6
local meta = FindMetaTable("Player") -- 8
local emeta = FindMetaTable("Entity") -- 9
meta.Typing = function(self) -- 11
	return self:GetNWString("evilrp_typing", nil) -- 11
end -- 11
meta.SetTyping = function(self, str) -- 12
	return self:SetNWString("evilrp_typing", str) -- 12
end -- 12
Chat.Process = function(ply, str) -- 14
	for alias, command in pairs(Chat.aliases) do -- 15
		if string.Left(str, #alias) == alias then -- 16
			str = string.format("/%s %s", command, string.sub(str, #alias + 1)) -- 17
			break -- 18
		end -- 16
	end -- 18
	local lang, command, args = string.match(str, "^[/!](%w+)%.(%w+)%s*(.-)%s*$") -- 19
	if true or not Language.Lookup[lang] then -- 20
		lang = nil -- 23
		command, args = string.match(str, "^[/!](%w+)%s*(.-)%s*$") -- 24
		if not command then -- 25
			command, args = "say", string.Trim(str) -- 26
		end -- 25
	else -- 28
		lang = string.lower(lang) -- 28
	end -- 20
	return lang, string.lower(command), args -- 29
end -- 14
Chat.GetTargets = function(pos, range, range_muffled, with_entities) -- 31
	local range_max = math.max(range, range_muffled) -- 32
	local targets = { } -- 33
	for _, ent in pairs(ents.FindInSphere(pos, range_max)) do -- 34
		local _continue_0 = false -- 35
		repeat -- 35
			if not ent:IsPlayer() and (not with_entities or not ent.OnHear) then -- 35
				_continue_0 = true -- 35
				break -- 35
			end -- 35
			local dist = ent:GetPos():DistToSqr(pos) -- 36
			if ent:CanHear(pos) then -- 37
				if dist < range_max ^ 2 then -- 38
					targets[#targets + 1] = ent -- 38
				end -- 38
			elseif dist <= range_muffled then -- 39
				if dist <= range_muffled ^ 2 then -- 40
					targets[#targets + 1] = ent -- 40
				end -- 40
			end -- 37
			_continue_0 = true -- 35
		until true -- 40
		if not _continue_0 then -- 40
			break -- 40
		end -- 40
	end -- 40
	return targets -- 41
end -- 31
Chat.Parse = function(ply, str) -- 43
	local lang, cmd, args = Chat.Process(ply, str) -- 44
	if CLIENT then -- 45
		if Chat.console_commands[cmd] then -- 46
			return console.Parse(lp, Chat.console_commands[cmd], args) -- 47
		else -- 49
			return netstream.Send("ParseChat", str) -- 49
		end -- 46
	else -- 51
		if Chat.ThoughtPolice(ply, str) then -- 51
			return -- 51
		end -- 51
		local command = Chat.commands[cmd] -- 52
		if not command then -- 53
			ply:SendChat("ERROR", "Unknown command: " .. tostring(cmd)) -- 54
			return -- 55
		end -- 53
		return command:Handle(ply, lang, cmd, args) -- 56
	end -- 45
end -- 43
Chat.Autopretty = function(ply, text) -- 58
	for k, v in pairs(Chat.StupidMistakes) do -- 59
		local st_start, st_end = string.find(string.lower(text), " " .. tostring(k) .. " ") -- 60
		if st_start then -- 61
			text = tostring(string.sub(text, 1, st_start - 1)) .. " " .. tostring(v) .. " " .. tostring(string.sub(text, st_end + 1)) -- 62
		end -- 61
		local st_start_comma, st_end_comma = string.find(text, " " .. tostring(k) .. ",") -- 63
		if st_start_comma then -- 64
			text = tostring(string.sub(text, 1, st_end_comma - 1)) .. " " .. tostring(v) .. "," .. tostring(string.sub(text, st_end_comma + 1)) -- 65
		end -- 64
		local st_beginning = string.sub(text, 1, string.len(k) + 1) -- 66
		if st_beginning == (tostring(k) .. " ") or string.lower(text) == k then -- 67
			text = tostring(v) .. tostring(string.sub(text, string.len(k) + 1)) -- 68
		end -- 67
		local st_ending = string.sub(text, string.len(text) - string.len(" " .. tostring(k)) + 1) -- 69
		if st_ending == (" " .. tostring(k)) then -- 70
			text = string.sub(text, 1, string.len(text) - string.len(" " .. tostring(k))) .. " " .. tostring(v) -- 71
		end -- 70
	end -- 71
	local fix_illiterate = string.sub(text, 1, 1) -- 72
	text = string.upper(fix_illiterate) .. string.sub(text, 2, string.len(text)) -- 73
	local fix_illiterate_2 = string.sub(text, -1) -- 74
	if "." == fix_illiterate_2 or "!" == fix_illiterate_2 or "?" == fix_illiterate_2 or ":" == fix_illiterate_2 or ";" == fix_illiterate_2 or "," == fix_illiterate_2 then -- 76
	else -- 79
		text = text .. "." -- 80
	end -- 80
	return text -- 81
end -- 58
Chat.SkumSpeak = function(ply, text) -- 84
	text = string.lower(text) -- 85
	text = string.gsub(text, "%p", "") -- 86
	text = string.Trim((string.gsub(text, "%s+", " "))) -- 87
	for k, v in pairs(Chat.SkumAccent) do -- 88
		local st_start, st_end = string.find(text, " " .. tostring(k) .. " ", 1, true) -- 89
		if st_start then -- 90
			text = tostring(string.sub(text, 1, st_start - 1)) .. " " .. tostring(v) .. " " .. tostring(string.sub(text, st_end + 1)) -- 91
		end -- 90
		local st_beginning = string.sub(text, 1, string.len(k) + 1) -- 92
		if st_beginning == (tostring(k) .. " ") or text == k then -- 93
			text = tostring(v) .. tostring(string.sub(text, string.len(k) + 1)) -- 94
		end -- 93
		local st_ending = string.sub(text, string.len(text) - string.len(" " .. tostring(k)) + 1) -- 95
		if st_ending == (" " .. tostring(k)) then -- 96
			text = string.sub(text, 1, string.len(text) - string.len(" " .. tostring(k))) .. " " .. tostring(v) -- 97
		end -- 96
	end -- 97
	return text -- 98
end -- 84
Chat.Speech = function(ply, text) -- 101
	if ply:HasOddity(ODDITY_SKUMBORN) then -- 102
		return Chat.SkumSpeak(ply, text) -- 103
	end -- 102
	return Chat.Autopretty(ply, text) -- 104
end -- 101
Chat.ThoughtPolice = function(ply, text) -- 106
	local _list_0 = Chat.BadWords -- 107
	for _index_0 = 1, #_list_0 do -- 107
		local bad = _list_0[_index_0] -- 107
		if string.find(text:lower(), bad) then -- 108
			net.Start("evilrp_jumpscare") -- 109
			net.Send(ply) -- 110
			ply:SendChat("ERROR", "'" .. tostring(bad) .. "'") -- 111
			CRIMES.thought:CommittedBy(ply) -- 112
			return true -- 113
		end -- 108
	end -- 113
	return false -- 114
end -- 106
if CLIENT then -- 116
	Chat.Create = function() -- 117
		local panel = GUI.Get("Chat") -- 118
		if IsValid(panel) then -- 119
			local buffer = panel:ExportBuffer() -- 120
			return GUI.Open("Chat"):ImportBuffer(buffer) -- 121
		else -- 123
			return GUI.Open("Chat") -- 123
		end -- 119
	end -- 117
	Chat.Bind = function(bind, down) -- 125
		if down and bind:find("messagemode") then -- 126
			Chat.Show() -- 127
			return true -- 128
		end -- 126
	end -- 125
	Chat.Show = function() -- 130
		return GUI.Get("Chat"):Show() -- 130
	end -- 130
	Chat.Hide = function() -- 132
		GUI.Get("Chat"):Hide() -- 133
		if lp:Typing() ~= nil then -- 134
			lp:SetTyping(nil) -- 135
			return netstream.Send("Typing", nil) -- 136
		end -- 134
	end -- 132
	Chat.DisplayName = function(data) -- 140
		local sender = data.sender -- 141
		if IsValid(sender) and sender:IsPlayer() and sender.IName then -- 142
			return sender:IName() -- 143
		end -- 142
		return data.name -- 144
	end -- 140
	Chat.Receive = function(name, data) -- 146
		if isstring(data) then -- 147
			data = { -- 147
				text = data -- 147
			} -- 147
		end -- 147
		local command = Chat.list[name] -- 148
		local message, console_message = command:OnReceive(data) -- 149
		if isstring(message) then -- 150
			return GUI.Get("Chat"):AddMessage(message, console_message, command.tabs) -- 152
		end -- 150
	end -- 146
	netstream.Hook("SendChat", function(payload) -- 154
		return Chat.Receive(payload.__type, payload) -- 155
	end) -- 154
end -- 116
if SERVER then -- 157
	netstream.Hook("ParseChat", Chat.Parse) -- 158
	netstream.Hook("Typing", function(ply, cmd) -- 160
		if cmd and Chat.commands[cmd] then -- 161
			return ply:SetTyping(cmd) -- 162
		else -- 164
			return ply:SetTyping(nil) -- 164
		end -- 161
	end) -- 160
	Chat.Send = function(name, data, targets) -- 166
		if isstring(data) then -- 167
			data = { -- 167
				text = data -- 167
			} -- 167
		end -- 167
		data.__type = name -- 168
		if not istable(targets) then -- 169
			targets = { -- 169
				targets -- 169
			} -- 169
		end -- 169
		return netstream.Send(targets, "SendChat", data) -- 170
	end -- 166
	GM.PlayerSay = function(self, ply, text, t) -- 172
		Chat.Parse(ply, text) -- 173
		return "" -- 174
	end -- 172
end -- 157
meta.SendChat = function(self, name, data) -- 176
	if CLIENT then -- 177
		assert(self == lp, "Attempt to SendChat to a non-local player") -- 178
		return Chat.Receive(name, data) -- 179
	else -- 181
		return Chat.Send(name, data, self) -- 181
	end -- 177
end -- 176
Chat.StupidMistakes = { -- 184
	["i"] = "I", -- 184
	["u"] = "you", -- 185
	["r"] = "are", -- 186
	["dont"] = "don't", -- 187
	["cant"] = "can't", -- 188
	["wont"] = "won't", -- 189
	["doesnt"] = "doesn't", -- 190
	["didnt"] = "didn't", -- 191
	["youve"] = "you've", -- 192
	["i'll"] = "I'll", -- 193
	["itll"] = "it'll", -- 194
	["wouldnt"] = "wouldn't", -- 195
	["shouldnt"] = "shouldn't", -- 196
	["couldnt"] = "couldn't", -- 197
	["whos"] = "who's", -- 198
	["weve"] = "we've", -- 199
	["arent"] = "aren't", -- 200
	["ive"] = "I've", -- 201
	["i've"] = "I've", -- 202
	["hes"] = "he's", -- 203
	["shes"] = "she's", -- 204
	["her's"] = "hers", -- 205
	["whatre"] = "what're", -- 206
	["wheres"] = "where's", -- 207
	["youre"] = "you're", -- 208
	["theres"] = "there's", -- 209
	["theyre"] = "they're", -- 210
	["theyve"] = "they've", -- 211
	["im"] = "I'm", -- 212
	["i'm"] = "I'm", -- 213
	["youll"] = "you'll", -- 214
	["ol"] = "ol'", -- 215
	["k"] = "okay", -- 216
	["ok"] = "okay", -- 217
	["ye"] = "yeah", -- 218
	["yea"] = "yeah", -- 219
	["idk"] = "I don't know", -- 220
	["wtf"] = "what the fuck", -- 221
	["rn"] = "right now", -- 222
	["gtg"] = "gotta go", -- 223
	["brb"] = "be right back", -- 224
	["cmon"] = "c'mon", -- 225
	["lol"] = "heh", -- 226
	["lel"] = "*gag*", -- 227
	["kek"] = "hrk", -- 228
	["lmao"] = "haha", -- 229
	["lmfao"] = "HAHA", -- 230
	["rofl"] = "pfftaha", -- 231
	["roflmao"] = "PFFFTHAH", -- 232
	["nvm"] = "never mind", -- 233
	["aint"] = "ain't", -- 234
	["killin"] = "killin'", -- 235
	["yknow"] = "y'know", -- 236
	["n"] = "n'", -- 237
	["fuckin"] = "fuckin'", -- 238
	["eatin"] = "eatin'", -- 239
	["drinkin"] = "drinkin'", -- 240
	["huntin"] = "huntin'", -- 241
	["lookin"] = "lookin'", -- 242
	["searchin"] = "searchin'", -- 243
	["shittin"] = "shittin'", -- 244
	["jokin"] = "jokin'", -- 245
	["gettin"] = "gettin'", -- 246
	["lettin"] = "lettin'", -- 247
	["fightin"] = "fightin'", -- 248
	["gettin"] = "gettin'", -- 249
	["motherfuckin"] = "motherfuckin'", -- 250
	["ballin"] = "ballin'", -- 251
	["rockin"] = "rockin'", -- 252
	["bangin"] = "bangin'", -- 253
	["rollin"] = "rollin'", -- 254
	["movin"] = "movin'", -- 255
	["somethin"] = "somethin'", -- 256
	["doin"] = "doin'", -- 257
	["th"] = "th'", -- 258
	["tha"] = "tha'", -- 259
	["tho"] = "though", -- 260
	["frick"] = "fuck", -- 261
	["pls"] = "please", -- 262
	["plz"] = "please", -- 263
	["pwned"] = "ruined", -- 264
	["pwn"] = "ruin", -- 265
	["rekt"] = "ruined", -- 266
	["cuz"] = "because", -- 267
	["dw"] = "don't worry", -- 268
	["ty"] = "thank you", -- 269
	["np"] = "no problem", -- 270
	["omw"] = "on my way", -- 271
	["thx"] = "thanks", -- 272
	["gg"] = "gluh", -- 273
	["money"] = "bone", -- 274
	["would of"] = "would've", -- 275
	["should of"] = "should've", -- 276
	["could of"] = "could've", -- 277
	["alot"] = "a lot", -- 278
	["mb"] = "my bad", -- 279
	["mfer"] = "motherfucker" -- 280
} -- 183
Chat.SkumAccent = { -- 284
	["kommission"] = "BIG K", -- 284
	["urchin"] = "money man", -- 285
	["konvict"] = "wage slave", -- 286
	["gun"] = "whizbang", -- 287
	["guns"] = "whizbangz", -- 288
	["security"] = "soldier boyz", -- 289
	["sociosec"] = "soldier boyz", -- 290
	["cannery"] = "can place", -- 291
	["recycling plant"] = "trash place", -- 292
	["scum"] = "sckum", -- 293
	["skum"] = "sckum", -- 294
	["crap"] = "pooh", -- 295
	["shit"] = "shiet", -- 296
	["bitch"] = "b wurd", -- 297
	["asshole"] = "pooh hole", -- 298
	["fuck"] = "fawk", -- 299
	["motherfucker"] = "mutherfawkah", -- 300
	["slop skull"] = "big head", -- 301
	["slop skulls"] = "big heads", -- 302
	["eyeshine"] = "eyeballshine", -- 303
	["booze barrel"] = "beer buckit", -- 304
	["money"] = "kash", -- 305
	["rat"] = "fuzzfawk", -- 306
	["rats"] = "fuzzfawks", -- 307
	["factory"] = "place" -- 308
} -- 283
Chat.BadWords = { -- 311
	"nigger", -- 311
	"tranny", -- 311
	"nigga", -- 311
	"kike", -- 311
	"autism", -- 311
	"autistic", -- 311
	"autist", -- 311
	"trannies", -- 311
	"faggot", -- 311
	"fag", -- 311
	"fgt", -- 311
	"libtard", -- 311
	"retard", -- 311
	"gmyza", -- 311
	"poggers", -- 311
	"pogchamp", -- 311
	"prole gaming", -- 311
	"omegalol", -- 311
	"kekw", -- 311
	"trihard7", -- 311
	"ur mom", -- 311
	"ur mum", -- 311
	"bri-ish", -- 311
	"bri'ish", -- 311
	"nword", -- 311
	"rdm", -- 311
	"nlr", -- 311
	"failrp", -- 311
	"chad", -- 311
	"hoes mad", -- 311
	"yeet", -- 311
	"corpsed", -- 311
	"kek", -- 311
	"chungus", -- 311
	"pog", -- 311
	"fortnite", -- 311
	"skinwalk", -- 311
	"skinshift", -- 311
	"skin walk", -- 311
	"skin shift", -- 311
	"unbindall", -- 311
	"white walking", -- 311
	"weeb", -- 311
	"weeaboo", -- 311
	"amogus", -- 311
	"amog us", -- 311
	"pretty cringe", -- 311
	"that's cringe", -- 311
	"redpilled", -- 311
	"tradcath", -- 311
	"zoomer", -- 311
	"boomer", -- 311
	"doomer", -- 311
	"groyper", -- 311
	"bluepill", -- 311
	"redpill", -- 311
	"tradwife", -- 311
	"blackpill", -- 311
	"big chungus", -- 311
	"spongebob", -- 311
	"impostor among us", -- 311
	"imposter among us", -- 311
	"ligma", -- 311
	"trolled", -- 311
	"deez", -- 311
	"swag", -- 311
	"font", -- 311
	"bussin", -- 311
	"sussy", -- 311
	"bussy", -- 311
	"meme", -- 311
	"koom", -- 311
	"niglet", -- 311
	"stem cell meat", -- 311
	"make me butcher", -- 311
	"nlgger", -- 311
	"nlgga", -- 311
	"nlg", -- 311
	"bruh", -- 311
	"allah", -- 311
	"akbar", -- 311
	"alahu", -- 311
	"ackbar", -- 311
	"lifeweb", -- 311
	"cuck", -- 311
	"coom", -- 311
	"tryhard", -- 311
	"morbius", -- 311
	"morbin", -- 311
	"/advert", -- 311
	"skibidi", -- 311
	"rizz", -- 311
	"gyatt", -- 311
	"solta" -- 311
} -- 311
do -- 313
	local _class_0 -- 313
	local _parent_0 = CHAT_CMD -- 313
	local _base_0 = { -- 313
		name = "GENERIC", -- 315
		color = Color(200, 200, 200), -- 316
		font = "Spleen_Label", -- 317
		OnReceive = function(self, data) -- 317
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 317
		end -- 313
	} -- 313
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 317
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 313
			_base_0[_key_0] = _val_0 -- 313
		end -- 313
	end -- 317
	if _base_0.__index == nil then -- 313
		_base_0.__index = _base_0 -- 313
	end -- 317
	setmetatable(_base_0, _parent_0.__base) -- 313
	_class_0 = setmetatable({ -- 313
		__init = function(self, ...) -- 313
			return _class_0.__parent.__init(self, ...) -- 313
		end, -- 313
		__base = _base_0, -- 313
		__parent = _parent_0 -- 313
	}, { -- 313
		__index = function(cls, name) -- 313
			local val = rawget(_base_0, name) -- 313
			if val == nil then -- 313
				local parent = rawget(cls, "__parent") -- 313
				if parent then -- 313
					return parent[name] -- 313
				end -- 313
			else -- 313
				return val -- 313
			end -- 313
		end, -- 313
		__call = function(cls, ...) -- 313
			local _self_0 = setmetatable({ }, _base_0) -- 313
			cls.__init(_self_0, ...) -- 313
			return _self_0 -- 313
		end -- 313
	}) -- 313
	_base_0.__class = _class_0 -- 313
	if _parent_0.__inherited then -- 313
		_parent_0.__inherited(_parent_0, _class_0) -- 313
	end -- 313
end -- 317
do -- 319
	local _class_0 -- 319
	local _parent_0 = CHAT_CMD -- 319
	local _base_0 = { -- 319
		name = "NOTICE", -- 321
		color = Color(229, 201, 98), -- 322
		font = "Spleen_Chat", -- 323
		OnReceive = function(self, data) -- 323
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 323
		end -- 319
	} -- 319
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 323
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 319
			_base_0[_key_0] = _val_0 -- 319
		end -- 319
	end -- 323
	if _base_0.__index == nil then -- 319
		_base_0.__index = _base_0 -- 319
	end -- 323
	setmetatable(_base_0, _parent_0.__base) -- 319
	_class_0 = setmetatable({ -- 319
		__init = function(self, ...) -- 319
			return _class_0.__parent.__init(self, ...) -- 319
		end, -- 319
		__base = _base_0, -- 319
		__parent = _parent_0 -- 319
	}, { -- 319
		__index = function(cls, name) -- 319
			local val = rawget(_base_0, name) -- 319
			if val == nil then -- 319
				local parent = rawget(cls, "__parent") -- 319
				if parent then -- 319
					return parent[name] -- 319
				end -- 319
			else -- 319
				return val -- 319
			end -- 319
		end, -- 319
		__call = function(cls, ...) -- 319
			local _self_0 = setmetatable({ }, _base_0) -- 319
			cls.__init(_self_0, ...) -- 319
			return _self_0 -- 319
		end -- 319
	}) -- 319
	_base_0.__class = _class_0 -- 319
	if _parent_0.__inherited then -- 319
		_parent_0.__inherited(_parent_0, _class_0) -- 319
	end -- 319
end -- 323
do -- 325
	local _class_0 -- 325
	local _parent_0 = CHAT_CMD -- 325
	local _base_0 = { -- 325
		name = "ERROR", -- 327
		color = Color(200, 0, 0), -- 328
		color_console = Color(255, 90, 90), -- 329
		font = "Spleen_Chat", -- 330
		OnReceive = function(self, data) -- 330
			return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">ERROR: " .. tostring(data.text), "<c=" .. tostring(self.color_console) .. ">ERROR: " .. tostring(data.text) -- 330
		end -- 325
	} -- 325
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 330
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 325
			_base_0[_key_0] = _val_0 -- 325
		end -- 325
	end -- 330
	if _base_0.__index == nil then -- 325
		_base_0.__index = _base_0 -- 325
	end -- 330
	setmetatable(_base_0, _parent_0.__base) -- 325
	_class_0 = setmetatable({ -- 325
		__init = function(self, ...) -- 325
			return _class_0.__parent.__init(self, ...) -- 325
		end, -- 325
		__base = _base_0, -- 325
		__parent = _parent_0 -- 325
	}, { -- 325
		__index = function(cls, name) -- 325
			local val = rawget(_base_0, name) -- 325
			if val == nil then -- 325
				local parent = rawget(cls, "__parent") -- 325
				if parent then -- 325
					return parent[name] -- 325
				end -- 325
			else -- 325
				return val -- 325
			end -- 325
		end, -- 325
		__call = function(cls, ...) -- 325
			local _self_0 = setmetatable({ }, _base_0) -- 325
			cls.__init(_self_0, ...) -- 325
			return _self_0 -- 325
		end -- 325
	}) -- 325
	_base_0.__class = _class_0 -- 325
	if _parent_0.__inherited then -- 325
		_parent_0.__inherited(_parent_0, _class_0) -- 325
	end -- 325
end -- 330
do -- 332
	local _class_0 -- 332
	local _parent_0 = CHAT_CMD -- 332
	local _base_0 = { -- 332
		tabs = TAB_IC, -- 334
		log_category = "ic", -- 336
		Handle = function(self, ply, lang, cmd, text) -- 336
			if not ply:Alive() then -- 337
				ply:SendChat("ERROR", "You're DEAD.") -- 338
				return -- 339
			end -- 337
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 340
		end -- 332
	} -- 332
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 340
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 332
			_base_0[_key_0] = _val_0 -- 332
		end -- 332
	end -- 340
	if _base_0.__index == nil then -- 332
		_base_0.__index = _base_0 -- 332
	end -- 340
	setmetatable(_base_0, _parent_0.__base) -- 332
	_class_0 = setmetatable({ -- 332
		__init = function(self, ...) -- 332
			return _class_0.__parent.__init(self, ...) -- 332
		end, -- 332
		__base = _base_0, -- 332
		__name = "CHAT_CMD_IC", -- 332
		__parent = _parent_0 -- 332
	}, { -- 332
		__index = function(cls, name) -- 332
			local val = rawget(_base_0, name) -- 332
			if val == nil then -- 332
				local parent = rawget(cls, "__parent") -- 332
				if parent then -- 332
					return parent[name] -- 332
				end -- 332
			else -- 332
				return val -- 332
			end -- 332
		end, -- 332
		__call = function(cls, ...) -- 332
			local _self_0 = setmetatable({ }, _base_0) -- 332
			cls.__init(_self_0, ...) -- 332
			return _self_0 -- 332
		end -- 332
	}) -- 332
	_base_0.__class = _class_0 -- 332
	if _parent_0.__inherited then -- 332
		_parent_0.__inherited(_parent_0, _class_0) -- 332
	end -- 332
	CHAT_CMD_IC = _class_0 -- 332
end -- 340
local Action -- 342
do -- 342
	local _class_0 -- 342
	local _parent_0 = CHAT_CMD_IC -- 342
	local _base_0 = { -- 342
		name = "Action", -- 344
		desc = "Do something.", -- 345
		typing = "Performing...", -- 347
		commands = { -- 347
			"me", -- 347
			"em" -- 347
		}, -- 348
		aliases = { -- 348
			":", -- 348
			"*" -- 348
		}, -- 350
		range = 400, -- 351
		range_muffled = 0, -- 353
		font = "Spleen_Chat" -- 342
	} -- 342
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 353
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 342
			_base_0[_key_0] = _val_0 -- 342
		end -- 342
	end -- 353
	if _base_0.__index == nil then -- 342
		_base_0.__index = _base_0 -- 342
	end -- 353
	setmetatable(_base_0, _parent_0.__base) -- 342
	_class_0 = setmetatable({ -- 342
		__init = function(self, ...) -- 342
			return _class_0.__parent.__init(self, ...) -- 342
		end, -- 342
		__base = _base_0, -- 342
		__name = "Action", -- 342
		__parent = _parent_0 -- 342
	}, { -- 342
		__index = function(cls, name) -- 342
			local val = rawget(_base_0, name) -- 342
			if val == nil then -- 342
				local parent = rawget(cls, "__parent") -- 342
				if parent then -- 342
					return parent[name] -- 342
				end -- 342
			else -- 342
				return val -- 342
			end -- 342
		end, -- 342
		__call = function(cls, ...) -- 342
			local _self_0 = setmetatable({ }, _base_0) -- 342
			cls.__init(_self_0, ...) -- 342
			return _self_0 -- 342
		end -- 342
	}) -- 342
	_base_0.__class = _class_0 -- 342
	if _parent_0.__inherited then -- 342
		_parent_0.__inherited(_parent_0, _class_0) -- 342
	end -- 342
	Action = _class_0 -- 342
end -- 353
if CLIENT then -- 355
	Action.OnReceive = function(self, data) -- 356
		local text = data.text -- 357
		if not string.match(text, "^[,.']") then -- 358
			text = " " .. tostring(text) -- 358
		end -- 358
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.color) .. ">** " .. tostring(Chat.DisplayName(data)) .. tostring(text) -- 359
	end -- 356
end -- 355
if SERVER then -- 361
	Action.Parse = function(self, ply, lang, cmd, text) -- 362
		return { -- 363
			name = ply:Name(), -- 363
			sender = ply, -- 363
			color = ply:getJobTable().color, -- 363
			text = text -- 363
		} -- 363
	end -- 362
end -- 361
local Say -- 365
do -- 365
	local _class_0 -- 365
	local _parent_0 = CHAT_CMD_IC -- 365
	local _base_0 = { -- 365
		name = "Say", -- 367
		desc = "Speak out to those around you.", -- 368
		typing = "Lying...", -- 369
		tense = "said", -- 371
		commands = { -- 371
			"say" -- 371
		}, -- 373
		use_language = true, -- 374
		hearable = true, -- 376
		range = 400, -- 377
		range_muffled = 150, -- 379
		font = "Spleen_Chat", -- 381
		color = Color(91, 166, 221), -- 382
		color_lang = Color(255, 167, 73), -- 384
		Process = function(self, ply, text) -- 384
			return Chat.Speech(ply, text) -- 384
		end -- 365
	} -- 365
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 384
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 365
			_base_0[_key_0] = _val_0 -- 365
		end -- 365
	end -- 384
	if _base_0.__index == nil then -- 365
		_base_0.__index = _base_0 -- 365
	end -- 384
	setmetatable(_base_0, _parent_0.__base) -- 365
	_class_0 = setmetatable({ -- 365
		__init = function(self, ...) -- 365
			return _class_0.__parent.__init(self, ...) -- 365
		end, -- 365
		__base = _base_0, -- 365
		__name = "Say", -- 365
		__parent = _parent_0 -- 365
	}, { -- 365
		__index = function(cls, name) -- 365
			local val = rawget(_base_0, name) -- 365
			if val == nil then -- 365
				local parent = rawget(cls, "__parent") -- 365
				if parent then -- 365
					return parent[name] -- 365
				end -- 365
			else -- 365
				return val -- 365
			end -- 365
		end, -- 365
		__call = function(cls, ...) -- 365
			local _self_0 = setmetatable({ }, _base_0) -- 365
			cls.__init(_self_0, ...) -- 365
			return _self_0 -- 365
		end -- 365
	}) -- 365
	_base_0.__class = _class_0 -- 365
	if _parent_0.__inherited then -- 365
		_parent_0.__inherited(_parent_0, _class_0) -- 365
	end -- 365
	Say = _class_0 -- 365
end -- 384
if CLIENT then -- 386
	Say.OnReceive = function(self, data) -- 387
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.name_color) .. ">" .. tostring(Chat.DisplayName(data)) .. " <c=" .. tostring(Color(255, 255, 255)) .. ">" .. tostring(self.tense) .. ", <c=" .. tostring(self.color) .. ">\"" .. tostring(data.text) .. "\"" -- 387
	end -- 387
end -- 386
if SERVER then -- 398
	Say.Parse = function(self, ply, lang, cmd, text) -- 399
		local targets = self:GetTargets(ply) -- 400
		local valid = { } -- 401
		local invalid = { } -- 402
		for _index_0 = 1, #targets do -- 403
			local target = targets[_index_0] -- 403
			if target == ply or true then -- 405
				valid[#valid + 1] = target -- 406
			else -- 408
				invalid[#invalid + 1] = target -- 408
			end -- 405
		end -- 408
		local name_color = ply:getJobTable().color -- 411
		text = self:Process(ply, text) -- 412
		if not self.silent then -- 413
			ply:PlaySpeechSound(text, SNDLVL_65DB) -- 413
		end -- 413
		return Chat.Send(self.name, { -- 415
			name = ply:Name(), -- 415
			sender = ply, -- 416
			name_color = name_color, -- 417
			lang = lang, -- 418
			text = text -- 419
		}, valid) -- 420
	end -- 399
end -- 398
local Yell -- 423
do -- 423
	local _class_0 -- 423
	local _parent_0 = Say -- 423
	local _base_0 = { -- 423
		name = "Yell", -- 425
		desc = "Yell something at the top of your lungs.", -- 426
		typing = "Yelling...", -- 427
		tense = "shouted", -- 429
		commands = { -- 429
			"yell", -- 429
			"y" -- 429
		}, -- 431
		range = 800, -- 432
		range_muffled = 400, -- 434
		color = Color(255, 50, 50), -- 435
		color_lang = Color(255, 167, 73), -- 437
		Process = function(self, ply, text) -- 437
			text = _class_0.__parent.__base.Process(self, ply, text) -- 438
			if ply:HasOddity(ODDITY_SKUMBORN) then -- 440
				return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 440
			end -- 440
			text = string.upper(text) -- 441
			local punc = string.sub(text, string.len(text)) -- 442
			if "." == punc then -- 444
				text = tostring(string.sub(text, 1, -2)) .. "!" -- 445
			elseif "?" == punc then -- 446
				text = text .. "!" -- 447
			else -- 449
				text = text .. "!" -- 449
			end -- 449
			return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 450
		end -- 423
	} -- 423
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 450
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 423
			_base_0[_key_0] = _val_0 -- 423
		end -- 423
	end -- 450
	if _base_0.__index == nil then -- 423
		_base_0.__index = _base_0 -- 423
	end -- 450
	setmetatable(_base_0, _parent_0.__base) -- 423
	_class_0 = setmetatable({ -- 423
		__init = function(self, ...) -- 423
			return _class_0.__parent.__init(self, ...) -- 423
		end, -- 423
		__base = _base_0, -- 423
		__name = "Yell", -- 423
		__parent = _parent_0 -- 423
	}, { -- 423
		__index = function(cls, name) -- 423
			local val = rawget(_base_0, name) -- 423
			if val == nil then -- 423
				local parent = rawget(cls, "__parent") -- 423
				if parent then -- 423
					return parent[name] -- 423
				end -- 423
			else -- 423
				return val -- 423
			end -- 423
		end, -- 423
		__call = function(cls, ...) -- 423
			local _self_0 = setmetatable({ }, _base_0) -- 423
			cls.__init(_self_0, ...) -- 423
			return _self_0 -- 423
		end -- 423
	}) -- 423
	_base_0.__class = _class_0 -- 423
	if _parent_0.__inherited then -- 423
		_parent_0.__inherited(_parent_0, _class_0) -- 423
	end -- 423
	Yell = _class_0 -- 423
end -- 450
local Whisper -- 452
do -- 452
	local _class_0 -- 452
	local _parent_0 = Say -- 452
	local _base_0 = { -- 452
		name = "Whisper", -- 454
		desc = "Quietly transmit your secrets to your close ones.", -- 455
		typing = "Whispering...", -- 456
		tense = "whispered", -- 458
		silent = true, -- 460
		font = "Spleen_Chat_Small", -- 462
		commands = { -- 462
			"whisper", -- 462
			"w" -- 462
		}, -- 464
		range = 150, -- 465
		range_muffled = 0, -- 467
		color = Color(151, 151, 151), -- 468
		color_lang = Color(255, 167, 73) -- 452
	} -- 452
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 468
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 452
			_base_0[_key_0] = _val_0 -- 452
		end -- 452
	end -- 468
	if _base_0.__index == nil then -- 452
		_base_0.__index = _base_0 -- 452
	end -- 468
	setmetatable(_base_0, _parent_0.__base) -- 452
	_class_0 = setmetatable({ -- 452
		__init = function(self, ...) -- 452
			return _class_0.__parent.__init(self, ...) -- 452
		end, -- 452
		__base = _base_0, -- 452
		__name = "Whisper", -- 452
		__parent = _parent_0 -- 452
	}, { -- 452
		__index = function(cls, name) -- 452
			local val = rawget(_base_0, name) -- 452
			if val == nil then -- 452
				local parent = rawget(cls, "__parent") -- 452
				if parent then -- 452
					return parent[name] -- 452
				end -- 452
			else -- 452
				return val -- 452
			end -- 452
		end, -- 452
		__call = function(cls, ...) -- 452
			local _self_0 = setmetatable({ }, _base_0) -- 452
			cls.__init(_self_0, ...) -- 452
			return _self_0 -- 452
		end -- 452
	}) -- 452
	_base_0.__class = _class_0 -- 452
	if _parent_0.__inherited then -- 452
		_parent_0.__inherited(_parent_0, _class_0) -- 452
	end -- 452
	Whisper = _class_0 -- 452
end -- 468
local XOMBOKOM -- 470
do -- 470
	local _class_0 -- 470
	local _parent_0 = SOUND -- 470
	local _base_0 = { -- 470
		level = SNDLVL_NONE, -- 472
		sound = (function() -- 472
			local _accum_0 = { } -- 472
			local _len_0 = 1 -- 472
			for i = 1, 7 do -- 472
				_accum_0[_len_0] = "kidneydagger/broadcast" .. tostring(i) .. ".wav" -- 472
				_len_0 = _len_0 + 1 -- 472
			end -- 472
			return _accum_0 -- 472
		end)() -- 470
	} -- 470
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 472
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 470
			_base_0[_key_0] = _val_0 -- 470
		end -- 470
	end -- 472
	if _base_0.__index == nil then -- 470
		_base_0.__index = _base_0 -- 470
	end -- 472
	setmetatable(_base_0, _parent_0.__base) -- 470
	_class_0 = setmetatable({ -- 470
		__init = function(self, ...) -- 470
			return _class_0.__parent.__init(self, ...) -- 470
		end, -- 470
		__base = _base_0, -- 470
		__name = "XOMBOKOM", -- 470
		__parent = _parent_0 -- 470
	}, { -- 470
		__index = function(cls, name) -- 470
			local val = rawget(_base_0, name) -- 470
			if val == nil then -- 470
				local parent = rawget(cls, "__parent") -- 470
				if parent then -- 470
					return parent[name] -- 470
				end -- 470
			else -- 470
				return val -- 470
			end -- 470
		end, -- 470
		__call = function(cls, ...) -- 470
			local _self_0 = setmetatable({ }, _base_0) -- 470
			cls.__init(_self_0, ...) -- 470
			return _self_0 -- 470
		end -- 470
	}) -- 470
	_base_0.__class = _class_0 -- 470
	if _parent_0.__inherited then -- 470
		_parent_0.__inherited(_parent_0, _class_0) -- 470
	end -- 470
	XOMBOKOM = _class_0 -- 470
end -- 472
local Broadcast -- 474
do -- 474
	local _class_0 -- 474
	local _parent_0 = CHAT_CMD_IC -- 474
	local _base_0 = { -- 474
		name = "Broadcast", -- 476
		desc = "Make them all listen.", -- 477
		typing = "Decreeing...", -- 479
		color = Color(200, 0, 0), -- 481
		font = "Spleen_Chat", -- 483
		Process = function(self, ply, text) -- 483
			return Chat.Autopretty(ply, text:upper()) -- 483
		end, -- 485
		Handle = function(self, ply, lang, cmd, text) -- 485
			if not (ply:Team() == TEAM_KOMMANDANT) then -- 486
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 487
				return -- 488
			end -- 486
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 489
		end -- 474
	} -- 474
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 489
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 474
			_base_0[_key_0] = _val_0 -- 474
		end -- 474
	end -- 489
	if _base_0.__index == nil then -- 474
		_base_0.__index = _base_0 -- 474
	end -- 489
	setmetatable(_base_0, _parent_0.__base) -- 474
	_class_0 = setmetatable({ -- 474
		__init = function(self, ...) -- 474
			return _class_0.__parent.__init(self, ...) -- 474
		end, -- 474
		__base = _base_0, -- 474
		__name = "Broadcast", -- 474
		__parent = _parent_0 -- 474
	}, { -- 474
		__index = function(cls, name) -- 474
			local val = rawget(_base_0, name) -- 474
			if val == nil then -- 474
				local parent = rawget(cls, "__parent") -- 474
				if parent then -- 474
					return parent[name] -- 474
				end -- 474
			else -- 474
				return val -- 474
			end -- 474
		end, -- 474
		__call = function(cls, ...) -- 474
			local _self_0 = setmetatable({ }, _base_0) -- 474
			cls.__init(_self_0, ...) -- 474
			return _self_0 -- 474
		end -- 474
	}) -- 474
	_base_0.__class = _class_0 -- 474
	if _parent_0.__inherited then -- 474
		_parent_0.__inherited(_parent_0, _class_0) -- 474
	end -- 474
	Broadcast = _class_0 -- 474
end -- 489
if CLIENT then -- 491
	Broadcast.OnReceive = function(self, data) -- 492
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[XOMBOKOM] <wiggle>" .. tostring(data.text) -- 492
	end -- 492
end -- 491
if SERVER then -- 493
	Broadcast.Parse = function(self, ply, lang, cmd, text) -- 494
		text = self:Process(ply, text) -- 495
		ply:EmitSound("XOMBOKOM") -- 496
		return { -- 497
			text = text -- 497
		} -- 497
	end -- 494
end -- 493
local OOC -- 500
do -- 500
	local _class_0 -- 500
	local _parent_0 = CHAT_CMD -- 500
	local _base_0 = { -- 500
		name = "OOC", -- 502
		desc = "Global out-of-character chat.", -- 503
		typing = "Typing...", -- 505
		commands = { -- 505
			"ooc" -- 505
		}, -- 506
		aliases = { -- 506
			"//" -- 506
		}, -- 508
		tabs = TAB_OOC, -- 509
		log_category = "ooc", -- 511
		color = Color(200, 0, 0), -- 513
		font = "Spleen_Chat_Small" -- 500
	} -- 500
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 513
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 500
			_base_0[_key_0] = _val_0 -- 500
		end -- 500
	end -- 513
	if _base_0.__index == nil then -- 500
		_base_0.__index = _base_0 -- 500
	end -- 513
	setmetatable(_base_0, _parent_0.__base) -- 500
	_class_0 = setmetatable({ -- 500
		__init = function(self, ...) -- 500
			return _class_0.__parent.__init(self, ...) -- 500
		end, -- 500
		__base = _base_0, -- 500
		__name = "OOC", -- 500
		__parent = _parent_0 -- 500
	}, { -- 500
		__index = function(cls, name) -- 500
			local val = rawget(_base_0, name) -- 500
			if val == nil then -- 500
				local parent = rawget(cls, "__parent") -- 500
				if parent then -- 500
					return parent[name] -- 500
				end -- 500
			else -- 500
				return val -- 500
			end -- 500
		end, -- 500
		__call = function(cls, ...) -- 500
			local _self_0 = setmetatable({ }, _base_0) -- 500
			cls.__init(_self_0, ...) -- 500
			return _self_0 -- 500
		end -- 500
	}) -- 500
	_base_0.__class = _class_0 -- 500
	if _parent_0.__inherited then -- 500
		_parent_0.__inherited(_parent_0, _class_0) -- 500
	end -- 500
	OOC = _class_0 -- 500
end -- 513
if CLIENT then -- 515
	OOC.OnReceive = function(self, data) -- 516
		local prefix -- 517
		if data.rainbow_name then -- 518
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <rgb=1,13,30>" .. tostring(data.name) .. "</rgb>" -- 519
		else -- 521
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>" -- 521
		end -- 518
		return tostring(prefix) .. ": " .. tostring(data.text) -- 522
	end -- 516
end -- 515
if SERVER then -- 523
	OOC.Parse = function(self, ply, lang, cmd, text) -- 526
		local sid = ply:SteamID() -- 527
		local r = util.SharedRandom(sid, 0, 255, 1) -- 528
		local g = util.SharedRandom(sid, 0, 255, 2) -- 529
		local b = util.SharedRandom(sid, 0, 255, 3) -- 530
		local color = Color(r, g, b) -- 531
		local rainbow_name = ply:HasDonation("rainbow") and (ply:GetInfoNum("lfr_rainbow_username", 1) == 1) -- 532
		return { -- 533
			name = ply:SteamName(), -- 533
			color = color, -- 533
			text = text, -- 533
			rainbow_name = rainbow_name -- 533
		} -- 533
	end -- 526
end -- 523
local LOOC -- 536
do -- 536
	local _class_0 -- 536
	local _parent_0 = CHAT_CMD -- 536
	local _base_0 = { -- 536
		name = "Local OOC", -- 538
		desc = "Local out-of-character chat.", -- 539
		typing = "Typing...", -- 541
		commands = { -- 541
			"looc" -- 541
		}, -- 542
		aliases = { -- 542
			"[[", -- 542
			".//" -- 542
		}, -- 544
		range = 400, -- 546
		tabs = TABS_LOOC, -- 547
		log_category = "ooc", -- 549
		color = Color(138, 185, 209), -- 551
		font = "Spleen_Chat_Small" -- 536
	} -- 536
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 551
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 536
			_base_0[_key_0] = _val_0 -- 536
		end -- 536
	end -- 551
	if _base_0.__index == nil then -- 536
		_base_0.__index = _base_0 -- 536
	end -- 551
	setmetatable(_base_0, _parent_0.__base) -- 536
	_class_0 = setmetatable({ -- 536
		__init = function(self, ...) -- 536
			return _class_0.__parent.__init(self, ...) -- 536
		end, -- 536
		__base = _base_0, -- 536
		__name = "LOOC", -- 536
		__parent = _parent_0 -- 536
	}, { -- 536
		__index = function(cls, name) -- 536
			local val = rawget(_base_0, name) -- 536
			if val == nil then -- 536
				local parent = rawget(cls, "__parent") -- 536
				if parent then -- 536
					return parent[name] -- 536
				end -- 536
			else -- 536
				return val -- 536
			end -- 536
		end, -- 536
		__call = function(cls, ...) -- 536
			local _self_0 = setmetatable({ }, _base_0) -- 536
			cls.__init(_self_0, ...) -- 536
			return _self_0 -- 536
		end -- 536
	}) -- 536
	_base_0.__class = _class_0 -- 536
	if _parent_0.__inherited then -- 536
		_parent_0.__inherited(_parent_0, _class_0) -- 536
	end -- 536
	LOOC = _class_0 -- 536
end -- 551
if CLIENT then -- 553
	LOOC.OnReceive = function(self, data) -- 554
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC-LOCAL]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>: " .. tostring(data.text) -- 554
	end -- 554
end -- 553
if SERVER then -- 555
	LOOC.Parse = function(self, ply, lang, cmd, text) -- 556
		return { -- 556
			name = ply:Name(), -- 556
			color = team.GetColor(ply:Team()), -- 556
			text = text -- 556
		} -- 556
	end -- 556
end -- 555
