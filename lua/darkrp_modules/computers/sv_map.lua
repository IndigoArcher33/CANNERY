-- [yue]: darkrp_modules\computers\sv_map.yue
local create_computers -- 1
create_computers = function() -- 1
	local EVIL_COMPUTER_POSITIONS = { -- 3
		["rp_liverfailure_kidneydagger"] = { -- 4
			{ -- 4
				pos = Vector(5571, 1166, 278), -- 4
				ang = Angle(0, 180, 0), -- 5
				cls = "terminal/xombokom" -- 6
			}, -- 4
			{ -- 7
				pos = Vector(1100, -109, 132), -- 7
				ang = Angle(0, 180, 0), -- 8
				cls = "terminal/public" -- 9
			}, -- 7
			{ -- 10
				pos = Vector(1145, -111, 132), -- 10
				ang = Angle(0, 0, 0), -- 11
				cls = "terminal/public" -- 12
			}, -- 10
			{ -- 13
				pos = Vector(154, -133, 135), -- 13
				ang = Angle(0, 0, 0), -- 14
				cls = "terminal/public" -- 15
			}, -- 13
			{ -- 16
				pos = Vector(-826, 40, 135), -- 16
				ang = Angle(0, 0, 0), -- 17
				cls = "terminal/public" -- 18
			}, -- 16
			{ -- 19
				pos = Vector(1006, 1666, 135), -- 19
				ang = Angle(0, 90, 0), -- 20
				cls = "terminal/public" -- 21
			}, -- 19
			{ -- 22
				pos = Vector(4734, 1737, 136), -- 22
				ang = Angle(0, -90, 0), -- 23
				cls = "terminal/public" -- 24
			}, -- 22
			{ -- 25
				pos = Vector(1947, 351, 140), -- 25
				ang = Angle(0, -90, 0), -- 26
				cls = "terminal/public" -- 27
			}, -- 25
			{ -- 28
				pos = Vector(1395, 951, 140), -- 28
				ang = Angle(0, 0, 0), -- 29
				cls = "terminal/public" -- 30
			}, -- 28
			{ -- 31
				pos = Vector(1359, 1910, 140), -- 31
				ang = Angle(0, 180, 0), -- 32
				cls = "terminal/public" -- 33
			}, -- 31
			{ -- 34
				pos = Vector(-774, 1972, 138), -- 34
				ang = Angle(0, 0, 0), -- 35
				cls = "terminal/public" -- 36
			}, -- 34
			{ -- 37
				pos = Vector(500, 918, 140), -- 37
				ang = Angle(0, -90, 0), -- 38
				cls = "terminal/public" -- 39
			}, -- 37
			{ -- 40
				pos = Vector(1063, 1568, 140), -- 40
				ang = Angle(0, 180, 0), -- 41
				cls = "terminal/public" -- 42
			}, -- 40
			{ -- 43
				pos = Vector(2634, 1987, 196), -- 43
				ang = Angle(0, 0, 0), -- 44
				cls = "terminal/public" -- 45
			}, -- 43
			{ -- 46
				pos = Vector(1300, -443, 140), -- 46
				ang = Angle(0, 0, 0), -- 47
				cls = "terminal/public" -- 48
			}, -- 46
			{ -- 49
				pos = Vector(-393, 576, 140), -- 49
				ang = Angle(0, 180, 0), -- 50
				cls = "terminal/public" -- 51
			}, -- 49
			{ -- 52
				pos = Vector(1800, 503, 140), -- 52
				ang = Angle(0, 90, 0), -- 53
				cls = "terminal/public" -- 54
			}, -- 52
			{ -- 55
				pos = Vector(5762, 1789, 136), -- 55
				ang = Angle(0, 0, 0), -- 56
				cls = "terminal/public" -- 57
			}, -- 55
			{ -- 58
				pos = Vector(3058, 1149, 240), -- 58
				ang = Angle(0, 0, 0), -- 59
				cls = "terminal/public" -- 60
			}, -- 58
			{ -- 61
				pos = Vector(5104, 2383, 140), -- 61
				ang = Angle(0, -90, 0), -- 62
				cls = "terminal/public" -- 63
			}, -- 61
			{ -- 64
				pos = Vector(3211, -140, 108), -- 64
				ang = Angle(-45, -90, 0), -- 65
				cls = "terminal/public" -- 66
			}, -- 64
			{ -- 67
				pos = Vector(1954, -538, 137), -- 67
				ang = Angle(0, 0, 0), -- 68
				cls = "terminal/public" -- 69
			}, -- 67
			{ -- 70
				pos = Vector(2359, -275, 137), -- 70
				ang = Angle(0, -180, 0), -- 71
				cls = "terminal/public" -- 72
			}, -- 70
			{ -- 73
				pos = Vector(3211, -80, 108), -- 73
				ang = Angle(-45, 90, 0), -- 74
				cls = "terminal/public" -- 75
			}, -- 73
			{ -- 76
				pos = Vector(4719, 1164, 182), -- 76
				ang = Angle(0, 180, 0), -- 77
				cls = "terminal/public" -- 78
			}, -- 76
			{ -- 79
				pos = Vector(4570, 1164, 182), -- 79
				ang = Angle(0, 0, 0), -- 80
				cls = "terminal/public" -- 81
			}, -- 79
			{ -- 82
				pos = Vector(5999, 1161, 162), -- 82
				ang = Angle(0, 180, 0), -- 83
				cls = "terminal/public" -- 84
			} -- 82
		} -- 3
	} -- 2
	local map = game.GetMap() -- 86
	local _list_0 = ents.FindByClass("terminal*") -- 87
	for _index_0 = 1, #_list_0 do -- 87
		local computer = _list_0[_index_0] -- 87
		computer:Remove() -- 88
	end -- 87
	if EVIL_COMPUTER_POSITIONS[map] then -- 89
		local _list_1 = EVIL_COMPUTER_POSITIONS[map] -- 90
		for _index_0 = 1, #_list_1 do -- 90
			local v = _list_1[_index_0] -- 90
			local sp = ents.Create(v.cls) -- 91
			sp:SetPos(v.pos) -- 93
			sp:SetAngles(v.ang) -- 94
			sp:Spawn() -- 95
			sp:Activate() -- 96
			sp:GetPhysicsObject():EnableMotion(false) -- 97
			MsgC(Color(0, 200, 200), tostring(sp) .. " created.\n") -- 98
		end -- 90
	end -- 89
	return -- 100
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_computers", create_computers) -- 102
