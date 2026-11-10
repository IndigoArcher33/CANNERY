-- [yue]: darkrp_modules\mining\sv_spawn.yue
EVIL_NEXT_BOULDER = 0 -- 1
local EVIL_BOULDER_DELAY = 15 -- 2
local EVIL_BOULDER_MAX = 64 -- 3
local EVIL_BOULDER_POSITIONS = { -- 5
	["rp_downtown_re_braintrauma"] = { -- 6
		Vector(393, -1889, -174), -- 6
		Vector(1488, -1893, -192), -- 7
		Vector(-3452, -1915, -389), -- 8
		Vector(907, -571, 652) -- 9
	}, -- 5
	["rp_sorelane"] = { -- 12
		Vector(3585, 4741, 487), -- 12
		Vector(2610, 3874, 333), -- 13
		Vector(2030, 5385, 316), -- 14
		Vector(3789, 3758, 382), -- 15
		Vector(3392, 4128, 422), -- 16
		Vector(3357, 5306, 741), -- 17
		Vector(3804, 5650, 695), -- 18
		Vector(1842, 3925, 504) -- 19
	}, -- 11
	["rp_genova_redux_v1"] = { -- 22
		Vector(-14565, 14534, -560), -- 22
		Vector(-14850, 14285, -527), -- 23
		Vector(-13795, 14575, -561), -- 24
		Vector(-14022, 14122, -567), -- 25
		Vector(-14344, 14061, -600) -- 26
	}, -- 21
	["rp_slumtown"] = { -- 29
		Vector(-505, 2242, 810), -- 29
		Vector(-461, 2356, 789), -- 30
		Vector(-324, 2639, 789), -- 31
		Vector(-103, 2644, 810), -- 32
		Vector(160, 2612, 804), -- 33
		Vector(144, 2430, 810), -- 34
		Vector(80, 1825, 810), -- 35
		Vector(-256, 1939, 810), -- 36
		Vector(-375, 1990, 810), -- 37
		Vector(-521, 2068, 800), -- 38
		Vector(-610, 2179, 792), -- 39
		Vector(-706, 2151, 785), -- 40
		Vector(-705, 2029, 810), -- 41
		Vector(-528, 1910, 811), -- 42
		Vector(-366, 2119, 810), -- 43
		Vector(-166, 2077, 803), -- 44
		Vector(-528, 1910, 811), -- 45
		Vector(-521, 2068, 800) -- 46
	}, -- 28
	["rp_district_slums_v2"] = { -- 49
		Vector(9269, -307, 65), -- 49
		Vector(7907, -540, 177), -- 50
		Vector(7873, -267, 177), -- 51
		Vector(7753, -441, 178), -- 52
		Vector(8168, -459, 181), -- 53
		Vector(9075, -378, 190), -- 54
		Vector(9479, -390, 195), -- 55
		Vector(9563, -604, 196), -- 56
		Vector(9234, -89, 183), -- 57
		Vector(8161, 7711, 230), -- 58
		Vector(8293, 7153, 253), -- 59
		Vector(8060, 6601, 262), -- 60
		Vector(8990, 7042, 736) -- 61
	}, -- 48
	["rp_liverfailure_kidneydagger"] = { -- 64
		Vector(1103, -916, 83), -- 64
		Vector(1030, -874, 83), -- 65
		Vector(934, -890, 89), -- 66
		Vector(836, -829, 95), -- 67
		Vector(615, -854, 97), -- 68
		Vector(777, -885, 98), -- 69
		Vector(4494, -1075, 95), -- 70
		Vector(4432, -1087, 87), -- 71
		Vector(4398, -1143, 104), -- 72
		Vector(4313, -1146, 99), -- 73
		Vector(4340, -1042, 101), -- 74
		Vector(4284, -1077, 97), -- 75
		Vector(4143, 3549, 405), -- 76
		Vector(3976, 3234, 407), -- 77
		Vector(3660, 3359, 395), -- 78
		Vector(3876, 3646, 386), -- 79
		Vector(3276, 3546, 395), -- 80
		Vector(3367, 3173, 384) -- 81
	} -- 63
} -- 4
return hook.Add("Think", "evilrp_boulder_spawner", function() -- 85
	if CurTime() >= EVIL_NEXT_BOULDER then -- 86
		EVIL_NEXT_BOULDER = CurTime() + EVIL_BOULDER_DELAY + math.random(EVIL_BOULDER_DELAY) -- 87
		local boulders = ents.FindByClass("boulder") -- 88
		if #boulders < EVIL_BOULDER_MAX then -- 89
			local positions = EVIL_BOULDER_POSITIONS[game.GetMap()] -- 90
			local pos = positions[math.random(#positions)] -- 91
			local boulder = ents.Create("boulder") -- 92
			boulder:SetPos(pos) -- 94
			boulder:SetAngles(Angle(math.random(360), math.random(360), math.random(360))) -- 95
			boulder:Spawn() -- 96
			boulder:Activate() -- 97
			SafeRemoveEntityDelayed(boulder, 900) -- 99
		end -- 89
	end -- 86
	return -- 101
end) -- 101
