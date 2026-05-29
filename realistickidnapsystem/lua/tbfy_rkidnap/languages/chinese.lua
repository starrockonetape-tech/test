--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/languages/chinese.lua
	trace: addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_languages.lua:3: in main chunk
	[C]: in function 'include'
	addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:20: in main chunk
]]

//Translated by taka_qiao https://steamcommunity.com/id/taka_qiao/
RKidnapConfig.Language = RKidnapConfig.Language or {}
RKidnapConfig.Language["Chinese"] = {
RestrainedBy = "你已被 %s 绑住",
Restrainer = "你成功绑住了 %s.",
ReleasedBy = "你已被 %s 解绑",
Releaser = "你成功解绑了 %s .",

BlindfoldedBy = "你已被 %s 蒙住双眼",
Blindfolder = "你成功蒙住了 %s 的双眼.",
UnBlindfoldedBy = "你已被 %s 恢复了视线",
UnBlindfolder = "你成功恢复了 %s 的视线.",

GaggedBy = "你已被 %s 堵住了嘴",
Gagger = "你成功堵上了 %s 的嘴.",
UnGaggedBy = "你已被 %s 松开了嘴",
UnGagger = "你成功松开了 %s 的嘴.",

RobbCD = "%s 在 %s 秒内不能再被另一个人抢钱了.",
CantAfford = "%s 没有那么多的钱!",
RobberSuccess = "你成功偷取了 $%s 从 %s 那里.",
RobbedSuccess = "%s 成功偷了 $%s 从你这里.",

CantEnterVehicle = "当你被绑住的时候不能进入一个车辆!",
CantLeaveVehicle = "当你绑住的时候不能离开车辆!",
CantSpawnProps = "当你被手铐铐住的时候不能生成物品!",
CantChangeTeam = "当你被手铐铐住的时候不能切换职业.",
CantSwitchSeat = "当你被手铐铐住的时候不能切换座位.",

KnockedOut = "你已被某人击倒 %s 秒",
KnockedOutPlayer = "被击倒的玩家",
UnRestrain = "解绑",
Drag = "拖曳",
Blindfold = "蒙眼",
Inspect = "检查",
Gag = "堵嘴",
RestrainedText = "你被绑起来了!",
SurrenderedText = "你投降了!",

CantRestrainCuffed = "你不能绑住一个已经被手铐铐住的玩家.",
JobCantBeRestrained = "这个职业不能被绑.",
NoSeats = "没有可用的座位!",
PlayerPutInDriver = "玩家被放入了驾驶员座位.",
RestrainingText = "绑 %s 中...",
DisconnectRestrained = "You disconnected while being restrained, you were returned back to the restrainer.",
}