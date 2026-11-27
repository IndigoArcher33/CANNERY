-- [yue]: darkrp_modules\loot\sv_map.yue
local EVIL_LOOT_POSITIONS = { -- 2
	["rp_kommission"] = { -- 3
		{ -- 3
			pos = Vector(460, -1714, 98), -- 3
			ang = Angle(0, -105, 0), -- 4
			cls = "lootable/nest" -- 5
		}, -- 3
		{ -- 6
			pos = Vector(488, -1709, 98), -- 6
			ang = Angle(0, -49, 0), -- 7
			cls = "lootable/nest" -- 8
		}, -- 6
		{ -- 9
			pos = Vector(565, -1722, 94), -- 9
			ang = Angle(31, -127, -4), -- 10
			cls = "lootable/nest" -- 11
		}, -- 9
		{ -- 12
			pos = Vector(606, -1721, 97), -- 12
			ang = Angle(-2, -133, -1), -- 13
			cls = "lootable/nest" -- 14
		}, -- 12
		{ -- 15
			pos = Vector(607, -1763, 90), -- 15
			ang = Angle(0, -89, 0), -- 16
			cls = "lootable/nest" -- 17
		}, -- 15
		{ -- 18
			pos = Vector(642, -1760, 91), -- 18
			ang = Angle(18, -109, 2), -- 19
			cls = "lootable/nest" -- 20
		} -- 18
	} -- 2
} -- 1
local EVIL_LOOT_REPLACEMENTS = { -- 24
	["rp_liverfailure_kidneydagger"] = { -- 25
		["models/props_junk/trashdumpster01a.mdl"] = "lootable/dumpster" -- 25
	} -- 24
} -- 23
local create_loot -- 28
create_loot = function() -- 28
	local map = game.GetMap() -- 29
	local _list_0 = ents.FindByClass("lootable/*") -- 30
	for _index_0 = 1, #_list_0 do -- 30
		local lootable = _list_0[_index_0] -- 30
		if not lootable.leave_alone then -- 31
			lootable:Remove() -- 31
		end -- 31
	end -- 31
	if EVIL_LOOT_POSITIONS[map] then -- 32
		local _list_1 = EVIL_LOOT_POSITIONS[map] -- 33
		for _index_0 = 1, #_list_1 do -- 33
			local v = _list_1[_index_0] -- 33
			local sp = ents.Create(v.cls) -- 34
			sp:SetPos(v.pos) -- 36
			sp:SetAngles(v.ang) -- 37
			sp:Spawn() -- 38
			sp:Activate() -- 39
			sp:GetPhysicsObject():EnableMotion(false) -- 40
		end -- 40
	end -- 32
	if EVIL_LOOT_REPLACEMENTS[map] then -- 41
		local _list_1 = ents.FindByClass("prop_dynamic") -- 42
		for _index_0 = 1, #_list_1 do -- 42
			local e = _list_1[_index_0] -- 42
			local replacement = EVIL_LOOT_REPLACEMENTS[map][e:GetModel()] -- 43
			if replacement then -- 44
				local sp = ents.Create(replacement) -- 45
				sp:SetPos(e:GetPos()) -- 47
				sp:SetAngles(e:GetAngles()) -- 48
				e:Remove() -- 49
				sp:Spawn() -- 50
				sp:Activate() -- 51
				sp:GetPhysicsObject():EnableMotion(false) -- 52
				sp.leave_alone = true -- 53
			end -- 44
		end -- 53
	end -- 41
	return -- 54
end -- 28
return hook.Add("InitPostEntity", "evilrp_create_loot", create_loot) -- 56
