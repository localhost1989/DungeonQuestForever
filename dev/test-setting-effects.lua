local function read(path)
    local file = assert(io.open(path, "rb"))
    local text = file:read("*a"):gsub("\r\n", "\n")
    file:close()
    return text
end
local journal = read("Journal.lua")
local function section(first, last)
    local start = assert(journal:find(first, 1, true))
    local finish = last and assert(journal:find(last, start, true)) or (#journal + 1)
    return journal:sub(start, finish - 1)
end
local function run(source)
    local chunk, err = loadstring(source, "setting effects")
    assert(chunk, err)
    chunk()
end

local column = section("local function barMargin(self)", "\n-- A click on a step")
run([=[
local db, P = {}, {}
local L = function(s) return s end
local inCombat = false
local function InCombatLockdown() return inCombat end
local ObjectiveTrackerFrame = {x=0}
function ObjectiveTrackerFrame:GetLeft() return 1000 + self.x end
function ObjectiveTrackerFrame:GetTop() return 900 end
function ObjectiveTrackerFrame:GetBottom() return 100 end
function ObjectiveTrackerFrame:GetWidth() return 300 end
function ObjectiveTrackerFrame:GetEffectiveScale() return 1 end
function ObjectiveTrackerFrame:GetNumPoints() return 1 end
function ObjectiveTrackerFrame:GetPoint() return "TOPRIGHT", nil, "TOPRIGHT", self.x, 0 end
function ObjectiveTrackerFrame:IsProtected() return true end
function ObjectiveTrackerFrame:ClearAllPoints() end
function ObjectiveTrackerFrame:SetPoint(_, _, _, x)
    if self.fail then error("cannot move tracker") end
    self.x = x
end
ObjectiveTrackerFrame.SetPointBase = ObjectiveTrackerFrame.SetPoint
local function hooksecurefunc(frame, name, hook)
    local original = frame[name]
    frame[name] = function(self, ...) original(self, ...); hook(self, ...) end
end
local bar = {}
function bar:IsVisible() return self.visible end
function bar:GetHeight() return self.height end
function bar:GetWidth() return self.width end
function bar:GetLeft() return 1200 end
function bar:GetRight() return 1230 end
function bar:GetBottom() return 200 end
function bar:GetTop() return 700 end
function bar:GetEffectiveScale() return 1 end
local _G = {BT4Bar1=bar}
]=] .. column .. [=[
local board = {isBoard=true}
bar.visible, bar.height, bar.width = true, 500, 30
assert(stepAside(board) == 0 and ObjectiveTrackerFrame.x == -108, "overlap shifts tracker")
ObjectiveTrackerFrame:SetPoint("TOPRIGHT", nil, "TOPRIGHT", 0, 0)
assert(ObjectiveTrackerFrame.x == -108, "game anchor reset stays offset")
db.columnFixed = true
stepAside(board)
assert(ObjectiveTrackerFrame.x == 0, "disabling restores anchor")
db.columnFixed = nil
bar.visible = false
stepAside(board)
assert(ObjectiveTrackerFrame.x == 0, "hidden bar does not move tracker")
bar.visible, bar.height, bar.width = true, 30, 500
stepAside(board)
assert(ObjectiveTrackerFrame.x == 0, "horizontal bar does not move tracker")
bar.height, bar.width = 500, 30
stepAside(board)
inCombat, db.columnFixed = true, true
stepAside(board)
assert(ObjectiveTrackerFrame.x == -108, "protected tracker is not moved in combat")
inCombat = false
stepAside(board)
assert(ObjectiveTrackerFrame.x == 0, "deferred restore after combat")
db.columnFixed = nil
stepAside(board)
ObjectiveTrackerFrame.fail, db.columnFixed = true, true
stepAside(board)
assert(db.columnFault and db.columnFault:find("cannot move tracker", 1, true), "failed restore is reported")
ObjectiveTrackerFrame.fail = nil
stepAside(board)
assert(ObjectiveTrackerFrame.x == 0, "failed restore can be retried")
]=])

local questDone = section('do\n    local DONE = "{rt2} DQF: Quest done"')
run([=[
local db, P = {}, {}
local grouped, combat, done = false, false, false
local sent = {}
local function IsInGroup(category) return grouped and category == nil end
local function IsInRaid() return false end
local function IsInInstance() return false end
local function InCombatLockdown() return combat end
local C_ChatInfo = {SendChatMessage=function(line, kind) sent[#sent+1] = kind end}
local C_QuestLog = {
    GetNumQuestLogEntries=function() return 1 end,
    GetInfo=function() return {questID=1} end,
    IsComplete=function() return done end,
}
]=] .. questDone .. [=[
P.QuestDoneScan(false)
done = true
assert(#P.QuestDoneScan(true) == 1, "solo yell waits for input")
db.noQuestYell = true
P.QuestDoneFlush(false)
db.noQuestYell = nil
P.QuestDoneFlush(true)
assert(#sent == 0, "disabled solo yell clears queued message")
grouped, combat, done = true, true, false
P.QuestDoneScan(false)
done = true
assert(#P.QuestDoneScan(true) == 1, "group message waits for combat")
db.noQuestDone = true
P.QuestDoneFlush(false)
db.noQuestDone, combat = nil, false
P.QuestDoneFlush(true)
assert(#sent == 0, "disabled quest announcements clear combat queue")
db.noQuestYell, done = true, false
P.QuestDoneScan(false)
done = true
P.QuestDoneScan(true)
assert(#sent == 1 and sent[1] == "PARTY", "solo-yell toggle preserves group announcements")
]=])

local nextBoss = section("    function P.TellNext(d, test)", "    function P.TellNextWaiting()")
run([=[
local db, P = {}, {}
local told, waiting, loaded, sent, selfLines = {}, nil, nil, {}, {}
local function channel() return "PARTY" end
local function IsInInstance() return true end
local function InCombatLockdown() return false end
local function GetServerTime() return 10000 end
local function GetItemInfo() return nil end
local function drawn(line) return line end
P.Run = function() return {{next=true, npc=1, name="Boss"}} end
P.RunBosses = function() return {ids={[1]=1}} end
P.NextLines = function() return {"Next boss"} end
P.LootChance = {[1]={42, 10}}
local C_ChatInfo = {SendChatMessage=function(line) sent[#sent+1] = line end}
local DEFAULT_CHAT_FRAME = {AddMessage=function(_, line) selfLines[#selfLines+1] = line end}
local C_Timer = {After=function() end}
local Item = {CreateFromItemID=function()
    return {ContinueOnItemLoad=function(_, callback) loaded = callback end}
end}
]=] .. nextBoss .. [=[
assert(P.TellNext({key="test"}) and loaded, "next-boss announcement waits for item data")
db.noNext = true
loaded()
assert(#sent == 0, "disabling next-boss announcements cancels delayed output")
db.noNext = nil
Item = nil
P.TellNext({key="test"})
assert(#sent == 1, "cancelled announcement does not suppress later output")
db.noNext = true
P.TellNext({key="test"}, true)
assert(#selfLines == 1, "test announcement remains available when disabled")
]=])

local lootSource = read("LootRoll.lua")
local lootStart = assert(lootSource:find("local hooked = false", 1, true))
run([=[
local P = {char={}}
local hidden, registered, unregistered, gameHidden = 0, 0, 0, 0
local window = {Hide=function() hidden = hidden + 1 end}
local UIParent = {
    RegisterEvent=function() registered = registered + 1 end,
    UnregisterEvent=function() unregistered = unregistered + 1 end,
}
local frame = {
    Hide=function() gameHidden = gameHidden + 1 end,
    UnregisterAllEvents=function() end,
}
local _G = {GroupLootFrame1=frame}
local function off() return P.char.lootWindowOff end
]=] .. lootSource:sub(lootStart) .. [=[
assert(not P.ToggleLootWindow() and hidden == 1 and registered == 2, "disable addon loot window")
assert(P.ToggleLootWindow() and unregistered == 2 and gameHidden == 1, "enable addon loot window")
]=])

local tips = assert(loadfile("PartyTips.lua"))
local saved = {
    CreateFrame=CreateFrame, IsInGroup=IsInGroup, IsInRaid=IsInRaid, GetInstanceInfo=GetInstanceInfo,
    InCombatLockdown=InCombatLockdown, GetUnitName=GetUnitName, GetNumSubgroupMembers=GetNumSubgroupMembers,
    GetTime=GetTime, GetServerTime=GetServerTime, C_Timer=C_Timer, C_ChatInfo=C_ChatInfo,
    ForeverDungeonPrepChar=ForeverDungeonPrepChar,
}
local pending, messages = {}, {}
ForeverDungeonPrepChar = {}
IsInGroup = function() return true end
IsInRaid = function() return false end
GetInstanceInfo = function() return "Ragefire Chasm", "party", nil, nil, nil, nil, nil, 1 end
InCombatLockdown = function() return false end
GetUnitName = function() return "Player" end
GetNumSubgroupMembers = function() return 0 end
GetTime = function() return 1000 end
GetServerTime = function() return 1000 end
C_Timer = {After=function(_, f) pending[#pending+1] = f end}
C_ChatInfo = {SendChatMessage=function(line, kind) messages[#messages+1] = {line, kind} end}
CreateFrame = function() return {RegisterEvent=function() end, SetScript=function() end} end
local P = {Core={Dungeons={{key="RFC", instanceID=1}}}}
tips("DungeonQuestForever", P)
P.PlanPartyTip("RFC")
assert(#pending == 1, "enabled tips schedule")
ForeverDungeonPrepChar.partyTips = false
pending[1]()
assert(#messages == 0, "disabled tips cancel a pending message")
pending = {}
P.PlanPartyTip("RFC")
assert(#pending == 0, "disabled tips do not schedule")
ForeverDungeonPrepChar.partyTips = true
P.PlanPartyTip("RFC")
pending[1]()
assert(#messages == 1 and messages[1][2] == "PARTY", "enabled tips send to party")
for key, value in pairs(saved) do _G[key] = value end
print("Tracker positioning, loot, quest and boss announcements, and party-tip effects passed.")
