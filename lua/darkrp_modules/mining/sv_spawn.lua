-- [yue]: darkrp_modules\mining\sv_spawn.yue
EVIL_NEXT_BOULDER = 0 -- 1
local EVIL_BOULDER_DELAY = 15 -- 2
local EVIL_BOULDER_MAX = 64 -- 3
local EVIL_BOULDER_POSITIONS = { -- 5
	["rp_kommission"] = { -- 6
		Vector(-2792, -809, 372), -- 6
		Vector(-2894, -716, 400), -- 7
		Vector(-2689, -534, 381), -- 8
		Vector(-2684, -420, 381), -- 9
		Vector(-2722, 623, 361), -- 10
		Vector(-2927, 705, 386), -- 11
		Vector(-2772, 475, 347), -- 12
		Vector(-2900, 498, 395), -- 13
		Vector(-2890, 364, 392) -- 14
	}, -- 5
	["rp_sorelane"] = { -- 17
		Vector(3585, 4741, 487), -- 17
		Vector(2610, 3874, 333), -- 18
		Vector(2030, 5385, 316), -- 19
		Vector(3789, 3758, 382), -- 20
		Vector(3392, 4128, 422), -- 21
		Vector(3357, 5306, 741), -- 22
		Vector(3804, 5650, 695), -- 23
		Vector(1842, 3925, 504) -- 24
	}, -- 16
	["rp_genova_redux_v1"] = { -- 27
		Vector(-14565, 14534, -560), -- 27
		Vector(-14850, 14285, -527), -- 28
		Vector(-13795, 14575, -561), -- 29
		Vector(-14022, 14122, -567), -- 30
		Vector(-14344, 14061, -600) -- 31
	}, -- 26
	["rp_slumtown"] = { -- 34
		Vector(-505, 2242, 810), -- 34
		Vector(-461, 2356, 789), -- 35
		Vector(-324, 2639, 789), -- 36
		Vector(-103, 2644, 810), -- 37
		Vector(160, 2612, 804), -- 38
		Vector(144, 2430, 810), -- 39
		Vector(80, 1825, 810), -- 40
		Vector(-256, 1939, 810), -- 41
		Vector(-375, 1990, 810), -- 42
		Vector(-521, 2068, 800), -- 43
		Vector(-610, 2179, 792), -- 44
		Vector(-706, 2151, 785), -- 45
		Vector(-705, 2029, 810), -- 46
		Vector(-528, 1910, 811), -- 47
		Vector(-366, 2119, 810), -- 48
		Vector(-166, 2077, 803), -- 49
		Vector(-528, 1910, 811), -- 50
		Vector(-521, 2068, 800) -- 51
	}, -- 33
	["rp_district_slums_v2"] = { -- 54
		Vector(9269, -307, 65), -- 54
		Vector(7907, -540, 177), -- 55
		Vector(7873, -267, 177), -- 56
		Vector(7753, -441, 178), -- 57
		Vector(8168, -459, 181), -- 58
		Vector(9075, -378, 190), -- 59
		Vector(9479, -390, 195), -- 60
		Vector(9563, -604, 196), -- 61
		Vector(9234, -89, 183), -- 62
		Vector(8161, 7711, 230), -- 63
		Vector(8293, 7153, 253), -- 64
		Vector(8060, 6601, 262), -- 65
		Vector(8990, 7042, 736) -- 66
	}, -- 53
	["rp_liverfailure_kidneydagger"] = { -- 69
		Vector(1103, -916, 83), -- 69
		Vector(1030, -874, 83), -- 70
		Vector(934, -890, 89), -- 71
		Vector(836, -829, 95), -- 72
		Vector(615, -854, 97), -- 73
		Vector(777, -885, 98), -- 74
		Vector(4494, -1075, 95), -- 75
		Vector(4432, -1087, 87), -- 76
		Vector(4398, -1143, 104), -- 77
		Vector(4313, -1146, 99), -- 78
		Vector(4340, -1042, 101), -- 79
		Vector(4284, -1077, 97), -- 80
		Vector(4143, 3549, 405), -- 81
		Vector(3976, 3234, 407), -- 82
		Vector(3660, 3359, 395), -- 83
		Vector(3876, 3646, 386), -- 84
		Vector(3276, 3546, 395), -- 85
		Vector(3367, 3173, 384) -- 86
	} -- 68
} -- 4
return hook.Add("Think", "evilrp_boulder_spawner", function() -- 90
	if CurTime() >= EVIL_NEXT_BOULDER then -- 91
		EVIL_NEXT_BOULDER = CurTime() + EVIL_BOULDER_DELAY + math.random(EVIL_BOULDER_DELAY) -- 92
		local boulders = ents.FindByClass("boulder") -- 93
		if #boulders < EVIL_BOULDER_MAX then -- 94
			local positions = EVIL_BOULDER_POSITIONS[game.GetMap()] -- 95
			local pos = positions[math.random(#positions)] -- 96
			local boulder = ents.Create("boulder") -- 97
			boulder:SetPos(pos) -- 99
			boulder:SetAngles(Angle(math.random(360), math.random(360), math.random(360))) -- 100
			boulder:Spawn() -- 101
			boulder:Activate() -- 102
			SafeRemoveEntityDelayed(boulder, 900) -- 104
		end -- 94
	end -- 91
	return -- 106
end) -- 106
