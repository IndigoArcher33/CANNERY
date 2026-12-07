-- [yue]: darkrp_modules\recycling\sv_map.yue
EVIL_RECYCLING_POSITIONS = { -- 2
	["rp_kommission"] = { -- 3
		{ -- 3
			pos = Vector(-2533, 1191, 90), -- 3
			ang = Angle(0, 0, 0), -- 4
			cls = "dropbox/plastic" -- 5
		}, -- 3
		{ -- 6
			pos = Vector(-2533, 1058, 90), -- 6
			ang = Angle(0, 0, 0), -- 7
			cls = "dropbox/glass" -- 8
		}, -- 6
		{ -- 9
			pos = Vector(-2533, 937, 90), -- 9
			ang = Angle(0, 0, 0), -- 10
			cls = "dropbox/tech" -- 11
		}, -- 9
		{ -- 12
			pos = Vector(988, 643, 42), -- 12
			ang = Angle(0, -180, 0), -- 13
			cls = "dropbox/canned" -- 14
		}, -- 12
		{ -- 15
			pos = Vector(982, 1200, 92), -- 15
			ang = Angle(0, 180, 0), -- 16
			cls = "dropbox/clothes" -- 17
		}, -- 15
		{ -- 18
			pos = Vector(982, 1000, 92), -- 18
			ang = Angle(0, 180, 0), -- 19
			cls = "dropbox/clothes" -- 20
		}, -- 18
		{ -- 21
			pos = Vector(-1151, 1342, 739), -- 21
			ang = Angle(0, 0, 0), -- 22
			cls = "dropper/bin" -- 23
		} -- 21
	} -- 2
} -- 1
local is_recycling_ent -- 26
is_recycling_ent = function(e) -- 26
	local cls = e:GetClass() -- 27
	return cls:sub(1, 8) == "dropbox/" or cls == "dropper" or cls:sub(1, 8) == "dropper/" -- 28
end -- 26
local create_recycling -- 30
create_recycling = function() -- 30
	local _list_0 = ents.GetAll() -- 31
	for _index_0 = 1, #_list_0 do -- 31
		local e = _list_0[_index_0] -- 31
		if IsValid(e) and is_recycling_ent(e) then -- 32
			e:Remove() -- 32
		end -- 32
	end -- 32
	local positions = EVIL_RECYCLING_POSITIONS[game.GetMap()] -- 33
	if not positions then -- 34
		return -- 34
	end -- 34
	for _index_0 = 1, #positions do -- 35
		local v = positions[_index_0] -- 35
		local _continue_0 = false -- 36
		repeat -- 36
			local sp = ents.Create(v.cls) -- 36
			if not IsValid(sp) then -- 37
				MsgC(Color(200, 0, 0), "recycling: couldn't create '" .. tostring(v.cls) .. "'.\n") -- 38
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
hook.Add("InitPostEntity", "evilrp_create_recycling", function() -- 50
	EVIL_RECYCLING_READY = true -- 51
	return create_recycling() -- 52
end) -- 50
hook.Add("PostCleanupMap", "evilrp_create_recycling", create_recycling) -- 53
if EVIL_RECYCLING_READY then -- 55
	return create_recycling() -- 55
end -- 55
