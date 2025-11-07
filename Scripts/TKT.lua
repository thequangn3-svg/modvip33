local TKT = GameMain:GetMod("_TKT");
local lsHumanM = {
	{n = 1 , m = "Mod/Npc/Male/Human/Human/Human.FBX"},
	{n = 2 , m = "Mod/Npc/Male/Human/GY/GY.FBX"},
	{n = 3 , m = "Mod/Npc/Male/Human/HY/HY.FBX"},
	{n = 4 , m = "Mod/Npc/Male/Human/KuiLei-wu/KuiLei-wu.FBX"},
	{n = 5 , m = "Mod/Npc/Male/Human/LiBai/LiBai.FBX"},
	{n = 6 , m = "Mod/Npc/Male/Human/LvBu/LvBu.FBX"},
	{n = 7 , m = "Mod/Npc/Male/Human/SWK/SWK.FBX"},
	{n = 8 , m = "Mod/Npc/Male/Human/DuocLao/DuocLao.FBX"},
	{n = 9 , m = "Mod/Npc/Male/Human/HuyetMa/HuyetMa.FBX"},
	{n = 10 , m = "Mod/Npc/Male/Human/MaThan/MaThan.FBX"},
	{n = 11 , m = "Mod/Npc/Male/Human/UMinh/UMinh.FBX"},
	{n = 12 , m = "Mod/Npc/Male/Human/Mutant/Mutant.FBX"}}
local lsHumanF = {
	{n = 1 , m = "Mod/Npc/Female/Human/BY/BY.FBX"},
	{n = 2 , m = "Mod/Npc/Female/Human/DC/DC.FBX"},
	{n = 3 , m = "Mod/Npc/Female/Human/LXQ/LXQ.FBX"},
	{n = 4 , m = "Mod/Npc/Female/Human/YJ/YJ.FBX"},
	{n = 5 , m = "Mod/Npc/Female/Human/ZX/ZX.FBX"},
	{n = 6 , m = "Mod/Npc/Female/Human/MyDoToa/MyDoToa.FBX"},
	{n = 7 , m = "Mod/Npc/Female/Human/TieuYTien/TieuYTien.FBX"},
	{n = 8 , m = "Mod/Npc/Female/Human/VanVan/VanVan.FBX"}}
local lsAnimeM = {
	{n = 1 , m = "Mod/Npc/Male/Anime/M1/M1.FBX"},
	{n = 2 , m = "Mod/Npc/Male/Anime/M2/M2.FBX"},
	{n = 3 , m = "Mod/Npc/Male/Anime/M3/M3.FBX"},
	{n = 4 , m = "Mod/Npc/Male/Anime/M4/M4.FBX"}}
local lsAnimeF = {
	{n = 1 , m = "Mod/Npc/Female/Anime/F1/F1.FBX"},
	{n = 2 , m = "Mod/Npc/Female/Anime/F2/F2.FBX"}}
local lsAnimal = {
	{n = 1 , m = "Mod/Npc/Animal/Turtle/JYjugui.FBX"}}
local lsMusic = {
	{n = 1 , m = "Spr/Music/AiThuong.ogg"},
	{n = 2 , m = "Spr/Music/BiNgan.ogg"},
	{n = 3 , m = "Spr/Music/CayCauDuyenPhan.ogg"},
	{n = 4 , m = "Spr/Music/EndlessLove.ogg"},
	{n = 5 , m = "Spr/Music/FlyWithMe.ogg"},
	{n = 6 , m = "Spr/Music/HoaRoi.ogg"},
	{n = 7 , m = "Spr/Music/HoaTinh.ogg"},
	{n = 8 , m = "Spr/Music/KhongSonDieuNgu.ogg"},
	{n = 9 , m = "Spr/Music/LaEmTuDaTinh.ogg"},
	{n = 10 , m = "Spr/Music/LanhLeo.ogg"},
	{n = 11 , m = "Spr/Music/LuyenNhanTam.ogg"},
	{n = 12 , m = "Spr/Music/NguyetQuang.ogg"},
	{n = 13 , m = "Spr/Music/PhanTinh.ogg"},
	{n = 14 , m = "Spr/Music/TamSinhTamThe.ogg"},
	{n = 15 , m = "Spr/Music/TuongTuDan.ogg"},
	{n = 16 , m = "Spr/Music/TuyHongNhan.ogg"}}


function TKT:OnChangeMusic()
	local nR = WorldLua:RandomInt(1, #lsMusic+1);
	for k,v in pairs(lsMusic) do 
		if nR == v.n then
			world:PlayBGM(v.m,false)
			world:ShowMsgBox("Bản nhạc số "..nR.." đã được mở lên, đó là một bản nhạc rất dễ nghe.", "Music")
		end
	end
end

function TKT:SexOfYou()
	local Sex = me.npcObj.Sex
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		me:TriggerStory("Story_IsMale")
	else
		me:TriggerStory("Story_IsFemale")
	end
end

function TKT:OnChangeHair()
	local hair = me.npcObj.HairID
	local Sex = me.npcObj.Sex
	local i = 1
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		i = 11	--male kieu toc 1-11
	else
		i = 6	--female kieu toc 1-6
	end	
	local nR = WorldLua:RandomInt(1,i+1)
	if nR == hair and nR == 1 then
		nR = 2
	elseif nR == hair then
		nR = hair - 1
	end	 
	me.npcObj.HairID = nR
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		me:AddMsg("[NAME] đã thay đổi kiểu tóc số "..nR..", cảm thấy mình soái lên một chút!")
	else
		me:AddMsg("[NAME] đã thay đổi kiểu tóc số "..nR..", cảm thấy mình xinh đẹp lên một chút!")
	end
	if  me.npcObj.view ~= nil then
		me.npcObj.view.needUpdateMod = true;
	end
end

function TKT:OnChangeBeard()
	local beard = me.npcObj.HuziID
	local nR = WorldLua:RandomInt(0,7) --male kieu rau 0-6
	if nR == beard and nR == 0 then
		nR = 1
	elseif nR == beard then
		nR = beard - 1
	end	 
	me.npcObj.HuziID = nR
	me:AddMsg("[NAME] đã thay đổi kiểu râu số "..nR..", cảm thấy mình soái lên một chút!")
	if  me.npcObj.view ~= nil then
		me.npcObj.view.needUpdateMod = true;
	end
end

function TKT:OnChangeSex()
	local Sex = me.npcObj.Sex
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		me.npcObj.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Female)
		me.npcObj.HairID = 2
		me:AddMsg("[NAME] chợt cảm thấy đau nhói thấu tận tâm gan, biết mình dương căn đã mất, liền trở thành --- 【nữ tính】")
	else
		me.npcObj.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
		me.npcObj.HairID = 2
		me:AddMsg("[NAME] thấy một luồng hào quang xanh lục vờn quanh nơi hạ thể. Vậy mà [NAME] lại nhiều ra một cái tiểu bảo bối, liền trở thành --- 【nam tính】")
	end
	if  me.npcObj.view ~= nil then
		me.npcObj.view.needUpdateMod = true;
	end
end

function TKT:SkinOfHuman()
	local Sex = me.npcObj.Sex
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		local nR = WorldLua:RandomInt(1, #lsHumanM+1);
		for k,v in pairs(lsHumanM) do 
			if nR == v.n then
				me.npcObj:AddNpcModPath(v.m)
				me:AddMsg("[NAME] đã thành công dị dung theo mẫu hình số "..nR..", cảm thấy mình soái có thể đốn ngã bất kỳ mỹ nữ nào!!!")
			end
		end
		if  me.npcObj.view ~= nil then
			me.npcObj.view.needUpdateMod = true;
		end
	else
		local nR = WorldLua:RandomInt(1, #lsHumanF+1);
		for k,v in pairs(lsHumanF) do 
			if nR == v.n then
				me.npcObj:AddNpcModPath(v.m)
				me:AddMsg("[NAME] đã thành công dị dung theo mẫu hình số "..nR..", cảm thấy mình thật rất xinh đẹp!!!")
			end
		end
		if  me.npcObj.view ~= nil then
			me.npcObj.view.needUpdateMod = true;
		end
	end
end

function TKT:SkinOfAnime()
	local Sex = me.npcObj.Sex
	if Sex == CS.XiaWorld.g_emNpcSex.Male then
		local nR = WorldLua:RandomInt(1, #lsAnimeM+1);
		for k,v in pairs(lsAnimeM) do 
			if nR == v.n then
				me.npcObj:AddNpcModPath(v.m)
				me:AddMsg("[NAME] đã thành công dị dung theo mẫu hình số "..nR..", cảm thấy mình có đáng yêu cảm giác!!!")
			end
		end
		if  me.npcObj.view ~= nil then
			me.npcObj.view.needUpdateMod = true;
		end
	else
		local nR = WorldLua:RandomInt(1, #lsAnimeF+1);
		for k,v in pairs(lsAnimeF) do 
			if nR == v.n then
				me.npcObj:AddNpcModPath(v.m)
				me:AddMsg("[NAME] đã thành công dị dung theo mẫu hình số "..nR..", cảm thấy mình thật rất đáng yêu!!!")
			end
		end
		if  me.npcObj.view ~= nil then
			me.npcObj.view.needUpdateMod = true;
		end
	end
end

function TKT:SkinOfAnimal()
	local nR = WorldLua:RandomInt(1, #lsAnimal+1);
	for k,v in pairs(lsAnimal) do 
		if nR == v.n then
			me.npcObj:AddNpcModPath(v.m)
			me:AddMsg("[NAME] đã thành công dị dung theo mẫu hình số "..nR..", thấy có chút lạ lẫm mới mẻ cảm giác!!!")
		end
	end
	if  me.npcObj.view ~= nil then
		me.npcObj.view.needUpdateMod = true;
	end	
end




























