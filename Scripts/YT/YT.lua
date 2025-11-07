local ANIMAL = GameMain:GetMod("_ANIMAL");



function ANIMAL:Enemy_List()
	local JYAnimalList = {"JYRabbit","JYWolf","JYSnake","JYBoar","JYBear","JYFrog","JYTurtle"}
	local JYAnimal = JYAnimalList[WorldLua:RandomInt(1,#JYAnimalList+1)]
	local Enemy = {}
	Enemy.Lable = JYAnimal
	Enemy.Star = WorldLua:RandomInt(1,6)
	Enemy.Cost = math.ceil(WorldLua:RandomFloat(1,3)*Enemy.Star)
	return Enemy
end

function ANIMAL:AddEnemyInMap()
	local Enemy = ANIMAL:Enemy_List()
	local num = 1+math.floor(world.DayCount/25)
	local enpc = NpcMgr:CreateEliteEnemy(Enemy.Lable ,Map:GetRandomInLifeArea(4) , World.map , num,num,Enemy.Cost)
	ANIMAL:Enemy_Set(enpc,Enemy.Cost)
end

function ANIMAL:Enemy_Set(enpc,num)
	local enpc = enpc
	local sxlist = {ling = 5000 , fabao = 3 , spell = 3 , Shield1 = 2 , Shield2 = 2}
	for k,npc in pairs(Map.Things.m_lisNpcs) do
		if npc.Camp == g_emFightCamp.Player and npc.IsDisciple and npc.Race.RaceType == g_emNpcRaceType.Wisdom then
			sxlist["ling"] = (sxlist["ling"]+npc:GetProperty("NpcLingMaxValue"))/2
			sxlist["fabao"] = (sxlist["fabao"] + npc:GetProperty("NpcFight_FabaoPowerAddP"))/2
			sxlist["spell"] = (sxlist["spell"] + npc:GetProperty("NpcFight_SpellPowerAddP"))/2
			sxlist["Shield1"] = (sxlist["Shield1"] + npc:GetProperty("NpcFight_ShieldConversionRateAddP"))/2
			sxlist["Shield2"] = (sxlist["Shield2"] + npc:GetProperty("NpcFight_ShieldConversionRate"))/2
		end
	end
	if enpc ~= nil then
		local surplus = num or 1
		enpc.LuaHelper:ModifierProperty("ToleranceTMin",-999)
		enpc.LuaHelper:ModifierProperty("ToleranceTMax",999)	
		enpc.LuaHelper:ModifierProperty("ComfyTMin",-999)
		enpc.LuaHelper:ModifierProperty("ComfyTMax",999)
		enpc.LuaHelper:ModifierProperty("MaxAge",9999)
		enpc.LuaHelper:ModifierProperty("NpcFight_BaseHitChance",1)
		enpc.LuaHelper:ModifierProperty("NpcFight_BaseDodgeChance",0.5)
		
		local resist = math.min( 0.2 + surplus * 0.05 , 0.95)		--kháng ngũ hành
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",resist);
		enpc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",resist);
		
			
		local name = { "Táo bạo", "Hung tàn", "Hung lịch", "Thị huyết", "Nhập ma", "Phát cuồng", "Thô bạo" }
		
		local egongji = enpc:GetProperty("YaoShou_BaseAttack")					--Yêu thú công kích
		local ling = enpc:GetProperty("YaoShou_BaseLing")
		
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseLing",sxlist["ling"]*(1+surplus/5)-ling)
		enpc.LuaHelper:ModifierProperty("YaoShou_BaseAttack",egongji*surplus)
		enpc:SetName(name[WorldLua:RandomInt(1,#name+1)].." Yêu thú < "..enpc:GetName().." >")

		enpc.LuaHelper:ModifierProperty("NpcFight_FabaoPowerAddP",sxlist["fabao"]*(1+surplus/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_SpellPowerAddP",sxlist["spell"]*(1+surplus/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRateAddP",0,sxlist["Shield1"]*(1+surplus/10))
		enpc.LuaHelper:ModifierProperty("NpcFight_ShieldConversionRate",sxlist["Shield2"]*(1+surplus/10))
		
		enpc:AddLing(enpc:GetProperty("YaoShou_BaseLing")-enpc.LingV)

		enpc:AddModifier("Modifier_Animal_Crazy",surplus)
		enpc:AddModifier("Modifier_Spells_CounterAttack",resist)
		enpc:AddModifier("Modifier_Fabao_Prison",resist)

		enpc.EliteEnemyStayInMap = true
		ANIMAL:SetSpecialFlag(enpc)
	end
end

function ANIMAL:SetSpecialFlag(enpc)
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_ISVISTOR,1) --Là khách thăm
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NOTRUNAWAY,1) --Không cần chạy trốn
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NOSLEEP,1) --Không nghỉ ngủ
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FALG_LINGXIZHOU,1) --Thông minh sắc xảo, một người chỉ có thể dùng một lần
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTBEMAGIC,1) --Không thể làm thần thông đối tượng
	enpc:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_NONEED,1) --Nhu cầu đình chỉ
	enpc.FightBody.AttackWait = 1;
	enpc.FightBody.AttackTime = 999999
	--world:SetFlag(enpc,628501,9999)
end
