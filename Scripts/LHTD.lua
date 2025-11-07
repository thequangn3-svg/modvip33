local LHTD = GameMain:GetMod("LHTD");
local NewID = {}
local OldID = {}


function LHTD:GetAllModNpcID()
	NewID = {};
	for k,v in pairs(NpcMgr:GetReincarnateIDs()) do
		if OldID[v] == nil then
			NewID[k] = v;
		end
	end
	return NewID;
end

function LHTD:LHG_Random()
	local Npc = me;
	local npc = nil;
	local name = Npc.npcObj.Name;
	local IDList = LHTD:GetAllModNpcID();
	if IDList ~= {} then
		world:SetRandomSeed();
		local rate = me:RandomInt(1,#IDList);
		local reincarnateDataByID = NpcMgr:GetReincarnateDataByID(IDList[rate]);
		xlua.private_accessible(CS.XiaWorld.NpcRandomMechine);
		if reincarnateDataByID.Race == "Human" or reincarnateDataByID.Race == nil then
			npc = CS.XiaWorld.NpcRandomMechine._RandomNpc("Human", reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID)
		else
			npc = CS.XiaWorld.NpcRandomMechine._RandomNpc(reincarnateDataByID.Race, reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID);
		end
		CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,Map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Player);
		npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Worker);
		me:AddMsg(""..name.." vậy mà thành công triệu hoán Luân Hồi Giả ---- 【 "..NpcMgr:GetReincarnateDataByID(IDList[rate]).LastName..NpcMgr:GetReincarnateDataByID(IDList[rate]).FristName.." 】");
		LHTD:AddOldID(IDList[rate]);
	else
		me:AddMsg(" Triệu hoán Luân hồi giả thất bại. \n【 cần thêm mới Luân Hồi Giả 】");
	end
end

function LHTD:AddOldID(ID)
	OldID[ID] = 1;
end

function LHTD:OnSave()
	local tbSave = { index1 = OldID };
	return tbSave;
end

function LHTD:OnLoad(tbLoad)
	if tbLoad ~= nil then
	OldID = tbLoad["index1"];
	end
end