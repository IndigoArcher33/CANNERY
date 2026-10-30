-- [yue]: darkrp_modules\trees\sv_spawn.yue
EVIL_NEXT_TREE = 0 -- 1
local EVIL_TREE_DELAY = 15 -- 2
local EVIL_TREE_MAX = 5 -- 3
EVIL_TREES = { } -- 4
local EVIL_TREE_POSITIONS = { -- 6
	["rp_liverfailure_kidneydagger"] = { -- 7
		Vector(2549, -349, 72), -- 7
		Vector(2600, -119, 72), -- 8
		Vector(1528, 1183, -143), -- 9
		Vector(2768, 2075, -143), -- 10
		Vector(2090, 2067, -143), -- 11
		Vector(1540, 776, -143), -- 12
		Vector(255, 3507, 49), -- 13
		Vector(95, 3403, 49), -- 14
		Vector(3, 3538, 49), -- 15
		Vector(-154, 3459, 49) -- 16
	} -- 6
} -- 5
return hook.Add("Think", "evilrp_tree_spawner", function() -- 20
	if CurTime() >= EVIL_NEXT_TREE then -- 21
		EVIL_NEXT_TREE = CurTime() + EVIL_TREE_DELAY + math.random(EVIL_TREE_DELAY) -- 22
		local trees = ents.FindByClass("tree") -- 23
		if #trees < EVIL_TREE_MAX then -- 24
			local positions = EVIL_TREE_POSITIONS[game.GetMap()] -- 25
			local pos = positions[math.random(#positions)] -- 26
			local tree = ents.Create("tree") -- 27
			tree:SetPos(pos) -- 29
			tree:Spawn() -- 30
			tree:Activate() -- 31
			tree:GetPhysicsObject():EnableMotion(false) -- 32
		end -- 24
	end -- 21
	return -- 33
end) -- 20
