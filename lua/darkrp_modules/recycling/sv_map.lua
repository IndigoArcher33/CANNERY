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
			pos = Vector(-1151, 1342, 739), -- 15
			ang = Angle(0, 0, 0), -- 16
			cls = "dropper/bin" -- 17
		} -- 15
	} -- 2
} -- 1
local is_recycling_ent -- 20
is_recycling_ent = function(e) -- 20
	local cls = e:GetClass() -- 21
	return cls:sub(1, 8) == "dropbox/" or cls == "dropper" or cls:sub(1, 8) == "dropper/" -- 22
end -- 20
local create_recycling -- 24
create_recycling = function() -- 24
	local _list_0 = ents.GetAll() -- 25
	for _index_0 = 1, #_list_0 do -- 25
		local e = _list_0[_index_0] -- 25
		if IsValid(e) and is_recycling_ent(e) then -- 26
			e:Remove() -- 26
		end -- 26
	end -- 26
	local positions = EVIL_RECYCLING_POSITIONS[game.GetMap()] -- 27
	if not positions then -- 28
		return -- 28
	end -- 28
	for _index_0 = 1, #positions do -- 29
		local v = positions[_index_0] -- 29
		local _continue_0 = false -- 30
		repeat -- 30
			local sp = ents.Create(v.cls) -- 30
			if not IsValid(sp) then -- 31
				MsgC(Color(200, 0, 0), "recycling: couldn't create '" .. tostring(v.cls) .. "'.\n") -- 32
				_continue_0 = true -- 33
				break -- 33
			end -- 31
			do -- 34
				sp:SetPos(v.pos) -- 35
				sp:SetAngles(v.ang) -- 36
				sp:Spawn() -- 37
				sp:Activate() -- 38
				local phys = sp:GetPhysicsObject() -- 39
				if IsValid(phys) then -- 40
					phys:EnableMotion(false) -- 40
				end -- 40
			end -- 34
			MsgC(Color(0, 200, 0), tostring(sp) .. " spawned.\n") -- 41
			_continue_0 = true -- 30
		until true -- 41
		if not _continue_0 then -- 41
			break -- 41
		end -- 41
	end -- 41
	return -- 42
end -- 24
hook.Add("InitPostEntity", "evilrp_create_recycling", function() -- 44
	EVIL_RECYCLING_READY = true -- 45
	return create_recycling() -- 46
end) -- 44
hook.Add("PostCleanupMap", "evilrp_create_recycling", create_recycling) -- 47
if EVIL_RECYCLING_READY then -- 49
	return create_recycling() -- 49
end -- 49
