local _0x51DC = game:GetService("Players")
local _0x164E = game:GetService("TweenService")
local _0x59F7 = game:GetService("TeleportService")
local _0x9895 = game:GetService("RunService")
local _0xD732 = game:GetService("UserInputService")
local _0x751E = game:GetService("GuiService")
local _0x0F9E = {[11379739543] = true, [98752102030179] = true}
local _0xB30C ="ASTA"local _0xBA07 = {Console ="Console", Mobile ="Mobile", PC ="PC"}
local _0x5454 = 20local _0x17AF = 50local _0xF3B7 = 6local _0x6CC4 = {
orange = Color3.fromRGB(212, 175, 55),
orange2 = Color3.fromRGB(240, 208, 128),
gold3 = Color3.fromRGB(138, 109, 38),
purple = Color3.fromRGB(212, 175, 55),
purple2 = Color3.fromRGB(28, 25, 19),
slime = Color3.fromRGB(104, 208, 150),
blood = Color3.fromRGB(176, 38, 50),
bg = Color3.fromRGB(13, 13, 16),
card = Color3.fromRGB(24, 24, 29),
_0x2C43 = Color3.fromRGB(52, 51, 56),
_0xCB4A = Color3.fromRGB(244, 240, 230),
dim = Color3.fromRGB(150, 146, 136),
ink = Color3.fromRGB(22, 17, 6),
}if _G.__asta_hw_kill then pcall(_G.__asta_hw_kill); task.wait(0.7) end
local function _0x57FA(_0x2037)
if _0x2037 =="Pc"or _0x2037 =="pc"then _0x2037 ="PC"end
if writefile then
pcall(writefile,"sys_cfg_v5_cache.bin", _0x2037)
pcall(writefile,"asta_device.txt", _0x2037)
end
_G.TargetDevice = _0x2037
end
local function _0x1411()
local _0xC343 = _G.TargetDevice
if _0xC343 =="Pc"or _0xC343 =="pc"then _0xC343 ="PC"end
if (_0xC343 == nil or _0xC343 =="") and type(isfile) =="function"and type(readfile) =="function"then
for _0xE3E0, fname in ipairs({"asta_device.txt","sys_cfg_v5_cache.bin"}) do
local _0x3FB9, _0xA671 = pcall(function()
if isfile(fname) then return readfile(fname) end
end)
if _0x3FB9 and type(_0xA671) =="string"then
_0xA671 = _0xA671:gsub("%s+","")
if _0xA671 =="Pc"or _0xA671 =="pc"then _0xA671 ="PC"end
if _0xA671 =="Console"or _0xA671 =="Mobile"or _0xA671 =="PC"then
_0xC343 = _0xA671
_G.TargetDevice = _0xA671
break
end
end
end
end
return _0xC343
end
local function _0x1F1E()
local _0xCB4A =""for _0xE3E0 = 1, math.random(10, 16) do
_0xCB4A = _0xCB4A .. string.char(math.random(97, 122))
end
return _0xCB4A
end
local _0x09B1 = setmetatable({}, {__mode ="k"})
local _0x01B1, _0x245D = false, nil
local function _0xFEA4()
if _0x245D then _0x245D.Visible = _0x01B1 end
end
local function _0x39E8(inst)
local _0x073B = inst.Parent
while _0x073B and _0x073B ~= game do
if _0x073B:IsA("ScreenGui") then
if not _0x073B.Enabled then _0x073B.Enabled = true end
if not _0x09B1[_0x073B] then
_0x09B1[_0x073B] = true
_0x073B:GetPropertyChangedSignal("Enabled"):Connect(function()
if not _0x073B.Enabled and not _G.__dm_killed then _0x073B.Enabled = true end
end)
end
break
elseif _0x073B:IsA("GuiObject") then
if not _0x073B.Visible then _0x073B.Visible = true end
if not _0x09B1[_0x073B] then
_0x09B1[_0x073B] = true
_0x073B:GetPropertyChangedSignal("Visible"):Connect(function()
if not _0x073B.Visible and not _G.__dm_killed then _0x073B.Visible = true end
end)
end
end
_0x073B = _0x073B.Parent
end
end
local function _0x032F(inst)
if _0x09B1[inst] then return end
local _0xF1F5 = inst.Name
if _0xF1F5 ~="ConsoleButton"and _0xF1F5 ~="ShiftLockArea"and _0xF1F5 ~="Toggle"and _0xF1F5 ~="MouseLockedCursor"then return end
if not inst:IsA("GuiObject") then return end
if _0xF1F5 =="ConsoleButton"then
_0x09B1[inst] = true
inst.Visible = false
elseif _0xF1F5 =="ShiftLockArea"then
_0x09B1[inst] = true
inst.Visible = true
inst:GetPropertyChangedSignal("Visible"):Connect(function()
if not inst.Visible and not _G.__dm_killed then inst.Visible = true end
end)
_0x39E8(inst)
elseif _0xF1F5 =="Toggle"and inst.Parent and inst.Parent.Name =="ShiftLockArea"then
_0x09B1[inst] = true
inst.Visible = true
inst:GetPropertyChangedSignal("Visible"):Connect(function()
if not inst.Visible and not _G.__dm_killed then inst.Visible = true end
end)
_0x39E8(inst)
if inst:IsA("GuiButton") then
inst.MouseButton1Click:Connect(function()
_0x01B1 = not _0x01B1
_0xFEA4()
end)
end
elseif _0xF1F5 =="MouseLockedCursor"then
_0x09B1[inst] = true
_0x245D = inst
inst.Visible = _0x01B1
inst:GetPropertyChangedSignal("Visible"):Connect(function()
if inst.Visible ~= _0x01B1 and not _G.__dm_killed then inst.Visible = _0x01B1 end
end)
end
end
local function _0xC271()
local _0x59E2 = _0x51DC.LocalPlayer
if not _0x59E2 then return end
task.spawn(function()
local _0xB030 = _0x59E2:FindFirstChild("PlayerGui") or _0x59E2:WaitForChild("PlayerGui")
_0xB030.DescendantAdded:Connect(function(_0xC343) pcall(_0x032F, _0xC343) end)
for _0xE3E0, _0xC343 in ipairs(_0xB030:GetDescendants()) do pcall(_0x032F, _0xC343) end
local _0x1B31 = os.clock()
while os.clock() - _0x1B31 < 60 and not _G.__dm_killed do
pcall(function()
local _0xE371 = _0xB030:FindFirstChild("ShiftLockArea", true)
if _0xE371 and _0xE371:IsA("GuiObject") then
if _0x09B1[_0xE371] then
if not _0xE371.Visible then _0xE371.Visible = true end
local _0x2428 = _0xE371:FindFirstChild("Toggle")
if _0x2428 and _0x2428:IsA("GuiObject") and not _0x2428.Visible then _0x2428.Visible = true end
_0x39E8(_0xE371)
else
_0x032F(_0xE371)
local _0x2428 = _0xE371:FindFirstChild("Toggle")
if _0x2428 then _0x032F(_0x2428) end
local _0xECE5 = _0xB030:FindFirstChild("MouseLockedCursor", true)
if _0xECE5 then _0x032F(_0xECE5) end
end
end
end)
task.wait(2)
end
end)
end
local _0xA0FF = setmetatable({}, {__mode ="k"})local _0xC234 = false
local _0xB70E = 0
local _0x5269 = {"Device","Platform","DeviceType","DeviceName","InputDevice","Platform_","CurrentDevice","CurrentPlatform","PlayerDevice","PlayerPlatform"}
local function _0x2119(_0xA671) return _0xA671 =="Mobile"or _0xA671 =="PC"or _0xA671 =="Console"end
local function _0x7F78(_0xEA42)
if type(isreadonly) =="function"and type(setreadonly) =="function"then
local _0x1B8F, _0x113B = pcall(isreadonly, _0xEA42)
if _0x1B8F and _0x113B then pcall(setreadonly, _0xEA42, false) end
elseif type(make_writeable) =="function"then
pcall(make_writeable, _0xEA42)
end
end
local function _0x37D7(obj, _0x2037)
local _0x80BF, _0xB0C8 = 0, false
for _0xE3E0, keyName in ipairs(_0x5269) do
local _0xA3B4, _0xECE5 = pcall(rawget, obj, keyName)
if _0xA3B4 and _0x2119(_0xECE5) then
_0xB0C8 = true
if _0xECE5 ~= _0x2037 then
_0x7F78(obj)
if pcall(rawset, obj, keyName, _0x2037) then
_0x80BF = _0x80BF + 1
if keyName =="Device"then
local _0xDC6A = rawget(obj,"FixXCoordinateAspectRate")
if type(_0xDC6A) =="function"then pcall(_0xDC6A, obj) end
end
end
end
end
end
pcall(function()
local _0xF1F5 = 0
for k, _0xA671 in next, obj do
_0xF1F5 = _0xF1F5 + 1
if _0xF1F5 > 25 then break end
if type(k) =="string"and _0x2119(_0xA671) then
local _0x9BCC = k:lower()
if _0x9BCC:find("device") or _0x9BCC:find("platform") or _0x9BCC:find("plat") then
_0xB0C8 = true
if _0xA671 ~= _0x2037 then
_0x7F78(obj)
rawset(obj, k, _0x2037)
_0x80BF = _0x80BF + 1
end
end
end
end
end)
local _0x9509, _0x0D66 = pcall(rawget, obj,"PreferredInput")
if _0x9509 and type(_0x0D66) =="table"then
_0xB0C8 = true
local _0x2464 = _0x2037 =="Console"and rawget(obj,"Gamepad") or rawget(obj,"Keyboard")
if type(_0x2464) =="table"and _0x0D66 ~= _0x2464 then
pcall(function()
rawset(obj,"PreferredInput", _0x2464)
_0x80BF = _0x80BF + 1
end)
end
end
return _0x80BF, _0xB0C8
end
local function _0xFF41()
local _0xB727 = {}
if type(filtergc) =="function"then
local _0x7248 = {"PreferredInput"}
for _0xE3E0, k in ipairs(_0x5269) do _0x7248[#_0x7248 + 1] = k end
for _0xE3E0, _0xCEAD in ipairs(_0x7248) do
local _0x3FB9, _0xAA30 = pcall(filtergc,"table", {Keys = {_0xCEAD}}, false)
if _0x3FB9 and type(_0xAA30) =="table"then
for _0xE3E0, _0xEA42 in ipairs(_0xAA30) do _0xB727[#_0xB727 + 1] = _0xEA42 end
end
end
if #_0xB727 > 0 then return _0xB727 end
end
if type(getgc) ~="function"then return _0xB727 end
local _0x3FB9, _0x89AC = pcall(getgc, true)
if not _0x3FB9 or type(_0x89AC) ~="table"then return _0xB727 end
local _0xF1F5 = 0
for _0xE3E0, _0x5BA1 in ipairs(_0x89AC) do
_0xF1F5 = _0xF1F5 + 1
if type(_0x5BA1) =="table"then _0xB727[#_0xB727 + 1] = _0x5BA1 end
if _0xF1F5 % 40000 == 0 then task.wait() end
end
return _0xB727
end
local function _0xE49C(_0x2037, _0x8430)
if not _0x2037 then return 0, 0 end
local _0x80BF, _0x5791 = 0, 0
for _0xEA42 in pairs(_0xA0FF) do
_0x80BF = _0x80BF + (_0x37D7(_0xEA42, _0x2037))
end
if _0x8430 then return _0x80BF, 0 end
if os.clock() - (_G.__asta_t0 or 0) > 30 and next(_0xA0FF) ~= nil then return _0x80BF, 0 end
local _0xE1CE = (os.clock() - (_G.__asta_t0 or 0) < 15) and 4 or 60
if _0xC234 or os.clock() - _0xB70E < _0xE1CE then return _0x80BF, 0 end
if not (type(filtergc) =="function"or type(getgc) =="function") then
if not _G.__asta_nogc then _G.__asta_nogc = true; warn('[Asta] getgc/filtergc غير مدعوم في هذا المشغّل') end
return _0x80BF, 0
end
_G.__asta_nscans = (_G.__asta_nscans or 0) + 1
if _G.__asta_nscans > 3 and os.clock() - (_G.__asta_t0 or 0) < 60 then _G.__asta_nscans = 3; return _0x80BF, 0 end
_0xC234 = true
_0xB70E = os.clock()
pcall(function()
local _0xB727 = _0xFF41()
for _0xE3E0, obj in ipairs(_0xB727) do
_0x5791 = _0x5791 + 1
if _0x5791 > 120000 then break end
if _0x5791 % 4000 == 0 then task.wait() end
local _0x073B, _0x7259 = _0x37D7(obj, _0x2037)
_0x80BF = _0x80BF + _0x073B
if _0x7259 then _0xA0FF[obj] = true end
end
end)
_0xC234 = false
return _0x80BF, _0x5791
end
local function _0x408F(_0x2037)
local _0x59E2 = _0x51DC.LocalPlayer
if not (_0x2037 and _0x59E2) then return end
local function _0x1863(inst)
local _0x3FB9, _0x1688 = pcall(function() return inst:GetAttributes() end)
if _0x3FB9 and _0x1688 then
for k, _0xA671 in pairs(_0x1688) do
if _0xA671 =="Mobile"or _0xA671 =="PC"or _0xA671 =="Console"then
pcall(function() inst:SetAttribute(k, _0x2037) end)
end
end
end
end
_0x1863(_0x59E2)
if _0x59E2.Character then _0x1863(_0x59E2.Character) end
end
local function _0xD9DF()
if typeof(gethui) =="function"then
local _0x3FB9, _0x8A09 = pcall(gethui)
if _0x3FB9 and _0x8A09 then
return _0x8A09
end
end
if typeof(get_hidden_gui) =="function"then
local _0x3FB9, _0x8A09 = pcall(get_hidden_gui)
if _0x3FB9 and _0x8A09 then
return _0x8A09
end
end
local _0xBACE = game:GetService("CoreGui")
if syn and typeof(syn.protect_gui) =="function"then
return _0xBACE
end
local _0xC652 = _0x51DC.LocalPlayer
return _0xBACE:FindFirstChild("RobloxGui") or (_0xC652 and _0xC652:WaitForChild("PlayerGui"))
end
local function _0x3B28()
task.spawn(function()
for _0xE3E0 = 1, 30 do
pcall(function() game:GetService("GuiService"):ClearError() end)
pcall(function()
local _0x504C = game:GetService("CoreGui")
local _0x1F9F = _0x504C:FindFirstChild("RobloxPromptGui")
local _0x5A52 = _0x1F9F and _0x1F9F:FindFirstChild("promptOverlay")
if _0x5A52 then
for _0xE3E0, _0xD483 in ipairs(_0x5A52:GetChildren()) do
if _0xD483.Name =="ErrorPrompt"then _0xD483:Destroy() end
end
end
end)
task.wait(0.1)
end
end)
end
pcall(function()
if type(delfile) =="function"and type(isfile) =="function"then
local _0xC89C ="asta_norejoin_".. tostring(game.PlaceId) ..".txt"if isfile(_0xC89C) then delfile(_0xC89C) end
end
end)
_G.__asta_norejoin = nil
local function _0xE26D()
if type(queue_on_teleport) ~="function"then return end
local _0xE317 = _G.TargetDevice or"PC"local _0xD1D0 ="_G.TargetDevice = '".. tostring(_0xE317) .."'; ".."pcall(function() local f = readfile('Asta_Halloween_core.lua'); loadstring(f)() end)"pcall(queue_on_teleport, _0xD1D0)
end
local function _0xDB05()
if _G.__asta_hooked or type(hookmetamethod) ~="function"then return end
_G.__asta_hooked = true
pcall(function()
local _0xD732 = game:GetService("UserInputService")
local _0xD9AA = game:GetService("GuiService")
local _0xBD39 = type(checkcaller) =="function"and checkcaller or function() return false end
local function _0xE1BF()
if type(getcallingscript) ~="function"then return false end
local _0x3FB9, _0x048F = pcall(getcallingscript)
if not _0x3FB9 or typeof(_0x048F) ~="Instance"then return false end
local _0x3EA3, _0x4AD7 = pcall(function()
return _0x048F.Name =="PlayerModule"or _0x048F:FindFirstAncestor("PlayerModule") ~= nil
end)
return not (_0x3EA3 and _0x4AD7)
end
local _0x2A59 = type(newcclosure) =="function"and newcclosure or function(_0xC89C) return _0xC89C end
local _0xAAB9
_0xAAB9 = hookmetamethod(game,"__index", _0x2A59(function(self, _0xCEAD)
if _G.__asta_hookoff then return _0xAAB9(self, _0xCEAD) end
if self == _0xD732 and type(_0xCEAD) =="string"then
local _0xE317 = _G.TargetDevice
if _0xE317 and (_0xCEAD =="TouchEnabled"or _0xCEAD =="KeyboardEnabled"or _0xCEAD =="MouseEnabled"or _0xCEAD =="GamepadEnabled") then
if not _0xBD39() and _0xE1BF() then
if _0xCEAD =="TouchEnabled"then return _0xE317 =="Mobile"end
if _0xCEAD =="GamepadEnabled"then return _0xE317 =="Console"end
return _0xE317 =="PC"end
end
end
return _0xAAB9(self, _0xCEAD)
end))
local _0x8717
_0x8717 = hookmetamethod(game,"__namecall", _0x2A59(function(self, ...)
if _G.__asta_hookoff then return _0x8717(self, ...) end
if self == _0xD9AA or self == _0xD732 then
local _0xE317 = _G.TargetDevice
if _0xE317 and not _0xBD39() then
local _0xB322 = getnamecallmethod()
if _0xB322 =="IsTenFootInterface"and self == _0xD9AA and _0xE1BF() then return _0xE317 =="Console"end
if _0xB322 =="GetPlatform"and self == _0xD732 and _0xE1BF() then
return _0xE317 =="Console"and Enum.Platform.XBoxOne or _0xE317 =="PC"and Enum.Platform.Windows or Enum.Platform.IOS
end
end
end
return _0x8717(self, ...)
end))
task.delay(25, function()
_G.__asta_hookoff = true
pcall(hookmetamethod, game,"__index", _0xAAB9)
pcall(hookmetamethod, game,"__namecall", _0x8717)
end)
end)
end
local function _0xEFC9(_0xCB4A)
pcall(function() warn("[Asta] ".. _0xCB4A) end)
pcall(function()
local _0xF263 = Instance.new("ScreenGui")
_0xF263.Name = _0x1F1E()
_0xF263.ResetOnSpawn = false
_0xF263.IgnoreGuiInset = true
_0xF263.DisplayOrder = 999
_0xF263.Parent = _0xD9DF()
local _0x19E4 = Instance.new("TextLabel")
_0x19E4.Size = UDim2.fromOffset(340, 56)
_0x19E4.Position = UDim2.new(0.5, -170, 0, 12)
_0x19E4.BackgroundColor3 = Color3.fromRGB(15, 16, 22)
_0x19E4.TextColor3 = Color3.fromRGB(255, 220, 120)
_0x19E4.TextWrapped = true
_0x19E4.TextSize = 13
_0x19E4.Font = Enum.Font.GothamMedium
_0x19E4.Text = _0xCB4A
_0x19E4.Parent = _0xF263
Instance.new("UICorner", _0x19E4).CornerRadius = UDim.new(0, 10)
task.delay(12, function() _0xF263:Destroy() end)
end)
end_G.__dm_killed = false
local _0x59E2 = _0x51DC.LocalPlayer
do
local _0xE317 = _0x1411()
if _0xE317 then
_G.TargetDevice = _0xE317
_0xDB05()
if not _G.__asta_lockwatch then _G.__asta_lockwatch = true; pcall(_0xC271) end
pcall(_0xE26D)
if not _G.__asta_early then
_G.__asta_early = true
task.spawn(function()
local _0x1B31 = os.clock()
_G.__asta_t0 = _0x1B31
while not _G.__dm_killed and os.clock() - _0x1B31 < 15 do
local _0xC343 = _G.TargetDevice or _0xE317
pcall(_0xE49C, _0xC343)
pcall(_0x408F, _0xC343)
task.wait(1)
end
end)
end
end
end
pcall(function()
local _0x95B3 = game.IsLoaded
if type(_0x95B3) =="function"then
if not game:IsLoaded() then game.Loaded:Wait() end
elseif _0x95B3 == false then
game.Loaded:Wait()
end
end)
if not _0x0F9E[game.PlaceId] then
_0xEFC9("PlaceId = ".. tostring(game.PlaceId) .." (مو في القائمة، بس السكربت يكمل)")
if setclipboard then pcall(setclipboard, tostring(game.PlaceId)) end
end
_0xDB05()
if _0x1411() and not _G.__asta_lockwatch then _G.__asta_lockwatch = true; _0xC271() end
local function _0xF3D0()
if _G.__dm_killed then return end
local _0x2037 = _0x1411()
if _0x2037 then
pcall(_0xE49C, _0x2037)
pcall(_0x408F, _0x2037)
end
end
task.spawn(function()
local _0x1B31 = os.clock()
while not _G.__dm_killed do
local _0xA581 = os.clock() - _0x1B31
_0xF3D0()
if _0xA581 < 30 then task.wait(3)
elseif _0xA581 < 90 then task.wait(10)
else break end
end
end)
task.spawn(function()
local _0xB030 = _0x59E2:FindFirstChild("PlayerGui") or _0x59E2:WaitForChild("PlayerGui", 30)
if not _0xB030 then return end
local _0x67A5 = false
_0xB030.DescendantAdded:Connect(function()
if _0x67A5 or _G.__dm_killed then return end
_0x67A5 = true
task.delay(1.5, function()
_0x67A5 = false
local _0xC343 = _0x1411()
if _0xC343 then pcall(_0xE49C, _0xC343, true) end
end)
end)
_0xB030.ChildAdded:Connect(function()
if _G.__dm_killed then return end
task.delay(0.3, _0xF3D0)
end)
end)
_0x59E2.CharacterAdded:Connect(function()
task.wait(1)
if not _G.__dm_killed then _0xF3D0() end
end)local _0x22FD, _0xC652, _0xE295, _0xFB08, _0xCCE0, _0x2A82 =
_0x51DC, _0x59E2, _0x9895, _0xD732, _0x751E, _0x164E
local _0xCE3B = _0x59E2:WaitForChild("PlayerGui")
local _0x16CD = {
assist = false,grab = false,radar = false,track = false,runner = false,locked = {},}
local _0x644F = {
MAX_RANGE = 60,STOP_DIST = 3,RESUME_GAP = 0.7,START_DELAY = 0.0,
GRAB_RANGE = 14,LEAD_MAX = 0.55,
SMOOTH = 14,MAX_LOCKED = 4,
RELEASE_DELAY = 0,GRAB_FALLBACK_NEAREST = false,
TRACK_DIST = 2,MATCH_RANGE = 40,FAST_TURN = 5,FAST_GRAB_CD = 0.03,DOUBLE_TAP = 0.45,
TAKE_PAUSE = 0.05,ASSIST_POWER = 72,ASSIST_RANGE = 10,}
local _0xA3CC = 0.1
local _0x1732 = {x0 = 0.50, y0 = 0.00, x1 = 0.70, y1 = 0.20}
local _0xEE59, _0x9D2A = {}, {}
local function _0xCA37(_0xD483) _0xEE59[#_0xEE59 + 1] = _0xD483; return _0xD483 end
local function _0x1331() return not _G.__dm_killed end
_G.__asta_hw_kill = function()
_G.__dm_killed = true
for _0xE3E0, _0xD483 in ipairs(_0xEE59) do pcall(function() _0xD483:Disconnect() end) end
pcall(function() _0x9895:UnbindFromRenderStep("AstaHWDrive") end)
for _0xE3E0, _0xF263 in ipairs(_0x9D2A) do pcall(function() _0xF263:Destroy() end) end
endlocal _0x1F5D = {}
local _0xDA60 = {
Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
}
local _0xFC80 = function(_0xA31B) return false end_0xCA37(_0xD732.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x401C = workspace.CurrentCamera
if not _0x401C then return end
local _0xA31B = Vector2.new(input.Position.X, input.Position.Y)
if _0xFC80(_0xA31B) then return end
if _0xA31B.X < _0x401C.ViewportSize.X * 0.45 and _0xA31B.Y > _0x401C.ViewportSize.Y * 0.45 then
_0x1F5D[input] = true
end
end))
_0xCA37(_0xD732.InputEnded:Connect(function(input) _0x1F5D[input] = nil end))
local function _0x1DCA()
for input in pairs(_0x1F5D) do
local _0x1FA4 = input.UserInputState
if _0x1FA4 == Enum.UserInputState.End or _0x1FA4 == Enum.UserInputState.Cancel then _0x1F5D[input] = nil end
end
return next(_0x1F5D) ~= nil
end
local function _0xC1FB()
if not _0xD732:GetFocusedTextBox() then
for _0xE3E0, k in ipairs(_0xDA60) do
if _0xD732:IsKeyDown(k) then return true end
end
end
local _0x3FB9, _0xAA30 = pcall(function()
for _0xE3E0, io in ipairs(_0xD732:GetGamepadState(Enum.UserInputType.Gamepad1)) do
if io.KeyCode == Enum.KeyCode.Thumbstick1 and io.Position.Magnitude > 0.25 then return true end
end
return false
end)
return _0x3FB9 and _0xAA30 == true
end
local function _0xEEAC() return _0x1DCA() or _0xC1FB() endlocal function _0x35B9(_0x073B)
local _0x11D5 = _0xC652.Team
if _0x11D5 and _0x073B.Team == _0x11D5 then return true end
if _0xC652.Neutral == false and _0x073B.Neutral == false and _0x073B.TeamColor == _0xC652.TeamColor then
return true
end
return false
end
local _0x2CF4 = 0
local function _0xC8F8(_0x722C)
local _0xC6C0
for _0xE3E0, it in ipairs(_0x722C:GetChildren()) do
if it:IsA("Tool") then
local _0xF1F5 = it.Name:lower()
if _0xF1F5:find("bomb") or it.Name:find("قنبل") then return it end
_0xC6C0 = _0xC6C0 or it
end
end
return _0xC6C0
end
local function _0xF15F(targetChar, targetRoot, myChar, myRoot, cd, all)
local _0xFE83 = os.clock()
if _0xFE83 - _0x2CF4 < (cd or _0xA3CC) then return end
_0x2CF4 = _0xFE83for _0xE3E0, item in ipairs(myChar:GetChildren()) do
if item:IsA("Tool") then pcall(function() item:Activate() end) end
endif fireproximityprompt then
for _0xE3E0, _0xC343 in ipairs(targetChar:GetDescendants()) do
if _0xC343:IsA("ProximityPrompt") and _0xC343.Enabled then pcall(fireproximityprompt, _0xC343) end
end
endif not firetouchinterest thenlocal _0x767E = Vector3.new(targetRoot.Position.X - myRoot.Position.X, 0, targetRoot.Position.Z - myRoot.Position.Z)
if _0x767E.Magnitude > 1.6 then
local _0x2BF4 = math.min(_0x767E.Magnitude - 1.4, all and 6 or 3)
local _0xBA68 = myRoot.Position + _0x767E.Unit * _0x2BF4
myRoot.CFrame = CFrame.new(_0xBA68) * (myRoot.CFrame - myRoot.CFrame.Position)
end
else
local _0x02B9 = _0xC8F8(targetChar)
local _0x42BF = {targetRoot}
local _0xA45D = _0x02B9 and _0x02B9:FindFirstChild("Handle")
if _0xA45D then table.insert(_0x42BF, _0xA45D) end
for _0xE3E0, _0xF1F5 in ipairs({"Torso","UpperTorso","Head","Right Arm","RightHand"}) do
local _0x59EA = targetChar:FindFirstChild(_0xF1F5)
if _0x59EA then table.insert(_0x42BF, _0x59EA) end
end
if all thenlocal function _0xF9A1(root0)
for _0xE3E0, _0xC343 in ipairs(root0:GetDescendants()) do
if #_0x42BF >= 24 then return end
if _0xC343:IsA("BasePart") then table.insert(_0x42BF, _0xC343) end
end
end
_0xF9A1(targetChar)
if _0x02B9 then _0xF9A1(_0x02B9) end
end
pcall(function()
for _0xE3E0, _0x59EA in ipairs(_0x42BF) do
firetouchinterest(myRoot, _0x59EA, 0)
firetouchinterest(myRoot, _0x59EA, 1)
end
end)
end
endlocal _0xD2A8
do
local function _0x1E31(_0xD483)
return _0xD483 and _0xD483.G > 0.45 and _0xD483.G > _0xD483.R * 1.35 and _0xD483.G > _0xD483.B * 1.35
end
local function _0x6BB6(inst)
local _0x118E = {}
if inst:IsA("Highlight") then
table.insert(_0x118E, inst.FillColor); table.insert(_0x118E, inst.OutlineColor)
elseif inst:IsA("SelectionBox") or inst:IsA("SelectionSphere") then
table.insert(_0x118E, inst.Color3)
elseif inst:IsA("TextLabel") or inst:IsA("TextButton") then
table.insert(_0x118E, inst.TextColor3)
if inst.BackgroundTransparency < 0.9 then table.insert(_0x118E, inst.BackgroundColor3) end
elseif inst:IsA("ImageLabel") then
table.insert(_0x118E, inst.ImageColor3)
elseif inst:IsA("Frame") and inst.BackgroundTransparency < 0.9 then
table.insert(_0x118E, inst.BackgroundColor3)
elseif inst:IsA("UIStroke") then
table.insert(_0x118E, inst.Color)
end
return _0x118E
end
local function _0xD615(_0x37D8)
for _0xE3E0, _0xC343 in ipairs(_0x37D8:GetDescendants()) do
for _0xE3E0, _0xD483 in ipairs(_0x6BB6(_0xC343)) do
if _0x1E31(_0xD483) then return true end
end
end
return false
end
local _0x7040, _0x3145 = {}, 0
local function _0x7261()
local _0xFE83 = os.clock()
if _0xFE83 - _0x3145 < 0.6 then return end
_0x3145 = _0xFE83
_0x7040 = {}
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B ~= _0xC652 then
local _0x0E99 = false
pcall(function()
if _0x073B.Team and _0x1E31(_0x073B.TeamColor.Color) then _0x0E99 = true end
local _0x7514 = _0x073B.Character
if not _0x0E99 and _0x7514 then
for _0xE3E0, _0xC343 in ipairs(_0x7514:GetDescendants()) do
if _0xC343:IsA("Highlight") or _0xC343:IsA("SelectionBox") then
for _0xE3E0, _0xD483 in ipairs(_0x6BB6(_0xC343)) do if _0x1E31(_0xD483) then _0x0E99 = true end end
elseif _0xC343:IsA("BillboardGui") or _0xC343:IsA("SurfaceGui") then
if _0xD615(_0xC343) then _0x0E99 = true end
end
if _0x0E99 then break end
endif not _0x0E99 then
for _0xE3E0, _0x37D8 in ipairs({workspace, _0xCE3B}) do
if not _0x0E99 then
for _0xE3E0, _0xC343 in ipairs(_0x37D8:GetChildren()) do
if _0xC343:IsA("Highlight") or _0xC343:IsA("SelectionBox") or _0xC343:IsA("BillboardGui") then
local _0x213E = _0xC343.Adornee
if _0x213E and (_0x213E == _0x7514 or _0x213E:IsDescendantOf(_0x7514)) then
if _0xC343:IsA("BillboardGui") then
if _0xD615(_0xC343) then _0x0E99 = true end
else
for _0xE3E0, _0xD483 in ipairs(_0x6BB6(_0xC343)) do if _0x1E31(_0xD483) then _0x0E99 = true end end
end
end
end
end
end
end
end
end
end)
_0x7040[_0x073B] = _0x0E99
end
end
end
_0xD2A8 = function(_0x073B)
_0x7261()
return _0x7040[_0x073B] == true
end
end
local _0x6E98 = RaycastParams.new()
_0x6E98.FilterType = Enum.RaycastFilterType.Exclude
local _0x0B46 = 0
local function _0x2ECF()
local _0xB727 = {}
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B.Character then table.insert(_0xB727, _0x073B.Character) end
end
_0x6E98.FilterDescendantsInstances = _0xB727
end
local function _0xF7AC(from, to)
for _0xE3E0, yOff in ipairs({0, -2}) do
local _0x5BA1 = Vector3.new(from.X, from.Y + yOff, from.Z)
local _0xC343 = Vector3.new(to.X, from.Y + yOff, to.Z) - _0x5BA1
if _0xC343.Magnitude > 0.5 then
local _0x2EAC = workspace:Raycast(_0x5BA1, _0xC343, _0x6E98)
if _0x2EAC and _0x2EAC.Instance.CanCollide then return true end
end
end
return false
endlocal function _0xF9DE(from, to, prefer)
local _0x767E = Vector3.new(to.X - from.X, 0, to.Z - from.Z)
if _0x767E.Magnitude < 0.5 then return _0x767E, prefer end
local _0xC0E4 = _0x767E.Unit
local function _0xAEF3(_0x4E9F)
return Vector3.new(
_0xC0E4.X * math.cos(_0x4E9F) - _0xC0E4.Z * math.sin(_0x4E9F), 0,
_0xC0E4.X * math.sin(_0x4E9F) + _0xC0E4.Z * math.cos(_0x4E9F)
)
endlocal _0x4DBB = (prefer == -1) and -1 or 1
for _0xE3E0, deg in ipairs({30, 60, 90, 120}) do
local _0x4E9F = math.rad(deg)
local _0x1CA5 = _0xAEF3(_0x4E9F * _0x4DBB)
if not _0xF7AC(from, from + _0x1CA5 * 6) then return _0x1CA5, _0x4DBB end
local _0xD450 = _0xAEF3(-_0x4E9F * _0x4DBB)
if not _0xF7AC(from, from + _0xD450 * 6) then return _0xD450, -_0x4DBB end
endreturn -_0xC0E4, _0x4DBB
endlocal _0x5CAB = {}
local function _0xD703(from, _0x9598, maxL)
local _0x292A = Vector3.new(-_0x9598.Z, 0, _0x9598.X) * 1.5
local _0x6B48 = maxL
for _0xE3E0, _0x2C43 in ipairs({Vector3.zero, _0x292A, -_0x292A}) do
for _0xE3E0, yOff in ipairs({0, -2}) do
local _0x5BA1 = from + _0x2C43 + Vector3.new(0, yOff, 0)
local _0x2EAC = workspace:Raycast(_0x5BA1, _0x9598 * maxL, _0x6E98)
if _0x2EAC and _0x2EAC.Instance.CanCollide then _0x6B48 = math.min(_0x6B48, _0x2EAC.Distance) end
end
end
return _0x6B48
endfunction _0x5CAB.around(from, want, flip)
local _0x7531 = 5
if _0xD703(from, want, _0x7531) >= _0x7531 then return want, nil end
local _0x4DBB = flip or 1
local _0x7765, _0x3263, _0x86C6 = nil, -1e9, _0x4DBB
for _0xE3E0, deg in ipairs({20, 40, 60, 80, 110, 140}) do
local _0x4E9F = math.rad(deg)
for _0xE3E0, sd in ipairs({_0x4DBB, -_0x4DBB}) do
local _0x22E0 = _0x4E9F * sd
local _0xC343 = Vector3.new(want.X * math.cos(_0x22E0) - want.Z * math.sin(_0x22E0), 0,
want.X * math.sin(_0x22E0) + want.Z * math.cos(_0x22E0))
local _0xD483 = _0xD703(from, _0xC343, _0x7531)
if _0xD483 >= _0x7531 then return _0xC343, sd endlocal _0x048F = _0xD483 - deg * 0.05
if _0x048F > _0x3263 then _0x7765, _0x3263, _0x86C6 = _0xC343, _0x048F, sd end
end
end
return _0x7765 or want, _0x86C6
endlocal _0xC6CF = {_0xA31B = nil, untilT = 0, owner = nil, avoid = nil, avoidUntil = 0, _0x292A = nil, lastDir = nil}
local function _0x919F(_0xA31B, owner) _0xC6CF.pos = _0xA31B; _0xC6CF.untilT = os.clock() + 0.2; _0xC6CF.owner = owner end
local function _0xDCFB() _0xC6CF.flip = nil; _0xC6CF.pos = nil; _0xC6CF.owner = nil; _0xC6CF.avoid = nil; _0xC6CF.avoidUntil = 0; _0xC6CF.side = nil; _0xC6CF.lastDir = nil endlocal _0x110C, _0xAC6A = math.random() * 6.28, math.random() * 6.28
local function _0x40AC(_0xEA42) return 0.6 * math.sin(_0xEA42 * 1.9 + _0x110C) + 0.4 * math.sin(_0xEA42 * 3.3 + _0xAC6A) end
_0x9895:BindToRenderStep("AstaHWDrive", Enum.RenderPriority.Input.Value + 1, function()
local _0x722C = _0x59E2.Character
local _0xD6D9 = _0x722C and _0x722C:FindFirstChildOfClass("Humanoid")
local _0x37D8 = _0x722C and _0x722C:FindFirstChild("HumanoidRootPart")
if not _0xD6D9 or not _0x37D8 or _0xD6D9.Health <= 0 or _0x37D8.Anchored then return end
if not _0xC6CF.pos or os.clock() > _0xC6CF.untilT then return endif _0xEEAC() then return end
local _0xC343 = Vector3.new(_0xC6CF.pos.X - _0x37D8.Position.X, 0, _0xC6CF.pos.Z - _0x37D8.Position.Z)
if _0xC343.Magnitude > 1.2 then
local _0xEA42 = os.clock()
local _0xE98B = math.sin(_0xEA42 * 3.7 + 1.1) * 0.018
local _0x4F6A = math.cos(_0xEA42 * 2.9 + 0.5) * 0.018
local _0x09D7 = (_0xC343 + Vector3.new(_0xE98B, 0, _0x4F6A)).Unit
local _0xB18D = (_0xC6CF.owner =="assist"or _0xC6CF.owner =="track")
if _0xB18D and _0xC343.Magnitude > 4 then
local _0xC89C = math.clamp((_0xC343.Magnitude - 4) / 10, 0, 1)local _0x22E0 = _0x40AC(_0xEA42) * 0.17 * _0xC89Clocal _0x4F62, _0xBF01 = math.cos(_0x22E0), math.sin(_0x22E0)
_0x09D7 = Vector3.new(_0x09D7.X * _0x4F62 - _0x09D7.Z * _0xBF01, 0, _0x09D7.X * _0xBF01 + _0x09D7.Z * _0x4F62)
end
local _0x08F8 = _0x37D8.Position
local _0xF2D3 = os.clock()
local _0x9598, _0x292A = _0x5CAB.around(_0x08F8, _0x09D7, _0xC6CF.flip)
if _0x292A then _0xC6CF.flip, _0xC6CF.flipUntil = _0x292A, _0xF2D3 + 0.7elseif _0xC6CF.flip and _0xF2D3 > (_0xC6CF.flipUntil or 0) then _0xC6CF.flip = nil endif _0xC6CF.lastDir and _0x9598:Dot(_0xC6CF.lastDir) > -0.5 then
local _0x3EA0 = _0xC6CF.lastDir:Lerp(_0x9598, 0.55)if _0x3EA0.Magnitude > 0.01 then _0x9598 = _0x3EA0.Unit end
end
_0xC6CF.lastDir = _0x9598
local _0xB4C3 = _0xB18D and (0.93 + 0.07 * math.sin(_0xEA42 * 2.3 + _0xAC6A)) or 1
_0xD6D9:Move(_0x9598 * _0xB4C3, false)
else
_0xD6D9:Move(Vector3.zero, false)
end
end)local function _0xB2CA(_0xD483) return _0xC8F8(_0xD483) ~= nil end
local function _0xC5D0(_0xD483)
local _0xDC84 = _0xD483 and _0xD483:FindFirstChild("HumanoidRootPart")
local _0x0850 = _0xD483 and _0xD483:FindFirstChildOfClass("Humanoid")
if _0xDC84 and _0x0850 and _0x0850.Health > 0 then return _0xDC84 end
endlocal _0xD902 = false
local _0x7D06 = {_0xEA42 = 0, _0xA671 = false}
local function _0x4AB0(_0x5BA1)
local _0xECE5 = _0x5BA1
while _0xECE5 and _0xECE5 ~= game do
if _0xECE5:IsA("GuiObject") and not _0xECE5.Visible then return false end
if _0xECE5:IsA("ScreenGui") then return _0xECE5.Enabled end
_0xECE5 = _0xECE5.Parent
end
return true
end
local function _0x20D4()
local _0xFE83 = os.clock()
if _0xFE83 - _0x7D06.t < 0.5 then return _0x7D06.v end
_0x7D06.t = _0xFE83
local _0xC31C = false
pcall(function()
local _0xB030 = _0x59E2:FindFirstChild("PlayerGui")
if not _0xB030 then return end
for _0xE3E0, _0xC343 in ipairs(_0xB030:GetDescendants()) do
if _0xC343:IsA("TextLabel") and #_0xC343.Text <= 9 and _0xC343.Text:match("^%s*%d+%s*%-%s*%d+%s*$") and _0x4AB0(_0xC343) then
_0xC31C = true
break
end
end
end)
if _0xC31C then _0xD902 = true end
_0x7D06.v = _0xC31C
return _0xC31C
endlocal function _0xD1F3()
if _0x20D4() then return true end
return not _0xD902
endlocal function _0x2FE8(myChar, entries)
if _0x20D4() then return true end
if _0xD902 then return false end
if myChar and myChar:FindFirstChildOfClass("Tool") then return true end
for _0xE3E0, e in ipairs(entries) do
if e.Dist <= _0x644F.MATCH_RANGE and e.Root and e.Root.Parent and _0xB2CA(e.Root.Parent) then return true end
end
return false
endlocal function _0x8234(_0x37D8)
local _0x6043, _0x63B2 = nil, _0x644F.MAX_RANGE
local _0x02B9, _0xEB9E = nil, _0x644F.MAX_RANGE
if #_0x16CD.locked > 0 then
_0x63B2 = math.huge
for i = #_0x16CD.locked, 1, -1 do
local _0x073B = _0x22FD:FindFirstChild(_0x16CD.locked[i])
if not _0x073B then
table.remove(_0x16CD.locked, i)
else
local _0xDC84 = _0xC5D0(_0x073B.Character)
if _0xDC84 then
local _0xC343 = (_0x37D8.Position - _0xDC84.Position).Magnitude
if _0xC343 < _0x63B2 then _0x63B2 = _0xC343; _0x6043 = _0xDC84 end
if _0xC343 < _0xEB9E and _0xB2CA(_0x073B.Character) then _0xEB9E = _0xC343; _0x02B9 = _0xDC84 end
end
end
end
return _0x6043, _0x63B2, _0x02B9, #_0x16CD.locked > 0
end
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B ~= _0x59E2 and not _0x35B9(_0x073B) and not _0xD2A8(_0x073B) then
local _0xDC84 = _0xC5D0(_0x073B.Character)
if _0xDC84 and not _0xDC84.Anchored and math.abs(_0xDC84.Position.Y - _0x37D8.Position.Y) <= 25 then
local _0xC343 = (_0x37D8.Position - _0xDC84.Position).Magnitude
if _0xC343 <= _0x644F.MAX_RANGE then
if _0xC343 < _0x63B2 then _0x63B2 = _0xC343; _0x6043 = _0xDC84 end
if _0xC343 < _0xEB9E and _0xB2CA(_0x073B.Character) then _0xEB9E = _0xC343; _0x02B9 = _0xDC84 end
end
end
end
end
return _0x6043, _0x63B2, _0x02B9, false
endlocal function _0x3A67(_0x37D8)
if not _0xD1F3() then return nil endlocal _0xB6AE, _0xC254 = nil, math.huge
local _0xF3AA, _0x213E = nil, math.huge
local _0x8B5C = #_0x16CD.locked > 0
local function _0xA99F(_0x073B)
local _0xD483 = _0x073B.Character
local _0xDC84 = _0xC5D0(_0xD483)
if not _0xDC84 or _0xDC84.Anchored then return end
local _0xC343 = (_0xDC84.Position - _0x37D8.Position).Magnitude
if not _0x8B5C and (_0xC343 > _0x644F.MATCH_RANGE or math.abs(_0xDC84.Position.Y - _0x37D8.Position.Y) > 12) then return end
if _0xC343 < _0x213E then _0x213E = _0xC343; _0xF3AA = _0xDC84 end
if _0xC343 < _0xC254 and _0xB2CA(_0xD483) then _0xC254 = _0xC343; _0xB6AE = _0xDC84 end
end
if _0x8B5C then
for _0xE3E0, _0xF1F5 in ipairs(_0x16CD.locked) do
local _0x073B = _0x22FD:FindFirstChild(_0xF1F5)
if _0x073B then _0xA99F(_0x073B) end
end
else
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B ~= _0x59E2 and not _0x35B9(_0x073B) and not _0xD2A8(_0x073B) then _0xA99F(_0x073B) end
end
end
if _0xB6AE then return _0xB6AE endif _0x8B5C then return _0xF3AA end
if _0x644F.GRAB_FALLBACK_NEAREST then return _0xF3AA end
return nil
endlocal function _0x9449(_0x2F95, _0xDC84, _0x8A19, vOverride)
local _0x16DD = _0xDC84.Position
local _0x5342 = _0xDC84.AssemblyLinearVelocity
local _0xA671 = vOverride or Vector3.new(_0x5342.X, 0, _0x5342.Z)
if _0xA671.Magnitude > 80 then _0xA671 = Vector3.zero end
if _0xA671.Magnitude < 1.5 then return _0x16DD, true end
local _0xEA42 = (Vector3.new(_0x16DD.X - _0x2F95.X, 0, _0x16DD.Z - _0x2F95.Z)).Magnitude / _0x8A19
for _0xE3E0 = 1, 3 do
local _0x747F = _0x16DD + _0xA671 * math.min(_0xEA42, 0.9)
_0xEA42 = Vector3.new(_0x747F.X - _0x2F95.X, 0, _0x747F.Z - _0x2F95.Z).Magnitude / _0x8A19
end
local _0x2C43 = _0xA671 * math.min(_0xEA42, 0.9)
if _0x2C43.Magnitude > 12 then _0x2C43 = _0x2C43.Unit * 12 end
return _0x16DD + _0x2C43, false
endlocal _0x04F4 = {holding = false, had = false, resumeAt = 0, smooth = nil, lastSmooth = 0, lastTr = nil}
_0x04F4.track = setmetatable({}, {__mode ="k"})
local function _0x7AF7() _0x04F4.holding = false; _0x04F4.had = false; _0x04F4.smooth = nil; _0x04F4.lastTr = nil end
local function _0x0ACE(_0x722C, _0xD6D9, _0x37D8, _0xFE83)
local _0xDC84, _0xE3E0, _0xCF3C = _0x8234(_0x37D8)
if not _0xDC84 then
if #_0x16CD.locked > 0 then _0xDCFB(); return end_0x04F4.holding = false; _0xDCFB(); return
end
if _0x16CD.grab and _0xCF3C then _0xDC84 = _0xCF3C end
local _0x99EC, _0x2F95 = _0xDC84.Position, _0x37D8.Position
local _0x3AB1 = Vector3.new(_0x99EC.X - _0x2F95.X, 0, _0x99EC.Z - _0x2F95.Z).Magnitudeif _0x16CD.grab and _0x3AB1 <= _0x644F.GRAB_RANGE and not _0x37D8.Anchored then
_0xF15F(_0xDC84.Parent, _0xDC84, _0x722C, _0x37D8)
end
if not _0x04F4.had then _0x04F4.had = true; _0x04F4.resumeAt = _0xFE83 + _0x644F.START_DELAY end
if _0xFE83 < _0x04F4.resumeAt then _0x04F4.holding = false; _0xDCFB(); return end
local _0xA55C = math.min(_0x644F.STOP_DIST, _0x644F.ASSIST_RANGE)
if _0x04F4.holding then
if _0x3AB1 > _0xA55C + _0x644F.RESUME_GAP then _0x04F4.holding = false end
elseif _0x3AB1 <= _0xA55C then
_0x04F4.holding = true
end
if _0x04F4.holding then _0xDCFB(); _0xC6CF.untilT = 0; return endlocal _0x5342 = _0xDC84.AssemblyLinearVelocity
local _0x9B7A = Vector3.new(_0x5342.X, 0, _0x5342.Z)
if _0x9B7A.Magnitude > 80 then _0x9B7A = Vector3.zero end
local _0xCEAD = _0xDC84.Parent
local _0xEEE5 = _0x04F4.track[_0xCEAD]
if not _0xEEE5 then _0xEEE5 = {_0x9B7A = _0x9B7A, _0xEA42 = _0xFE83, _0x05EC = Vector3.zero}; _0x04F4.track[_0xCEAD] = _0xEEE5 end
local _0x9D55 = _0xFE83 - _0xEEE5.t
if _0x9D55 > 0.05 then
_0xEEE5.acc = _0xEEE5.acc * 0.6 + ((_0x9B7A - _0xEEE5.vel) / _0x9D55) * 0.4
_0xEEE5.vel = _0x9B7A
_0xEEE5.t = _0xFE83
end
local _0x05EC = _0xEEE5.acc
if _0x05EC.Magnitude > 40 then _0x05EC = _0x05EC.Unit * 40 end
local _0x73CD = math.clamp(_0x3AB1 / 18, 0, _0x644F.LEAD_MAX)
local _0x2C43 = _0x9B7A * _0x73CD + _0x05EC * (0.5 * _0x73CD * _0x73CD)
if _0x2C43.Magnitude > 7 then _0x2C43 = _0x2C43.Unit * 7 end
local _0xED15 = _0x99EC + _0x2C43
local _0x1D67 = math.min(_0xFE83 - _0x04F4.lastSmooth, 0.1)
_0x04F4.lastSmooth = _0xFE83
if not _0x04F4.smooth or _0x04F4.lastTr ~= _0xDC84 then
_0x04F4.smooth = _0xED15
else
_0x04F4.smooth = _0x04F4.smooth:Lerp(_0xED15, math.clamp((_0x644F.ASSIST_POWER * 0.1) * _0x1D67, 0, 1))
end
_0x04F4.lastTr = _0xDC84
_0x919F(_0x04F4.smooth,"assist")
endlocal _0x3B06 = {heldAt = 0, smooth = nil, lastTr = nil, lastT = 0}
local function _0xB4A7() _0x3B06.smooth = nil; _0x3B06.lastTr = nil; _0x3B06.lastDir = nil; _0x3B06.hist = nil; _0x3B06.histTr = nil; _0x3B06.lastLook = nil endlocal function _0x4F72(_0xDC84, _0xFE83, _0x1FA4)
_0x1FA4 = _0x1FA4 or _0x3B06
local _0x4F98, _0x9753 = 0, 0local _0xC158 = _0xDC84.CFrame.LookVector
local _0x9BCC = Vector3.new(_0xC158.X, 0, _0xC158.Z)
if _0x9BCC.Magnitude > 0.01 then
_0x9BCC = _0x9BCC.Unit
if _0x1FA4.lastLook and _0x1FA4.lastLookT then
local _0x9CC5 = math.clamp(_0x9BCC:Dot(_0x1FA4.lastLook), -1, 1)
_0x4F98 = math.acos(_0x9CC5) / math.max(_0xFE83 - _0x1FA4.lastLookT, 1 / 120)
end
_0x1FA4.lastLook = _0x9BCC
_0x1FA4.lastLookT = _0xFE83
endlocal _0x5342 = _0xDC84.AssemblyLinearVelocity
local _0xA671 = Vector3.new(_0x5342.X, 0, _0x5342.Z)
if _0xA671.Magnitude > 2 then
if _0x1FA4.lastDir and _0x1FA4.lastDirT then
local _0x9CC5 = math.clamp(_0xA671.Unit:Dot(_0x1FA4.lastDir), -1, 1)
_0x9753 = math.acos(_0x9CC5) / math.max(_0xFE83 - _0x1FA4.lastDirT, 1 / 120)
end
_0x1FA4.lastDir = _0xA671.Unit
_0x1FA4.lastDirT = _0xFE83
else
_0x1FA4.lastDir = nil
endreturn math.max(_0x4F98, _0x9753, math.abs(_0xDC84.AssemblyAngularVelocity.Y))
endlocal function _0x0F8B(_0xDC84, _0xFE83, _0x1FA4)
_0x1FA4 = _0x1FA4 or _0x3B06
if _0x1FA4.histTr ~= _0xDC84 or not _0x1FA4.hist then _0x1FA4.hist = {}; _0x1FA4.histTr = _0xDC84 end
local _0xAC85 = _0x1FA4.hist
_0xAC85[#_0xAC85 + 1] = {_0xEA42 = _0xFE83, _0x073B = _0xDC84.Position}
while #_0xAC85 > 2 and _0xFE83 - _0xAC85[1].t > 0.25 do table.remove(_0xAC85, 1) end
local _0x4DBB, _0x13DE = _0xAC85[1], _0xAC85[#_0xAC85]
local _0x9D55 = _0x13DE.t - _0x4DBB.t
if _0x9D55 < 0.04 then return Vector3.zero end
local _0xA671 = (_0x13DE.p - _0x4DBB.p) / _0x9D55
return Vector3.new(_0xA671.X, 0, _0xA671.Z)
end
local function _0x7490(_0x722C, _0xD6D9, _0x37D8, _0xFE83)if _0xEEAC() then _0x3B06.heldAt = _0xFE83; _0xB4A7(); _0xDCFB(); return endif _0x644F.RELEASE_DELAY > 0 and _0xFE83 - _0x3B06.heldAt < _0x644F.RELEASE_DELAY then _0xDCFB(); return end
local _0xDC84 = _0x3A67(_0x37D8)
if not _0xDC84 then _0xB4A7(); _0xDCFB(); return end
local _0x2F95, _0x16DD = _0x37D8.Position, _0xDC84.Position
local _0x3AB1 = Vector3.new(_0x16DD.X - _0x2F95.X, 0, _0x16DD.Z - _0x2F95.Z).Magnitude
local _0x9B7A = _0x0F8B(_0xDC84, _0xFE83)
local _0x8430 = _0x4F72(_0xDC84, _0xFE83) > _0x644F.FAST_TURNif _0x3AB1 <= _0x644F.GRAB_RANGE + (_0x8430 and 4 or 0) then
_0xF15F(_0xDC84.Parent, _0xDC84, _0x722C, _0x37D8, _0x8430 and _0x644F.FAST_GRAB_CD or nil, _0x8430)
end
if _0x3AB1 <= 1.3 then _0xDCFB(); return endlocal _0x59EA, _0x1BE7 = _0x9449(_0x2F95, _0xDC84, math.max(_0xD6D9.WalkSpeed, 10), _0x9B7A)
local _0xA581 = math.min(_0xFE83 - _0x3B06.lastT, 0.1)
_0x3B06.lastT = _0xFE83
if _0x8430 or _0x1BE7 or not _0x3B06.smooth or _0x3B06.lastTr ~= _0xDC84 then
_0x3B06.smooth = _0x59EAelse
_0x3B06.smooth = _0x3B06.smooth:Lerp(_0x59EA, math.clamp(9 * _0xA581, 0, 1))end
_0x3B06.lastTr = _0xDC84
_0x919F(_0x3B06.smooth,"grab")
endlocal _0x0702 = {smooth = nil, lastTr = nil, lastT = 0, holding = false}
local function _0xE15F()
_0x0702.smooth = nil; _0x0702.lastTr = nil; _0x0702.holding = false
_0x0702.hist = nil; _0x0702.histTr = nil; _0x0702.lastDir = nil; _0x0702.lastLook = nil
_0x0702.prevVel = nil; _0x0702.prevT = nil; _0x0702.acc = nil
end
local function _0x645A() if _0xC6CF.owner =="track"then _0xDCFB() end end
local function _0x9974(_0x37D8)
local _0xB727 = {}
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B ~= _0x59E2 and not _0x35B9(_0x073B) then
local _0xDC84 = _0xC5D0(_0x073B.Character)
if _0xDC84 then _0xB727[#_0xB727 + 1] = {Dist = (_0xDC84.Position - _0x37D8.Position).Magnitude, Root = _0xDC84} end
end
end
return _0xB727
end
local function _0x9C9D(_0x37D8)
local _0x8B5C = #_0x16CD.locked > 0
local _0x7765, _0xEB9E = nil, _0x8B5C and math.huge or _0x644F.MATCH_RANGE
local function _0xA99F(_0x073B)
local _0xDC84 = _0xC5D0(_0x073B.Character)
if not _0xDC84 or _0xDC84.Anchored then return end
if not _0x8B5C and math.abs(_0xDC84.Position.Y - _0x37D8.Position.Y) > 12 then return end
local _0xC343 = (_0xDC84.Position - _0x37D8.Position).Magnitude
if _0xC343 < _0xEB9E then _0xEB9E = _0xC343; _0x7765 = _0xDC84 end
end
if _0x8B5C then
for _0xE3E0, _0xF1F5 in ipairs(_0x16CD.locked) do
local _0x073B = _0x22FD:FindFirstChild(_0xF1F5)
if _0x073B then _0xA99F(_0x073B) end
end
else
for _0xE3E0, _0x073B in ipairs(_0x22FD:GetPlayers()) do
if _0x073B ~= _0x59E2 and not _0x35B9(_0x073B) and not _0xD2A8(_0x073B) then _0xA99F(_0x073B) end
end
end
return _0x7765
end
local function _0x8270(_0x722C, _0xD6D9, _0x37D8, _0xFE83)if _0xEEAC() then _0xE15F(); _0x645A(); return end
local _0xDC84 = _0x9C9D(_0x37D8)
if not _0xDC84 then _0xE15F(); _0x645A(); return end
local _0x2F95, _0x16DD = _0x37D8.Position, _0xDC84.Position
local _0x3AB1 = Vector3.new(_0x16DD.X - _0x2F95.X, 0, _0x16DD.Z - _0x2F95.Z).Magnitude
local _0x9B7A = _0x0F8B(_0xDC84, _0xFE83, _0x0702)if _0x9B7A.Magnitude > 80 then _0x9B7A = Vector3.zero end
local _0x8430 = _0x4F72(_0xDC84, _0xFE83, _0x0702) > _0x644F.FAST_TURNif _0x3AB1 <= _0x644F.GRAB_RANGE + (_0x8430 and 4 or 0) and not _0x37D8.Anchored and not _0x644F.AUTO_WAIT then
_0xF15F(_0xDC84.Parent, _0xDC84, _0x722C, _0x37D8, _0x8430 and _0x644F.FAST_GRAB_CD or nil, _0x8430)
endlocal _0x3503 = math.min(_0x644F.TRACK_DIST, _0x644F.ASSIST_RANGE)
if _0x0702.holding then
if _0x3AB1 > _0x3503 + _0x644F.RESUME_GAP then _0x0702.holding = false end
elseif _0x3AB1 <= _0x3503 then
_0x0702.holding = true
end
if _0x0702.holding then _0x645A(); return endlocal _0x8247 = _0xFE83 - (_0x0702.prevT or _0xFE83)
if not _0x0702.prevVel or _0x0702.lastTr ~= _0xDC84 or _0x8247 > 0.5 then
_0x0702.acc = Vector3.zero; _0x0702.prevVel = _0x9B7A; _0x0702.prevT = _0xFE83
elseif _0x8247 > 0.05 then
_0x0702.acc = (_0x0702.acc or Vector3.zero) * 0.5 + ((_0x9B7A - _0x0702.prevVel) / _0x8247) * 0.5
_0x0702.prevVel = _0x9B7A; _0x0702.prevT = _0xFE83
end
local _0x05EC = _0x0702.acc or Vector3.zero
if _0x05EC.Magnitude > 40 then _0x05EC = _0x05EC.Unit * 40 endlocal _0x8A19 = math.max(_0xD6D9.WalkSpeed, 10)
local _0x73CD = math.clamp(_0x3AB1 / _0x8A19, 0, _0x644F.LEAD_MAX * 1.5)
local _0x2C43 = _0x9B7A * _0x73CD + _0x05EC * (0.5 * _0x73CD * _0x73CD)
if _0x2C43.Magnitude > 9 then _0x2C43 = _0x2C43.Unit * 9 end
local _0x8EE5 = math.clamp((_0x3AB1 - 3) / 8, 0, 1)local _0xFE80 = _0x16DD + _0x2C43 * _0x8EE5
local _0xA581 = math.min(_0xFE83 - _0x0702.lastT, 0.1)
_0x0702.lastT = _0xFE83
local _0x1BE7 = _0x9B7A.Magnitude < 1.5
if _0x8430 or _0x1BE7 or not _0x0702.smooth or _0x0702.lastTr ~= _0xDC84 then
_0x0702.smooth = _0xFE80else
_0x0702.smooth = _0x0702.smooth:Lerp(_0xFE80, math.clamp((_0x644F.ASSIST_POWER * 0.15) * _0xA581, 0, 1))end
_0x0702.lastTr = _0xDC84
_0x919F(_0x0702.smooth,"track")
endlocal _0xF9B3 = {prevPos = {}, prevT = {}, lastDir = nil}
local function _0xB43D(_0xDC84)
local _0xFE83 = os.clock()
local _0x2A21, _0x59EA = _0xF9B3.prevPos[_0xDC84], _0xF9B3.prevT[_0xDC84]
_0xF9B3.prevPos[_0xDC84] = _0xDC84.Position; _0xF9B3.prevT[_0xDC84] = _0xFE83
if _0x2A21 and _0x59EA and _0xFE83 - _0x59EA > 0 and _0xFE83 - _0x59EA < 0.5 then
return (_0xDC84.Position - _0x2A21) / (_0xFE83 - _0x59EA)
end
return _0xDC84.AssemblyLinearVelocity
end
local _0x5D45 = 0.65local _0xF60D = 24
local _0x4E18 = 0.55local _0x2F93 = 2.5local _0xF881 = 3local _0xD91C = 5local _0x3ECC = 3local _0xE501 = 1.5local _0xBE38 = 3.4local _0xD033 = 0.25local _0x0ECD = 30local _0x8973 = 0.010local _0xA040 = falselocal function _0x5F66()
for _0xE3E0, _0x073B in pairs(_0x51DC:GetPlayers()) do
if _0x073B.Character then
for _0xE3E0, obj in pairs(_0x073B.Character:GetDescendants()) do
if obj:IsA("TextLabel") or obj:IsA("TextBox") then
local _0xB853 = tonumber(obj.Text:match("(%d+%.?%d*)"))
if _0xB853 and _0xB853 <= 60 then return _0xB853 end
end
end
end
end
for _0xE3E0, obj in pairs(workspace:GetDescendants()) do
if obj:IsA("TextLabel") or obj:IsA("TextBox") then
local _0xB853 = tonumb