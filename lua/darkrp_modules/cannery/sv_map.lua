-- [yue]: darkrp_modules\cannery\sv_map.yue
EVIL_CANNERY_POSITIONS = { -- 2
	["rp_kommission"] = { -- 3
		{ -- 3
			pos = Vector(736, 319, 53), -- 3
			ang = Angle(0, -180, 0), -- 4
			cls = "grinder" -- 5
		}, -- 3
		{ -- 6
			pos = Vector(645, 319, 53), -- 6
			ang = Angle(0, -180, 0), -- 7
			cls = "grinder" -- 8
		}, -- 6
		{ -- 9
			pos = Vector(548, 319, 53), -- 9
			ang = Angle(0, -180, 0), -- 10
			cls = "grinder" -- 11
		}, -- 9
		{ -- 12
			pos = Vector(832, 520, 17), -- 12
			ang = Angle(0, 0, 0), -- 13
			cls = "press/canpress" -- 14
		}, -- 12
		{ -- 15
			pos = Vector(895, 520, 17), -- 15
			ang = Angle(0, 0, 0), -- 16
			cls = "press/canpress" -- 17
		}, -- 15
		{ -- 18
			pos = Vector(831, 753, 17), -- 18
			ang = Angle(0, -180, 0), -- 19
			cls = "press/sheetpress" -- 20
		}, -- 18
		{ -- 21
			pos = Vector(896, 753, 17), -- 21
			ang = Angle(0, -180, 0), -- 22
			cls = "press/sheetpress" -- 23
		} -- 21
	} -- 2
} -- 1
local is_cannery_ent -- 26
is_cannery_ent = function(e) -- 26
	local cls = e:GetClass() -- 27
	return cls:sub(1, 8) == "press/" or cls == "grinder" -- 28
end -- 26
local create_cannery -- 30
create_cannery = function() -- 30
	local _list_0 = ents.GetAll() -- 31
	for _index_0 = 1, #_list_0 do -- 31
		local e = _list_0[_index_0] -- 31
		if IsValid(e) and is_cannery_ent(e) then -- 32
			e:Remove() -- 32
		end -- 32
	end -- 32
	local positions = EVIL_CANNERY_POSITIONS[game.GetMap()] -- 33
	if not positions then -- 34
		return -- 34
	end -- 34
	for _index_0 = 1, #positions do -- 35
		local v = positions[_index_0] -- 35
		local _continue_0 = false -- 36
		repeat -- 36
			local sp = ents.Create(v.cls) -- 36
			if not IsValid(sp) then -- 37
				MsgC(Color(200, 0, 0), "cannery: couldn't create '" .. tostring(v.cls) .. "'.\n") -- 38
				_continue_0 = true -- 39
				break -- 39
			end -- 37
			do -- 40
				sp:SetPos(v.pos) -- 41
				sp:SetAngles(v.ang) -- 42
				sp:Spawn() -- 43
				sp:Activate() -- 44
				local phys = sp:GetPhysicsObject() -- 45
				if IsValid(phys) then -- 46
					phys:EnableMotion(false) -- 46
				end -- 46
			end -- 40
			MsgC(Color(0, 200, 0), tostring(sp) .. " spawned.\n") -- 47
			_continue_0 = true -- 36
		until true -- 47
		if not _continue_0 then -- 47
			break -- 47
		end -- 47
	end -- 47
	return -- 48
end -- 30
hook.Add("InitPostEntity", "evilrp_create_cannery", function() -- 50
	EVIL_CANNERY_READY = true -- 51
	return create_cannery() -- 52
end) -- 50
hook.Add("PostCleanupMap", "evilrp_create_cannery", create_cannery) -- 53
if EVIL_CANNERY_READY then -- 55
	return create_cannery() -- 55
end -- 55
