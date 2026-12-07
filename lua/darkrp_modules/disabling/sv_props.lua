-- [yue]: darkrp_modules\disabling\sv_props.yue
local superadmins_only -- 2
superadmins_only = function(ply) -- 2
	if not ply:IsSuperAdmin() then -- 3
		return false -- 3
	end -- 3
	return -- 4
end -- 2
hook.Add("PlayerSpawnProp", "evilrp_superadmin_props", superadmins_only) -- 6
hook.Add("PlayerSpawnRagdoll", "evilrp_superadmin_props", superadmins_only) -- 7
return hook.Add("PlayerSpawnEffect", "evilrp_superadmin_props", superadmins_only) -- 8
