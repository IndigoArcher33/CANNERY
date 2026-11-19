-- [yue]: darkrp_modules\rat\sv_spawn.yue
EVIL_NEXT_RAT = 0 -- 3
local RAT_DELAY = 15 -- 4
local RAT_MAX = 20 -- 5
local RAT_PLAYER_CLEARANCE = 256 -- 6
local RAT_SPAWN_TRIES = 5 -- 7
local RAT_POSITIONS = { -- 10
	["rp_kommission"] = { -- 11
		Vector(214, 712, 17), -- 11
		Vector(249, 324, 17), -- 12
		Vector(651, -1841, 65), -- 13
		Vector(388, -1847, 65), -- 14
		Vector(-114, -1058, 65), -- 15
		Vector(553, -1174, 65), -- 16
		Vector(688, -1166, 73), -- 17
		Vector(-2339, -1391, 65) -- 18
	} -- 10
} -- 9
local near_player -- 22
near_player = function(pos) -- 22
	local _list_0 = player.GetAll() -- 23
	for _index_0 = 1, #_list_0 do -- 23
		local ply = _list_0[_index_0] -- 23
		if ply:GetPos():DistToSqr(pos) < RAT_PLAYER_CLEARANCE ^ 2 then -- 24
			return true -- 24
		end -- 24
	end -- 24
	return false -- 25
end -- 22
local random_spot -- 27
random_spot = function() -- 27
	local positions = RAT_POSITIONS[game.GetMap()] -- 28
	if positions and #positions > 0 then -- 29
		return positions[math.random(#positions)] -- 30
	end -- 29
	local areas = navmesh.GetAllNavAreas() -- 31
	if #areas == 0 then -- 32
		return nil -- 32
	end -- 32
	local area = areas[math.random(#areas)] -- 33
	if area:IsUnderwater() then -- 34
		return nil -- 34
	end -- 34
	return area:GetRandomPoint() -- 35
end -- 27
local find_spawn_pos -- 37
find_spawn_pos = function() -- 37
	for i = 1, RAT_SPAWN_TRIES do -- 38
		local pos = random_spot() -- 39
		if pos and not near_player(pos) then -- 40
			return pos -- 40
		end -- 40
	end -- 40
	return nil -- 41
end -- 37
local spawn_rats -- 43
spawn_rats = function() -- 43
	local ct = CurTime() -- 44
	if ct < EVIL_NEXT_RAT then -- 45
		return -- 45
	end -- 45
	EVIL_NEXT_RAT = ct + RAT_DELAY + math.random(RAT_DELAY) -- 46
	if #ents.FindByClass("rat") >= RAT_MAX then -- 47
		return -- 47
	end -- 47
	local pos = find_spawn_pos() -- 48
	if not pos then -- 49
		return -- 49
	end -- 49
	local rat = ents.Create("rat") -- 50
	if not IsValid(rat) then -- 51
		return -- 51
	end -- 51
	rat:SetPos(pos) -- 53
	rat:SetAngles(Angle(0, math.random(0, 359), 0)) -- 54
	rat:Spawn() -- 55
	rat:Activate() -- 56
	return -- 57
end -- 43
return hook.Add("Think", "evilrp_rat_spawner", spawn_rats) -- 59
