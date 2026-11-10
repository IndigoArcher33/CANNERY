-- [yue]: darkrp_modules\trees\sv_spawn.yue
EVIL_NEXT_TREE = 0 -- 1
local EVIL_TREE_DELAY = 15 -- 2
local EVIL_TREE_MAX = 5 -- 3
EVIL_TREES = { } -- 4
local EVIL_TREE_POSITIONS = { -- 6
	["rp_kommission"] = { -- 7
		Vector(913, -388, 63), -- 7
		Vector(943, -706, 63), -- 8
		Vector(606, -739, 63), -- 9
		Vector(524, -454, 63), -- 10
		Vector(678, -537, 63), -- 11
		Vector(1540, 776, -143), -- 12
		Vector(-221, -417, 58), -- 13
		Vector(-115, -362, 58) -- 14
	} -- 6
} -- 5
return hook.Add("Think", "evilrp_tree_spawner", function() -- 18
	if CurTime() >= EVIL_NEXT_TREE then -- 19
		EVIL_NEXT_TREE = CurTime() + EVIL_TREE_DELAY + math.random(EVIL_TREE_DELAY) -- 20
		local trees = ents.FindByClass("tree") -- 21
		if #trees < EVIL_TREE_MAX then -- 22
			local positions = EVIL_TREE_POSITIONS[game.GetMap()] -- 23
			local pos = positions[math.random(#positions)] -- 24
			local tree = ents.Create("tree") -- 25
			tree:SetPos(pos) -- 27
			tree:Spawn() -- 28
			tree:Activate() -- 29
			tree:GetPhysicsObject():EnableMotion(false) -- 30
		end -- 22
	end -- 19
	return -- 31
end) -- 31
