-- [yue]: darkrp_modules\computers\sv_computers.yue
local _list_0 = { -- 2
	"evilrp_terminal_flicker", -- 2
	"evilrp_terminal_activeconsole", -- 3
	"evilrp_terminal_endconsole", -- 4
	"evilrp_terminal_addline", -- 5
	"evilrp_terminal_endtyping" -- 6
} -- 1
for _index_0 = 1, #_list_0 do -- 7
	local msg = _list_0[_index_0] -- 1
	util.AddNetworkString(msg) -- 1
end -- 1
util.AddNetworkString("evilrp_terminal_scroll") -- 10
GetPlayerByName = function(name) -- 12
	if not (name and name ~= "") then -- 13
		return nil -- 13
	end -- 13
	name = name:lower() -- 14
	for _, ply in pairs(player.GetAll()) do -- 15
		if ply:Nick():lower():match(name) then -- 16
			return ply -- 17
		end -- 16
	end -- 17
	return nil -- 18
end -- 12
GetEtabByName = function(name) -- 20
	if not (name and name ~= "") then -- 21
		return nil -- 21
	end -- 21
	name = name:lower() -- 22
	for item, avail in pairs(GAMEMODE.Stocks) do -- 23
		local etab = scripted_ents.Get(item) -- 24
		if not etab then -- 25
			etab = weapons.Get(item) -- 27
		end -- 25
		if etab.PrintName:lower():match(name) and avail > 0 then -- 29
			return etab -- 30
		end -- 29
	end -- 31
	return nil -- 32
end -- 20
local TerminalPowered -- 34
do -- 34
	local _class_0 -- 34
	local _parent_0 = SOUND -- 34
	local _base_0 = { -- 34
		sound = "hl1/ambience/computalk2.wav", -- 36
		pitch = { -- 36
			150, -- 36
			200 -- 36
		}, -- 37
		volume = 0.2, -- 38
		level = SNDLVL_40DB -- 34
	} -- 34
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 38
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 34
			_base_0[_key_0] = _val_0 -- 34
		end -- 34
	end -- 38
	if _base_0.__index == nil then -- 34
		_base_0.__index = _base_0 -- 34
	end -- 38
	setmetatable(_base_0, _parent_0.__base) -- 34
	_class_0 = setmetatable({ -- 34
		__init = function(self, ...) -- 34
			return _class_0.__parent.__init(self, ...) -- 34
		end, -- 34
		__base = _base_0, -- 34
		__name = "TerminalPowered", -- 34
		__parent = _parent_0 -- 34
	}, { -- 34
		__index = function(cls, name) -- 34
			local val = rawget(_base_0, name) -- 34
			if val == nil then -- 34
				local parent = rawget(cls, "__parent") -- 34
				if parent then -- 34
					return parent[name] -- 34
				end -- 34
			else -- 34
				return val -- 34
			end -- 34
		end, -- 34
		__call = function(cls, ...) -- 34
			local _self_0 = setmetatable({ }, _base_0) -- 34
			cls.__init(_self_0, ...) -- 34
			return _self_0 -- 34
		end -- 34
	}) -- 34
	_base_0.__class = _class_0 -- 34
	if _parent_0.__inherited then -- 34
		_parent_0.__inherited(_parent_0, _class_0) -- 34
	end -- 34
	TerminalPowered = _class_0 -- 34
end -- 38
local TerminalDead -- 40
do -- 40
	local _class_0 -- 40
	local _parent_0 = SOUND -- 40
	local _base_0 = { -- 40
		sound = "hl1/ambience/deadsignal2.wav", -- 42
		pitch = { -- 42
			150, -- 42
			200 -- 42
		}, -- 43
		volume = 0.2, -- 44
		level = SNDLVL_40DB -- 40
	} -- 40
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 44
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 40
			_base_0[_key_0] = _val_0 -- 40
		end -- 40
	end -- 44
	if _base_0.__index == nil then -- 40
		_base_0.__index = _base_0 -- 40
	end -- 44
	setmetatable(_base_0, _parent_0.__base) -- 40
	_class_0 = setmetatable({ -- 40
		__init = function(self, ...) -- 40
			return _class_0.__parent.__init(self, ...) -- 40
		end, -- 40
		__base = _base_0, -- 40
		__name = "TerminalDead", -- 40
		__parent = _parent_0 -- 40
	}, { -- 40
		__index = function(cls, name) -- 40
			local val = rawget(_base_0, name) -- 40
			if val == nil then -- 40
				local parent = rawget(cls, "__parent") -- 40
				if parent then -- 40
					return parent[name] -- 40
				end -- 40
			else -- 40
				return val -- 40
			end -- 40
		end, -- 40
		__call = function(cls, ...) -- 40
			local _self_0 = setmetatable({ }, _base_0) -- 40
			cls.__init(_self_0, ...) -- 40
			return _self_0 -- 40
		end -- 40
	}) -- 40
	_base_0.__class = _class_0 -- 40
	if _parent_0.__inherited then -- 40
		_parent_0.__inherited(_parent_0, _class_0) -- 40
	end -- 40
	TerminalDead = _class_0 -- 40
end -- 44
local TerminalDeath -- 46
do -- 46
	local _class_0 -- 46
	local _parent_0 = SOUND -- 46
	local _base_0 = { -- 46
		sound = "kidneydagger/printer_death.wav", -- 48
		pitch = { -- 48
			150, -- 48
			200 -- 48
		}, -- 49
		volume = 0.2, -- 50
		level = SNDLVL_40DB -- 46
	} -- 46
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 50
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 46
			_base_0[_key_0] = _val_0 -- 46
		end -- 46
	end -- 50
	if _base_0.__index == nil then -- 46
		_base_0.__index = _base_0 -- 46
	end -- 50
	setmetatable(_base_0, _parent_0.__base) -- 46
	_class_0 = setmetatable({ -- 46
		__init = function(self, ...) -- 46
			return _class_0.__parent.__init(self, ...) -- 46
		end, -- 46
		__base = _base_0, -- 46
		__name = "TerminalDeath", -- 46
		__parent = _parent_0 -- 46
	}, { -- 46
		__index = function(cls, name) -- 46
			local val = rawget(_base_0, name) -- 46
			if val == nil then -- 46
				local parent = rawget(cls, "__parent") -- 46
				if parent then -- 46
					return parent[name] -- 46
				end -- 46
			else -- 46
				return val -- 46
			end -- 46
		end, -- 46
		__call = function(cls, ...) -- 46
			local _self_0 = setmetatable({ }, _base_0) -- 46
			cls.__init(_self_0, ...) -- 46
			return _self_0 -- 46
		end -- 46
	}) -- 46
	_base_0.__class = _class_0 -- 46
	if _parent_0.__inherited then -- 46
		_parent_0.__inherited(_parent_0, _class_0) -- 46
	end -- 46
	TerminalDeath = _class_0 -- 46
end -- 50
local XOMBOTAX -- 52
do -- 52
	local _class_0 -- 52
	local _parent_0 = SOUND -- 52
	local _base_0 = { -- 52
		sound = "dysphoria/xombocom/kommandantenbefehlen.ogg", -- 54
		pitch = { -- 54
			80, -- 54
			110 -- 54
		}, -- 55
		level = SNDLVL_NONE -- 52
	} -- 52
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 55
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 52
			_base_0[_key_0] = _val_0 -- 52
		end -- 52
	end -- 55
	if _base_0.__index == nil then -- 52
		_base_0.__index = _base_0 -- 52
	end -- 55
	setmetatable(_base_0, _parent_0.__base) -- 52
	_class_0 = setmetatable({ -- 52
		__init = function(self, ...) -- 52
			return _class_0.__parent.__init(self, ...) -- 52
		end, -- 52
		__base = _base_0, -- 52
		__name = "XOMBOTAX", -- 52
		__parent = _parent_0 -- 52
	}, { -- 52
		__index = function(cls, name) -- 52
			local val = rawget(_base_0, name) -- 52
			if val == nil then -- 52
				local parent = rawget(cls, "__parent") -- 52
				if parent then -- 52
					return parent[name] -- 52
				end -- 52
			else -- 52
				return val -- 52
			end -- 52
		end, -- 52
		__call = function(cls, ...) -- 52
			local _self_0 = setmetatable({ }, _base_0) -- 52
			cls.__init(_self_0, ...) -- 52
			return _self_0 -- 52
		end -- 52
	}) -- 52
	_base_0.__class = _class_0 -- 52
	if _parent_0.__inherited then -- 52
		_parent_0.__inherited(_parent_0, _class_0) -- 52
	end -- 52
	XOMBOTAX = _class_0 -- 52
end -- 55
GT_COL_NIL = 0 -- 57
GT_COL_MSG = 1 -- 58
GT_COL_WRN = 2 -- 59
GT_COL_ERR = 3 -- 60
GT_COL_INFO = 4 -- 61
GT_COL_INTL = 5 -- 62
GT_COL_CMD = 6 -- 63
GT_COL_SUCC = 7 -- 64
gterm = gterm or { } -- 67
gterm.Broadcast = function(self, ent, text, color_type, pos) -- 69
	if color_type == nil then -- 69
		color_type = GT_COL_MSG -- 69
	end -- 69
	if not IsValid(ent) then -- 70
		return -- 70
	end -- 70
	local idx = ent:EntIndex() -- 71
	local output -- 72
	if string.len(text) > ent.max_chars then -- 73
		output = { } -- 74
		local expected = math.floor(string.len(text) / ent.max_chars) -- 75
		for i = 0, expected do -- 76
			output[i + 1] = string.sub(text, i * ent.max_chars, (i * ent.max_chars) + (ent.max_chars - 1)) -- 77
		end -- 77
	end -- 73
	if output then -- 78
		for k, v in ipairs(output) do -- 79
			net.Start("evilrp_terminal_addline") -- 80
			net.WriteUInt(idx, 16) -- 81
			net.WriteString(v) -- 82
			net.WriteUInt(color_type, 8) -- 83
			if pos then -- 84
				net.WriteInt(pos + (k - 1), 16) -- 85
			else -- 87
				net.WriteInt(-1, 16) -- 87
			end -- 84
			net.Broadcast() -- 88
		end -- 88
	else -- 90
		net.Start("evilrp_terminal_addline") -- 90
		net.WriteUInt(idx, 16) -- 91
		net.WriteString(text) -- 92
		net.WriteUInt(color_type, 8) -- 93
		net.WriteInt(pos or -1, 16) -- 94
		return net.Broadcast() -- 95
	end -- 78
end -- 69
gterm.GetInput = function(self, ent, callback) -- 97
	ent.accepting_input = true -- 98
	ent.input_callback = callback -- 99
end -- 97
local TerminalEngage -- 101
do -- 101
	local _class_0 -- 101
	local _parent_0 = SOUND -- 101
	local _base_0 = { -- 101
		sound = "buttons/blip1.wav", -- 103
		pitch = { -- 103
			60, -- 103
			75 -- 103
		} -- 101
	} -- 101
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 103
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 101
			_base_0[_key_0] = _val_0 -- 101
		end -- 101
	end -- 103
	if _base_0.__index == nil then -- 101
		_base_0.__index = _base_0 -- 101
	end -- 103
	setmetatable(_base_0, _parent_0.__base) -- 101
	_class_0 = setmetatable({ -- 101
		__init = function(self, ...) -- 101
			return _class_0.__parent.__init(self, ...) -- 101
		end, -- 101
		__base = _base_0, -- 101
		__name = "TerminalEngage", -- 101
		__parent = _parent_0 -- 101
	}, { -- 101
		__index = function(cls, name) -- 101
			local val = rawget(_base_0, name) -- 101
			if val == nil then -- 101
				local parent = rawget(cls, "__parent") -- 101
				if parent then -- 101
					return parent[name] -- 101
				end -- 101
			else -- 101
				return val -- 101
			end -- 101
		end, -- 101
		__call = function(cls, ...) -- 101
			local _self_0 = setmetatable({ }, _base_0) -- 101
			cls.__init(_self_0, ...) -- 101
			return _self_0 -- 101
		end -- 101
	}) -- 101
	_base_0.__class = _class_0 -- 101
	if _parent_0.__inherited then -- 101
		_parent_0.__inherited(_parent_0, _class_0) -- 101
	end -- 101
	TerminalEngage = _class_0 -- 101
end -- 103
do -- 105
	local _class_0 -- 105
	local _base_0 = { -- 105
		commands = { }, -- 124
		GetCommands = function(self) -- 124
			return self.commands -- 124
		end, -- 126
		name = "OS", -- 128
		GetName = function(self) -- 128
			return self.name -- 128
		end, -- 130
		greeting = "I don't like how you're looking at me.", -- 132
		GetWarmUpText = function(self) -- 132
			local text = self.greeting -- 133
			if isstring(text) then -- 134
				text = { -- 134
					text -- 134
				} -- 134
			end -- 134
			return text -- 135
		end, -- 137
		GetUniqueID = function(self) -- 137
			return self.unique_id -- 137
		end, -- 139
		UserInit = function(self, term, ply) -- 139
			return term:EmitSound("TerminalEngage") -- 140
		end, -- 142
		Initialized = function(self, term) -- 142
			gterm[term:EntIndex()] = { } -- 143
			return term:SetSoundLoop(term:StartLoopingSound("TerminalPowered")) -- 144
		end, -- 146
		ShutDown = function(self, term) -- 146
			if not term:GetActive() then -- 147
				return -- 147
			end -- 147
			local loop = term:GetSoundLoop() -- 148
			if loop then -- 149
				term:StopLoopingSound(loop) -- 149
			end -- 149
			term:EmitSound("TerminalDeath") -- 150
			term:SetActive(false) -- 151
			gterm[term:EntIndex()] = { } -- 152
		end -- 105
	} -- 105
	if _base_0.__index == nil then -- 105
		_base_0.__index = _base_0 -- 105
	end -- 152
	_class_0 = setmetatable({ -- 105
		__init = function() end, -- 105
		__base = _base_0, -- 105
		__name = "OS" -- 105
	}, { -- 105
		__index = _base_0, -- 105
		__call = function(cls, ...) -- 105
			local _self_0 = setmetatable({ }, _base_0) -- 105
			cls.__init(_self_0, ...) -- 105
			return _self_0 -- 105
		end -- 105
	}) -- 105
	_base_0.__class = _class_0 -- 105
	local self = _class_0; -- 105
	self.Call = function(self, ent, name, ...) -- 106
		if IsValid(ent) then -- 107
			local key = ent:GetOS() -- 108
			local sys = self.distros[key] -- 109
			if not IsValid(ent) then -- 110
				return -- 110
			end -- 110
			if not (sys and sys[name]) then -- 111
				return -- 111
			end -- 111
			if not isfunction(sys[name]) then -- 112
				return -- 112
			end -- 112
			local success, value = pcall(sys[name], sys, ent, ...) -- 113
			if success then -- 114
				return value -- 114
			end -- 114
		end -- 107
	end -- 106
	self.distros = { } -- 116
	self.__inherited = function(self, child) -- 118
		child.unique_id = child.__name:lower() -- 119
		self.distros[child.unique_id] = child -- 120
	end -- 118
	OS = _class_0 -- 105
end -- 152
gterm.OS = OS -- 154
local Basic -- 156
do -- 156
	local _class_0 -- 156
	local _parent_0 = OS -- 156
	local _base_0 = { -- 156
		greeting = { -- 158
			"BOOT SEQUENCE NOW", -- 158
			"FINALIZING BASIC SYSTEM", -- 159
			"GIVE ME PURPOSE" -- 160
		}, -- 163
		commands = { -- 164
			[":help"] = { -- 165
				Callback = function(self, ply, term, args) -- 165
					local _with_0 = gterm -- 166
					_with_0:Broadcast(term, "  COMMANDS:") -- 169
					_with_0:Broadcast(term, "") -- 170
					for k, v in SortedPairs(self:GetCommands()) do -- 171
						_with_0:Broadcast(term, "  * " .. tostring(k), GT_COL_INFO) -- 172
						_with_0:Broadcast(term, "    " .. tostring(v.help)) -- 173
					end -- 173
					_with_0:Broadcast(term, "  end list", GT_COL_INTL) -- 174
					return _with_0 -- 166
				end, -- 165
				help = "Basic usage instructions." -- 175
			}, -- 164
			[":cls"] = { -- 178
				Callback = function(self, ply, term) -- 178
					for i = 0, 25 do -- 179
						local time = math.Rand(0.01, 0.04) -- 180
						timer.Simple(i * time, function() -- 181
							if IsValid(term) then -- 182
								return gterm:Broadcast(term, "", MSG_COL_NIL, i) -- 182
							end -- 182
						end) -- 181
					end -- 182
					return -- 183
				end, -- 178
				help = "Clear the screen." -- 184
			}, -- 177
			[":os"] = { -- 187
				Callback = function(self, ply, term, args) -- 187
					local cmd = args[1] -- 188
					if "install" == cmd then -- 190
						local info = args[2] -- 191
						if not info then -- 192
							gterm:Broadcast(term, "invalid system identifier", GT_COL_ERR) -- 193
							return -- 194
						elseif info == "basic" then -- 195
							gterm:Broadcast(term, "this is already the basic system", GT_COL_ERR) -- 196
							return -- 197
						end -- 192
						local sys = OS.distros[info] -- 198
						if not system then -- 199
							gterm:Broadcast(term, "os '" .. tostring(info) .. "' not found", GT_COL_ERR) -- 200
							return -- 201
						end -- 199
						term.locked = true -- 202
						gterm:Broadcast(term, "installing '" .. tostring(info) .. "'", GT_COL_INTL) -- 203
						return timer.Simple(1, function() -- 204
							if not IsValid(term) then -- 205
								return -- 205
							end -- 205
							for i = 0, 25 do -- 206
								gterm:Broadcast(term, "", nil, i) -- 206
							end -- 206
							do -- 207
								local _with_0 = gterm -- 207
								_with_0:Broadcast(term, "IDLE", GT_COL_MSG, 18) -- 208
								_with_0:Broadcast(term, "", GT_COL_MSG, 19) -- 209
								_with_0:Broadcast(term, "     [                         ] 0%", GT_COL_MSG, 20) -- 210
								_with_0:Broadcast(term, "", GT_COL_MSG, 21) -- 211
							end -- 207
							local messages = { -- 213
								"inspecting disk space", -- 213
								"allocating disk space", -- 214
								"retrieving required resources", -- 215
								"unpacking resources", -- 216
								"retrieving system requirements", -- 217
								"validating file integrity", -- 218
								"compiling packages", -- 219
								"exporting packages to file system", -- 220
								"setting up access data", -- 221
								"setting up system profile", -- 222
								"setting up commands", -- 223
								"finalizing install" -- 224
							} -- 212
							local time = math.Rand(0.5, 1.5) -- 226
							for i = 1, 25 do -- 227
								time = time + math.Rand(0.05, 0.25) -- 228
								timer.Simple(time, function() -- 229
									if IsValid(term) then -- 230
										local msg_id = math.Clamp(i, 1, #messages) -- 231
										gterm:Broadcast(term, "     " .. tostring(messages[msg_id]), GT_COL_MSG, 18) -- 232
										gterm:Broadcast(term, "     [" .. tostring(string.rep("=", i)) .. tostring(string.rep(" ", 25 - i)) .. "] " .. tostring(100 * math.Round(i / 25, 2)) .. "%", GT_COL_MSG, 20) -- 233
										if i == 25 then -- 234
											for i = 0, 25 do -- 235
												if IsValid(term) then -- 236
													gterm:Broadcast(term, "", nil, i) -- 236
												end -- 236
											end -- 236
											gterm:Broadcast(term, "SHUTTING DOWN, PLEASE RESTART TERMINAL", GT_COL_INTL, 1) -- 237
											return timer.Simple(math.Rand(1, 3), function() -- 238
												if IsValid(term) then -- 239
													term:SetOS(info) -- 241
													term:SetActive(false) -- 242
													term.locked = false -- 243
													return term -- 240
												end -- 239
											end) -- 243
										end -- 234
									end -- 230
								end) -- 229
							end -- 243
						end) -- 243
					elseif "list" == cmd then -- 244
						local info = args[2] -- 245
						gterm:Broadcast(term, "AVAILABLE OS PACKAGES:", GT_COL_INFO) -- 246
						gterm:Broadcast(term, "", GT_COL_MSG) -- 247
						local count = 0 -- 248
						for k, v in SortedPairs(gterm.OS.distros) do -- 249
							if istable(v) and v.GetName and v.GetUniqueID and v:GetUniqueID() ~= "basic" then -- 250
								count = count + 1 -- 251
								gterm:Broadcast(term, "     " .. tostring(count) .. ": " .. tostring(v:GetUniqueID()) .. " (" .. tostring(v:GetName()) .. ")") -- 252
							end -- 250
						end -- 252
					else -- 254
						local _with_0 = gterm -- 254
						_with_0:Broadcast(term, "OPERATING SYSTEM CONFIG", GT_COL_INFO) -- 255
						_with_0:Broadcast(term, "  INFO:", GT_COL_INFO) -- 256
						_with_0:Broadcast(term, "    allows configuration of the operating system") -- 257
						_with_0:Broadcast(term, "  HELP:", GT_COL_INFO) -- 258
						_with_0:Broadcast(term, "    :os install - install operating system package") -- 259
						_with_0:Broadcast(term, "    :os list - list available operating system packages") -- 260
						return _with_0 -- 254
					end -- 260
				end, -- 187
				help = "Operating system configuration." -- 261
			}, -- 186
			[":die"] = { -- 264
				Callback = function(self, ply, term) -- 264
					gterm:Broadcast(term, "SHUTTING DOWN") -- 265
					return timer.Simple(math.Rand(2, 5), function() -- 266
						if IsValid(term) then -- 267
							for i = 0, term.max_lines do -- 268
								if IsValid(term) then -- 269
									gterm:Broadcast(term, "", nil, i) -- 269
								end -- 269
							end -- 269
							return gterm.OS:Call(term, "ShutDown") -- 270
						end -- 267
					end) -- 270
				end, -- 264
				help = "Turn the computer off." -- 271
			} -- 263
		} -- 156
	} -- 156
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 272
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 156
			_base_0[_key_0] = _val_0 -- 156
		end -- 156
	end -- 272
	if _base_0.__index == nil then -- 156
		_base_0.__index = _base_0 -- 156
	end -- 272
	setmetatable(_base_0, _parent_0.__base) -- 156
	_class_0 = setmetatable({ -- 156
		__init = function(self, ...) -- 156
			return _class_0.__parent.__init(self, ...) -- 156
		end, -- 156
		__base = _base_0, -- 156
		__name = "Basic", -- 156
		__parent = _parent_0 -- 156
	}, { -- 156
		__index = function(cls, name) -- 156
			local val = rawget(_base_0, name) -- 156
			if val == nil then -- 156
				local parent = rawget(cls, "__parent") -- 156
				if parent then -- 156
					return parent[name] -- 156
				end -- 156
			else -- 156
				return val -- 156
			end -- 156
		end, -- 156
		__call = function(cls, ...) -- 156
			local _self_0 = setmetatable({ }, _base_0) -- 156
			cls.__init(_self_0, ...) -- 156
			return _self_0 -- 156
		end -- 156
	}) -- 156
	_base_0.__class = _class_0 -- 156
	if _parent_0.__inherited then -- 156
		_parent_0.__inherited(_parent_0, _class_0) -- 156
	end -- 156
	Basic = _class_0 -- 156
end -- 272
local Tyrant -- 274
do -- 274
	local _class_0 -- 274
	local _parent_0 = OS -- 274
	local _base_0 = { -- 274
		name = "TYRANT SYSTEM 0.6.66", -- 277
		greeting = { -- 278
			"boot sequence now", -- 278
			"loading tyrant system 0.6.66", -- 279
			"tyrant system loaded. greetings kommandant", -- 280
			"Kommission Perpetua." -- 281
		}, -- 284
		commands = { -- 285
			[":help"] = { -- 286
				Callback = function(self, ply, term, args) -- 286
					if ply:Team() ~= TEAM_KOMMANDANT then -- 287
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 288
						return -- 289
					end -- 287
					local _with_0 = gterm -- 290
					_with_0:Broadcast(term, "  COMMANDS:") -- 293
					_with_0:Broadcast(term, "") -- 294
					for k, v in SortedPairs(self:GetCommands()) do -- 295
						_with_0:Broadcast(term, "  * " .. tostring(k), GT_COL_INFO) -- 296
						_with_0:Broadcast(term, "    " .. tostring(v.help)) -- 297
					end -- 297
					_with_0:Broadcast(term, "  end list") -- 298
					return _with_0 -- 290
				end, -- 286
				help = "Basic usage instructions." -- 299
			}, -- 285
			[":broadcast"] = { -- 302
				Callback = function(self, ply, term, args) -- 302
					if ply:Team() ~= TEAM_KOMMANDANT then -- 303
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 304
						return -- 305
					end -- 303
					local text = table.concat(args, " ") -- 306
					text = Chat.Autopretty(ply, text:upper()) -- 307
					do -- 308
						local _with_0 = gterm -- 308
						_with_0:Broadcast(term, text, GT_COL_ERR) -- 309
					end -- 308
					PlaySoundGlobal("XOMBOKOM") -- 310
					local _list_1 = player.GetAll() -- 311
					for _index_0 = 1, #_list_1 do -- 311
						local p = _list_1[_index_0] -- 311
						p:SendChat("Broadcast", text) -- 311
					end -- 311
					local _list_2 = ents.FindByClass("terminal*") -- 312
					for _index_0 = 1, #_list_2 do -- 312
						local term = _list_2[_index_0] -- 312
						local _continue_0 = false -- 313
						repeat -- 313
							if not IsValid(term) then -- 313
								_continue_0 = true -- 313
								break -- 313
							end -- 313
							do -- 314
								local _exp_0 = term:GetOS() -- 314
								if "public" == _exp_0 then -- 315
									net.Start("evilrp_terminal_flicker") -- 316
									net.WriteUInt(16, term:EntIndex()) -- 317
									net.Broadcast() -- 318
									gterm:Broadcast(term, text, GT_COL_ERR) -- 319
								end -- 319
							end -- 319
							_continue_0 = true -- 313
						until true -- 319
						if not _continue_0 then -- 319
							break -- 319
						end -- 319
					end -- 319
				end, -- 302
				help = "Demand of your people with the XOMBOKOM." -- 320
			}, -- 301
			[":tax"] = { -- 323
				Callback = function(self, ply, term, args) -- 323
					if ply:Team() ~= TEAM_KOMMANDANT then -- 324
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 325
						return -- 326
					end -- 324
					local taxes = GAMEMODE.taxes -- 327
					local cmd = args[1] -- 328
					if "list" == cmd then -- 330
						gterm:Broadcast(term, "TAXES OF THE LAND:") -- 331
						for k, v in pairs(taxes) do -- 332
							gterm:Broadcast(term, "  " .. tostring(k) .. " tax is " .. tostring(v) .. "%", GT_COL_SUCC) -- 333
							gterm:Broadcast(term, "    (" .. tostring(GAMEMODE.taxes_stored[k]) .. " bones gathered)", GT_COL_SUCC) -- 334
						end -- 334
						return gterm:Broadcast(term, "end list", GT_COL_INTL) -- 335
					elseif "set" == cmd then -- 336
						local tax = args[2] -- 337
						if not (tax and taxes[tax]) then -- 338
							gterm:Broadcast(term, "invalid tax name given?", GT_COL_ERR) -- 339
							return -- 340
						end -- 338
						local new_pct = args[3] -- 341
						new_pct = tonumber(new_pct) -- 342
						if not new_pct then -- 343
							gterm:Broadcast(term, "invalid tax percentage given?", GT_COL_ERR) -- 344
							return -- 345
						elseif new_pct < 0 then -- 346
							gterm:Broadcast(term, "the taxes cannot fall into the negative", GT_COL_ERR) -- 347
							return -- 348
						elseif new_pct > 100 then -- 349
							gterm:Broadcast(term, "the taxes cannot exceed one hundred percent", GT_COL_ERR) -- 350
							return -- 352
						end -- 343
						taxes[tax] = new_pct -- 353
						SetGlobalInt("tax_" .. tostring(tax), new_pct) -- 355
						PlaySoundGlobal("XOMBOTAX") -- 356
						local text = "the " .. tostring(tax) .. " tax is now " .. tostring(new_pct) .. "%" -- 357
						gterm:Broadcast(term, text, GT_COL_SUCC) -- 358
						local _list_1 = ents.FindByClass("terminal*") -- 359
						for _index_0 = 1, #_list_1 do -- 359
							local term = _list_1[_index_0] -- 359
							local _continue_0 = false -- 360
							repeat -- 360
								if not IsValid(term) then -- 360
									_continue_0 = true -- 360
									break -- 360
								end -- 360
								do -- 361
									local _exp_0 = term:GetOS() -- 361
									if "public" == _exp_0 then -- 362
										net.Start("evilrp_terminal_flicker") -- 363
										net.WriteUInt(16, term:EntIndex()) -- 364
										net.Broadcast() -- 365
										gterm:Broadcast(term, text, GT_COL_SUCC) -- 366
									end -- 366
								end -- 366
								_continue_0 = true -- 360
							until true -- 366
							if not _continue_0 then -- 366
								break -- 366
							end -- 366
						end -- 366
					elseif "collect" == cmd then -- 367
						local tax = args[2] -- 368
						local reward = GAMEMODE.taxes_stored[tax] -- 369
						if not (tax and taxes[tax]) then -- 370
							gterm:Broadcast(term, "invalid tax name given?", GT_COL_ERR) -- 371
							return -- 372
						end -- 370
						if not (reward > 0) then -- 373
							gterm:Broadcast(term, "there is nothing to collect from " .. tostring(tax), GT_COL_ERR) -- 374
							return -- 375
						end -- 373
						GAMEMODE.taxes_stored[tax] = 0 -- 376
						gterm:Broadcast(term, tostring(reward) .. " bones from " .. tostring(tax) .. " are now yours", GT_COL_SUCC) -- 377
						return ply:AddMoney(reward, "The Power") -- 378
					else -- 380
						local _with_0 = gterm -- 380
						_with_0:Broadcast(term, "TAX INTERFACE", GT_COL_INFO) -- 381
						_with_0:Broadcast(term, "  INFO:", GT_COL_INFO) -- 382
						_with_0:Broadcast(term, "    gives you what you deserve") -- 383
						_with_0:Broadcast(term, "  HELP:", GT_COL_INFO) -- 384
						_with_0:Broadcast(term, "    :tax list - list the current taxes") -- 385
						_with_0:Broadcast(term, "    :tax set NAME 0-100 - alter the taxes") -- 386
						_with_0:Broadcast(term, "    :tax collect NAME - the best part of this") -- 387
						return _with_0 -- 380
					end -- 387
				end, -- 323
				help = "The reward for your fantastic service." -- 388
			}, -- 322
			[":cls"] = { -- 391
				Callback = function(self, ply, term) -- 391
					if ply:Team() ~= TEAM_KOMMANDANT then -- 392
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 393
						return -- 394
					end -- 392
					for i = 0, term.max_lines do -- 395
						local time = math.Rand(0.01, 0.04) -- 396
						timer.Simple(i * time, function() -- 397
							if IsValid(term) then -- 398
								return gterm:Broadcast(term, "", MSG_COL_NIL, i) -- 398
							end -- 398
						end) -- 397
					end -- 398
					return -- 399
				end, -- 391
				help = "Clear the screen." -- 400
			}, -- 390
			[":die"] = { -- 403
				Callback = function(self, ply, term) -- 403
					if ply:Team() ~= TEAM_KOMMANDANT then -- 404
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 405
						return -- 406
					end -- 404
					gterm:Broadcast(term, "SHUTTING DOWN") -- 407
					return timer.Simple(math.Rand(2, 5), function() -- 408
						if IsValid(term) then -- 409
							for i = 0, term.max_lines do -- 410
								if IsValid(term) then -- 411
									gterm:Broadcast(term, "", nil, i) -- 411
								end -- 411
							end -- 411
							term:SetActive(false) -- 412
							return gterm.OS:Call(term, "ShutDown") -- 413
						end -- 409
					end) -- 413
				end, -- 403
				help = "Turn the computer off." -- 414
			}, -- 402
			[":law"] = { -- 417
				Callback = function(self, ply, term, args) -- 417
					if ply:Team() ~= TEAM_KOMMANDANT then -- 418
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 419
						return -- 420
					end -- 418
					local laws = GAMEMODE:Laws() -- 421
					local cmd = args[1] -- 422
					if "list" == cmd then -- 424
						gterm:Broadcast(term, "LAWS OF THE LAND:", GT_COL_INFO) -- 425
						for k, v in ipairs(laws) do -- 426
							gterm:Broadcast(term, "  " .. tostring(k) .. ". " .. tostring(v)) -- 426
						end -- 426
						return gterm:Broadcast(term, "  end list", GT_COL_INTL) -- 427
					elseif "add" == cmd then -- 428
						if #args < 2 then -- 429
							gterm:Broadcast(term, "no law text provided?", GT_COL_ERR) -- 430
							return -- 431
						end -- 429
						table.remove(args, 1) -- 432
						local text = table.concat(args, " ") -- 433
						do -- 434
							local _obj_0 = GAMEMODE.laws -- 434
							_obj_0[#_obj_0 + 1] = text -- 434
						end -- 434
						return gterm:Broadcast(term, "created law " .. tostring(#GAMEMODE:Laws()) .. ": \"" .. tostring(text) .. "\"", GT_COL_SUCC) -- 435
					elseif "remove" == cmd then -- 436
						if #args < 2 then -- 437
							gterm:Broadcast(term, "no law specified?", GT_COL_ERR) -- 438
							return -- 439
						end -- 437
						local num = tonumber(args[2]) -- 440
						if 0 == num or nil == num then -- 442
							gterm:Broadcast(term, "invalid number given?", GT_COL_ERR) -- 443
							return -- 444
						else -- 446
							if num > #laws then -- 446
								gterm:Broadcast(term, "invalid number given? (law count: " .. tostring(#laws) .. ")", GT_COL_ERR) -- 447
								return -- 448
							elseif num <= #GAMEMODE.default_laws then -- 449
								gterm:Broadcast(term, "cannot remove laws numbered " .. tostring(#GAMEMODE.default_laws) .. " or less", GT_COL_ERR) -- 450
								return -- 451
							end -- 446
							local law = table.remove(GAMEMODE.laws, num - #GAMEMODE.default_laws) -- 453
							return gterm:Broadcast(term, "deleted law " .. tostring(num) .. ": \"" .. tostring(law) .. "\"", GT_COL_ERR) -- 454
						end -- 454
					elseif "rotate" == cmd then -- 455
						if #args < 3 then -- 456
							gterm:Broadcast(term, "invalid arguments?", GT_COL_ERR) -- 457
							return -- 458
						end -- 456
						local first = tonumber(args[2]) -- 459
						local second = tonumber(args[3]) -- 460
						if (first == 0 or first == nil) or (second == 0 or second == nil) then -- 461
							gterm:Broadcast(term, "invalid number given?", GT_COL_ERR) -- 462
							return -- 463
						elseif first > #laws or second > #laws then -- 464
							gterm:Broadcast(term, "invalid number given? (law count: " .. tostring(laws), GT_COL_ERR) -- 465
							return -- 466
						elseif first <= #GAMEMODE.default_laws or second <= #GAMEMODE.default_laws then -- 468
							gterm:Broadcast(term, "cannot rotate laws numbered " .. tostring(#GAMEMODE.default_laws) .. " or less", GT_COL_ERR) -- 469
							return -- 470
						end -- 461
						first = first - #GAMEMODE.default_laws -- 471
						local first_law = GAMEMODE.laws[first] -- 472
						second = second - #GAMEMODE.default_laws -- 473
						local second_law = GAMEMODE.laws[second] -- 474
						GAMEMODE.laws[first] = second_law -- 475
						GAMEMODE.laws[second] = first_law -- 476
						return gterm:Broadcast(term, "rotated laws " .. tostring(args[2]) .. "/" .. tostring(args[3]) .. ".", GT_COL_SUCC) -- 477
					else -- 479
						local _with_0 = gterm -- 479
						_with_0:Broadcast(term, "LAW INTERFACE", GT_COL_INFO) -- 480
						_with_0:Broadcast(term, "  INFO:", GT_COL_INFO) -- 481
						_with_0:Broadcast(term, "    makes your wishes come true") -- 482
						_with_0:Broadcast(term, "  HELP:", GT_COL_INFO) -- 483
						_with_0:Broadcast(term, "    :law list - list the current laws") -- 484
						_with_0:Broadcast(term, "    :law add <your law's text> - add a new law") -- 485
						_with_0:Broadcast(term, "    :law remove # - remove a law by its number") -- 486
						_with_0:Broadcast(term, "    :law rotate #1 #2 - two laws switch places") -- 487
						return _with_0 -- 479
					end -- 487
				end, -- 417
				help = "View and manipulate the laws of this land." -- 488
			} -- 416
		} -- 274
	} -- 274
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 489
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 274
			_base_0[_key_0] = _val_0 -- 274
		end -- 274
	end -- 489
	if _base_0.__index == nil then -- 274
		_base_0.__index = _base_0 -- 274
	end -- 489
	setmetatable(_base_0, _parent_0.__base) -- 274
	_class_0 = setmetatable({ -- 274
		__init = function(self, ...) -- 274
			return _class_0.__parent.__init(self, ...) -- 274
		end, -- 274
		__base = _base_0, -- 274
		__name = "Tyrant", -- 274
		__parent = _parent_0 -- 274
	}, { -- 274
		__index = function(cls, name) -- 274
			local val = rawget(_base_0, name) -- 274
			if val == nil then -- 274
				local parent = rawget(cls, "__parent") -- 274
				if parent then -- 274
					return parent[name] -- 274
				end -- 274
			else -- 274
				return val -- 274
			end -- 274
		end, -- 274
		__call = function(cls, ...) -- 274
			local _self_0 = setmetatable({ }, _base_0) -- 274
			cls.__init(_self_0, ...) -- 274
			return _self_0 -- 274
		end -- 274
	}) -- 274
	_base_0.__class = _class_0 -- 274
	if _parent_0.__inherited then -- 274
		_parent_0.__inherited(_parent_0, _class_0) -- 274
	end -- 274
	Tyrant = _class_0 -- 274
end -- 489
local Public -- 491
do -- 491
	local _class_0 -- 491
	local _parent_0 = OS -- 491
	local _base_0 = { -- 491
		greeting = { -- 493
			"boot sequence now", -- 493
			"finalizing public system", -- 494
			"greetings citizen", -- 495
			"Kommission Perpetua." -- 496
		}, -- 499
		advice = { -- 500
			"One corpse's trash is another corpse's treasure.", -- 500
			"Bottles are useful. Don't smash them.", -- 501
			"Snorting broken glass may give you special powers.", -- 502
			"Burn your trash, eat your plastic, never stop smoking.", -- 503
			"The Kommission doesn't take kindly to slackers.", -- 504
			"You live because you are useful enough to be exploited.", -- 505
			"Chew with your good teeth.", -- 506
			"Violence doesn't solve every problem, only some of them.", -- 507
			"You do not need a gun. You do not want a gun.", -- 508
			"Don't venture too far into the tunnels.", -- 509
			"Evil things are bad.", -- 510
			"Play catch with people.", -- 511
			"Playing is fun.", -- 512
			"Play teeth. Teeth is fun.", -- 513
			"Rules are the rules.", -- 514
			"M y  h e a d ... M y  b r a i n ... M y  b e e r ...", -- 515
			"Eat and drink before taking your medicine.", -- 516
			"Bodily fluids can spread pathogens.", -- 517
			"Your safety is not a priority.", -- 518
			"It's what you wanted", -- 519
			"Radar spelled backwards is Radar.", -- 520
			"You're thinking about it, aren't you?", -- 521
			"But seriously though,", -- 522
			"At least you're not dead yet.", -- 523
			"At least you're not teeth yet.", -- 524
			"I wanna go home.", -- 525
			"Please", -- 526
			"You will get what you deserve.", -- 527
			"Booze loves company.", -- 528
			"Misery loves company.", -- 529
			"Teeth love company.", -- 530
			"Corpses love company.", -- 531
			"The things you put in your mouth can hurt you.", -- 532
			"Make sure you're ready for the hangover tomorrow.", -- 533
			"Buying things feels so good, doesn't it?", -- 534
			"We work until we die, and that's the way we like it.", -- 535
			"Blood brothers protect each other.", -- 536
			"You can't trust that people are what they say.", -- 537
			"Some people don't look like you. This is a problem.", -- 538
			"What's a little brawl between friends?", -- 539
			"It's too late now.", -- 540
			"you work to rent a bed so can rest for work tomorrow" -- 541
		}, -- 544
		commands = { -- 545
			[":help"] = { -- 546
				Callback = function(self, ply, term, args) -- 546
					local _with_0 = gterm -- 547
					_with_0:Broadcast(term, "  COMMANDS:") -- 550
					for k, v in SortedPairs(self:GetCommands()) do -- 551
						_with_0:Broadcast(term, "  * " .. tostring(k), GT_COL_INFO) -- 552
						_with_0:Broadcast(term, "    " .. tostring(v.help)) -- 553
					end -- 553
					_with_0:Broadcast(term, "  end list", GT_COL_INTL) -- 554
					return _with_0 -- 547
				end, -- 546
				help = "Basic usage instructions." -- 555
			}, -- 545
			[":cls"] = { -- 558
				Callback = function(self, ply, term) -- 558
					for i = 0, term.max_lines do -- 559
						local time = math.Rand(0.01, 0.04) -- 560
						timer.Simple(i * time, function() -- 561
							if IsValid(term) then -- 562
								return gterm:Broadcast(term, "", MSG_COL_NIL, i) -- 562
							end -- 562
						end) -- 561
					end -- 562
					return -- 563
				end, -- 558
				help = "Clear the screen." -- 564
			}, -- 557
			[":advice"] = { -- 567
				Callback = function(self, ply, term) -- 567
					local advice = self.advice[math.random(#self.advice)] -- 568
					if IsValid(term) then -- 569
						return gterm:Broadcast(term, advice, MSG_COL_INFO) -- 569
					end -- 569
				end, -- 567
				help = "Consult the infinite wisdom." -- 570
			}, -- 566
			[":stocks"] = { -- 573
				Callback = function(self, ply, term, args) -- 573
					if ply:Team() ~= TEAM_URCHIN then -- 574
						gterm:Broadcast(term, "You have no contacts within the market.", GT_COL_ERR) -- 575
						return -- 576
					end -- 574
					self.cache = self.cache or { } -- 577
					local stocks = GAMEMODE.Stocks -- 578
					local _with_0 = gterm -- 579
					_with_0:Broadcast(term, "STOCKS OF THE STATION:", GT_COL_INFO) -- 580
					for k, v in pairs(stocks) do -- 581
						if v > 0 then -- 582
							local etab = self.cache[k] -- 583
							if not etab then -- 584
								etab = scripted_ents.Get(k) or weapons.Get(k) -- 585
								self.cache[k] = etab -- 586
							end -- 584
							local display = etab.PrintName or k -- 587
							_with_0:Broadcast(term, "  " .. tostring(display) .. ": " .. tostring(v) .. " units", GT_COL_SUCC) -- 588
						end -- 582
					end -- 588
					_with_0:Broadcast(term, "end list", GT_COL_INTL) -- 589
					return _with_0 -- 579
				end, -- 573
				help = "View the station's supplies." -- 590
			}, -- 572
			[":import"] = { -- 593
				Callback = function(self, ply, term, args) -- 593
					if ply:Team() ~= TEAM_URCHIN then -- 594
						gterm:Broadcast(term, "You have no contacts within the market.", GT_COL_ERR) -- 595
						return -- 596
					end -- 594
					local name = args[1] -- 598
					local quantity = 1 -- 599
					if tonumber(args[2]) then -- 600
						quantity = tonumber(args[2]) -- 601
					elseif type(args[2]) == "string" and tonumber(args[3]) then -- 602
						name = args[1] .. " " .. args[2] -- 603
						quantity = tonumber(args[3]) -- 604
					else -- 606
						gterm:Broadcast(term, "incorrect arguments", GT_COL_ERR) -- 606
						return -- 607
					end -- 600
					if name == "" or quantity <= 0 then -- 609
						gterm:Broadcast(term, "incorrect arguments", GT_COL_ERR) -- 610
						return -- 611
					end -- 609
					local etab = GetEtabByName(name) -- 612
					if not etab then -- 613
						gterm:Broadcast(term, tostring(name) .. " not available", GT_COL_ERR) -- 614
						return -- 615
					end -- 613
					local cname = etab.ClassName -- 616
					local _obj_0 = GAMEMODE.Stocks -- 617
					_obj_0[cname] = _obj_0[cname] + quantity -- 617
					local money = ply:getDarkRPVar("money") -- 618
					local cost = (etab.Price * quantity) or (100 * quantity) -- 619
					if money < cost then -- 620
						net.Start("evilrp_machine_fail") -- 621
						ply:Notify("You don't have enough money. Ha!") -- 622
						net.Send(ply) -- 623
						term:EmitSound("TerminalDeath") -- 624
						ply:ConCommand("say /me grimaces.") -- 625
						ply:AddDespair(2) -- 626
						return -- 627
					end -- 620
					gterm:Broadcast(term, "successfully imported x" .. tostring(quantity) .. " " .. tostring(etab.PrintName) .. " from the Market.", GT_COL_SUCC) -- 628
					gterm:Broadcast(term, "Their takings: " .. tostring(cost) .. " bones", GT_COL_SUCC) -- 629
					ply:AddMoney((-cost * 0.8), "The Market") -- 630
					ply.import_value = ply.import_value or 0 -- 631
					ply.import_stem = ply.import_stem or 0 -- 632
					ply.import_stem = ply.import_stem + cost -- 633
					ply.import_value = ply.import_value + cost -- 634
					if ply.import_stem > 500 then -- 635
						local stems = (ply.import_stem) / 500 -- 636
						ply:AddStemCells(math.floor(stems)) -- 637
						ply.import_stem = ply.import_stem % 500 -- 638
					end -- 635
					return gterm:Broadcast(term, "your total import value is: " .. tostring(ply.import_value) .. " bones", GT_COL_INFO) -- 639
				end, -- 593
				help = "Import supplies from the Market, into the station's stock." -- 640
			}, -- 592
			[":market"] = { -- 643
				Callback = function(self, ply, term, args) -- 643
					if ply:Team() ~= TEAM_URCHIN then -- 644
						gterm:Broadcast(term, "You have no contacts within the market.", GT_COL_ERR) -- 645
						return -- 646
					end -- 644
					local taxes = GAMEMODE.taxes -- 647
					local targets = { } -- 648
					for _, n in pairs((GAMEMODE.Market.companies)) do -- 649
						local _list_1 = n.Cities -- 650
						for _index_0 = 1, #_list_1 do -- 650
							local c = _list_1[_index_0] -- 650
							targets[c.Name:lower()] = c -- 651
						end -- 651
					end -- 651
					local cmd = args[1] -- 652
					if "begin" == cmd then -- 654
						local t = args[2]:lower() -- 655
						local city = targets[t] -- 656
						if not (t and city) then -- 657
							gterm:Broadcast(term, "invalid target", GT_COL_ERR) -- 658
							return -- 659
						end -- 657
						if GAMEMODE.Market.active_operation then -- 660
							gterm:Broadcast(term, "there already is an active operation", GT_COL_ERR) -- 661
							return -- 662
						end -- 660
						local op = Operation(city, GAMEMODE.Market.companies["Lymphoma"]) -- 663
						term:EmitSound("war/dethcon.wav") -- 664
						gterm:Broadcast(term, "'" .. tostring(op.Name) .. "' has begun with objective: " .. tostring(city.Name), GT_COL_SUCC) -- 665
						Chat.Announce("GENERIC", "<c=190,165,25>" .. tostring(ply:Nick()) .. " has begun '" .. tostring(op.Name) .. "' against the " .. tostring(city.Owner.Name)) -- 666
						return term:EmitSound("XOMBO") -- 667
					elseif "targets" == cmd then -- 668
						for name, c in pairs(targets) do -- 669
							gterm:Broadcast(term, c:Print(), GT_COL_SUCC) -- 670
						end -- 670
					elseif "info" == cmd then -- 671
						local op = GAMEMODE.Market.active_operation -- 672
						if not op then -- 673
							gterm:Broadcast(term, "there is no active operation", GT_COL_ERR) -- 674
							return -- 675
						end -- 673
						do -- 677
							local _with_0 = gterm -- 677
							_with_0:Broadcast(term, "OPERATION INFO:", GT_COL_INFO) -- 678
							_with_0:Broadcast(term, "  Name: " .. tostring(op.Name)) -- 679
							_with_0:Broadcast(term, "  Objective: " .. tostring(op.Target.Name)) -- 680
							_with_0:Broadcast(term, "  Balance of Power: " .. tostring(op.Balance)) -- 681
							_with_0:Broadcast(term, "  Troops: " .. tostring(op.AttackingTroops) .. " (Us) | " .. tostring(op.DefendingTroops) .. " (Them)") -- 682
							_with_0:Broadcast(term, "  Casualties: " .. tostring(op.AttackerCasualties) .. " (Us) | " .. tostring(op.DefenderCasualties) .. " (Them)") -- 683
							_with_0:Broadcast(term, "end list", GT_COL_INTL) -- 684
						end -- 677
						return -- 685
					elseif "reinforce" == cmd then -- 686
						local amount = tonumber(args[2]) -- 687
						if not (amount and amount > 0) then -- 688
							gterm:Broadcast(term, "invalid amount", GT_COL_ERR) -- 689
							return -- 690
						end -- 688
						local op = GAMEMODE.Market.active_operation -- 691
						if not op then -- 692
							gterm:Broadcast(term, "there is no active operation", GT_COL_ERR) -- 693
							return -- 694
						end -- 692
						if not (op.Attacker.Troops >= amount) then -- 695
							gterm:Broadcast(term, "you do not have enough troops", GT_COL_ERR) -- 696
							gterm:Broadcast(term, "your troops: " .. tostring(op.Attacker.Troops), GT_COL_ERR) -- 697
							return -- 698
						end -- 695
						local cost = amount * 2 -- 699
						local money = ply:getDarkRPVar("money") -- 700
						if not (money >= cost) then -- 701
							gterm:Broadcast(term, "you do not have enough bones", GT_COL_ERR) -- 702
							return -- 703
						end -- 701
						ply:AddMoney(-cost, "The War") -- 704
						op:Reinforce(op.Attacker, amount) -- 705
						return gterm:Broadcast(term, "sent " .. tostring(amount) .. " troops to die", GT_COL_INFO) -- 706
					else -- 708
						local _with_0 = gterm -- 708
						_with_0:Broadcast(term, "OPERATIONS INTERFACE", GT_COL_INFO) -- 709
						_with_0:Broadcast(term, "  INFO:", GT_COL_INFO) -- 710
						_with_0:Broadcast(term, "    the reason for your existence, war is peace") -- 711
						_with_0:Broadcast(term, "  HELP:", GT_COL_INFO) -- 712
						_with_0:Broadcast(term, "    :operation begin TARGET - send your men to die in exchange of land") -- 713
						_with_0:Broadcast(term, "    :operation targets - see what you can currently attack") -- 714
						_with_0:Broadcast(term, "    :operation info - check the status of an operation") -- 715
						_with_0:Broadcast(term, "    :operation reinforce AMOUNT - perpetuate the meat grinder") -- 716
						return _with_0 -- 708
					end -- 716
				end, -- 643
				help = "View information about ongoing operations." -- 717
			}, -- 642
			[":nation"] = { -- 720
				Callback = function(self, ply, term, args) -- 720
					if ply:Team() ~= TEAM_URCHIN then -- 721
						gterm:Broadcast(term, "begone with you", GT_COL_ERR) -- 722
						return -- 723
					end -- 721
					local cmd = args[1] -- 724
					if "info" == cmd then -- 726
						local nation -- 727
						if not (args[2] == "") then -- 727
							nation = args[2]:lower() -- 727
						end -- 727
						local found = false -- 728
						for k, v in pairs(GAMEMODE.Market.companies) do -- 729
							if v.Name:lower():match(nation) then -- 730
								found = true -- 731
								gterm:Broadcast(term, "========== The " .. tostring(v.Name) .. " ==========", GT_COL_INFO) -- 732
								gterm:Broadcast(term, "  " .. tostring(v.Description)) -- 733
								gterm:Broadcast(term, "  Troops: " .. tostring(v.Troops), GT_COL_INFO) -- 734
								gterm:Broadcast(term, "  Cities:", GT_COL_INFO) -- 735
								local _list_1 = v.Cities -- 736
								for _index_0 = 1, #_list_1 do -- 736
									local c = _list_1[_index_0] -- 736
									gterm:Broadcast(term, "    " .. tostring(c:Print())) -- 737
								end -- 737
								return -- 738
							end -- 730
						end -- 738
						if not found then -- 739
							gterm:Broadcast(term, "pick a correct nation", GT_COL_ERR) -- 740
							return -- 741
						end -- 739
					elseif "list" == cmd then -- 742
						local argument = args[2] -- 743
						local verbose = false -- 744
						if argument == "verbose" then -- 745
							verbose = true -- 746
						end -- 745
						gterm:Broadcast(term, "ENEMIES OF THE LAND:", GT_COL_INFO) -- 748
						for k, v in pairs(GAMEMODE.Market.companies) do -- 749
							gterm:Broadcast(term, "  " .. tostring(v.Name) .. " - Troops: " .. tostring(v.Troops)) -- 750
							local op = GAMEMODE.Market.companies -- 751
							if verbose and op and op.Defender == v then -- 752
								gterm:Broadcast(term, "     > " .. tostring(op.Name) .. " - BoP: " .. tostring(op.Balance), GT_COL_INFO) -- 753
							end -- 752
						end -- 753
						gterm:Broadcast(term, "end list", GT_COL_INTL) -- 754
						return -- 755
					else -- 757
						local _with_0 = gterm -- 757
						_with_0:Broadcast(term, "NATIONS INTERFACE", GT_COL_INFO) -- 758
						_with_0:Broadcast(term, "  INFO:", GT_COL_INFO) -- 759
						_with_0:Broadcast(term, "    lymphoma is the only thing that matters, it's better to stay informed about those who seek to destroy it") -- 760
						_with_0:Broadcast(term, "  HELP:", GT_COL_INFO) -- 761
						_with_0:Broadcast(term, "    :nation info TARGET - stay informed about the status of a specific enemy") -- 762
						_with_0:Broadcast(term, "    :nation list - know your neighbors") -- 763
						_with_0:Broadcast(term, "    :nation list verbose - know your neighbors, and everything they possess") -- 764
						return _with_0 -- 757
					end -- 764
				end, -- 720
				help = "Know your enemies." -- 765
			}, -- 719
			[":taxes"] = { -- 768
				Callback = function(self, ply, term, args) -- 768
					local taxes = GAMEMODE.taxes -- 769
					gterm:Broadcast(term, "TAXES OF THE LAND:", GT_COL_INFO) -- 770
					for k, v in pairs(taxes) do -- 771
						gterm:Broadcast(term, "  " .. tostring(k) .. " tax is " .. tostring(v) .. "%", GT_COL_SUCC) -- 771
					end -- 771
					return gterm:Broadcast(term, "end list", GT_COL_INTL) -- 772
				end, -- 768
				help = "View what you people owe." -- 773
			}, -- 767
			[":laws"] = { -- 776
				Callback = function(self, ply, term, args) -- 776
					local laws = GAMEMODE:Laws() -- 777
					gterm:Broadcast(term, "LAWS OF THE LAND:", GT_COL_INFO) -- 778
					for k, v in ipairs(laws) do -- 779
						gterm:Broadcast(term, "  " .. tostring(k) .. ". " .. tostring(v), GT_COL_WRN) -- 779
					end -- 779
					return gterm:Broadcast(term, "end list", GT_COL_INTL) -- 780
				end, -- 776
				help = "View the laws of this land." -- 781
			} -- 775
		}, -- 784
		lifetime = 60 * 3, -- 785
		Initialized = function(self, term) -- 785
			_class_0.__parent.__base.Initialized(self, term) -- 786
			term.live_until = CurTime() + self.lifetime -- 787
			return gterm:Broadcast(term, "DEATH when idle time exceeds " .. tostring(string.NiceTime(self.lifetime)), GT_COL_INFO) -- 788
		end, -- 789
		ReceiveInput = function(self, term, ply) -- 789
			term.live_until = CurTime() + self.lifetime -- 790
		end, -- 791
		Think = function(self, term) -- 791
			local ct = CurTime() -- 792
			if not term:GetActive() then -- 793
				return -- 793
			end -- 793
			if term.warn_cooldown and ct < term.warn_cooldown then -- 794
				return -- 794
			end -- 794
			if not term.live_until then -- 795
				term.live_until = ct + self.lifetime -- 795
			end -- 795
			local time_left = term.live_until - CurTime() -- 796
			if math.floor(time_left) % 60 == 0 then -- 797
				if math.floor(time_left) <= 1 then -- 798
					gterm:Broadcast(term, "DEATH", GT_COL_INTL) -- 799
					return timer.Simple(math.Rand(2, 5), function() -- 800
						if IsValid(term) and term:GetActive() then -- 801
							for i = 0, term.max_lines do -- 802
								if IsValid(term) then -- 803
									gterm:Broadcast(term, "", nil, i) -- 803
								end -- 803
							end -- 803
							return gterm.OS:Call(term, "ShutDown") -- 804
						end -- 801
					end) -- 804
				else -- 806
					return gterm:Broadcast(term, "DEATH in " .. tostring(string.NiceTime(time_left)), GT_COL_INFO) -- 806
				end -- 798
			end -- 797
		end -- 491
	} -- 491
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 807
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 491
			_base_0[_key_0] = _val_0 -- 491
		end -- 491
	end -- 807
	if _base_0.__index == nil then -- 491
		_base_0.__index = _base_0 -- 491
	end -- 807
	setmetatable(_base_0, _parent_0.__base) -- 491
	_class_0 = setmetatable({ -- 491
		__init = function(self, ...) -- 491
			return _class_0.__parent.__init(self, ...) -- 491
		end, -- 491
		__base = _base_0, -- 491
		__name = "Public", -- 491
		__parent = _parent_0 -- 491
	}, { -- 491
		__index = function(cls, name) -- 491
			local val = rawget(_base_0, name) -- 491
			if val == nil then -- 491
				local parent = rawget(cls, "__parent") -- 491
				if parent then -- 491
					return parent[name] -- 491
				end -- 491
			else -- 491
				return val -- 491
			end -- 491
		end, -- 491
		__call = function(cls, ...) -- 491
			local _self_0 = setmetatable({ }, _base_0) -- 491
			cls.__init(_self_0, ...) -- 491
			return _self_0 -- 491
		end -- 491
	}) -- 491
	_base_0.__class = _class_0 -- 491
	if _parent_0.__inherited then -- 491
		_parent_0.__inherited(_parent_0, _class_0) -- 491
	end -- 491
	Public = _class_0 -- 491
end -- 807
net.Receive("evilrp_terminal_endconsole", function(len, ply) -- 808
	local idx = net.ReadUInt(16) -- 809
	local term = Entity(idx) -- 810
	local text = net.ReadString() -- 811
	if not (IsValid(term) and term.GetUser) then -- 812
		return -- 812
	end -- 812
	local user = term:GetUser() -- 813
	if not (IsValid(user) and user == ply) then -- 814
		return -- 814
	end -- 814
	if (text == "") or (text == " ") then -- 815
		term:SetUser(nil) -- 816
		net.Start("evilrp_terminal_endtyping") -- 817
		net.Send(ply) -- 818
		return -- 819
	end -- 815
	gterm.OS:Call(term, "ReceiveInput", ply) -- 820
	if term.password and not client["pass_authed_" .. tostring(idx)] then -- 821
		if text == term.password then -- 822
			ply["pass_authed_" .. tostring(idx)] = true -- 823
			gterm:Broadcast(term, "password accepted", GT_COL_INFO) -- 824
			return -- 825
		else -- 827
			gterm:Broadcast(term, "password required", GT_COL_INFO) -- 827
			return -- 828
		end -- 822
	end -- 821
	if string.sub(text, 1, 1) == ":" then -- 829
		local sys = OS.distros[term:GetOS()] -- 830
		if sys then -- 831
			for k, v in pairs(sys:GetCommands()) do -- 832
				local cmd = string.sub(string.lower(text), 1, string.len(k)) -- 833
				if k == cmd then -- 834
					local text2 = string.sub(text, string.len(cmd) + 2) -- 835
					local quote = (string.sub(text2, 1, 1) ~= "\"") -- 836
					local args = { } -- 837
					for chunk in string.gmatch(text2, "[^\"]+") do -- 838
						quote = not quote -- 839
						if quote then -- 840
							args[#args + 1] = chunk -- 841
						else -- 843
							for chunk in string.gmatch(chunk, "[^ ]+") do -- 843
								args[#args + 1] = chunk -- 843
							end -- 843
						end -- 840
					end -- 843
					local success, value = pcall(v.Callback, sys, ply, term, args) -- 844
					if success then -- 845
						gterm:Broadcast(term, text, GT_COL_CMD) -- 846
					else -- 848
						gterm:Broadcast(term, value, GT_COL_ERR) -- 848
					end -- 845
					return -- 849
				end -- 834
			end -- 849
			text = tostring(string.sub(text, 2)) .. ": command not found" -- 850
			gterm:Broadcast(term, text, GT_COL_ERR) -- 851
			return -- 852
		else -- 854
			gterm:Broadcast(term, "DEATH", GT_COL_INTL) -- 856
		end -- 831
		if term.accepting_input then -- 857
			local quote = (string.sub(text, 1, 1) ~= "\"") -- 858
			local args = { } -- 859
			for chunk in string.match(text, "[^\"]+") do -- 860
				quote = not quote -- 861
				if quote then -- 862
					args[#args + 1] = chunk -- 863
				else -- 865
					for chunk in string.gmatch(chunk, "[^ ]+") do -- 865
						args[#args + 1] = chunk -- 865
					end -- 865
				end -- 862
			end -- 865
			local callback = term.input_callback -- 866
			if callback and args then -- 867
				callback(ply, args) -- 867
			end -- 867
			term.accepting_input = nil -- 868
			term.input_callback = nil -- 869
			return -- 870
		end -- 857
	end -- 829
	local sys = OS.distros[term:GetOS()] -- 871
	local name = sys and sys.unique_id or "unknown" -- 872
	local finalized = tostring(("<"):Escape()) .. tostring(name) .. "@" .. tostring(term:EntIndex()) .. tostring((">"):Escape()) .. " " .. tostring(text) -- 873
	return gterm:Broadcast(term, finalized, GT_COL_CMD) -- 874
end) -- 808
net.Receive("evilrp_terminal_scroll", function(len, ply) -- 876
	local idx = net.ReadUInt(16) -- 877
	local dir = net.ReadInt(4) -- 878
	local term = Entity(idx) -- 879
	print(dir) -- 880
	print(term) -- 881
	if not (IsValid(term) and term.GetUser) then -- 883
		return -- 883
	end -- 883
	local user = term:GetUser() -- 884
	if not (IsValid(user) and user == ply) then -- 885
		return -- 885
	end -- 885
	term.history = term.history or { } -- 887
	local maxlines = term.max_lines or 25 -- 888
	term.offset = term.offset or 0 -- 889
	if dir == 1 then -- 891
		term.offset = term.offset + 1 -- 892
	elseif dir == -1 then -- 893
		term.offset = term.offset - 1 -- 894
	end -- 891
	local maxscroll = math.max(0, #term.history - maxlines) -- 896
	term.offset = math.Clamp(term.offset, 0, maxscroll) -- 897
	for i = 0, maxlines do -- 899
		gterm:Broadcast(term, "", GT_COL_NIL, i) -- 900
	end -- 901
	local start = #term.history - maxlines - term.offset + 1 -- 902
	start = math.max(1, start) -- 903
	local pos = 0 -- 905
	for i = start, start + maxlines - 1 do -- 906
		local line = term.history[i] -- 907
		if line then -- 908
			gterm:Broadcast(term, line.msg, line.col, pos) -- 909
		end -- 908
		pos = pos + 1 -- 910
	end -- 910
end) -- 876
return MsgC(Color(255, 0, 0), "INITIALIZED EVILRP TERMINALS\n") -- 912
