-- [yue]: darkrp_modules\spawnpoints\sv_map.yue
local create_spawnpoints -- 1
create_spawnpoints = function() -- 1
	local EVIL_SPAWN_POSITIONS = { -- 3
		["rp_genova_redux_v1"] = { -- 4
			{ -- 4
				pos = Vector(-10975, 13801, 37), -- 4
				job = TEAM_PROLETARIAT -- 5
			}, -- 4
			{ -- 6
				pos = Vector(-10104, 13626, 32), -- 6
				job = TEAM_PROLETARIAT -- 7
			}, -- 6
			{ -- 8
				pos = Vector(-15602, 13375, 32), -- 8
				job = TEAM_PROLETARIAT -- 9
			}, -- 8
			{ -- 10
				pos = Vector(-12185, 12728, 31), -- 10
				job = TEAM_PROLETARIAT -- 11
			}, -- 10
			{ -- 12
				pos = Vector(-11905, 14180, 32), -- 12
				job = TEAM_PROLETARIAT -- 13
			}, -- 12
			{ -- 14
				pos = Vector(-10123, 14088, 47), -- 14
				job = TEAM_PROLETARIAT -- 15
			}, -- 14
			{ -- 16
				pos = Vector(-11755, 15068, 32), -- 16
				job = TEAM_PROLETARIAT -- 17
			}, -- 16
			{ -- 18
				pos = Vector(-11520, 13095, 34), -- 18
				job = TEAM_SANITAR -- 19
			}, -- 18
			{ -- 20
				pos = Vector(-14845, 13353, 32), -- 20
				job = TEAM_KORPSMAN -- 21
			}, -- 20
			{ -- 22
				pos = Vector(-10868, 13022, 194), -- 22
				job = TEAM_KOMMANDANT -- 23
			} -- 22
		}, -- 3
		["rp_slumtown"] = { -- 25
			{ -- 25
				pos = Vector(251, 47, 137), -- 25
				job = TEAM_PROLETARIAT -- 26
			}, -- 25
			{ -- 27
				pos = Vector(-865, 193, 1), -- 27
				job = TEAM_PROLETARIAT -- 28
			}, -- 27
			{ -- 29
				pos = Vector(541, -65, 1), -- 29
				job = TEAM_PROLETARIAT -- 30
			}, -- 29
			{ -- 31
				pos = Vector(-138, 627, 1), -- 31
				job = TEAM_PROLETARIAT -- 32
			}, -- 31
			{ -- 33
				pos = Vector(-807, 1577, 129), -- 33
				job = TEAM_PROLETARIAT -- 34
			}, -- 33
			{ -- 35
				pos = Vector(-629, 774, 1), -- 35
				job = TEAM_PROLETARIAT -- 36
			}, -- 35
			{ -- 37
				pos = Vector(551, 168, 137), -- 37
				job = TEAM_PROLETARIAT -- 38
			}, -- 37
			{ -- 39
				pos = Vector(385, 423, 1), -- 39
				job = TEAM_PROLETARIAT -- 40
			}, -- 39
			{ -- 41
				pos = Vector(-773, -417, 129), -- 41
				job = TEAM_SANITAR -- 42
			}, -- 41
			{ -- 43
				pos = Vector(-773, -446, 1), -- 43
				job = TEAM_SANITAR -- 44
			} -- 43
		}, -- 24
		["rp_district_slums_v2"] = { -- 46
			{ -- 46
				pos = Vector(3414, 1980, 193), -- 46
				job = TEAM_PROLETARIAT -- 47
			}, -- 46
			{ -- 48
				pos = Vector(4923, 5067, 161), -- 48
				job = TEAM_PROLETARIAT -- 49
			}, -- 48
			{ -- 50
				pos = Vector(8573, -1276, 177), -- 50
				job = TEAM_PROLETARIAT -- 51
			}, -- 50
			{ -- 52
				pos = Vector(7629, 2628, 193), -- 52
				job = TEAM_PROLETARIAT -- 53
			} -- 52
		}, -- 45
		["rp_beta17"] = { -- 55
			{ -- 55
				pos = Vector(-3172, -406, 17), -- 55
				job = TEAM_PROLETARIAT -- 56
			}, -- 55
			{ -- 57
				pos = Vector(-92, -179, 1), -- 57
				job = TEAM_PROLETARIAT -- 58
			}, -- 57
			{ -- 59
				pos = Vector(-92, -273, 1), -- 59
				job = TEAM_PROLETARIAT -- 60
			} -- 59
		}, -- 54
		["rp_central17_v4"] = { -- 62
			{ -- 62
				pos = Vector(-1182, 859, -1064), -- 62
				job = TEAM_PROLETARIAT -- 63
			} -- 62
		}, -- 61
		["rp_liverfailure_kidneydagger"] = { -- 65
			{ -- 65
				pos = Vector(5724, 1175, 256), -- 65
				job = TEAM_KOMMANDANT -- 66
			}, -- 65
			{ -- 67
				pos = Vector(3768, 4313, 100), -- 67
				job = TEAM_PROLETARIAT -- 68
			}, -- 67
			{ -- 69
				pos = Vector(3555, 2199, 100), -- 69
				job = TEAM_PROLETARIAT -- 70
			}, -- 69
			{ -- 71
				pos = Vector(-386, 1735, 100), -- 71
				job = TEAM_PROLETARIAT -- 72
			}, -- 71
			{ -- 73
				pos = Vector(2182, 909, 40), -- 73
				job = TEAM_PROLETARIAT -- 74
			}, -- 73
			{ -- 75
				pos = Vector(4398, 383, 100), -- 75
				job = TEAM_PROLETARIAT -- 76
			}, -- 75
			{ -- 77
				pos = Vector(5818, 3053, 100), -- 77
				job = TEAM_PROLETARIAT -- 78
			}, -- 77
			{ -- 79
				pos = Vector(295, -498, 100), -- 79
				job = TEAM_PROLETARIAT -- 80
			}, -- 79
			{ -- 81
				pos = Vector(2918, 464, 360), -- 81
				job = TEAM_PROLETARIAT -- 82
			}, -- 81
			{ -- 83
				pos = Vector(1100, -474, 100), -- 83
				job = TEAM_PROLETARIAT -- 84
			}, -- 83
			{ -- 85
				pos = Vector(3442, 2813, 100), -- 85
				job = TEAM_PROLETARIAT -- 86
			}, -- 85
			{ -- 87
				pos = Vector(5975, 2071, 65), -- 87
				job = TEAM_PROLETARIAT -- 88
			}, -- 87
			{ -- 89
				pos = Vector(4353, 2742, 100), -- 89
				job = TEAM_SANITAR -- 90
			}, -- 89
			{ -- 91
				pos = Vector(4851, 340, 100), -- 91
				job = TEAM_SANITAR -- 92
			}, -- 91
			{ -- 93
				pos = Vector(4479, 1016, 105), -- 93
				job = TEAM_SANITAR -- 94
			}, -- 93
			{ -- 95
				pos = Vector(4597, 1219, 369), -- 95
				job = TEAM_SANITAR -- 96
			}, -- 95
			{ -- 97
				pos = Vector(2517, 1668, 321), -- 97
				job = TEAM_SANITAR -- 98
			}, -- 97
			{ -- 99
				pos = Vector(-1302, 1944, -100), -- 99
				job = TEAM_KORPSMAN -- 100
			}, -- 99
			{ -- 101
				pos = Vector(2848, 2097, 150), -- 101
				job = TEAM_KORPSMAN -- 102
			}, -- 101
			{ -- 103
				pos = Vector(5568, 1969, 264), -- 103
				job = TEAM_KORPSMAN -- 104
			} -- 103
		} -- 64
	} -- 2
	local _list_0 = ents.FindByClass("portal/spawn") -- 106
	for _index_0 = 1, #_list_0 do -- 106
		local portal = _list_0[_index_0] -- 106
		portal:Remove() -- 107
	end -- 107
	MsgC(Color(200, 200, 0), "Preparing to create spawnpoints.\n") -- 108
	local map = game.GetMap() -- 109
	if EVIL_SPAWN_POSITIONS[map] then -- 110
		local _list_1 = EVIL_SPAWN_POSITIONS[map] -- 111
		for _index_0 = 1, #_list_1 do -- 111
			local v = _list_1[_index_0] -- 111
			local sp = ents.Create(v.cls or "portal/spawn") -- 112
			sp:SetPos(v.pos) -- 114
			sp:SetFate(v.job) -- 115
			sp:Spawn() -- 116
			sp:Activate() -- 117
			sp:GetPhysicsObject():EnableMotion(false) -- 118
			MsgC(Color(0, 200, 0), tostring(sp) .. " created for '", Color(200, 200, 200), RPExtraTeams[v.job].name, Color(0, 200, 0), "'.\n") -- 119
		end -- 124
	end -- 110
	return -- 125
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_spawnpoints", create_spawnpoints) -- 127
