-- [yue]: darkrp_modules\machines\sv_map.yue
local create_machines_and_otherwise -- 1
create_machines_and_otherwise = function() -- 1
	local EVIL_GENERATOR_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(-256, 1701, 65), -- 4
				ang = Angle(0, 55, 0), -- 5
				id = "tools" -- 6
			}, -- 4
			{ -- 7
				pos = Vector(-1271, 97, 65), -- 7
				ang = Angle(0, -90, 0), -- 8
				id = "weapons" -- 9
			}, -- 7
			{ -- 10
				pos = Vector(608, -1, 65), -- 10
				ang = Angle(-0, -0, -0), -- 11
				id = "medicine" -- 12
			} -- 10
		} -- 3
	} -- 2
	local EVIL_MACHINE_POSITIONS = { -- 15
		["rp_kommission"] = { -- 16
			{ -- 16
				pos = Vector(-627, 1832, 100), -- 16
				ang = Angle(0, -90, 0), -- 17
				cls = "machine/tools" -- 18
			}, -- 16
			{ -- 19
				pos = Vector(-735, 1729, 100), -- 19
				ang = Angle(0, 0, 0), -- 20
				cls = "machine/tools" -- 21
			}, -- 19
			{ -- 22
				pos = Vector(-735, 1647, 100), -- 22
				ang = Angle(0, 0, 0), -- 23
				cls = "machine/tools" -- 24
			}, -- 22
			{ -- 25
				pos = Vector(-1826, -148, 100), -- 25
				ang = Angle(0, 90, 0), -- 26
				cls = "machine/weapons" -- 27
			}, -- 25
			{ -- 28
				pos = Vector(-1635, -148, 100), -- 28
				ang = Angle(0, 90, 0), -- 29
				cls = "machine/weapons" -- 30
			}, -- 28
			{ -- 31
				pos = Vector(-1631, 98, 100), -- 31
				ang = Angle(0, -90, 0), -- 32
				cls = "machine/weapons" -- 33
			}, -- 31
			{ -- 34
				pos = Vector(-1827, 98, 100), -- 34
				ang = Angle(0, -90, 0), -- 35
				cls = "machine/weapons" -- 36
			}, -- 34
			{ -- 37
				pos = Vector(801, -72, 116), -- 37
				ang = Angle(0, 0, 0), -- 38
				cls = "machine/medicine" -- 39
			}, -- 37
			{ -- 40
				pos = Vector(992, -72, 116), -- 40
				ang = Angle(0, -180, 0), -- 41
				cls = "machine/medicine" -- 42
			}, -- 40
			{ -- 43
				pos = Vector(-1664, 898, 92), -- 43
				ang = Angle(0, 0, 0), -- 44
				cls = "refinery" -- 45
			}, -- 43
			{ -- 46
				pos = Vector(-1920, 898, 92), -- 46
				ang = Angle(0, 0, 0), -- 47
				cls = "refinery" -- 48
			}, -- 46
			{ -- 49
				pos = Vector(-2175, 898, 92), -- 49
				ang = Angle(0, 0, 0), -- 50
				cls = "refinery" -- 51
			}, -- 49
			{ -- 52
				pos = Vector(-2071, -1116, 92), -- 52
				ang = Angle(0, -180, 0), -- 53
				cls = "refinery" -- 54
			}, -- 52
			{ -- 55
				pos = Vector(-1371, -1368, 92), -- 55
				ang = Angle(0, 0, 0), -- 56
				cls = "refinery" -- 57
			} -- 55
		} -- 15
	} -- 14
	local map = game.GetMap() -- 59
	local _list_0 = ents.FindByClass("generator") -- 60
	for _index_0 = 1, #_list_0 do -- 60
		local gen = _list_0[_index_0] -- 60
		gen:Remove() -- 61
	end -- 61
	if EVIL_GENERATOR_POSITIONS[map] then -- 62
		local _list_1 = EVIL_GENERATOR_POSITIONS[map] -- 63
		for _index_0 = 1, #_list_1 do -- 63
			local v = _list_1[_index_0] -- 63
			local sp = ents.Create("generator") -- 64
			sp:SetPos(v.pos) -- 66
			sp:SetAngles(v.ang) -- 67
			sp:SetFactoryIdentifier(v.id) -- 68
			sp:Spawn() -- 69
			sp:Activate() -- 70
			sp:GetPhysicsObject():EnableMotion(false) -- 71
			MsgC(Color(0, 200, 0), tostring(sp) .. " spawned with factory identifier '", Color(200, 200, 200), v.id, Color(0, 200, 0), "'.\n") -- 72
		end -- 77
		local _list_2 = ents.FindByClass("machine/*") -- 83
		for _index_0 = 1, #_list_2 do -- 83
			local mach = _list_2[_index_0] -- 83
			mach:Remove() -- 84
		end -- 84
		local _list_3 = ents.FindByClass("refinery") -- 85
		for _index_0 = 1, #_list_3 do -- 85
			local ref = _list_3[_index_0] -- 85
			ref:Remove() -- 86
		end -- 86
		return timer.Simple(1, function() -- 87
			if EVIL_MACHINE_POSITIONS[map] then -- 88
				local _list_4 = EVIL_MACHINE_POSITIONS[map] -- 89
				for _index_0 = 1, #_list_4 do -- 89
					local v = _list_4[_index_0] -- 89
					local sp = ents.Create(v.cls) -- 90
					do -- 91
						sp:SetPos(v.pos) -- 92
						sp:SetAngles(v.ang) -- 93
						sp:Spawn() -- 94
						sp:Activate() -- 95
						local phys = sp:GetPhysicsObject() -- 96
						if IsValid(phys) then -- 97
							phys:EnableMotion(false) -- 97
						end -- 97
						MsgC(Color(0, 200, 0), tostring(sp) .. " spawned.\n") -- 98
					end -- 91
				end -- 99
			end -- 88
		end) -- 99
	end -- 62
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_machines_and_otherwise", create_machines_and_otherwise) -- 101
