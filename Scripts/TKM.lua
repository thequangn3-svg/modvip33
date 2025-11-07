local TKM = GameMain:GetMod("_TKM");
local lsWeapon = {
	{n = 1 , m = "Light_Sword"},
	{n = 2 , m = "Dark_Sword"},
	{n = 3 , m = "Wind_Sword"},
	{n = 4 , m = "Thunder_Sword"},
	{n = 5 , m = "Water_Sword"},
	{n = 6 , m = "Soul_Sword"}}


function TKM:Weapon_GetID()
	local ID = ID or ""
	local nR = WorldLua:RandomInt(1, #lsWeapon+1);
	for k,v in pairs(lsWeapon) do 
		if nR == v.n then
			ID = v.m
		end
	end	
	return ID
end




























