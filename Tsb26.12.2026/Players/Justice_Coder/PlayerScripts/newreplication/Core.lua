-- ModuleScript: Core
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Core

-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Shared = require(script_Parent.Shared);
local Bench = Shared.Bench;
Shared.script = script_Parent.Assets;

for _, v in ipairs({
    { "Boot", function() -- Line: 8
            require(game.ReplicatedStorage.Info);
            local UserInputService = game:GetService("UserInputService");
            require(game.ReplicatedStorage.Resources.EmitModule).init();

            if not shared.virtualcursor then
                local GamepadService = game:GetService("GamepadService");

                function shared.virtualcursor(p1, p2) -- Line: 20
                    -- upvalues: UserInputService (copy), GamepadService (copy)
                    if not p1 or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                        if p1 then
                            local SelectedObject = game:GetService("GuiService").SelectedObject;

                            if SelectedObject and SelectedObject:GetAttribute("GameTopbarKeepFocus") then
                                return;
                            end;

                            GamepadService:EnableGamepadCursor(p2);

                            return;
                        end;

                        GamepadService:DisableGamepadCursor();
                    end;
                end;
            end;

            local u3 = { "rbxassetid://128266708335736", "rbxassetid://98480479919802", "rbxassetid://83688076191030", "rbxassetid://85568483940067", "rbxassetid://75629359313261", "rbxassetid://140499400846349", "rbxassetid://82852810153524", "rbxassetid://106430030274684", "rbxassetid://110660205183796", "rbxassetid://86978776191540", "rbxassetid://105073357413530", "rbxassetid://81419067295210", "rbxassetid://94316417025910", "rbxassetid://136059769446133", "rbxassetid://134139923878710", "rbxassetid://122810312782521", "rbxassetid://88817086365029", "rbxassetid://117939222804823", "rbxassetid://117473392186257", "rbxassetid://71492104699033", "rbxassetid://118054504721332" };
            task.defer(function() -- Line: 59, Name: preloadFrames
                -- upvalues: u3 (copy)
                local Emotes = game.Players.LocalPlayer.PlayerGui:WaitForChild("Emotes");

                for _, v in ipairs(u3) do
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.Image = v;
                    ImageLabel.Size = UDim2.new(0.001, 0, 0.001, 0);
                    ImageLabel.Parent = Emotes;
                    game.Debris:AddItem(ImageLabel, 3);
                end;
            end);
            local CollectionService = game:GetService("CollectionService");

            local function getHighestModelAncestor(p4, p5) -- Line: 75
                local Parent = p4.Parent;
                local v6 = nil;

                while Parent and Parent ~= game do
                    if Parent:IsA("Model") then
                        v6 = Parent;
                    end;

                    if Parent == p5 then
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                return v6;
            end;

            local function attributesToHighlights(p7) -- Line: 93
                -- upvalues: CollectionService (copy), getHighestModelAncestor (copy)
                local v8 = { p7 };
                local v9 = 0;

                for _, descendant in ipairs(p7:GetDescendants()) do
                    table.insert(v8, descendant);
                end;

                for _, v in ipairs(v8) do
                    if v:GetAttribute("Highlight_FillColor") ~= nil then
                        local Highlight = Instance.new("Highlight");
                        Highlight.Enabled = v:GetAttribute("Highlight_Enabled");
                        Highlight.FillColor = v:GetAttribute("Highlight_FillColor");
                        Highlight.FillTransparency = v:GetAttribute("Highlight_FillTransparency") or 0.5;
                        Highlight.OutlineColor = v:GetAttribute("Highlight_OutlineColor");
                        Highlight.OutlineTransparency = v:GetAttribute("Highlight_OutlineTransparency") or 0;
                        local Attribute = v:GetAttribute("Highlight_DepthMode");

                        if Attribute then
                            Highlight.DepthMode = Enum.HighlightDepthMode[Attribute];
                        end;

                        Highlight.Parent = v;
                        v:SetAttribute("Highlight_Enabled", nil);
                        v:SetAttribute("Highlight_Adornee", nil);
                        v:SetAttribute("Highlight_FillColor", nil);
                        v:SetAttribute("Highlight_FillTransparency", nil);
                        v:SetAttribute("Highlight_OutlineColor", nil);
                        v:SetAttribute("Highlight_OutlineTransparency", nil);
                        v:SetAttribute("Highlight_DepthMode", nil);
                        v9 = v9 + 1;
                    end;
                end;

                if CollectionService:HasTag(p7, "ContainsHighlight") then
                    CollectionService:RemoveTag(p7, "ContainsHighlight");
                end;

                local v10 = getHighestModelAncestor(p7, workspace);

                if v10 and CollectionService:HasTag(v10, "ContainsHighlight") then
                    local v11 = false;

                    for _, descendant in ipairs(v10:GetDescendants()) do
                        if descendant:GetAttribute("Highlight_FillColor") ~= nil then
                            v11 = true;
                            break;
                        end;
                    end;

                    if not v11 then
                        CollectionService:RemoveTag(v10, "ContainsHighlight");
                    end;
                end;

                return v9;
            end;

            shared.ath = attributesToHighlights;
            CollectionService:GetInstanceAddedSignal("ContainsHighlight"):Connect(function(p12) -- Line: 155, Name: restore
                -- upvalues: attributesToHighlights (copy)
                if p12:IsDescendantOf(game.Workspace.Thrown) then
                    attributesToHighlights(p12);
                end;
            end);

            for _, v in pairs(CollectionService:GetTagged("ContainsHighlight")) do
                if v:IsDescendantOf(game.Workspace.Thrown) then
                    attributesToHighlights(v);
                end;
            end;

            return true;
        end },
    { "C01_CoreState", function() -- Line: 170
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local LocalPlayer = game.Players.LocalPlayer;

            local function crepwarn(p13) -- Line: 181
            end;

            local v14 = game:service("CollectionService");
            local v15 = game:service("TweenService");
            game:GetService("PhysicsService");
            local Info = require(game.ReplicatedStorage.Info);
            local Util = require(game.ReplicatedStorage.Util);
            local _ = game.SoundService;
            local Players = game:GetService("Players");
            local Debris = game:GetService("Debris");
            local MeshFlipbooks = require(game.ReplicatedStorage.MeshFlipbooks);
            task.delay(0.35, function() -- Line: 199
                -- upvalues: Shared2 (copy)
                Shared2.originallibrary = require(game.ReplicatedStorage.library);
            end);
            local Cutscenes = game.ReplicatedStorage.Cutscenes;
            local Random_new_ret = Random.new();
            local TweenService = game:GetService("TweenService");
            local v19 = setmetatable({}, {
                __index = function(p16, p17) -- Line: 218, Name: __index
                    local v18 = nil;

                    for _, child in pairs(game.ReplicatedStorage.Emotes.VFX.VfxMods:GetChildren()) do
                        if child:IsA("ModuleScript") and child.Name == p17 then
                            v18 = child;
                        end;
                    end;

                    if v18 then
                        p16[p17] = require(v18);

                        return p16[p17];
                    end;
                end
            });
            Shared2.plr = LocalPlayer;
            Shared2.cs = v14;
            Shared2.ts = v15;
            Shared2.afterimagecache = {};
            Shared2.gameinfo = Info;
            Shared2.Util = Util;
            Shared2.players = Players;
            Shared2.debris = Debris;
            Shared2.MeshFlipbooks = MeshFlipbooks;
            Shared2.restorations = {};
            Shared2.cutscenes = Cutscenes;
            Shared2.photonDiveSwordScaleStates = {};
            Shared2.RNG = Random_new_ret;
            Shared2.TS = TweenService;
            Shared2.vfxmods = v19;

            return true;
        end },
    { "C02_CullingAndVfxQuality", function() -- Line: 250
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;

            function shared.OnScreen(p20) -- Line: 254
                if typeof(p20) ~= "Vector3" then
                    if not game:GetService("RunService"):IsStudio() then
                        return;
                    end;

                    local v21 = "wrong type for onscreen check : " .. typeof(p20);
                    assert(v21);
                end;

                local _, v22 = game.Workspace.CurrentCamera:WorldToScreenPoint(p20);

                return v22;
            end;

            local u23 = {
                [2] = 200,
                [3] = 175,
                [4] = 150,
                [5] = 125,
                [6] = 100
            };
            local u24 = 200;

            local function refreshskip() -- Line: 270
                -- upvalues: u24 (ref), plr (copy), u23 (copy)
                u24 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and (u23[plr:GetAttribute("S_OffscreenFX")] or 200) or 200;
            end;

            u24 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and (u23[plr:GetAttribute("S_OffscreenFX")] or 200) or 200;
            plr:GetAttributeChangedSignal("S_OffscreenFX"):Connect(refreshskip);
            plr:GetAttributeChangedSignal("S_FastMode"):Connect(refreshskip);
            plr:GetAttributeChangedSignal("S_PotatoMode"):Connect(refreshskip);
            shared.cull = {};

            function shared.cull.visible(p25, p26) -- Line: 279
                if typeof(p25) ~= "Vector3" then
                    return true;
                end;

                local workspace_CurrentCamera = workspace.CurrentCamera;

                if not workspace_CurrentCamera then
                    return true;
                end;

                if not p26 or p26 <= 0 then
                    local _, v27 = workspace_CurrentCamera:WorldToViewportPoint(p25);

                    return v27;
                end;

                local v28 = workspace_CurrentCamera.CFrame:PointToObjectSpace(p25);
                local v29 = -v28.Z;

                if v29 + p26 <= 0 then
                    return false;
                end;

                if v29 <= p26 then
                    return true;
                end;

                local ViewportSize = workspace_CurrentCamera.ViewportSize;

                if ViewportSize.Y <= 0 then
                    return true;
                end;

                local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView * 0.5);
                local v30 = (v29 + p26) * math.tan(math_rad_ret);
                local v31;

                if math.abs(v28.X) <= v30 * ViewportSize.X / ViewportSize.Y + p26 then
                    v31 = math.abs(v28.Y) <= v30 + p26;
                else
                    v31 = false;
                end;

                return v31;
            end;

            function shared.cull.work(p32, p33) -- Line: 296
                -- upvalues: u24 (ref)
                if typeof(p32) ~= "Vector3" then
                    return true;
                end;

                local workspace_CurrentCamera = workspace.CurrentCamera;

                if not workspace_CurrentCamera then
                    return true;
                end;

                local v34 = workspace_CurrentCamera.CFrame.Position - p32;

                return v34:Dot(v34) <= (u24 + (p33 or 0)) ^ 2 and true or shared.cull.visible(p32, p33);
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line: 306
                -- upvalues: workspace_CurrentCamera (ref)
                workspace_CurrentCamera = workspace.CurrentCamera;
            end);
            local v35 = tonumber(plr:GetAttribute("S_VFXScale")) or 1;
            Shared2.vfxscale = math.clamp(v35, 0.1, 1);
            Shared2.vfxdensity = 1;
            local u36 = setmetatable({}, {
                __mode = "k"
            });

            local function vfxrate(p37) -- Line: 313
                -- upvalues: u36 (copy), Shared2 (copy)
                local Attribute = p37:GetAttribute("vfxrate");

                if Attribute == false then
                    return;
                end;

                if Attribute and p37.Rate ~= p37:GetAttribute("vfxratevalue") then
                    u36[p37] = nil;
                    p37:SetAttribute("vfxrate", false);
                    p37:SetAttribute("vfxratevalue", nil);

                    return;
                end;

                u36[p37] = true;
                local v38 = Shared2.vfxscale * Shared2.vfxdensity;
                local v39 = Attribute or p37.Rate;

                if v38 == 1 then
                    if p37:GetAttribute("vfxrate") then
                        p37.Rate = v39;
                        p37:SetAttribute("vfxrate", nil);
                        p37:SetAttribute("vfxratevalue", nil);
                    end;
                elseif math.abs(p37.Rate - v39 * v38) > math.max(1e-6, v39 * v38 * 1e-6) then
                    p37.Rate = v39 * v38;
                    p37:SetAttribute("vfxrate", v39);
                    p37:SetAttribute("vfxratevalue", p37.Rate);
                end;
            end;

            shared.vfxrate = vfxrate;

            local function vfxquality() -- Line: 338
                -- upvalues: Shared2 (copy), plr (copy), u36 (copy), vfxrate (copy)
                Shared2.vfxdensity = plr:GetAttribute("S_PotatoMode") and 0.5 or (plr:GetAttribute("S_FastMode") and 0.75 or 1);

                for i in pairs(u36) do
                    if i:IsDescendantOf(workspace) then
                        vfxrate(i);
                    else
                        u36[i] = nil;
                    end;
                end;
            end;

            vfxquality();
            plr:GetAttributeChangedSignal("S_PotatoMode"):Connect(vfxquality);
            plr:GetAttributeChangedSignal("S_FastMode"):Connect(vfxquality);
            task.spawn(function() -- Line: 352
                -- upvalues: vfxrate (copy)
                for i, descendant in ipairs(workspace:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant:IsDescendantOf(workspace) then
                        vfxrate(descendant);
                    end;

                    if i % 500 == 0 then
                        task.wait();
                    end;
                end;
            end);
            local Destruction = require(game.ReplicatedStorage.Destruction);

            local function rideEmit(p40, p41) -- Line: 359
                -- upvalues: Destruction (copy)
                local Parent = p40.Parent;

                if not (Parent and (not p40.LockedToPart or p40:GetAttribute("RideLocked"))) or Parent:IsDescendantOf(workspace.CurrentCamera) then
                    return false;
                end;

                local v42 = Parent:IsA("Bone") and Parent.TransformedWorldCFrame or Parent:IsA("Attachment") and Parent.WorldCFrame;

                if not v42 then
                    if Parent:IsA("BasePart") then
                        v42 = Parent.CFrame or nil;
                    else
                        v42 = nil;
                    end;
                end;

                if not v42 then
                    return false;
                end;

                local v43, v44 = Destruction.RidePart(v42.Position);

                if not (v43 and v44) then
                    return false;
                end;

                local v45;

                if Parent:IsA("BasePart") then
                    v45 = Instance.new("Part");
                    v45.Name = "RideBurst";
                    v45.Transparency = 1;
                    v45.CanCollide = false;
                    v45.CanQuery = false;
                    v45.CanTouch = false;
                    v45.Massless = true;
                    v45.Size = Parent.Size;
                    v45.CFrame = v42;
                    v45:SetAttribute("RideOwn", true);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v43;
                    Weld.Part1 = v45;
                    Weld.C0 = v44:Inverse() * v42;
                    Weld.Parent = v45;
                    v45.Parent = workspace.Thrown;
                else
                    v45 = Instance.new("Attachment");
                    v45.Name = "RideBurst";
                    v45.CFrame = v44:Inverse() * v42;
                    v45.Parent = v43;
                end;

                local v46 = p40:Clone();
                v46.Enabled = false;
                v46.LockedToPart = true;
                v46.Parent = v45;
                v46:Emit(p41 == nil and 16 or (tonumber(p41) or 16));
                task.delay(v46.Lifetime.Max / math.max(v46.TimeScale, 0.01) + 0.5, v45.Destroy, v45);

                return true;
            end;

            local u47 = 0;
            local u48 = 0;

            local function smartEmit(p49, p50, ...) -- Line: 406
                -- upvalues: Shared2 (copy), plr (copy), u48 (ref), u47 (ref), rideEmit (copy)
                if typeof(p49) == "Instance" and (p49:IsA("ParticleEmitter") and (Shared2.vfxdensity < 1 or Shared2.vfxscale < 1)) then
                    local v51 = p50 == nil and 16 or tonumber(p50);

                    if v51 and v51 > 0 then
                        local math_floor_ret = math.floor(v51 * Shared2.vfxdensity + 0.5);
                        p50 = math.max(1, math_floor_ret);
                    end;
                end;

                if Shared2.vfxdensity < 1 and (typeof(p49) == "Instance" and (p49:IsA("ParticleEmitter") and (type(p50) == "number" and p50 > 0))) then
                    local string_lower_ret = string.lower(p49.Name);

                    if string.find(string_lower_ret, "smoke", 1, true) or string.find(string_lower_ret, "dust", 1, true) then
                        local Parent = p49.Parent;
                        local v52;

                        if Parent then
                            v52 = Parent:IsA("Attachment") and Parent.WorldPosition or Parent:IsA("BasePart") and Parent.Position;
                        else
                            v52 = Parent;
                        end;

                        local Character = plr.Character;

                        if Character then
                            Character = Character.PrimaryPart;
                        end;

                        if v52 and (Character and (v52 - Character.Position).Magnitude > 60) then
                            local os_clock_ret = os.clock();

                            if os_clock_ret - u48 >= 0.1 then
                                u48 = os_clock_ret;
                                u47 = 0;
                            end;

                            local v53 = plr:GetAttribute("S_PotatoMode") and 80 or 160;
                            local math_max_ret = math.max(v53 - u47, 0);
                            p50 = math.min(p50, math_max_ret);
                            u47 = u47 + p50;
                        end;
                    end;
                end;

                if typeof(p49) == "Instance" and (p49:IsA("ParticleEmitter") and rideEmit(p49, p50)) then
                    return;
                end;

                p49:Emit(p50, ...);
            end;

            shared.smartEmit = smartEmit;
            Shared2.vfxrate = vfxrate;
            Shared2.vfxquality = vfxquality;
            Shared2.smartEmit = smartEmit;

            return true;
        end },
    { "C03_PhotonDiveSwordScale", function() -- Line: 448
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local photonDiveSwordScaleStates = Shared2.photonDiveSwordScaleStates;

            function Shared2.clearPhotonDiveSwordScale(p54, p55) -- Line: 452
                -- upvalues: photonDiveSwordScaleStates (copy)
                local u56 = photonDiveSwordScaleStates[p54];

                if not u56 then
                    return;
                end;

                photonDiveSwordScaleStates[p54] = nil;

                if u56.scaleConn then
                    u56.scaleConn:Disconnect();
                end;

                if u56.tween then
                    u56.tween:Cancel();
                end;

                if u56.model and u56.model.Parent then
                    pcall(function() -- Line: 466
                        -- upvalues: u56 (copy)
                        u56.model:ScaleTo(1);
                    end);

                    if u56.sword and (u56.sword.Parent == u56.model and (u56.originalParent and u56.originalParent.Parent)) then
                        pcall(function() -- Line: 470
                            -- upvalues: u56 (copy)
                            u56.sword.Parent = u56.originalParent;
                        end);
                    end;

                    u56.model:Destroy();
                end;

                if u56.sword and (u56.sword.Parent and u56.baseSize) then
                    pcall(function() -- Line: 477
                        -- upvalues: u56 (copy)
                        u56.sword.Size = u56.baseSize;
                    end);
                end;
            end;

            return true;
        end },
    { "C04_AntiTamperWords", function() -- Line: 488
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            Shared2.random_words = { "apple", "banana", "cherry", "Fallen", "date", "elderberry", "fig", "Parts", "grape", "honeydew", "kiwi", "lemon", "Destroy", "mango", "nectarine", "orange", "Height", "Infinite", "papaya", "quince", "raspberry", "strawberry", "tangerine", "ugli", "Baseplate", "vanilla", "watermelon", "xigua", "yellow", "zucchini", "avocado", "blueberry", "coconut", "dragonfruit", "eggplant", "feijoa", "guava", "huckleberry", "imbe", "jackfruit", "kumquat", "lime", "mulberry", "nectar", "olive", "plum", "quandong", "rambutan", "sapodilla", "tomato", "ugni", "voavanga", "wolfberry", "xylocarp", "yuzu", "zinfandel" };

            function Shared2.rrrrr(p57, p58) -- Line: 549
                local v59 = {};

                for _, v in pairs(p57) do
                    table.insert(v59, v[1][v[2]]);
                end;

                if p58 then
                    return table.concat(v59, "");
                end;

                return workspace[table.concat(v59, "")], table.concat(v59, "");
            end;

            function Shared2.ffc(p60, p61) -- Line: 557
                return p60:FindFirstChild(p61);
            end;

            return true;
        end },
    { "C05_LegacyAndWind", function() -- Line: 568
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;
            local LegacyReplication = game.ReplicatedStorage.Resources.LegacyReplication;
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, workspace.Live };
            local Debris = game:GetService("Debris");
            local u62 = game:GetService("UserInputService").PreferredInput == Enum.PreferredInput.Touch;

            local function wind() -- Line: 601
                -- upvalues: u62 (copy), plr (copy), Shared2 (copy), LegacyReplication (copy)
                if u62 then
                    return;
                end;

                if plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode") then
                    if Shared2.WindShake then
                        Shared2.WindShake:Pause();
                    end;
                else
                    if Shared2.WindShake then
                        Shared2.WindShake:Resume();

                        return;
                    end;

                    Shared2.WindShake = require(LegacyReplication.WindShake);
                    Shared2.WindShake:SetDefaultSettings({
                        WindSpeed = 25,
                        WindDirection = Vector3.new(1, 0, 0.3),
                        WindPower = 0.4
                    });
                    Shared2.WindShake:Init();
                end;
            end;

            wind();
            Shared2.legacy = LegacyReplication;
            Shared2.BasicParams = RaycastParams_new_ret;
            Shared2.Debris = Debris;
            Shared2.flydirs = {
                Idle = { Vector3.new(0, 0, 0), "Idle", 17124061663 },
                Go = { Vector3.new(0, 0, -1), "Go", 17124063826 },
                Back = { Vector3.new(0, 0, 1), "Back", 17124067635 },
                Right = { Vector3.new(1, 0, 0), "Right", 17124084462 },
                Left = { Vector3.new(-1, 0, 0), "Left", 17124083290 },
                AD_Right = { Vector3.new(1, 0, -1), "AD_Right", 17124107396 },
                AD_Left = { Vector3.new(-1, 0, -1), "AD_Left", 17124105294 },
                AA_Right = { Vector3.new(1, 0, 1), "AA_Right", 17124112547 },
                AA_Left = { Vector3.new(-1, 0, 1), "AA_Left", 17124110332 }
            };
            Shared2.wind = wind;

            return true;
        end },
    { "C06_RandomAndMeshFxHelpers", function() -- Line: 628
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local Random_new_ret = Random.new();
            Shared2.rng = Random_new_ret;

            function Shared2.rnum(p63, p64, p65, p66) -- Line: 633
                -- upvalues: Random_new_ret (copy)
                local v67 = p66 or Random_new_ret;

                if not p64 and p63 then
                    p64 = p63;
                    p63 = 1;
                end;

                if not (p64 or p63) then
                    p63 = 0;
                    p64 = 1;
                end;

                if p65 then
                    return v67:NextInteger(p63, p64);
                end;

                return v67:NextNumber(p63, p64);
            end;

            function Shared2._meshFxNumber(p68, p69, p70, p71, p72) -- Line: 651
                local v73;

                if type(p68) == "table" then
                    v73 = rawget(p68, p69) or nil;
                else
                    v73 = nil;
                end;

                local v74 = tonumber(v73);

                if v74 then
                    if v74 == v74 then
                        p70 = v74;
                    end;
                end;

                if p71 == nil then
                    p71 = p70;
                elseif p70 >= p71 then
                    p71 = p70;
                end;

                if p72 == nil then
                    p72 = p71;
                elseif p72 >= p71 then
                    p72 = p71;
                end;

                return p72;
            end;

            function Shared2._meshFxRange(p75, p76, p77, p78, p79, p80, p81) -- Line: 666
                local v82;

                if type(p75) == "table" then
                    v82 = rawget(p75, p76) or nil;
                else
                    v82 = nil;
                end;

                local v83 = tonumber(v82);

                if v83 then
                    if v83 == v83 then
                        p78 = v83;
                    end;
                end;

                if p80 ~= nil then
                    if p78 < p80 then
                        p78 = p80;
                    end;
                end;

                if p81 ~= nil then
                    if p81 < p78 then
                        p78 = p81;
                    end;
                end;

                local v84;

                if type(p75) == "table" then
                    v84 = rawget(p75, p77) or nil;
                else
                    v84 = nil;
                end;

                local v85 = tonumber(v84);

                if v85 then
                    if v85 == v85 then
                        p79 = v85;
                    end;
                end;

                if p80 == nil then
                    p80 = p79;
                elseif p79 >= p80 then
                    p80 = p79;
                end;

                if p81 == nil then
                    p81 = p80;
                elseif p81 >= p80 then
                    p81 = p80;
                end;

                if p81 >= p78 then
                    local v86 = p78;
                    p78 = p81;
                    p81 = v86;
                end;

                return p81, p78;
            end;

            function Shared2._meshFxIntRange(p87, p88, p89, p90, p91, p92, p93) -- Line: 675
                local v94;

                if type(p87) == "table" then
                    v94 = rawget(p87, p88) or nil;
                else
                    v94 = nil;
                end;

                local v95 = tonumber(v94);

                if v95 then
                    if v95 == v95 then
                        p90 = v95;
                    end;
                end;

                if p92 ~= nil then
                    if p90 < p92 then
                        p90 = p92;
                    end;
                end;

                if p93 ~= nil then
                    if p93 < p90 then
                        p90 = p93;
                    end;
                end;

                local v96;

                if type(p87) == "table" then
                    v96 = rawget(p87, p89) or nil;
                else
                    v96 = nil;
                end;

                local v97 = tonumber(v96);

                if v97 then
                    if v97 == v97 then
                        p91 = v97;
                    end;
                end;

                if p92 == nil then
                    p92 = p91;
                elseif p91 >= p92 then
                    p92 = p91;
                end;

                if p93 == nil then
                    p93 = p92;
                elseif p93 >= p92 then
                    p93 = p92;
                end;

                if p93 >= p90 then
                    local v98 = p90;
                    p90 = p93;
                    p93 = v98;
                end;

                local math_floor_ret = math.floor(p93 + 0.5);
                local math_floor_ret2 = math.floor(p90 + 0.5);

                if math_floor_ret2 >= math_floor_ret then
                    local v99 = math_floor_ret;
                    math_floor_ret = math_floor_ret2;
                    math_floor_ret2 = v99;
                end;

                return math_floor_ret2, math_floor_ret;
            end;

            function Shared2._meshFxColor(p100, p101, p102) -- Line: 685
                local v103;

                if type(p100) == "table" then
                    v103 = rawget(p100, p101) or nil;
                else
                    v103 = nil;
                end;

                if typeof(v103) == "Color3" then
                    return v103;
                end;

                if typeof(v103) ~= "Vector3" then
                    return p102;
                end;

                local Color3_fromRGB = Color3.fromRGB;
                local math_floor_ret = math.floor(v103.X + 0.5);
                local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
                local math_floor_ret2 = math.floor(v103.Y + 0.5);
                local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 255);
                local math_floor_ret3 = math.floor(v103.Z + 0.5);

                return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(math_floor_ret3, 0, 255)));
            end;

            return true;
        end },
    { "C07_LagCleanAndThrownWatcher", function() -- Line: 728
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;
            local ts = Shared2.ts;
            local random_words = Shared2.random_words;
            local rrrrr = Shared2.rrrrr;
            local ffc = Shared2.ffc;
            local u104 = {};
            task.spawn(function() -- Line: 737
                -- upvalues: u104 (copy)
                while task.wait(1) do
                    local v105 = tick();

                    for i, v in pairs(u104) do
                        if not i.Parent or v105 - v >= 15 then
                            u104[i] = nil;

                            if i.Parent then
                                i:Destroy();
                            end;
                        end;
                    end;
                end;
            end);
            local v107 = workspace.Terrain.ChildAdded:Connect(function(p106) -- Line: 749
                -- upvalues: u104 (copy)
                task.wait();

                if p106:GetAttribute("ExemptAtt") then
                    return;
                end;

                if p106.Name == "SmokeBack" or p106:IsA("Attachment") then
                    u104[p106] = tick();
                end;
            end);

            local function throwStamp(p108) -- Line: 761
                for _, v in p108:IsA("BasePart") and { p108 } or p108:GetDescendants() do
                    if v:IsA("BasePart") and v:GetAttribute("RideServer") then
                        local v109, v110 = require(game.ReplicatedStorage.Destruction).RidePart(v.Position);
                        local v111 = v109 and v109.Parent and v109.Parent:GetAttribute("CarS");

                        if v111 ~= nil and v110 then
                            v:SetAttribute("RideCarS", v111);
                            v:SetAttribute("RideLocal", v110:ToObjectSpace(v.CFrame));
                        end;
                    end;
                end;
            end;

            local v130 = workspace.Thrown.ChildAdded:Connect(function(p112) -- Line: 775
                -- upvalues: rrrrr (copy), random_words (copy), plr (copy), u104 (copy), throwStamp (copy), ts (copy), ffc (copy)
                task.wait();
                local v113 = rrrrr({
                    { random_words, 4 },
                    { random_words, 8 },
                    { random_words, 13 },
                    { random_words, 17 }
                });

                if math.abs(v113) > 510 then
                    task.delay(math.random(1, 5), function() -- Line: 787
                        -- upvalues: plr (ref)
                        repeat
                            task.wait();
                        until #game.Players:GetPlayers() > 1;

                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://18748398210";
                        local v114 = plr.Character.Humanoid:LoadAnimation(Animation);
                        v114:Play();
                        v114:Stop();
                    end);
                end;

                if p112:IsA("BasePart") then
                    p112:SetAttribute("Spawn", tick());
                end;

                if p112:IsA("Attachment") or p112:IsA("WeldConstraint") then
                    u104[p112] = tick();
                end;

                if p112.Name == "QuickWind" then
                    if p112:GetAttribute("Name") then
                        local v115 = workspace.Live:FindFirstChild(p112:GetAttribute("Name"));
                        local v116 = v115 and v115.PrimaryPart;

                        if v116 then
                            local CFrame2 = v116.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-360, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-360, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-360, 360);
                            p112.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            throwStamp(p112);
                        end;
                    end;

                    ts:Create(p112, TweenInfo.new(p112:GetAttribute("Time") * 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        Size = p112.Size + Vector3.new(15, 4, 15) * p112:GetAttribute("Scale")
                    }):Play();

                    return;
                end;

                if p112.Name ~= "QuickSlashMesh" then
                    if p112.Name:find("AdjustStabby3") then
                        p112.Name = string.sub(p112.Name, 14, #p112.Name);
                        local v117 = workspace.Live:FindFirstChild(p112.Name);
                        local v118 = v117 and v117.PrimaryPart;

                        if v118 then
                            p112:SetPrimaryPartCFrame((v118.CFrame + Vector3.new(0, 5, 0)) * CFrame.new(
                                -0.00016784668,
                                0.0000305175781,
                                -3.15378571,
                                0.000411212444,
                                -0.657321572,
                                -0.753614008,
                                -1.95897822e-8,
                                0.753610671,
                                -0.657323241,
                                1.00000131,
                                0.000268951058,
                                0.000308543444
                            ));
                            throwStamp(p112);

                            return;
                        end;
                    elseif p112.Name:find("AdjustStabby2") then
                        p112.Name = string.sub(p112.Name, 14, #p112.Name);
                        local v119 = workspace.Live:FindFirstChild(p112.Name);
                        local v120 = v119 and v119.PrimaryPart;

                        if v120 then
                            p112:SetPrimaryPartCFrame((v120.CFrame + Vector3.new(0, 5, 0)) * CFrame.new(
                                -0.000198364258,
                                0.0000305175781,
                                -3.15378571,
                                0.000410616398,
                                -0.7406317,
                                -0.671912789,
                                -2.207255e-8,
                                0.671912074,
                                -0.740631104,
                                1.00000143,
                                0.000302284956,
                                0.000274270773
                            ));
                            throwStamp(p112);

                            return;
                        end;
                    elseif p112.Name:find("AdjustStabby1") then
                        p112.Name = string.sub(p112.Name, 14, #p112.Name);
                        local v121 = workspace.Live:FindFirstChild(p112.Name);
                        local v122 = v121 and v121.PrimaryPart;

                        if v122 then
                            p112:SetPrimaryPartCFrame(v122.CFrame * CFrame.new(
                                -0.000228881836,
                                0,
                                -3.15380859,
                                0.000410526991,
                                -0.815318942,
                                -0.579013944,
                                -2.42984068e-8,
                                0.579013169,
                                -0.815318465,
                                1.00000155,
                                0.000332802534,
                                0.000236406922
                            ));
                            throwStamp(p112);

                            return;
                        end;
                    elseif p112.Name:find("AdjustStabby4") then
                        local v123 = ffc(workspace, rrrrr({
                            { random_words, 18 },
                            { random_words, 25 }
                        }, true));

                        if v123 and (v123:IsA("Part") and not plr.Character:FindFirstChild("AtomicEffect#15")) then
                            local Folder = Instance.new("Folder");
                            Folder.Name = "AtomicEffect#15";
                            Folder.Parent = plr.Character;
                            game:GetService("Debris"):AddItem(Folder, 5);
                        end;

                        if rrrrr({
                            { random_words, 4 },
                            { random_words, 8 },
                            { random_words, 13 },
                            { random_words, 17 }
                        }) == -500 and not plr.Character:FindFirstChild("AtomicEffect#15") then
                            local Folder = Instance.new("Folder");
                            Folder.Name = "AtomicEffect#15";
                            Folder.Parent = plr.Character;
                            game:GetService("Debris"):AddItem(Folder, 5);
                        end;

                        p112.Name = string.sub(p112.Name, 14, #p112.Name);
                        local v124 = workspace.Live:FindFirstChild(p112.Name);
                        local v125 = v124 and v124.PrimaryPart;

                        if v125 then
                            p112:SetPrimaryPartCFrame((v125.CFrame + Vector3.new(0, 0, 0)) * CFrame.new(
                                3.63522339,
                                1.28546143,
                                -4.29478073,
                                0.000426799059,
                                -0.920516968,
                                0.390702456,
                                -1.22053878e-9,
                                -0.390702516,
                                -0.920517206,
                                0.99999994,
                                0.000392824411,
                                -0.0001668185
                            ));
                            throwStamp(p112);

                            return;
                        end;
                    else
                        local v126 = p112.Name == "CleaveBruh" and workspace.Live:FindFirstChild(p112:GetAttribute("Name"));

                        if v126 then
                            local PrimaryPart = v126.PrimaryPart;

                            if PrimaryPart and p112.PrimaryPart then
                                local CFrame2 = PrimaryPart.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-360, 360);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-360, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-360, 360);
                                p112:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                throwStamp(p112);
                            end;
                        end;
                    end;

                    return;
                end;

                if p112:GetAttribute("Name") then
                    local v127 = workspace.Live:FindFirstChild(p112:GetAttribute("Name"));
                    local v128 = v127 and v127.PrimaryPart;

                    if v128 then
                        local CFrame2 = v128.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-360, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-360, 360);
                        p112.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        throwStamp(p112);
                    end;
                end;

                local v129 = p112:FindFirstChild("Mesh") or p112:WaitForChild("Mesh", 0.2);

                if not v129 then
                    return;
                end;

                ts:Create(v129, TweenInfo.new(p112:GetAttribute("Time"), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0, 7, 0) * p112:GetAttribute("Scale")
                }):Play();
            end);
            Shared2.laggers = u104;
            Shared2.partcache = {};
            Shared2.terraincon = v107;
            Shared2.throwncon = v130;

            return true;
        end },
    { "C08_SettingsAppliers", function() -- Line: 926
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;
            local cs = Shared2.cs;
            local vfxquality = Shared2.vfxquality;

            local function withcomma(p131) -- Line: 932
                -- upvalues: Shared2 (copy)
                repeat
                    local v132;
                    p131, v132 = string.gsub(p131, "^(-?%d+)(%d%d%d)", "%1,%2");
                    Shared2.g_k = v132;
                until Shared2.g_k == 0;

                return p131;
            end;

            local u133 = setmetatable({}, {
                __mode = "k"
            });
            local u134 = false;
            local u135 = 0;
            local u136 = {};

            local function track(p137) -- Line: 948
                -- upvalues: u133 (copy), Shared2 (copy)
                if not (p137:IsA("ParticleEmitter") and (not u133[p137] and p137:IsDescendantOf(game.ReplicatedStorage))) then
                    return;
                end;

                local v138 = tonumber(p137:GetAttribute("EmitCount"));

                if not v138 then
                    return;
                end;

                local v139 = p137:GetAttribute("vfxcountscale") or 1;
                u133[p137] = Shared2.vfxscale;

                if v139 ~= Shared2.vfxscale then
                    p137:SetAttribute("EmitCount", v138 / v139 * Shared2.vfxscale);
                    local v140;

                    if Shared2.vfxscale == 1 then
                        v140 = nil;
                    else
                        v140 = Shared2.vfxscale or nil;
                    end;

                    p137:SetAttribute("vfxcountscale", v140);
                end;
            end;

            local u141 = false;

            local function scan() -- Line: 960
                -- upvalues: u141 (ref), track (copy)
                if u141 then
                    return;
                end;

                u141 = true;
                game.ReplicatedStorage.DescendantAdded:Connect(track);

                for i, descendant in ipairs(game.ReplicatedStorage:GetDescendants()) do
                    track(descendant);

                    if i % 500 == 0 then
                        task.wait();
                    end;
                end;
            end;

            if Shared2.vfxscale ~= 1 then
                task.spawn(scan);
            end;

            function shared.isVfxApplying() -- Line: 972
                -- upvalues: u134 (ref)
                return u134;
            end;

            function shared.setVfxScale(p142, p143) -- Line: 973
                -- upvalues: Shared2 (copy), u134 (ref), u136 (ref), u135 (ref), vfxquality (copy), scan (copy), u133 (copy)
                local v144 = tonumber(p142) or 1;
                local math_clamp_ret = math.clamp(v144, 0.1, 1);

                if math_clamp_ret == Shared2.vfxscale and not u134 then
                    if p143 then
                        p143();
                    end;

                    return;
                end;

                if p143 then
                    u136[#u136 + 1] = p143;
                end;

                if math_clamp_ret ~= Shared2.vfxscale then
                    Shared2.vfxscale = math_clamp_ret;
                    u135 = u135 + 1;
                    vfxquality();
                end;

                if u134 then
                    return;
                end;

                u134 = true;
                task.spawn(function() -- Line: 987
                    -- upvalues: scan (ref), u135 (ref), u133 (ref), Shared2 (ref), u134 (ref), u136 (ref)
                    scan();

                    while true do
                        local v145 = 0;

                        for i, v in pairs(u133) do
                            if i:IsDescendantOf(game.ReplicatedStorage) then
                                if v ~= Shared2.vfxscale then
                                    local v146 = tonumber(i:GetAttribute("EmitCount"));

                                    if v146 then
                                        i:SetAttribute("EmitCount", v146 / v * Shared2.vfxscale);
                                    end;

                                    local v147;

                                    if Shared2.vfxscale == 1 then
                                        v147 = nil;
                                    else
                                        v147 = Shared2.vfxscale or nil;
                                    end;

                                    i:SetAttribute("vfxcountscale", v147);
                                    u133[i] = Shared2.vfxscale;
                                end;
                            else
                                u133[i] = nil;
                            end;

                            v145 = v145 + 1;

                            if v145 % 500 == 0 then
                                task.wait();
                            end;
                        end;

                        if u135 == u135 then
                            u134 = false;
                            local v148 = u136;
                            u136 = {};

                            for _, v in ipairs(v148) do
                                v();
                            end;

                            return;
                        end;
                    end;
                end);
            end;

            local v149 = {};
            local u150 = 1;

            local function apply(p151) -- Line: 1033
                -- upvalues: plr (copy), u150 (ref)
                if p151 and p151:IsA("Sound") then
                    local Attribute = plr:GetAttribute("S_KillSounds");
                    local v152;

                    if typeof(Attribute) == "number" and Attribute ~= 1 then
                        if Attribute == 2 then
                            v152 = true;
                        else
                            local Character = plr.Character;

                            if Character and Character.Parent then
                                v152 = p151:IsDescendantOf(Character);

                                if Attribute == 3 then
                                    v152 = not v152;
                                elseif Attribute ~= 4 then
                                    v152 = false;
                                end;
                            else
                                v152 = Attribute == 3;
                            end;
                        end;
                    else
                        v152 = false;
                    end;

                    p151.Volume = v152 and 0 or u150;
                end;
            end;

            cs:GetInstanceAddedSignal("killsoundeffect"):Connect(apply);

            function shared.setKillVolume(p153) -- Line: 1040
                -- upvalues: u150 (ref), cs (copy), plr (copy)
                u150 = tonumber(p153) or 1;

                for _, v in pairs(cs:GetTagged("killsoundeffect")) do
                    if v and v:IsA("Sound") then
                        local Attribute = plr:GetAttribute("S_KillSounds");
                        local v154;

                        if typeof(Attribute) == "number" and Attribute ~= 1 then
                            if Attribute == 2 then
                                v154 = true;
                            else
                                local Character = plr.Character;

                                if Character and Character.Parent then
                                    v154 = v:IsDescendantOf(Character);

                                    if Attribute == 3 then
                                        v154 = not v154;
                                    elseif Attribute ~= 4 then
                                        v154 = false;
                                    end;
                                else
                                    v154 = Attribute == 3;
                                end;
                            end;
                        else
                            v154 = false;
                        end;

                        v.Volume = v154 and 0 or u150;
                    end;
                end;
            end;

            plr:GetAttributeChangedSignal("S_KillSounds"):Connect(function() -- Line: 1047
                -- upvalues: cs (copy), plr (copy), u150 (ref)
                for _, v in pairs(cs:GetTagged("killsoundeffect")) do
                    if v and v:IsA("Sound") then
                        local Attribute = plr:GetAttribute("S_KillSounds");
                        local v155;

                        if typeof(Attribute) == "number" and Attribute ~= 1 then
                            if Attribute == 2 then
                                v155 = true;
                            else
                                local Character = plr.Character;

                                if Character and Character.Parent then
                                    v155 = v:IsDescendantOf(Character);

                                    if Attribute == 3 then
                                        v155 = not v155;
                                    elseif Attribute ~= 4 then
                                        v155 = false;
                                    end;
                                else
                                    v155 = Attribute == 3;
                                end;
                            end;
                        else
                            v155 = false;
                        end;

                        v.Volume = v155 and 0 or u150;
                    end;
                end;
            end);
            table.insert(v149, function() -- Line: 1053
                -- upvalues: cs (copy), plr (copy), u150 (ref)
                for _, v in pairs(cs:GetTagged("killsoundeffect")) do
                    if v and v:IsA("Sound") then
                        local Attribute = plr:GetAttribute("S_KillSounds");
                        local v156;

                        if typeof(Attribute) == "number" and Attribute ~= 1 then
                            if Attribute == 2 then
                                v156 = true;
                            else
                                local Character = plr.Character;

                                if Character and Character.Parent then
                                    v156 = v:IsDescendantOf(Character);

                                    if Attribute == 3 then
                                        v156 = not v156;
                                    elseif Attribute ~= 4 then
                                        v156 = false;
                                    end;
                                else
                                    v156 = Attribute == 3;
                                end;
                            end;
                        else
                            v156 = false;
                        end;

                        v.Volume = v156 and 0 or u150;
                    end;
                end;
            end);
            local v157 = game:service("UserInputService");
            local v158 = v157.PreferredInput == Enum.PreferredInput.Touch;
            local HttpService = game:GetService("HttpService");

            function Shared2.shouldAudioScopeMute(p159, p160) -- Line: 1014
                -- upvalues: plr (copy)
                if typeof(p160) ~= "number" then
                    return false;
                end;

                if p160 == 1 then
                    return false;
                end;

                if p160 == 2 then
                    return true;
                end;

                local Character = plr.Character;

                if not (Character and Character.Parent) then
                    return p160 == 3;
                end;

                local v161 = p159:IsDescendantOf(Character);

                if p160 == 3 then
                    return not v161;
                end;

                if p160 == 4 then
                    return v161;
                end;

                return false;
            end;

            Shared2.audioScopeRefreshers = v149;
            Shared2.uis__1063 = v157;
            Shared2.mobile__1064 = v158;
            Shared2.HttpService = HttpService;

            return true;
        end },
    { "C09_DebrisPartCache", function() -- Line: 1073
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local partcache = Shared2.partcache;

            local function incam(p162) -- Line: 1077
                local _, v163 = workspace:FindFirstChildOfClass("Camera"):WorldToScreenPoint(p162);

                return v163;
            end;

            local u164 = tick();

            local function getavailablepart() -- Line: 1083
                -- upvalues: u164 (ref), partcache (copy)
                if tick() - u164 > 300 then
                    u164 = tick();
                    local v165 = 0;

                    for _, child in pairs(workspace.Thrown:GetChildren()) do
                        if child:IsA("Part") and (child:GetAttribute("Spawn") and not (table.find(partcache, child) or (child:GetAttribute("DeletionImmunity") or tick() - child:GetAttribute("Spawn") <= 60))) then
                            child:Destroy();
                            v165 = v165 + 1;
                        end;
                    end;

                    return;
                end;

                local v166 = rawget(partcache, 1);

                if #partcache > 100 then
                    for i = 101, #partcache do
                        local v167 = rawget(partcache, 101);
                        table.remove(partcache, 101);
                        local v168;

                        if v167 then
                            v167:Destroy();
                            v168 = i;
                        else
                            v168 = i;
                        end;
                    end;
                end;

                if v166 and not v166.Parent then
                    table.remove(partcache, 1);
                end;

                if v166 and v166.Parent then
                    table.remove(partcache, 1);

                    if v166.Name == "starterdeb" then
                        v166.Name = "aa";
                    end;

                    v166.CollisionGroup = "Default";
                    v166:SetAttribute("Spawn", tick());

                    return v166;
                end;
            end;

            local function returnToCache(p169) -- Line: 1126
                -- upvalues: partcache (copy)
                p169:SetAttribute("RideWorld", nil);
                table.insert(partcache, p169);
            end;

            for i = 1, 75 do
                local Part = Instance.new("Part");
                Part:SetAttribute("RideWorld", nil);
                table.insert(partcache, Part);
                Part.Anchored = true;
                Part.Name = "starterdeb";
                Part.CFrame = CFrame.new(100000000, 100000000, 100000000);
                Part:SetAttribute("Exempt", true);
                Part.Parent = workspace.Thrown;
                local _ = i;
            end;

            local u170 = 0;
            local u171 = Shared2.mobile__1064 and 70 or 120;
            local u172 = Shared2.mobile__1064 and 160 or 260;

            local function takeLooseRocks(p173, p174, p175, p176) -- Line: 1144
                -- upvalues: u172 (copy), u170 (ref), u171 (copy)
                local math_floor_ret = math.floor(p173);

                if math_floor_ret <= 0 then
                    return 0;
                end;

                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v177;

                if workspace_CurrentCamera and not p176 then
                    local v178 = p174 - workspace_CurrentCamera.CFrame.Position;
                    local Magnitude = v178.Magnitude;

                    if Magnitude > 350 then
                        return 0;
                    end;

                    v177 = math.clamp(1.25 - Magnitude / 200, 0.2, 1);

                    if Magnitude > 40 and v178:Dot(workspace_CurrentCamera.CFrame.LookVector) < 0 then
                        v177 = v177 * 0.3;
                    end;
                else
                    v177 = 1;
                end;

                local v179 = math_floor_ret * (v177 * math.clamp((u172 - u170) / (u172 - u171), p176 and 0.5 or 0.1, 1));
                local math_floor_ret2 = math.floor(v179);

                if math.random() < v179 - math_floor_ret2 then
                    math_floor_ret2 = math_floor_ret2 + 1;
                end;

                if math_floor_ret2 > 0 then
                    u170 = u170 + math_floor_ret2;
                    task.delay(p175, function() -- Line: 1170
                        -- upvalues: u170 (ref), math_floor_ret2 (ref)
                        u170 = u170 - math_floor_ret2;
                    end);
                end;

                return math_floor_ret2;
            end;

            Shared2.incam = incam;
            Shared2.takeLooseRocks = takeLooseRocks;
            Shared2.getavailablepart = getavailablepart;
            Shared2.returnToCache = returnToCache;

            return true;
        end },
    { "C10_FlipbookData", function() -- Line: 1185
            -- upvalues: script_Parent (copy)
            require(script_Parent.Shared).flips = {
                {
                    scale = Vector3.new(4, 2, 4),
                    size = Vector3.new(24, 2, 12),
                    bro = {},
                    color = Color3.fromRGB(1000, 100, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(4, 6, 4),
                    size = Vector3.new(24, 6, 12),
                    bro = {},
                    color = Color3.fromRGB(1000, 100, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(5, 8, 5),
                    size = Vector3.new(32, 8, 16),
                    bro = {},
                    color = Color3.fromRGB(1000, 100, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(3, 1, 3),
                    size = Vector3.new(18, 1, 9),
                    bro = {},
                    color = Color3.fromRGB(1000, 100, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(4, 2, 4),
                    size = Vector3.new(24, 2, 12),
                    bro = {},
                    color = Color3.fromRGB(0, 0, 0),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(3, 1, 3),
                    size = Vector3.new(18, 1, 9),
                    bro = {},
                    color = Color3.fromRGB(0, 0, 0),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(4, 6, 4),
                    size = Vector3.new(24, 6, 12),
                    bro = {},
                    color = Color3.fromRGB(0, 0, 0),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(5, 8, 5),
                    size = Vector3.new(32, 8, 16),
                    bro = {},
                    color = Color3.fromRGB(0, 0, 0),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(5, 8, 5),
                    size = Vector3.new(32, 8, 16),
                    bro = {},
                    color = Color3.fromRGB(1000, 70, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(3, 1, 3),
                    size = Vector3.new(18, 1, 9),
                    bro = {},
                    color = Color3.fromRGB(1000, 70, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(4, 6, 4),
                    size = Vector3.new(24, 6, 12),
                    bro = {},
                    color = Color3.fromRGB(1000, 70, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                },
                {
                    scale = Vector3.new(4, 2, 4),
                    size = Vector3.new(24, 2, 12),
                    bro = {},
                    color = Color3.fromRGB(1000, 70, 12),
                    folder = {
                        { "rbxassetid://14405023458", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405031089", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030928", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030783", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030580", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030414", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030300", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030163", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405030037", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029759", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029570", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029399", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405029185", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028986", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028803", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028661", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028518", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028302", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028169", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405028033", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027916", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027785", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027614", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027461", Color3.fromRGB(255, 255, 255) },
                        { "rbxassetid://14405027280", Color3.fromRGB(255, 255, 255) }
                    }
                }
            };

            return true;
        end },
    { "C11_SfxAndTreeAmbience", function() -- Line: 1195
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local cs = Shared2.cs;
            local rnum = Shared2.rnum;

            local function sfx(p180) -- Line: 1200
                -- upvalues: cs (copy)
                local Sound = Instance.new("Sound");
                Sound.SoundGroup = game:GetService("SoundService").Sounds;
                cs:AddTag(Sound, "NewSound");

                if p180.AddTo then
                    table.insert(p180.AddTo, Sound);
                    p180.AddTo = nil;
                end;

                local u181 = nil;
                local u182 = nil;
                u182 = Sound.Ended:connect(function() -- Line: 1211
                    -- upvalues: Sound (copy), u181 (ref), u182 (ref)
                    if Sound then
                        Sound:Destroy();
                    end;

                    if u181 then
                        u181:Destroy();
                    end;

                    return u182:Disconnect();
                end);

                if not p180.RollOffMaxDistance then
                    p180.RollOffMaxDistance = 300;
                end;

                if p180.CFrame then
                    u181 = Instance.new("Attachment");
                    u181.Parent = workspace.Terrain;
                    u181.WorldCFrame = p180.CFrame;
                    p180.Parent = u181;
                end;

                p180.CFrame = nil;

                for i, v in pairs(p180) do
                    Sound[i] = v;
                end;

                return Sound, u181;
            end;

            shared.sfx = sfx;
            cs:GetInstanceAddedSignal("playerdeath"):Connect(function(p183) -- Line: 1238
                local Parent = p183.Parent;
                local u184;

                if Parent then
                    u184 = Parent:FindFirstChildOfClass("Humanoid");
                else
                    u184 = Parent;
                end;

                if not u184 or u184.Health > 0 then
                    return;
                end;

                local function keep(u185) -- Line: 1244
                    -- upvalues: u184 (copy)
                    if not u185:IsA("BasePart") then
                        return;
                    end;

                    local function fix() -- Line: 1248
                        -- upvalues: u185 (copy), u184 (ref)
                        if u185.CollisionGroup == "playercol" and u184.Health <= 0 then
                            u185.CollisionGroup = "DeadBody";
                        end;
                    end;

                    if u185.CollisionGroup == "playercol" and u184.Health <= 0 then
                        u185.CollisionGroup = "DeadBody";
                    end;

                    u185:GetPropertyChangedSignal("CollisionGroup"):Connect(fix);
                end;

                for _, descendant in ipairs(Parent:GetDescendants()) do
                    keep(descendant);
                end;

                Parent.DescendantAdded:Connect(keep);
            end);

            for i, v in pairs(cs:GetTagged("SingleTree")) do
                local Parent = v.Parent;

                if Parent then
                    Parent:FindFirstChild("TreeRoot");
                end;

                if i % 2 == 0 or math.random(1, 2) == 1 then
                    shared.sfx({
                        SoundId = "rbxassetid://12350667097",
                        RollOffMaxDistance = 125,
                        Name = "TreeAmb",
                        TimePosition = rnum(1, 120),
                        Volume = rnum(1, 1.4),
                        PlaybackSpeed = rnum(0.9, 1.1),
                        Parent = v
                    }):Resume();
                end;
            end;

            Shared2.sfx = sfx;

            return true;
        end },
    { "C12_GroundDebris", function() -- Line: 1289
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;
            local ts = Shared2.ts;
            local smartEmit = Shared2.smartEmit;
            local rnum = Shared2.rnum;
            local getavailablepart = Shared2.getavailablepart;
            local returnToCache = Shared2.returnToCache;
            local sfx = Shared2.sfx;

            local function surfaceRotation(p186, p187, p188) -- Line: 1299
                local v189 = p186:Dot(p187);
                local v190 = p186:Cross(p187);

                if v189 < -0.99999 then
                    return CFrame.fromAxisAngle(p188, 3.141592653589793);
                end;

                return CFrame.new(0, 0, 0, v190.x, v190.y, v190.z, 1 + v189);
            end;

            local function split(p191, p192) -- Line: 1328
                local v193 = p191:Clone();
                local v194 = p191:Clone();
                v193.CanTouch = false;
                v194.CanTouch = false;
                v193.Size = p191.Size - Vector3.fromAxis(p192) * p191.Size * 0.5;
                v194.Size = v193.Size;
                v193.CFrame = p191.CFrame * CFrame.new(Vector3.fromAxis(p192) * v193.Size * 0.5);
                v194.CFrame = p191.CFrame * CFrame.new(Vector3.fromAxis(p192) * v194.Size * -0.5);

                return p191, v193, v194;
            end;

            local function sandDebris(p195) -- Line: 1351
                -- upvalues: ts (copy), rnum (copy)
                ts:Create(p195, TweenInfo.new(rnum(0.7, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new()
                }):Play();
                p195.Anchored = false;
                p195.CanCollide = false;
                p195.CanTouch = false;
                local v196 = p195:FindFirstChildOfClass("BodyVelocity");

                if v196 then
                    game:GetService("Debris"):AddItem(v196, 0);
                end;

                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                local v197 = rnum(-10, 10);
                local v198 = rnum(10, 17.5) * 2;
                BodyVelocity.Velocity = Vector3.new(v197, v198, rnum(-10, 10)) * 1.5;
                BodyVelocity.Parent = p195;
                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
            end;

            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.IgnoreWater = false;
            Shared2.surfaceRotation = surfaceRotation;

            function Shared2.parts(p199) -- Line: 1305
                if not p199 then
                    return;
                end;

                if p199.ClassName ~= "Model" then
                    local v200 = p199.Touched:Connect(function() -- Line: 1308
                    end);
                    local TouchingParts = p199:GetTouchingParts();
                    v200:Disconnect();
                    local v201 = {};

                    for _, v in pairs(TouchingParts) do
                        if v.Name ~= "InvisibleBorder" and (v.Name ~= "InfBall" and (v.Transparency ~= 1 and v.CanQuery)) then
                            table.insert(v201, v);
                        end;
                    end;

                    return v201;
                end;
            end;

            function Shared2.novel(p202) -- Line: 1322
                p202.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                p202.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                p202.Velocity = Vector3.new(0, 0, 0);
            end;

            function Shared2.getangle(p203, p204, p205) -- Line: 1343
                local unit = (Vector3.new(p204.X, p205 and p204.Y or p203.p.Y, p204.Z) - p203.p).unit;
                local v206 = p203.LookVector:Dot(unit);
                local math_acos_ret = math.acos(v206);

                return math.deg(math_acos_ret);
            end;

            function Shared2.grounddebris(u207) -- Line: 1374
                -- upvalues: plr (copy), rnum (copy), RaycastParams_new_ret (copy), Shared2 (copy), getavailablepart (copy), ts (copy), returnToCache (copy), surfaceRotation (copy), sandDebris (copy), sfx (copy), smartEmit (copy)
                local _ = u207.part;

                if not u207.add then
                    u207.add = {};
                end;

                local v208 = u207.sizemult or 1;
                local math_clamp_ret = math.clamp(v208 ~= v208 and 1 or v208, 0.1, 10);
                local add = u207.add;
                local v209 = shared and shared.__CraterPreviewParent or workspace.Thrown;
                local v210 = shared and shared.__CraterPreviewParent;

                if u207.dispersefast and not shared.OnScreen(u207.cframe.Position) then
                    return;
                end;

                if plr:GetAttribute("S_NoOffscreenCrater") and not shared.OnScreen(u207.cframe.Position) then
                    return;
                end;

                local Random_new_ret = Random.new(u207.Seed or tick());
                local u211 = rnum;

                local function u214(p212, p213) -- Line: 1399
                    -- upvalues: u211 (copy), Random_new_ret (copy)
                    return u211(p212, p213, nil, Random_new_ret);
                end;

                local u215;

                if typeof(u207.debrisdir) == "Vector3" and u207.debrisdir.Y >= 1 then
                    u215 = u207.debrisdir.Unit == Vector3.new(0, 1, 0);
                else
                    u215 = false;
                end;

                local u216;

                if u215 then
                    if u207.debrisdir.Y > 1 then
                        u216 = u207.debrisdir.Y;
                    else
                        u216 = false;
                    end;
                else
                    u216 = u215;
                end;

                local u217 = Vector3.new(0, 0, 0);

                local function flyfrom() -- Line: 1405
                    -- upvalues: u216 (copy), u211 (copy), Random_new_ret (copy), u217 (ref), u207 (copy), RaycastParams_new_ret (ref), u215 (copy), u214 (copy)
                    if not u216 then
                        local v218;

                        if u215 then
                            local v219 = u211(-4, 4, nil, Random_new_ret);
                            v218 = Vector3.new(v219, 1, u214(-4, 4)) or Vector3.new(0, 0, 0);
                        else
                            v218 = Vector3.new(0, 0, 0);
                        end;

                        return v218;
                    end;

                    local v220 = u211(0, 6.283, nil, Random_new_ret);
                    local v221 = u211(0.02, 1, nil, Random_new_ret);
                    local math_sqrt_ret = math.sqrt(v221);
                    local math_cos_ret = math.cos(v220);
                    local math_sin_ret = math.sin(v220);
                    u217 = Vector3.new(math_cos_ret, 0, math_sin_ret) * math_sqrt_ret;
                    local v222 = u207.cframe.Position + u217 * u216;
                    local v223 = workspace:Raycast(v222 + Vector3.new(0, 5, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);

                    return u217 * u216 + Vector3.new(0, (v223 and v223.Position.Y - v222.Y or 0) + 1, 0);
                end;

                local function flyvel() -- Line: 1415
                    -- upvalues: u207 (copy), u216 (copy), u217 (ref), u211 (copy), Random_new_ret (copy), u215 (copy), u214 (copy)
                    local debrisdir = u207.debrisdir;

                    if u216 then
                        local v224 = u217 * u211(6, 18, nil, Random_new_ret);
                        local v225 = u211(45, 95, nil, Random_new_ret) * (1 - u217.Magnitude * 0.45);

                        return v224 + Vector3.new(0, v225, 0);
                    end;

                    if u215 then
                        local v226 = u211(-2, 2, nil, Random_new_ret);
                        local v227 = u211(45, 95, nil, Random_new_ret);

                        return Vector3.new(v226, v227, u214(-2, 2));
                    end;

                    if typeof(debrisdir) == "Vector3" then
                        local Vector3_new_ret = Vector3.new(debrisdir.X, 0, debrisdir.Z);
                        local Magnitude = Vector3_new_ret.Magnitude;

                        if Magnitude > 0.01 then
                            local Unit = Vector3_new_ret.Unit;
                            local v228 = Unit * u211(12, 30, nil, Random_new_ret) * Magnitude + Vector3.new(-Unit.Z, 0, Unit.X) * u211(-8, 8, nil, Random_new_ret);
                            local v229 = u211(5, 25, nil, Random_new_ret);

                            return (v228 + Vector3.new(0, v229, 0)) * 2;
                        end;
                    end;

                    local v230 = u211(-25, 25, nil, Random_new_ret);
                    local v231 = u211(5, 25, nil, Random_new_ret);
                    local v232 = Vector3.new(v230, v231, u214(-25, 25)) * 2;

                    if u207.outward and typeof(u207.normal) == "Vector3" then
                        return CFrame.fromRotationBetweenVectors(Vector3.new(0, 1, 0), u207.normal.Unit):VectorToWorldSpace(v232);
                    end;

                    return v232;
                end;

                if u207.amount then
                    local math_floor_ret = math.floor(u207.amount);
                    u207.amount = math.min(math_floor_ret, 60);
                end;

                if u207.dispersefast then
                    u207.dispersefast = math.clamp(u207.dispersefast, 0, 60);

                    if u207.dispersefast ~= u207.dispersefast then
                        u207.dispersefast = nil;
                    end;
                end;

                local v233 = add.less and 2.5 or 1;
                local v234;

                if u207.ground.Name == "Stadium" and not (u207.ground:GetAttribute("FakeStadium") or u207.notiles) then
                    v234 = Shared2.repfire({
                        Effect = "Break Model",
                        Stadium = u207.ground,
                        Silent = u207.silenttiles or nil
                    });
                else
                    v234 = nil;
                end;

                local v235 = u211(3, 5, nil, Random_new_ret) * (u215 and 2 or 1);

                if plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode") then
                    v235 = v235 / 2;
                end;

                local v236 = u207.nodebris and 0 or v235;
                local u237 = Shared2.waterPlaneTop(u207.cframe.Position);
                local u238, u239;

                if u207.ground.Material == Enum.Material.Water or (u207.ground == workspace.Terrain or u237) then
                    local v240 = {
                        Transparency = 0,
                        Material = Enum.Material.Sand,
                        Color = Color3.fromRGB(227, 206, 157)
                    };
                    u207.ground = v240;

                    function v240.GetAttribute(p241) -- Line: 1480
                    end;

                    u238 = true;
                    u239 = true;
                else
                    u238 = false;
                    u239 = false;
                end;

                local Material = u207.ground.Material;
                local v242 = u207.ground:GetAttribute("CraterColor") or u207.ground.Color;
                local Transparency = u207.ground.Transparency;
                local Anchored = u207.ground.Anchored;

                if not Anchored then
                    if typeof(u207.ground) == "Instance" and u207.ground.AssemblyRootPart ~= nil then
                        Anchored = u207.ground.AssemblyRootPart.Anchored;
                    else
                        Anchored = false;
                    end;
                end;

                local Attribute = u207.ground:GetAttribute("Breakable");
                local v243 = true;
                local v244;

                if typeof(u207.ground) == "Instance" then
                    v244 = u207.ground:FindFirstAncestorWhichIsA("Model");
                else
                    v244 = false;
                end;

                while v244 do
                    if v244:GetAttribute("CarS") ~= nil then
                        v243 = nil;
                        break;
                    end;

                    v244 = v244:FindFirstAncestorWhichIsA("Model");
                end;

                local v245 = u207.ground.Name == "Stadium";
                local v246;

                if Material == Enum.Material.Neon then
                    v246 = Enum.Material.Concrete;
                else
                    v246 = Material;
                end;

                if not (add.less or u239) then
                    for i = 1, v210 and v236 or Shared2.takeLooseRocks(v236, u207.cframe.Position, 4) do
                        local v247 = u211(1, 3, nil, Random_new_ret);
                        local u248;

                        if v210 then
                            u248 = Instance.new("Part");
                        else
                            u248 = getavailablepart() or Instance.new("Part");
                        end;

                        u248.CollisionGroup = "nocol";
                        local cframe = u207.cframe;
                        local CFrame_Angles = CFrame.Angles;
                        local v249 = u211(-360, 360, nil, Random_new_ret);
                        local math_rad_ret = math.rad(v249);
                        local v250 = u211(-360, 360, nil, Random_new_ret);
                        local math_rad_ret2 = math.rad(v250);
                        local v251 = u211(-360, 360, nil, Random_new_ret);
                        u248.CFrame = cframe * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v251))) + flyfrom();
                        u248.Size = Vector3.new(v247, v247, v247);
                        u248.Color = v242;
                        u248.CanCollide = not u239;
                        u248.Anchored = false;
                        u248.Material = v246;
                        u248.Transparency = Transparency;
                        u248.Parent = v209;
                        u248:SetAttribute("RideWorld", v243);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                        BodyVelocity.Velocity = flyvel();
                        BodyVelocity.Parent = u248;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        task.delay(u239 and 0 or 3 + u211(0, 1, nil, Random_new_ret), function() -- Line: 1538
                            -- upvalues: ts (ref), u248 (ref), u239 (ref), returnToCache (ref)
                            ts:Create(u248, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = u239 and Vector3.new(0, 0, 0) or u248.Size / 1.5
                            }):Play();
                            task.delay(0.3, function() -- Line: 1543
                                -- upvalues: u248 (ref), returnToCache (ref)
                                u248.Anchored = true;
                                local v252 = u248;
                                v252.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                v252.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                v252.Velocity = Vector3.new(0, 0, 0);
                                u248.CanCollide = false;
                                u248.CFrame = CFrame.new(100000000, 100000000, 100000000);
                                returnToCache(u248);
                            end);
                        end);
                        local _ = i;
                    end;
                end;

                local v253 = u211(4, 7, nil, Random_new_ret) * (u215 and 3 or 1) / v233;

                if plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode") then
                    v253 = v253 / 2;
                end;

                local v254 = u207.nodebris and 0 or v253;

                if not u239 then
                    for i = 1, v210 and v254 or Shared2.takeLooseRocks(v254, u207.cframe.Position, 4) do
                        local v255 = u211(0.6, 0.8, nil, Random_new_ret);
                        local u256;

                        if v210 then
                            u256 = Instance.new("Part");
                        else
                            u256 = getavailablepart() or Instance.new("Part");
                        end;

                        u256.CFrame = u207.cframe + flyfrom();
                        local v257 = surfaceRotation(u256.CFrame.UpVector, u207.normal, Vector3.new(0, 1, 0));
                        u256.CFrame = u256.CFrame * (v257 * CFrame.Angles(1.5707963267948966, 0, 0));
                        u256.CollisionGroup = "nocol";
                        u256.Size = Vector3.new(v255, v255, v255);
                        u256.Color = v242;
                        u256.CanCollide = true;
                        u256.Name = "SmallDebris";
                        u256.Anchored = false;
                        u256.Material = v246;
                        u256.Transparency = Transparency;
                        u256.Parent = v209;
                        u256:SetAttribute("RideWorld", v243);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                        BodyVelocity.Velocity = flyvel();
                        BodyVelocity.Parent = u256;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.Parent = u256;
                        game:GetService("Debris"):AddItem(BodyAngularVelocity, 0.5);
                        task.delay(3 + u211(0, 1, nil, Random_new_ret), function() -- Line: 1597
                            -- upvalues: ts (ref), u256 (ref), BodyAngularVelocity (copy), returnToCache (ref)
                            ts:Create(u256, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = u256.Size / 1.5
                            }):Play();
                            task.delay(0.3, function() -- Line: 1603
                                -- upvalues: BodyAngularVelocity (ref), u256 (ref), returnToCache (ref)
                                BodyAngularVelocity:Destroy();
                                u256.Anchored = true;
                                local v258 = u256;
                                v258.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                v258.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                v258.Velocity = Vector3.new(0, 0, 0);
                                u256.CanCollide = false;
                                u256.CFrame = CFrame.new(100000000, 100000000, 100000000);
                                returnToCache(u256);
                            end);
                        end);
                        local _ = i;
                    end;
                end;

                local v259 = {};
                local u260, u261;

                if u207.new then
                    local v262 = u207.new[1];
                    local v263 = u207.new[2];

                    if v262 ~= v262 or v263 ~= v263 then
                        v263 = 7;
                        v262 = 5;
                    end;

                    u260 = math.clamp(v262, 0, 750);
                    u261 = math.clamp(v263, 0, 825);
                else
                    u260 = 5;
                    u261 = 7;
                end;

                local CFrame_new_ret = CFrame.new(u207.cframe.p);
                local v264 = (u260 + u261) / 2;
                local v265 = u207.amount or 16;

                if plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode") then
                    v265 = v265 / 2;
                end;

                local v266 = CFrame_new_ret * surfaceRotation(CFrame_new_ret.UpVector, u207.normal, Vector3.new(0, 1, 0));
                local extra = u207.extra;
                local v267;

                if typeof(u207.arcdir) == "Vector3" then
                    v267 = v266:VectorToObjectSpace(u207.arcdir) * Vector3.new(1, 0, 1);
                else
                    v267 = false;
                end;

                if v267 and v267.Magnitude < 0.01 then
                    v267 = nil;
                end;

                local v268;

                if v267 then
                    v268 = v266 * CFrame.Angles(0, math.atan2(-v267.X, -v267.Z), 0);
                elseif extra and extra.specificorientation then
                    local _, v269, _ = (extra.specificorientation.CFrame * extra.adjustment):ToEulerAnglesYXZ();
                    v268 = v266 * CFrame.Angles(0, v269, 0);
                else
                    local CFrame_Angles = CFrame.Angles;
                    local v270 = u211(-360, 360, nil, Random_new_ret);
                    v268 = v266 * CFrame_Angles(0, math.rad(v270), 0);
                end;

                local v271 = u211(-16, 16, nil, Random_new_ret);

                if extra and extra.morerandom then
                    local math_random_ret = math.random(1, 2);
                    v271 = math.random(extra.ranfirst, extra.ransecond);

                    if math_random_ret == 2 then
                        v271 = -v271;
                    end;
                end;

                local v272 = v268 * CFrame.Angles(0, math.rad(v271), 0);
                local v273 = true;

                if u260 ~= 5 and (u261 ~= 7 and not u207.single) then
                    u207.Double = 2;
                end;

                local v274 = 6.283185307179586 / v265;
                local Y = v268.Position.Y;

                for i = 1, v265 do
                    local v275 = v267 and 1.5707963267948966 + 3.141592653589793 * (i - 0.5) / v265 or v274 * (i + 1);
                    local math_sin_ret = math.sin(v275);
                    local math_cos_ret = math.cos(v275);
                    local _ = i;

                    for i2 = 1, u207.Double or 1 do
                        local u276;

                        if i2 > 1 then
                            v264 = v264 + 1;
                            u276 = v272;
                        else
                            u276 = v268;
                        end;

                        local v277 = u276 * CFrame.new(v264 * math_sin_ret, 0, v264 * math_cos_ret);
                        local v278 = u207.Double and 0.35 or 0.2;
                        local v279 = v277 + v277.lookVector * u211(-v278, v278, nil, Random_new_ret);
                        local u280;

                        if v210 then
                            u280 = Instance.new("Part");
                        else
                            u280 = getavailablepart() or Instance.new("Part");
                        end;

                        if u207.dontcollide == plr then
                            u280.CollisionGroup = "nocol";
                        end;

                        u280.Anchored = true;
                        u280.CanCollide = false;
                        u280.CanTouch = true;
                        u280.Material = v246;
                        u280.Color = v242;
                        u280.CFrame = v279 * CFrame.fromEulerAnglesXYZ(0, v275, 0);
                        local CFrame2 = u280.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v281 = -u211(6, 42, nil, Random_new_ret);
                        u280.CFrame = CFrame2 * CFrame_Angles(math.rad(v281), 0, 0);
                        local v282 = u211(2, 5, nil, Random_new_ret) * (i2 > 1 and 1.8 or (u207.Double and 1.35 or 1));
                        local v283 = u211(1.9, 2.4, nil, Random_new_ret);
                        u280.Size = Vector3.new(v282, v283, u214(2, 6)) * math_clamp_ret;
                        u280.CFrame = u280.CFrame * CFrame.new(0, -(u280.Size.Y / 3 + u280.Size.Z / 3) / 3, 0);
                        u280.Transparency = 1;
                        u280.Parent = v209;
                        u280:SetAttribute("RideWorld", v243);
                        local CFrame3 = u280.CFrame;
                        local v284 = u207.onwall and (u207.normal or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
                        local v285 = workspace:Raycast(u280.Position + v284 * 3, v284 * -10, RaycastParams_new_ret);
                        local v286;

                        if v285 then
                            v286 = v285.Instance;
                        else
                            v286 = v285;
                        end;

                        if v286 and (v286.Name == "InvisibleBorder" or (v286.Name == "InfBall" or (v286.Name == "invis" or v286.Transparency >= 1))) then
                            v286 = nil;
                        end;

                        local v287 = nil;
                        local v288 = nil;
                        local v289 = nil;

                        if v286 then
                            if v286 == u207.ground then
                                v288 = u207.ground;
                            end;

                            v289 = v286.Name == "Stadium" and true or v289;

                            if v286.Material == Enum.Material.Grass then
                                v287 = workspace.Preload.Dirt;
                            elseif v286.Material ~= Material then
                                v287 = v286;
                            end;

                            local v290 = v285.Position.Y - Y;

                            if math.abs(v290) > 0.5 and not u207.onwall then
                                CFrame3 = CFrame3 + Vector3.new(0, v290, 0);
                                u280.CFrame = CFrame3;
                            end;
                        end;

                        local CFrame4 = u280.CFrame;
                        local CFrame_new_ret2 = CFrame.new(0, -3, -1.5);
                        local CFrame_Angles2 = CFrame.Angles;
                        local v291 = u211(-11, 11, nil, Random_new_ret);
                        local math_rad_ret = math.rad(v291);
                        local v292 = u211(-11, 11, nil, Random_new_ret);
                        local math_rad_ret2 = math.rad(v292);
                        local v293 = u211(-11, 11, nil, Random_new_ret);
                        u280.CFrame = CFrame4 * (CFrame_new_ret2 * CFrame_Angles2(math_rad_ret, math_rad_ret2, (math.rad(v293))));
                        u280.Transparency = 0;
                        table.insert(v259, u280);
                        local angle = u207.angle;

                        if angle then
                            local anglecfr = u207.anglecfr;
                            local Position = CFrame3.Position;
                            local unit = (Vector3.new(Position.X, anglecfr.p.Y, Position.Z) - anglecfr.p).unit;
                            local v294 = anglecfr.LookVector:Dot(unit);
                            local math_acos_ret = math.acos(v294);
                            angle = math.deg(math_acos_ret) <= u207.angle;
                        end;

                        if not v286 or (Attribute or not Anchored) or angle then
                            if not u238 then
                                u280.Transparency = 1;
                            end;
                        else
                            if v287 and (not v288 or v288.Name ~= "Stadium") and not (v289 and v245) then
                                if Material == Enum.Material.Grass and v288 then
                                    v287 = workspace.Preload.Dirt;
                                end;

                                u280.Color = v287.Color;
                                u280.Material = v287.Material;
                            end;

                            u280.Transparency = Transparency;
                        end;

                        if u280.Transparency >= 1 then
                            u280.CanCollide = false;
                            u280.CanTouch = false;
                            u280.CanQuery = false;
                        else
                            u280.CanCollide = true;
                        end;

                        if u207.dontcollide == plr or u207.nocollisionforced then
                            u280.CollisionGroup = "nocol";
                            u280.Transparency = 0;
                        end;

                        if u280.Velocity.magnitude > 0 then
                            local v295 = u280;
                            v295.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v295.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            v295.Velocity = Vector3.new(0, 0, 0);
                        end;

                        if u239 or u238 then
                            u280.CFrame = CFrame3;
                            sandDebris(u280);
                        end;

                        if v273 then
                            v273 = false;
                            local v296 = { "rbxassetid://3848076724", "rbxassetid://3848078820" };
                            local v297 = { "rbxassetid://4307208601", "rbxassetid://4307207425", "rbxassetid://4307207693", "rbxassetid://4307205188", "rbxassetid://3778609188", "rbxassetid://3778608737", "rbxassetid://3744401196", "rbxassetid://4307204962" };
                            local v298 = { "rbxassetid://4307204696", "rbxassetid://4307204452" };

                            if u239 then
                                local u299 = v234 and 2 or 1;

                                if not shared.recentdebris then
                                    shared.recentdebris = {};
                                end;

                                local function adaptiveWait(p300) -- Line: 1821
                                    return p300 >= 0.8 and 0.015 or 0.015 + (0.8 - p300) * 0.02;
                                end;

                                local u301 = (u260 + u261) / 12;
                                task.delay(u301 >= 0.8 and 0.015 or 0.015 + (0.8 - u301) * 0.02, function() -- Line: 1833
                                    -- upvalues: u276 (ref), u301 (copy), sfx (ref), u207 (copy), u299 (ref), u238 (ref), u260 (ref), u261 (ref), u211 (copy), Random_new_ret (copy), u237 (copy), smartEmit (ref)
                                    local v302 = true;

                                    for i3, v in pairs(shared.recentdebris) do
                                        local v303 = v[1];
                                        local _ = v[2];

                                        if tick() - v[2] > 0.5 then
                                            shared.recentdebris[i3] = nil;
                                        elseif (v303.Position - u276.Position).magnitude <= 5 then
                                            v302 = false;
                                            break;
                                        end;
                                    end;

                                    if v302 then
                                        local v304 = u301 >= 0.8;

                                        if v304 then
                                            local shared_recentdebris = shared.recentdebris;
                                            local v305 = { u276, tick() };
                                            table.insert(shared_recentdebris, v305);
                                            sfx({
                                                SoundId = ({ "rbxassetid://18922680029", "rbxassetid://18922679331", "rbxassetid://18922678743", "rbxassetid://18922678349" })[math.random(1, 4)],
                                                Volume = u207.mute and 0 or 1.35 / u299,
                                                CFrame = u276
                                            }):Play();
                                        end;

                                        if u238 then
                                            local v306 = (u260 + u261) / 12;
                                            local v307 = v304 and { "rbxassetid://18922743710", "rbxassetid://18922743936", "rbxassetid://18922744361" } or { "rbxassetid://97900036122485", "rbxassetid://73075062841158", "rbxassetid://122164610127113", "rbxassetid://78182682399983", "rbxassetid://89999290123856", "rbxassetid://70534139031144" };
                                            local v308 = 0;

                                            if not v304 then
                                                v308 = v308 + 1;
                                            end;

                                            sfx({
                                                SoundId = v307[math.random(#v307)],
                                                Volume = u207.mute and 0 or 1.75 / u299 + math.max(v306 - 1, 0) + v308,
                                                PlaybackSpeed = u211(0.9, 1.1, nil, Random_new_ret),
                                                CFrame = u276
                                            }):Play();
                                            local v309 = game.ReplicatedStorage.Resources.Splash:Clone();
                                            game:GetService("Debris"):AddItem(v309, 5);
                                            v309:ScaleTo(v306 + 0.3);
                                            v309.PrimaryPart.CFrame = u237 and (u276.Y < u237 and u276 + Vector3.new(0, u237 - u276.Y, 0)) or u276;
                                            v309.Parent = workspace.Thrown;

                                            for _, descendant in pairs(v309:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                                end;
                                            end;
                                        end;
                                    end;
                                end);
                            elseif add.sounds and not u207.nosound then
                                local v310 = v234 and 2 or 1;
                                sfx({
                                    SoundId = v298[u211(#v298, nil, true)],
                                    Volume = 3.85 / v310,
                                    Parent = u280
                                }):Play();
                                sfx({
                                    SoundId = v297[u211(#v297, nil, true)],
                                    Volume = 4.3 / v310,
                                    Parent = u280
                                }):Play();
                                sfx({
                                    SoundId = v296[u211(#v296, nil, true)],
                                    Volume = 4.12 / v310,
                                    Parent = u280
                                }):Play();

                                if u207.extra then
                                    if u207.extra == "dive" then
                                        shared.sfx({
                                            SoundId = "rbxassetid://131436772515002",
                                            Volume = 4.25,
                                            Parent = u280
                                        }):Play();
                                    elseif u207.extra == "dive2" then
                                        shared.sfx({
                                            SoundId = "rbxassetid://131436772515002",
                                            Volume = 3.25,
                                            CFrame = u280
                                        }):Play();
                                    end;
                                end;
                            end;
                        end;

                        u280:SetAttribute("OGCframe", CFrame3);

                        if not u239 then
                            Shared2.RideTween(u280, TweenInfo.new(u211(0.2, 0.3, nil, Random_new_ret), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                CFrame = CFrame3
                            });
                        end;

                        if u239 or u238 then
                            task.delay(1, function() -- Line: 1957
                                -- upvalues: u280 (ref), returnToCache (ref)
                                u280:SetAttribute("OGCframe", nil);
                                u280.Anchored = true;
                                local v311 = u280;
                                v311.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                v311.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                v311.Velocity = Vector3.new(0, 0, 0);
                                u280.CFrame = CFrame.new(100000000, 100000000, 100000000);
                                returnToCache(u280);
                            end);
                        else
                            local v312 = add.keep or u211(5, 7, nil, Random_new_ret);
                            local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

                            if u207.dispersefast then
                                v312 = u207.dispersefast;
                            end;

                            if u207.customtween then
                                TweenInfo_new_ret = u207.customtween;
                            end;

                            task.delay(v312, function() -- Line: 1975
                                -- upvalues: add (copy), Shared2 (ref), u280 (ref), CFrame3 (ref), TweenInfo_new_ret (ref), returnToCache (ref)
                                if add.keep then
                                    Shared2.RideTween(u280, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        CFrame = CFrame3,
                                        Size = u280.Size
                                    });
                                    task.wait(2);
                                end;

                                Shared2.RideTween(u280, TweenInfo_new_ret, {
                                    CFrame = u280.CFrame * CFrame.new(0, -7, 0),
                                    Size = u280.Size / 1.5
                                });
                                task.wait(2);
                                u280:SetAttribute("OGCframe", nil);
                                u280.Anchored = true;
                                local v313 = u280;
                                v313.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                v313.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                v313.Velocity = Vector3.new(0, 0, 0);
                                u280.CFrame = CFrame.new(100000000, 100000000, 100000000);
                                returnToCache(u280);
                            end);
                        end;

                        local _ = i2;
                    end;
                end;

                return v259;
            end;

            return true;
        end },
    { "C13_RayFilterAndBorders", function() -- Line: 2013
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local cs = Shared2.cs;
            local u314 = { workspace.Live, workspace.Thrown };

            local function dropdefault(p315) -- Line: 2022
                -- upvalues: u314 (copy), Shared2 (copy)
                local table_find_ret = table.find(u314, p315);

                if table_find_ret then
                    table.remove(u314, table_find_ret);
                end;

                Shared2.defaultparams = nil;
            end;

            local u316 = nil;
            local u317 = nil;
            local u318 = 0;
            local u319 = {};
            local u320 = nil;

            local function detectInwardFace(p321) -- Line: 2035
                local v322 = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait();
                local v323 = v322:FindFirstChild("HumanoidRootPart") or v322:WaitForChild("HumanoidRootPart", 5);

                if not v323 then
                    return Enum.NormalId.Front;
                end;

                local v324 = p321.CFrame:PointToObjectSpace(v323.Position);
                local Size = p321.Size;
                local v325 = math.abs(v324.X) - Size.X * 0.5;
                local v326 = math.abs(v324.Y) - Size.Y * 0.5;
                local v327 = math.abs(v324.Z) - Size.Z * 0.5;

                if v326 <= v325 and v327 <= v325 then
                    return v324.X > 0 and Enum.NormalId.Right or Enum.NormalId.Left;
                end;

                if v327 <= v326 then
                    return v324.Y > 0 and Enum.NormalId.Top or Enum.NormalId.Bottom;
                end;

                return v324.Z > 0 and Enum.NormalId.Back or Enum.NormalId.Front;
            end;

            local function ranked() -- Line: 2052
                return workspace:GetAttribute("RankedOnes") or workspace:GetAttribute("RankedTwos") or (workspace:GetAttribute("RankedThrees") or game:GetAttribute("RankedOnes"));
            end;

            local function iw(p328) -- Line: 2056
                -- upvalues: u316 (ref), u317 (ref), u318 (ref), detectInwardFace (copy), u319 (copy)
                if not (workspace:GetAttribute("RankedOnes") or workspace:GetAttribute("RankedTwos") or (workspace:GetAttribute("RankedThrees") or game:GetAttribute("RankedOnes"))) then
                    return;
                end;

                if not u316 then
                    u316 = require(game.ReplicatedStorage.DistanceFade);
                    u317 = u316.new();
                    u317:UpdateSettings({
                        Texture = "rbxassetid://106608742642683",
                        TextureTransparency = 0.75,
                        BackgroundTransparency = 0.95,
                        Brightness = 3,
                        TextureColor = Color3.fromRGB(255, 255, 255),
                        BackgroundColor = Color3.fromRGB(255, 255, 255),
                        TextureSize = Vector2.new(6, 5.5),
                        TextureOffset = Vector2.new(0, 0.5)
                    });
                end;

                u318 = u318 + 1;
                local Attribute = p328:GetAttribute("Faces");
                local v329 = Attribute and Enum.NormalId[Attribute] or detectInwardFace(p328);
                u317:AddFace(p328, v329);
                u317:UpdateFaceSettings(p328, v329, {
                    TextureOffset = Vector2.new(u318, 0)
                });
                table.insert(u319, p328);
            end;

            local function nearWall(p330, p331) -- Line: 2083
                local v332 = p331.CFrame:PointToObjectSpace(p330);
                local Size = p331.Size;
                local math_clamp_ret = math.clamp(v332.X, -Size.X * 0.5, Size.X * 0.5);
                local math_clamp_ret2 = math.clamp(v332.Y, -Size.Y * 0.5, Size.Y * 0.5);
                local math_clamp_ret3 = math.clamp(v332.Z, -Size.Z * 0.5, Size.Z * 0.5);

                return (p330 - p331.CFrame:PointToWorldSpace((Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3)))).Magnitude < 100;
            end;

            task.spawn(function() -- Line: 2093
                -- upvalues: u317 (ref), u319 (copy), nearWall (copy), u320 (ref)
                while true do
                    local v333;

                    repeat
                        repeat
                            task.wait(0.3);
                        until u317;

                        v333 = game.Players.LocalPlayer.Character;

                        if v333 then
                            v333 = v333:FindFirstChild("HumanoidRootPart");
                        end;
                    until v333;

                    local Position = v333.Position;
                    local v334 = false;

                    for _, v in u319 do
                        if nearWall(Position, v) then
                            v334 = true;
                        end;
                    end;

                    if v334 and not u320 then
                        u320 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2109
                            -- upvalues: u317 (ref)
                            u317:Step();
                        end);
                    elseif not v334 and u320 then
                        u320:Disconnect();
                        u320 = nil;
                        u317:Step();
                    end;
                end;
            end);
            task.spawn(function() -- Line: 2118
                -- upvalues: cs (copy), iw (copy)
                cs:GetInstanceAddedSignal("BorderEffect"):Connect(iw);

                for _, v in pairs(cs:GetTagged("BorderEffect")) do
                    iw(v);
                end;
            end);

            for _, v in pairs(cs:GetTagged("InvisibleWalls")) do
                table.insert(u314, v);
            end;

            cs:GetInstanceAddedSignal("InvisibleWalls"):Connect(function(p335) -- Line: 2128
                -- upvalues: u314 (copy), Shared2 (copy)
                table.insert(u314, p335);
                Shared2.defaultparams = nil;
            end);
            cs:GetInstanceRemovedSignal("InvisibleWalls"):Connect(dropdefault);
            Shared2.default = u314;
            Shared2.dropdefault = dropdefault;

            return true;
        end },
    { "C14_TagHandlersMisc", function() -- Line: 2140
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local plr = Shared2.plr;
            local cs = Shared2.cs;
            local legacy = Shared2.legacy;
            local default = Shared2.default;
            local dropdefault = Shared2.dropdefault;
            cs:GetInstanceAddedSignal("cosmeticpart"):Connect(function(p336) -- Line: 2149
                if p336:IsA("Model") then
                    wait(1);

                    for _, child in pairs(p336:GetChildren()) do
                        if child:IsA("BasePart") then
                            child:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 2154
                                -- upvalues: child (copy)
                                child.Transparency = 1;
                            end);
                        end;
                    end;
                end;
            end);
            cs:GetInstanceAddedSignal("AntiMove"):Connect(function(p337) -- Line: 2163
                -- upvalues: plr (copy)
                if not (plr.Character and plr.Character:FindFirstChild("AntiMove")) then
                    return;
                end;

                if p337:IsA("BasePart") then
                    p337.CanCollide = false;
                    p337.CollisionGroup = "untouchable";

                    return;
                end;

                p337.DescendantAdded:Connect(function(p338) -- Line: 2172
                    if p338:IsA("BasePart") then
                        p338.CanCollide = false;
                        p338.CollisionGroup = "untouchable";
                    end;
                end);

                for _, descendant in pairs(p337:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CanCollide = false;
                        descendant.CollisionGroup = "untouchable";
                    end;
                end;
            end);

            local function EGG(u339, p340) -- Line: 2259
                if not p340 then
                    task.wait();
                end;

                local v341 = u339.Name == "EggHead2" and { 15.9, 33.03, 49 } or { 0, 20, 42, 71 };
                local u342 = {};
                local Animation = Instance.new("Animation");
                table.insert(u342, Animation);
                Animation.AnimationId = u339.Name == "EggHead2" and "rbxassetid://16956902083" or "rbxassetid://16717242060";
                local v343 = u339.AnimationController:LoadAnimation(Animation);
                table.insert(u342, v343);
                local v344 = v343:GetMarkerReachedSignal("1"):Connect(function() -- Line: 2270
                    -- upvalues: u339 (copy)
                    if u339.Name == "EggHead2" then
                        shared.sfx({
                            SoundId = "rbxassetid://16956938111",
                            Volume = 0.165,
                            Parent = u339.PrimaryPart
                        }):Play();

                        return;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://16717229822",
                        TimePosition = 0.1,
                        Volume = 0.15,
                        Parent = u339.PrimaryPart
                    }):Resume();
                end);
                table.insert(u342, v344);
                local v345 = v343:GetMarkerReachedSignal("2"):Connect(function() -- Line: 2288
                    -- upvalues: u339 (copy)
                    if u339.Name == "EggHead2" then
                        shared.sfx({
                            SoundId = "rbxassetid://16956937835",
                            Volume = 0.165,
                            Parent = u339.PrimaryPart
                        }):Play();

                        return;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://16717323736",
                        TimePosition = 0.25,
                        Volume = 0.15,
                        Parent = u339.PrimaryPart
                    }):Resume();
                end);
                table.insert(u342, v345);
                local v346 = v343:GetMarkerReachedSignal("3"):Connect(function() -- Line: 2306
                    -- upvalues: u339 (copy)
                    if u339.Name == "EggHead2" then
                        shared.sfx({
                            SoundId = "rbxassetid://16956937471",
                            Volume = 0.165,
                            Parent = u339.PrimaryPart
                        }):Play();

                        return;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://16717371397",
                        TimePosition = 0.1,
                        Volume = 0.15,
                        Parent = u339.PrimaryPart
                    }):Resume();
                end);
                table.insert(u342, v346);

                if u339.Name ~= "EggHead2" then
                    local v347 = v343:GetMarkerReachedSignal("4"):Connect(function() -- Line: 2325
                        -- upvalues: u339 (copy)
                        shared.sfx({
                            SoundId = "rbxassetid://16717394027",
                            TimePosition = 0.1,
                            Volume = 0.15,
                            Parent = u339.PrimaryPart
                        }):Resume();
                    end);
                    table.insert(u342, v347);
                end;

                v343:Play();
                v343.TimePosition = v341[math.random(#v341)];
                math.random(1, 2000000000);
                local u348 = nil;
                u348 = u339:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2339
                    -- upvalues: u339 (copy), u342 (copy), u348 (ref)
                    if not u339.Parent then
                        for _, v in pairs(u342) do
                            if typeof(v) == "RBXScriptConnection" then
                                v:Disconnect();
                            else
                                v:Destroy();
                            end;
                        end;

                        return u348:Disconnect();
                    end;
                end);
            end;

            cs:GetInstanceAddedSignal("StrongestEgg"):Connect(EGG);

            local function watchdog(p349) -- Line: 2187
                local u350 = p349.seconds or 120;
                local callback = p349.callback;
                local u351 = nil;
                local u352 = 0;
                local u353 = nil;
                local u354 = nil;
                local u355 = false;

                local function cleanup() -- Line: 2201
                    -- upvalues: u355 (ref), u353 (ref), u354 (ref)
                    if u355 then
                        return;
                    end;

                    u355 = true;

                    if u353 then
                        u353:Disconnect();
                    end;

                    if u354 then
                        u354:Disconnect();
                    end;
                end;

                local function db(p356) -- Line: 2208
                end;

                u353 = p349.root:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 2212
                    -- upvalues: u351 (ref), u352 (ref), u355 (ref), u353 (ref), u354 (ref), u350 (copy), callback (copy)
                    local v357 = tick();

                    if u351 then
                        local v358 = v357 - u351;

                        if v358 > 0.05 then
                            u352 = 0;

                            if u355 then
                                return;
                            end;

                            u355 = true;

                            if u353 then
                                u353:Disconnect();
                            end;

                            if u354 then
                                u354:Disconnect();
                            end;

                            return;
                        end;

                        u352 = u352 + v358;

                        if u350 <= u352 then
                            if not u355 then
                                u355 = true;

                                if u353 then
                                    u353:Disconnect();
                                end;

                                if u354 then
                                    u354:Disconnect();
                                end;
                            end;

                            callback(u350);
                        end;
                    end;

                    u351 = v357;
                end);
                local u359 = tick();
                u354 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2240
                    -- upvalues: u359 (copy), u350 (copy), u353 (ref), u354 (ref), u351 (ref), u355 (ref)
                    if tick() - u359 > u350 + 20 then
                        if u353 then
                            u353:Disconnect();
                        end;

                        return u354:Disconnect();
                    end;

                    if u351 or tick() - u359 <= 0.5 then
                        if u351 and tick() - u351 >= 1 then
                            if u355 then
                                return;
                            end;

                            u355 = true;

                            if u353 then
                                u353:Disconnect();
                            end;

                            if u354 then
                                u354:Disconnect();
                            end;
                        end;

                        return;
                    end;

                    if u355 then
                        return;
                    end;

                    u355 = true;

                    if u353 then
                        u353:Disconnect();
                    end;

                    if u354 then
                        u354:Disconnect();
                    end;
                end);

                return cleanup;
            end;

            for _, v in pairs(cs:GetTagged("StrongestEgg")) do
                EGG(v, true);
            end;

            cs:GetInstanceAddedSignal("DistortionEffect"):Connect(function(p360) -- Line: 2355
                -- upvalues: legacy (copy)
                local SavedQualityLevel = UserSettings():GetService("UserGameSettings").SavedQualityLevel;
                local string_gsub_ret = string.gsub(SavedQualityLevel.Name, "QualityLevel", "");
                local v361 = not tonumber(string_gsub_ret) and 6 or string_gsub_ret;

                if tonumber(v361) <= 7 then
                    game:GetService("Debris"):AddItem(p360, 0);

                    return;
                end;

                local v362 = legacy.Highlight:Clone();
                v362.Parent = p360;
                v362.Adornee = p360;
                v362.OutlineTransparency = 1;
                v362.FillTransparency = 1;
                v362.Enabled = true;
            end);

            for _, v in pairs(cs:GetTagged("InfinityBall")) do
                table.insert(default, v);
            end;

            cs:GetInstanceAddedSignal("InfinityBall"):Connect(function(p363) -- Line: 2377
                -- upvalues: default (copy), Shared2 (copy)
                table.insert(default, p363);
                Shared2.defaultparams = nil;
            end);
            cs:GetInstanceRemovedSignal("InfinityBall"):Connect(dropdefault);

            for _, v in pairs(cs:GetTagged("ballnchain")) do
                local Parent = v.Parent;

                if Parent and Parent.Parent ~= plr.Character then
                    v.CanCollide = false;
                else
                    v:GetPropertyChangedSignal("CollisionGroup"):Connect(function() -- Line: 2388
                        -- upvalues: v (copy)
                        v.CollisionGroup = "untouchable";
                    end);
                end;
            end;

            cs:GetInstanceAddedSignal("ballnchain"):Connect(function(u364) -- Line: 2393
                -- upvalues: plr (copy)
                local Parent = u364.Parent;

                if Parent and Parent.Parent ~= plr.Character then
                    u364.CanCollide = false;

                    return;
                end;

                u364:GetPropertyChangedSignal("CollisionGroup"):Connect(function() -- Line: 2398
                    -- upvalues: u364 (copy)
                    u364.CollisionGroup = "untouchable";
                end);
            end);
            Shared2.watchdog = watchdog;

            return true;
        end },
    { "C15_Raycast", function() -- Line: 2409
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local default = Shared2.default;

            local function ray(p365) -- Line: 2413
                -- upvalues: Shared2 (copy), default (copy)
                local orig = p365.orig;
                local dir = p365.dir;
                local v366;

                if p365.Whitelist or p365.Ignore then
                    v366 = RaycastParams.new();
                    v366.FilterDescendantsInstances = p365.Whitelist or p365.Ignore;

                    if p365.Whitelist then
                        v366.FilterType = Enum.RaycastFilterType.Include;
                    else
                        v366.FilterType = Enum.RaycastFilterType.Exclude;
                    end;
                else
                    if not Shared2.defaultparams then
                        Shared2.defaultparams = RaycastParams.new();
                        Shared2.defaultparams.FilterDescendantsInstances = default;
                        Shared2.defaultparams.FilterType = Enum.RaycastFilterType.Exclude;
                    end;

                    v366 = Shared2.defaultparams;
                end;

                if p365.Blockcast then
                    local v367 = workspace:Blockcast(orig, p365.Blockcast, dir, v366);

                    if v367 then
                        return v367.Instance, v367.Position, v367.Material, v367.Normal;
                    end;

                    return;
                end;

                local v368 = workspace:Raycast(orig, dir, v366);

                if v368 then
                    return v368.Instance, v368.Position, v368.Material, v368.Normal;
                end;
            end;

            shared.ray = ray;
            Shared2.ray = ray;

            return true;
        end },
    { "C16_MathAndLoopHelpers", function() -- Line: 2456
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);

            local function u373(p369, p370) -- Line: 2459
                local v371 = p369:Clone();
                local v372 = p369:Clone();
                v371.CanTouch = false;
                v372.CanTouch = false;
                v371.Size = p369.Size - Vector3.fromAxis(p370) * p369.Size * 0.5;
                v372.Size = v371.Size;
                v371.CFrame = p369.CFrame * CFrame.new(Vector3.fromAxis(p370) * v371.Size * 0.5);
                v372.CFrame = p369.CFrame * CFrame.new(Vector3.fromAxis(p370) * v372.Size * -0.5);

                return p369, v371, v372;
            end;

            function Shared2.g_QuadB(p374, p375, p376, p377) -- Line: 2510
                local v378 = p374 + (p375 - p374) * p377;

                return v378 + (p375 + (p376 - p375) * p377 - v378) * p377;
            end;

            local function loop(u379, p380, p381) -- Line: 2517
                local u382 = 1 / (p380 or 60);
                local u383 = 0;
                local u384 = 0;
                local u385 = true;

                local function ff() -- Line: 2523
                    -- upvalues: u385 (ref)
                    u385 = false;
                end;

                local function xd() -- Line: 2527
                    -- upvalues: u385 (ref), u383 (ref), u384 (ref), u382 (copy), u379 (copy), ff (copy)
                    while u385 do
                        u383 = u383 + u384;

                        while u382 <= u383 do
                            u379(ff);
                            u383 = u383 - u382;

                            if not u385 then
                                break;
                            end;
                        end;

                        u384 = game:GetService("RunService").RenderStepped:wait();
                    end;
                end;

                if p381 then
                    xd();
                else
                    task.spawn(xd);
                end;

                return ff;
            end;

            shared.loop = loop;
            Shared2.split__7135 = u373;

            function Shared2.pieces(p386, p387) -- Line: 2474
                -- upvalues: u373 (copy)
                local Parent = p386.Parent;
                local v388 = { Enum.Axis.X, Enum.Axis.Y, Enum.Axis.Z };
                local v389 = { p386 };

                for i = 1, p387 do
                    local math_random_ret = math.random(#v389);
                    local _, v390, v391 = u373(v389[math_random_ret], v388[math.random(#v388)]);
                    table.remove(v389, math_random_ret);
                    table.insert(v389, v390);
                    table.insert(v389, v391);
                    local _ = i;
                end;

                p386:Destroy();

                for _, v in pairs(v389) do
                    v.Parent = Parent;
                end;

                return v389;
            end;

            function Shared2.lerp(p392, p393, p394) -- Line: 2499
                return p392 + (p393 - p392) * p394;
            end;

            function Shared2.bezier(p395, p396, p397, p398) -- Line: 2503
                local v399 = p396 + (p397 - p396) * p395;

                return v399 + (p397 + (p398 - p397) * p395 - v399) * p395;
            end;

            Shared2.loop = loop;

            return true;
        end },
    { "C17_ResizeHelpers", function() -- Line: 2563
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);

            function shared.resizeparticle(p400, p401, p402) -- Line: 2566
                local v403 = p402 or "Size";

                if v403 == "Speed" then
                    p400.Speed = NumberRange.new(p400.Speed.Min * p401, p400.Speed.Max * p401);

                    return;
                end;

                for _, v in pairs({ p400 }) do
                    local v404 = {};

                    for _, v2 in pairs(v[v403].Keypoints) do
                        table.insert(v404, NumberSequenceKeypoint.new(v2.Time, v2.Value * p401, v2.Envelope));
                    end;

                    v[v403] = NumberSequence.new(v404);
                end;
            end;

            function shared.resizemodel(p405, p406) -- Line: 2630
                -- upvalues: Shared2 (copy)
                local v407 = {};
                local v408 = {};
                local v409 = {};

                for _, descendant in pairs(p405:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        table.insert(v407, descendant);
                    elseif descendant:IsA("JointInstance") then
                        table.insert(v408, descendant);
                    elseif descendant:IsA("DataModelMesh") then
                        table.insert(v409, descendant);
                    end;
                end;

                local function waitAFrame() -- Line: 2644
                    return game:service("RunService").Heartbeat:wait();
                end;

                local u410 = {};

                function Shared2.g_getPartBounds(p411) -- Line: 2650
                    local u412 = (1 / 0);
                    local u413 = (1 / 0);
                    local u414 = (1 / 0);
                    local u415 = (-1 / 0);
                    local u416 = (-1 / 0);
                    local u417 = (-1 / 0);

                    local function checkPos(p418) -- Line: 2654
                        -- upvalues: u412 (ref), u413 (ref), u414 (ref), u415 (ref), u416 (ref), u417 (ref)
                        if p418.X < u412 then
                            u412 = p418.X;
                        end;

                        if p418.Y < u413 then
                            u413 = p418.Y;
                        end;

                        if p418.Z < u414 then
                            u414 = p418.Z;
                        end;

                        if u415 < p418.X then
                            u415 = p418.X;
                        end;

                        if u416 < p418.Y then
                            u416 = p418.Y;
                        end;

                        if u417 < p418.Z then
                            u417 = p418.Z;
                        end;
                    end;

                    for _, v in pairs(p411) do
                        local CFrame2 = v.CFrame;
                        local Size = v.Size;
                        local v419 = CFrame2 * CFrame.new(Size.X / 2, Size.Y / 2, Size.Z / 2);

                        if v419.X < u412 then
                            u412 = v419.X;
                        end;

                        if v419.Y < u413 then
                            u413 = v419.Y;
                        end;

                        if v419.Z < u414 then
                            u414 = v419.Z;
                        end;

                        if u415 < v419.X then
                            u415 = v419.X;
                        end;

                        if u416 < v419.Y then
                            u416 = v419.Y;
                        end;

                        if u417 < v419.Z then
                            u417 = v419.Z;
                        end;

                        local v420 = CFrame2 * CFrame.new(Size.X / -2, Size.Y / 2, Size.Z / 2);

                        if v420.X < u412 then
                            u412 = v420.X;
                        end;

                        if v420.Y < u413 then
                            u413 = v420.Y;
                        end;

                        if v420.Z < u414 then
                            u414 = v420.Z;
                        end;

                        if u415 < v420.X then
                            u415 = v420.X;
                        end;

                        if u416 < v420.Y then
                            u416 = v420.Y;
                        end;

                        if u417 < v420.Z then
                            u417 = v420.Z;
                        end;

                        local v421 = CFrame2 * CFrame.new(Size.X / -2, Size.Y / -2, Size.Z / 2);

                        if v421.X < u412 then
                            u412 = v421.X;
                        end;

                        if v421.Y < u413 then
                            u413 = v421.Y;
                        end;

                        if v421.Z < u414 then
                            u414 = v421.Z;
                        end;

                        if u415 < v421.X then
                            u415 = v421.X;
                        end;

                        if u416 < v421.Y then
                            u416 = v421.Y;
                        end;

                        if u417 < v421.Z then
                            u417 = v421.Z;
                        end;

                        local v422 = CFrame2 * CFrame.new(Size.X / -2, Size.Y / -2, Size.Z / -2);

                        if v422.X < u412 then
                            u412 = v422.X;
                        end;

                        if v422.Y < u413 then
                            u413 = v422.Y;
                        end;

                        if v422.Z < u414 then
                            u414 = v422.Z;
                        end;

                        if u415 < v422.X then
                            u415 = v422.X;
                        end;

                        if u416 < v422.Y then
                            u416 = v422.Y;
                        end;

                        if u417 < v422.Z then
                            u417 = v422.Z;
                        end;

                        local v423 = CFrame2 * CFrame.new(Size.X / 2, Size.Y / -2, Size.Z / 2);

                        if v423.X < u412 then
                            u412 = v423.X;
                        end;

                        if v423.Y < u413 then
                            u413 = v423.Y;
                        end;

                        if v423.Z < u414 then
                            u414 = v423.Z;
                        end;

                        if u415 < v423.X then
                            u415 = v423.X;
                        end;

                        if u416 < v423.Y then
                            u416 = v423.Y;
                        end;

                        if u417 < v423.Z then
                            u417 = v423.Z;
                        end;

                        local v424 = CFrame2 * CFrame.new(Size.X / 2, Size.Y / -2, Size.Z / -2);

                        if v424.X < u412 then
                            u412 = v424.X;
                        end;

                        if v424.Y < u413 then
                            u413 = v424.Y;
                        end;

                        if v424.Z < u414 then
                            u414 = v424.Z;
                        end;

                        if u415 < v424.X then
                            u415 = v424.X;
                        end;

                        if u416 < v424.Y then
                            u416 = v424.Y;
                        end;

                        if u417 < v424.Z then
                            u417 = v424.Z;
                        end;

                        local v425 = CFrame2 * CFrame.new(Size.X / 2, Size.Y / 2, Size.Z / -2);

                        if v425.X < u412 then
                            u412 = v425.X;
                        end;

                        if v425.Y < u413 then
                            u413 = v425.Y;
                        end;

                        if v425.Z < u414 then
                            u414 = v425.Z;
                        end;

                        if u415 < v425.X then
                            u415 = v425.X;
                        end;

                        if u416 < v425.Y then
                            u416 = v425.Y;
                        end;

                        if u417 < v425.Z then
                            u417 = v425.Z;
                        end;

                        local v426 = CFrame2 * CFrame.new(Size.X / -2, Size.Y / 2, Size.Z / -2);

                        if v426.X < u412 then
                            u412 = v426.X;
                        end;

                        if v426.Y < u413 then
                            u413 = v426.Y;
                        end;

                        if v426.Z < u414 then
                            u414 = v426.Z;
                        end;

                        if u415 < v426.X then
                            u415 = v426.X;
                        end;

                        if u416 < v426.Y then
                            u416 = v426.Y;
                        end;

                        if u417 < v426.Z then
                            u417 = v426.Z;
                        end;
                    end;

                    return Vector3.new(u412, u413, u414), Vector3.new(u415, u416, u417);
                end;

                function Shared2.g_resize(p427, p428, p429, p430, p431, p432) -- Line: 2697
                    -- upvalues: Shared2 (ref), u410 (copy)
                    tick();

                    if not p431 then
                        p431, p432 = Shared2.g_getPartBounds(p427);
                    end;

                    local v433 = tick();
                    local v434 = (p431 + p432) / 2;
                    local v435 = {};

                    for _, v in pairs(p428) do
                        if v.Part0 and v.Part1 then
                            table.insert(v435, {
                                v.ClassName,
                                v.Parent,
                                v.Name,
                                v.Part0,
                                v.Part1,
                                v.C0,
                                v.C1
                            });
                        end;

                        v:Destroy();

                        if u410.AntiFreeze and tick() - v433 > ANTI_FREEZE_WAIT then
                            game:service("RunService").Heartbeat:wait();
                            v433 = tick();
                        end;
                    end;

                    local v436 = {};

                    for _, v in pairs(p427) do
                        if not v436[v] then
                            v436[v] = true;
                            local Anchored = v.Anchored;
                            v.Anchored = true;

                            if u410.DoUnions or v:IsA("PartOperation") then
                                local _ = u410.DoUnions;
                            end;

                            local v437 = v.Position - v434;
                            local v438 = v.CFrame - v.Position;
                            local v439 = v.Size * p430;
                            v.Size = v439;

                            if v.Size ~= v439 then
                                if v:IsA("FormFactorPart") then
                                    v.FormFactor = "Custom";
                                    v.Size = v439;
                                end;

                                if v.Size ~= v439 then
                                    if u410.MeshSmall then
                                        v.CanCollide = false;
                                    end;

                                    local function getMesh(p440) -- Line: 2747
                                        return p440:FindFirstChildWhichIsA("SpecialMesh", true);
                                    end;

                                    local v441 = v:FindFirstChildWhichIsA("SpecialMesh", true);

                                    if v441 and not ((not v441:IsA("FileMesh") or v441.MeshId ~= "") and v441:IsA("FileMesh")) then
                                        v441.Scale = v441.Scale * v439 / v.Size;
                                    end;
                                end;
                            end;

                            v.CFrame = CFrame.new(v437 * p430 + v434) * v438;
                            v.Anchored = Anchored;

                            if u410.AntiFreeze and tick() - v433 > ANTI_FREEZE_WAIT then
                                game:service("RunService").Heartbeat:wait();
                                v433 = tick();
                            end;
                        end;
                    end;

                    local _ = u410.DoJoints;

                    for _, v in pairs(v435) do
                        local v442, v443, v444, v445, v446, v447, v448 = unpack(v);
                        local Instance_new_ret = Instance.new(v442);
                        Instance_new_ret.Name = v444;
                        Instance_new_ret.Part0 = v445;
                        Instance_new_ret.Part1 = v446;
                        Instance_new_ret.C0 = CFrame.new(v447.p * p430) * (v447 - v447.p);
                        Instance_new_ret.C1 = CFrame.new(v448.p * p430) * (v448 - v448.p);
                        Instance_new_ret.Parent = v443;

                        if u410.AntiFreeze and tick() - v433 > ANTI_FREEZE_WAIT then
                            game:service("RunService").Heartbeat:wait();
                            v433 = tick();
                        end;
                    end;

                    for _, v in pairs(p429) do
                        if v:IsA("FileMesh") and (v.MeshId ~= "" and v.Parent:IsA("BasePart")) then
                            v.Scale = v.Scale * p430;
                        end;
                    end;
                end;

                Shared2.g_resize(v407, v408, v409, Vector3.new(1, 1, 1) * p406);
            end;

            function Shared2.modelinfo(p449, p450) -- Line: 2575
                if typeof(p449) == "Instance" then
                    p449 = p449:GetDescendants();
                end;

                local v451 = p450 or CFrame.new();
                local math_abs = math.abs;
                local v452 = (-1 / 0);
                local v453 = (-1 / 0);
                local v454 = (-1 / 0);
                local v455 = (1 / 0);
                local v456 = (1 / 0);
                local v457 = (1 / 0);

                for _, v in pairs(p449) do
                    if v:IsA("BasePart") then
                        local v458 = v451:toObjectSpace(v.CFrame);
                        local Size = v.Size;
                        local X = Size.X;
                        local Y = Size.Y;
                        local Z = Size.Z;
                        local v459, v460, v461, v462, v463, v464, v465, v466, v467, v468, v469, v470 = v458:components();
                        local v471 = 0.5 * (math_abs(v462) * X + math_abs(v463) * Y + math_abs(v464) * Z);
                        local v472 = 0.5 * (math_abs(v465) * X + math_abs(v466) * Y + math_abs(v467) * Z);
                        local v473 = 0.5 * (math_abs(v468) * X + math_abs(v469) * Y + math_abs(v470) * Z);

                        if v459 - v471 < v455 then
                            v455 = v459 - v471;
                        end;

                        if v460 - v472 < v456 then
                            v456 = v460 - v472;
                        end;

                        if v461 - v473 < v457 then
                            v457 = v461 - v473;
                        end;

                        if v452 < v459 + v471 then
                            v452 = v459 + v471;
                        end;

                        if v453 < v460 + v472 then
                            v453 = v460 + v472;
                        end;

                        if v454 < v461 + v473 then
                            v454 = v461 + v473;
                        end;
                    end;
                end;

                local Vector3_new_ret = Vector3.new(v455, v456, v457);
                local Vector3_new_ret2 = Vector3.new(v452, v453, v454);

                return v451 - v451.p + v451:pointToWorldSpace((Vector3_new_ret2 + Vector3_new_ret) / 2), Vector3_new_ret2 - Vector3_new_ret;
            end;

            return true;
        end },
    { "C18_VfxToolkit", function() -- Line: 2813
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local ts = Shared2.ts;
            local vfxrate = Shared2.vfxrate;
            local smartEmit = Shared2.smartEmit;
            local BoatTween = require(game.ReplicatedStorage.BoatTween);

            function Shared2.g_Emit(u474: any, p475: boolean) -- Line: 3198
                -- upvalues: smartEmit (copy)
                local v476;

                if u474:IsA("ParticleEmitter") then
                    v476 = { u474 };
                elseif typeof(u474) == "table" then
                    v476 = u474;
                else
                    v476 = u474:GetDescendants();
                end;

                local v477 = 0;

                for _, v in v476 do
                    if v:IsA("ParticleEmitter") then
                        local Attributes = v:GetAttributes();
                        local EmitCount = Attributes.EmitCount;

                        if EmitCount then
                            local v478 = (typeof(v.Lifetime) == "NumberRange" and v.Lifetime.Max or v.Lifetime) / v.TimeScale;
                            local EmitDelay = Attributes.EmitDelay;

                            if EmitDelay and EmitDelay > 0 then
                                v478 = v478 + EmitDelay;
                                task.delay(EmitDelay, function() -- Line: 3226
                                    -- upvalues: smartEmit (ref), v (copy)
                                    smartEmit(v, v:GetAttribute("EmitCount"));
                                end);
                            else
                                smartEmit(v, EmitCount);
                            end;

                            if p475 then
                                task.delay(v478, v.Destroy, v);

                                if v477 < v478 then
                                    v477 = v478;
                                end;
                            end;
                        end;
                    end;
                end;

                if p475 and typeof(u474) == "Instance" then
                    task.delay(v477, function() -- Line: 3243
                        -- upvalues: u474 (copy)
                        u474:Destroy();
                    end);
                end;
            end;

            local u479 = {
                FollowUpKick = {
                    Length = 0.383,
                    CF = {
                        {
                            Time = 0,
                            Value = CFrame.new(-0.4329986572265625, -0.7049999237060547, -0.173004150390625) * CFrame.Angles(-2.931734264329995, 0.7261442352922407, -0.56327010949613)
                        },
                        {
                            Time = 0.05,
                            Value = CFrame.new(-0.4329986572265625, -0.7049999237060547, -0.173004150390625) * CFrame.Angles(-2.931734264329995, 0.7261442352922407, -0.56327010949613)
                        },
                        {
                            Time = 0.25,
                            Value = CFrame.new(-0.4329986572265625, -0.7049999237060547, -0.173004150390625) * CFrame.Angles(0.37625808014493756, -0.8867843396457988, -2.6789756820561763)
                        },
                        {
                            Time = 0.383,
                            Value = CFrame.new(-0.4329986572265625, -0.7049999237060547, -0.173004150390625) * CFrame.Angles(-2.5432239728360573, 1.085315542060154, -0.6489657757690516)
                        }
                    },
                    Transparency = { {
                            Time = 0,
                            Value = 1
                        }, {
                            Time = 0.35,
                            Value = 0.5
                        }, {
                            Time = 0.383,
                            Value = 1
                        } }
                }
            };

            function Shared2.g_QuickWeld(p480: userdata?, p481: userdata?, p482: userdata?, p483: any, p484: any) -- Line: 3555
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = p480;
                WeldConstraint.Part1 = p481;
                WeldConstraint.Parent = p482;

                if p484 then
                    p480.Parent = workspace.Thrown;
                    table.insert(p483, p480);
                    table.insert(p483, WeldConstraint);
                end;

                return WeldConstraint;
            end;

            function Shared2.g_dtwait(p485) -- Line: 3570
                return p485 <= 0 and 0 or task.wait(p485);
            end;

            function Shared2.g_QuickWeldNew(p486) -- Line: 3575
                local FX = p486.FX;
                local v487 = p486.C0 or CFrame.new(0, 0, 0);
                local P = p486.P;
                local Maid = p486.Maid;
                FX = FX;
                local u488;

                if typeof(FX) == "Instance" and FX:IsA("Model") then
                    u488 = FX.PrimaryPart;
                else
                    u488 = FX;
                end;

                pcall(function() -- Line: 3583
                    -- upvalues: u488 (ref)
                    u488.Anchored = false;
                    u488.CanCollide = false;
                    u488.Massless = true;
                end);
                local v489 = FX:Clone();
                local Weld = Instance.new("Weld");

                if v489:IsA("Model") then
                    Weld.Part0 = v489.PrimaryPart;
                else
                    Weld.Part0 = v489;
                end;

                Weld.Part1 = P;
                Weld.C0 = v487;
                Weld.Parent = v489;
                v489.Parent = workspace.Thrown;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if typeof(P) == "Instance" and (Destruction.RideOf and Destruction.RideOf(P)) then
                    for _, descendant in v489:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") and not descendant.LockedToPart then
                            descendant.LockedToPart = true;
                            descendant:SetAttribute("RideLocked", true);
                        end;
                    end;
                end;

                Maid:give(v489);

                return v489, Weld;
            end;

            function Shared2.PlayTween(p490, p491, u492) -- Line: 2820
                -- upvalues: BoatTween (copy)
                local u493 = BoatTween:Create(p490, p491);
                u493:Play();
                local u494 = u493.Completed:Once(function() -- Line: 2824
                    -- upvalues: u492 (copy), u493 (copy)
                    if u492 then
                        u492();
                    end;

                    u493:Destroy();
                end);
                task.delay(p491.Time, function() -- Line: 2830
                    -- upvalues: u494 (copy), u493 (copy)
                    u494:Disconnect();
                    u493:Destroy();
                end);
            end;

            function Shared2.PlayMesh(u495) -- Line: 2836
                task.spawn(function() -- Line: 2837
                    -- upvalues: u495 (copy)
                    local Model = u495.Model;
                    local u496 = u495.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
                    local Start = Model:FindFirstChild("Start");
                    local End = Model:FindFirstChild("End");
                    local Stay = u495.Stay;
                    local Anchor = u495.Anchor;
                    local u497 = u495.EndT or 1;
                    local Del = u495.Del;
                    local Skip = u495.Skip;

                    if not (Start and End) then
                        return;
                    end;

                    Model.PrimaryPart = Start;

                    if not Skip then
                        for _, child in pairs(Model:GetChildren()) do
                            if child:IsA("BasePart") then
                                child.CanCollide = false;
                                child.Anchored = true;
                            end;
                        end;
                    end;

                    if Anchor then
                        Model:SetPrimaryPartCFrame(Anchor);
                    end;

                    if u495.T then
                        Start.Transparency = u495.T;
                    end;

                    End.Transparency = 1;
                    Model.Parent = workspace.Thrown;
                    local u498 = Start:FindFirstChildOfClass("Decal");
                    local u499 = Start:FindFirstChildOfClass("SpecialMesh");
                    local u500 = End:FindFirstChildOfClass("SpecialMesh");
                    local v501 = End:FindFirstChildOfClass("Decal");

                    if v501 and not Skip then
                        v501.Transparency = 1;
                    end;

                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v502 = nil;
                    local v503 = nil;

                    if Start.Anchored then
                        if typeof(u495.Rider) == "Instance" and Destruction.RideOf then
                            v502, v503 = Destruction.RideOf(u495.Rider);
                        end;

                        if not (v502 and v503) then
                            v502, v503 = Destruction.RidePart(Start.Position);
                        end;
                    end;

                    local u504;

                    if v502 and v503 then
                        u504 = Instance.new("CFrameValue");
                        u504.Value = Start.CFrame;
                        Destruction.RideFollow(Start, u504, v502, v503:Inverse(), (Del or 0) + u496.DelayTime + u496.Time * (math.max(u496.RepeatCount, 0) + 1) * (u496.Reverses and 2 or 1) + 0.1);
                    else
                        u504 = nil;
                    end;

                    local function pmGoal(p505) -- Line: 2892
                        -- upvalues: u504 (ref), u496 (copy)
                        if u504 then
                            game:GetService("TweenService"):Create(u504, u496, {
                                Value = p505.CFrame
                            }):Play();
                            p505.CFrame = nil;
                        end;

                        return p505;
                    end;

                    local u506 = nil;

                    if Del then
                        game:GetService("TweenService"):Create(Start, u496, (pmGoal({
                            Size = End.Size,
                            CFrame = End.CFrame
                        }))):Play();
                        task.delay(Del, function() -- Line: 2904
                            -- upvalues: u506 (ref), Start (copy), u496 (copy), u497 (copy), u498 (copy), u499 (copy), u500 (copy)
                            u506 = game:GetService("TweenService"):Create(Start, u496, {
                                Transparency = u497
                            });
                            u506:Play();

                            if u498 then
                                for _, child in pairs(Start:GetChildren()) do
                                    if child:IsA("Decal") then
                                        game:GetService("TweenService"):Create(child, u496, {
                                            Transparency = u497
                                        }):Play();
                                    end;
                                end;
                            end;

                            if u499 then
                                u506 = game:GetService("TweenService"):Create(u499, u496, {
                                    Scale = u500.Scale
                                }):Play();
                            end;
                        end);
                    else
                        if u499 then
                            game:GetService("TweenService"):Create(u499, u496, {
                                Scale = u500.Scale
                            }):Play();
                        end;

                        if u498 then
                            for _, child in pairs(Start:GetChildren()) do
                                if child:IsA("Decal") then
                                    game:GetService("TweenService"):Create(child, u496, {
                                        Transparency = u497
                                    }):Play();
                                end;
                            end;

                            u506 = game:GetService("TweenService"):Create(Start, u496, (pmGoal({
                                Size = End.Size,
                                CFrame = End.CFrame
                            })));
                            u506:Play();
                        else
                            u506 = game:GetService("TweenService"):Create(Start, u496, (pmGoal({
                                Size = End.Size,
                                Transparency = u497,
                                CFrame = End.CFrame
                            })));
                            u506:Play();
                        end;
                    end;

                    if not Stay then
                        if Del then
                            task.wait(Del + 0.1);
                        end;

                        u506.Completed:Connect(function() -- Line: 2947
                            -- upvalues: Model (copy)
                            Model:Destroy();
                        end);
                    end;
                end);
            end;

            function Shared2.RideTween(p507, p508, p509, p510) -- Line: 2957
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v511 = nil;
                local v512 = nil;

                if (p509.CFrame or p509.Position) and (p507:IsA("BasePart") and p507.Anchored) then
                    if typeof(p510) == "Instance" and Destruction.RideOf then
                        v511, v512 = Destruction.RideOf(p510);
                    end;

                    if not (v511 and v512) then
                        v511 = nil;
                        v512 = nil;
                        local v513 = Destruction.RideRests and Destruction.RideRests(p507, p509.CFrame or p507.CFrame - p507.Position + p509.Position);
                        local v514;

                        if Destruction.RideRests and v513 == nil then
                            v514 = Destruction.RideRests(p507) or nil;
                        else
                            v514 = nil;
                        end;

                        if v513 == "world" or v514 == "world" then
                            if Destruction.RideLoose then
                                Destruction.RideLoose(p507);
                            end;
                        else
                            if Destruction.RideStuck then
                                v511, v512 = Destruction.RideStuck(p507);
                            end;

                            if not v511 and Destruction.RidePart then
                                v511, v512 = Destruction.RidePart(p507.Position);
                            end;
                        end;
                    end;
                end;

                if not (v511 and v512) then
                    local v515 = game:GetService("TweenService"):Create(p507, p508, p509);
                    v515:Play();

                    return v515;
                end;

                local v516 = p509.CFrame or p507.CFrame - p507.Position + p509.Position;
                local v517 = {};

                for i, v in p509 do
                    if i ~= "CFrame" and i ~= "Position" then
                        v517[i] = v;
                    end;
                end;

                local CFrameValue = Instance.new("CFrameValue");
                CFrameValue.Value = p507.CFrame;
                local v518 = game:GetService("TweenService"):Create(CFrameValue, p508, {
                    Value = v516
                });
                v518:Play();
                Destruction.RideFollow(p507, CFrameValue, v511, v512:Inverse(), p508.DelayTime + p508.Time * (math.max(p508.RepeatCount, 0) + 1) * (p508.Reverses and 2 or 1) + 0.1, true);

                if not next(v517) then
                    return v518;
                end;

                local v519 = game:GetService("TweenService"):Create(p507, p508, v517);
                v519:Play();

                return v519;
            end;

            function Shared2.RidePin(p520, p521, p522, p523) -- Line: 3007
                if typeof(p520) ~= "Instance" or typeof(p521) ~= "Instance" then
                    return;
                end;

                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v524, v525;

                if Destruction.RideOf then
                    v524, v525 = Destruction.RideOf(p521);
                else
                    v524 = nil;
                    v525 = nil;
                end;

                if not (v524 and (v525 and Destruction.RideFollow)) then
                    return;
                end;

                local v526 = p520:IsA("BasePart") and ({ p520 } or {}) or {};

                for _, descendant in p520:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        table.insert(v526, descendant);
                    end;
                end;

                for _, v in v526 do
                    if p523 and (not v.Anchored and #v:GetJoints() == 0) then
                        v.Anchored = true;
                    end;

                    if v.Anchored then
                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = v.CFrame;
                        Destruction.RideFollow(v, CFrameValue, v524, v525:Inverse(), p522 or 5, "adopt");
                    end;
                end;
            end;

            function Shared2.RideCapture(p527, p528, u529, u530, u531) -- Line: 3037
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if typeof(p527) ~= "Instance" or not (Destruction.RideOf and (Destruction.RideFollow and Destruction.RideFrame)) then
                    return;
                end;

                local u532 = Destruction.RideOf(p527);

                if not u532 then
                    return;
                end;

                local u533 = os.clock() + (p528 or 10);
                local u534 = nil;
                u534 = workspace.Thrown.ChildAdded:Connect(function(u535) -- Line: 3048
                    -- upvalues: u533 (copy), u534 (ref), Destruction (copy), u532 (copy), u529 (copy), u530 (copy), u531 (copy)
                    if u533 < os.clock() then
                        u534:Disconnect();

                        return;
                    end;

                    task.defer(function() -- Line: 3053
                        -- upvalues: u535 (copy), Destruction (ref), u532 (ref), u529 (ref), u530 (ref), u531 (ref), u533 (ref)
                        if not u535.Parent or u535:FindFirstChild("Start") and u535:FindFirstChild("End") then
                            return;
                        end;

                        local v536 = Destruction.RideFrame(u532);

                        if not v536 then
                            return;
                        end;

                        local v537 = u535:IsA("BasePart") and { u535 } or {};

                        for _, descendant in u535:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                table.insert(v537, descendant);
                            end;
                        end;

                        for _, v in v537 do
                            if v.Anchored and not v:GetAttribute("RideOwn") then
                                local v538 = v536:PointToObjectSpace(v.Position);

                                if math.abs(v538.X) <= (u529 or 80) and (v538.Y >= -30 and (v538.Y <= (u530 or 150) and math.abs(v538.Z) <= (u531 or 260))) then
                                    local CFrameValue = Instance.new("CFrameValue");
                                    CFrameValue.Value = v.CFrame;
                                    Destruction.RideFollow(v, CFrameValue, u532, v536:Inverse(), u533 - os.clock() + 2, "adopt");
                                end;
                            end;
                        end;
                    end);
                end);
                task.delay((p528 or 10) + 0.1, function() -- Line: 3079
                    -- upvalues: u534 (ref)
                    if u534.Connected then
                        u534:Disconnect();
                    end;
                end);
            end;

            function Shared2.RideShrink(p539, p540, p541, p542) -- Line: 3086
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v543;

                if typeof(p539) == "Instance" then
                    v543 = p539:IsA("Model") and p539.PrimaryPart or (p539 or nil);
                else
                    v543 = nil;
                end;

                if not (v543 and (v543:IsA("BasePart") and (Destruction.RideOf and Destruction.RideOf(v543)))) then
                    return;
                end;

                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                RaycastParams_new_ret.RespectCanCollide = true;
                local v544 = workspace:Blockcast(v543.CFrame + Vector3.new(0, 1.5, 0), Vector3.new(2, 2, 2), Vector3.new(0, p541 + 6, 0), RaycastParams_new_ret);

                if not v544 then
                    return;
                end;

                local math_clamp_ret = math.clamp(v544.Distance / p541, 0.05, 1);

                if math_clamp_ret >= 1 then
                    return;
                end;

                local u545 = {};

                for _, v in p540 do
                    u545["rbxassetid://" .. v] = true;
                end;

                local u546 = os.clock() + (p542 or 8);
                local u547 = nil;
                u547 = game:GetService("RunService").Stepped:Connect(function() -- Line: 3110
                    -- upvalues: u546 (copy), u547 (ref), u545 (copy), math_clamp_ret (copy)
                    if u546 < os.clock() then
                        u547:Disconnect();

                        return;
                    end;

                    for _, child in workspace.Live:GetChildren() do
                        local v548 = child:FindFirstChildOfClass("Humanoid");

                        if v548 then
                            v548 = v548:FindFirstChildOfClass("Animator");
                        end;

                        local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart then
                            HumanoidRootPart = HumanoidRootPart:FindFirstChild("RootJoint");
                        end;

                        if v548 and (HumanoidRootPart and HumanoidRootPart:IsA("Motor6D")) then
                            for _, v in v548:GetPlayingAnimationTracks() do
                                if u545[v.Animation.AnimationId] then
                                    local Transform = HumanoidRootPart.Transform;
                                    HumanoidRootPart.Transform = CFrame.new(Transform.Position * math_clamp_ret) * Transform.Rotation;
                                    break;
                                end;
                            end;
                        end;
                    end;
                end);
            end;

            function Shared2.CraterBlocked(p549) -- Line: 3133
                if typeof(p549) ~= "Instance" or (p549 == workspace.Terrain or not p549:IsA("BasePart")) then
                    return false;
                end;

                local v550 = p549:FindFirstAncestorWhichIsA("Model");

                while v550 do
                    if v550:GetAttribute("CarS") ~= nil then
                        local success, result = pcall(require, game.ReplicatedStorage.Destruction);

                        if not (success and (type(result) == "table" and result)) then
                            result = nil;
                        end;

                        if result and result.RideSource then
                            p549 = result.RideSource(p549) or p549;
                        end;

                        return p549:GetAttribute(result and (result.ClassAttribute or "DestructionClass") or "DestructionClass") ~= (result and result.SturdyClass or "Sturdy");
                    end;

                    v550 = v550:FindFirstAncestorWhichIsA("Model");
                end;

                local success, result = pcall(require, game.ReplicatedStorage.Destruction);

                if success and (type(result) == "table" and result.sturdy) then
                    local v551;

                    if result.splitPartsToSourcePart then
                        v551 = result.splitPartsToSourcePart[p549] or p549;
                    else
                        v551 = p549;
                    end;

                    if result.sturdy[v551] then
                        return false;
                    end;
                end;

                if p549:GetAttribute("DID") ~= nil then
                    return true;
                end;

                local DestructibleMap = workspace:FindFirstChild("DestructibleMap");

                if DestructibleMap and p549:IsDescendantOf(DestructibleMap) then
                    return true;
                end;

                local v552 = p549:FindFirstAncestorWhichIsA("Model");

                while v552 do
                    if v552:GetAttribute("CarS") ~= nil then
                        return true;
                    end;

                    v552 = v552:FindFirstAncestorWhichIsA("Model");
                end;

                local success2, result2 = pcall(require, game.ReplicatedStorage.Destruction);

                return success2 and (type(result2) == "table" and (result2.IsDestructible and result2.IsDestructible(p549))) and true or false;
            end;

            function Shared2.RaiseZIndex(p553) -- Line: 3175
                local Count = p553.Count;

                for _, descendant in pairs(p553.FX:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.ZOffset = descendant.ZOffset + Count;
                    end;
                end;
            end;

            function Shared2.LifeScale(p554) -- Line: 3186
                local Scale = p554.Scale;

                for _, descendant in pairs(p554.FX:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * Scale, descendant.Lifetime.Max * Scale);
                    end;
                end;
            end;

            function Shared2.QuickFX(p555) -- Line: 3249
                local Anchor = p555.Anchor;
                local v556 = p555.FX:Clone();

                if v556:IsA("Model") then
                    v556:PivotTo(Anchor);
                elseif v556:IsA("BasePart") then
                    v556.CFrame = Anchor;
                end;

                if v556:IsA("Attachment") then
                    v556.Parent = Anchor;
                else
                    v556.Parent = workspace.Thrown;
                end;

                game.Debris:AddItem(v556, 30);

                return v556;
            end;

            function Shared2.PlayAttachment(p557, p558, p559) -- Line: 3272
                -- upvalues: smartEmit (copy), vfxrate (copy), ts (copy)
                for _, descendant in pairs(p557:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        local Attributes = descendant:GetAttributes();
                        local EmitDelay = Attributes.EmitDelay;

                        if EmitDelay then
                            task.delay(EmitDelay, function() -- Line: 3278
                                -- upvalues: smartEmit (ref), descendant (copy), Attributes (copy)
                                smartEmit(descendant, Attributes.EmitCount);
                            end);
                        else
                            smartEmit(descendant, Attributes.EmitCount);
                        end;

                        if Attributes.EmitDuration then
                            vfxrate(descendant);
                            descendant.Enabled = true;
                            task.delay(Attributes.EmitDuration, function() -- Line: 3289
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    if descendant:IsA("Beam") then
                        local Attributes = descendant:GetAttributes();
                        local Duration = Attributes.Duration;
                        local u560 = not (p559 and p559.TweenTime) and 0.5 or p559.TweenTime;

                        local function Shut_OFF() -- Line: 3306
                            -- upvalues: ts (ref), descendant (copy), u560 (ref)
                            ts:Create(descendant, TweenInfo.new(u560, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width1 = 0,
                                Width0 = 0
                            }):Play();
                        end;

                        (function() -- Line: 3309, Name: Turn_ON
                            -- upvalues: ts (ref), descendant (copy), u560 (ref), Attributes (copy)
                            ts:Create(descendant, TweenInfo.new(u560, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width1 = Attributes.Width1,
                                Width0 = Attributes.Width0
                            }):Play();
                        end)();

                        if Duration then
                            task.delay(Duration, function() -- Line: 3316
                                -- upvalues: Shut_OFF (copy)
                                Shut_OFF();
                            end);
                        end;
                    end;
                end;

                if p558 then
                    game.Debris:AddItem(p557, p558);
                end;
            end;

            function Shared2.Able(p561) -- Line: 3329
                local FX = p561.FX;

                if p561.On then
                    for _, descendant in pairs(FX:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") and not descendant:GetAttribute("Cosmetic") then
                            descendant.Enabled = true;
                        end;
                    end;

                    return;
                end;

                for _, descendant in pairs(FX:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and not descendant:GetAttribute("Cosmetic") then
                        descendant.Enabled = false;
                    end;
                end;
            end;

            function Shared2.PlayFlipBook(p562) -- Line: 3348
                local Mesh = p562.Mesh;
                local u563 = p562.Delta or 0.02;
                local DWC = p562.DWC;
                local u564 = p562.Repeat or 1;
                local u565 = p562.FPS or 1;
                local _ = p562.Loop;
                local Folder = Mesh:FindFirstChild("Folder");
                local Decal = Mesh:FindFirstChild("Decal");
                local u566 = DWC == nil and true or DWC;

                if Folder and Decal then
                    task.spawn(function() -- Line: 3364
                        -- upvalues: u564 (copy), Mesh (copy), Folder (copy), u565 (copy), Decal (copy), u563 (copy), u566 (ref)
                        for i = 1, u564 do
                            if not Mesh.Parent then
                                return;
                            end;

                            local _ = i;

                            for i2 = 1, #Folder:GetChildren(), u565 do
                                local v567 = Folder:FindFirstChild((tostring(i2))) or Folder:GetChildren()[#Folder:GetChildren()];

                                if v567 then
                                    Decal.Texture = v567.Texture;
                                end;

                                local v568;

                                if u563 == "Step" then
                                    game:GetService("RunService").RenderStepped:Wait();
                                    v568 = i2;
                                else
                                    task.wait(u563);
                                    v568 = i2;
                                end;
                            end;
                        end;

                        if u566 and u566 ~= false then
                            Mesh:Destroy();
                        end;
                    end);
                end;
            end;

            function Shared2.emulateEnvironment(p569, u570, p571) -- Line: 3391
                local u572 = {};

                for _, child in pairs(p569:GetChildren()) do
                    u572[child.Name] = child;
                end;

                local u580 = setmetatable({}, {
                    __index = function(p573, u574) -- Line: 3398, Name: __index
                        -- upvalues: u572 (ref), u570 (ref)
                        return {
                            Clone = function(p575) -- Line: 3400, Name: Clone
                                -- upvalues: u572 (ref), u574 (copy), u570 (ref)
                                local v576 = rawget(u572, u574):Clone();

                                if not table.find(u570, v576) then
                                    table.insert(u570, v576);
                                end;

                                return v576;
                            end,

                            GetChildren = function(p577) -- Line: 3409, Name: GetChildren
                                -- upvalues: u572 (ref), u574 (copy)
                                return rawget(u572, u574):GetChildren();
                            end,

                            GetAttribute = function(p578, p579) -- Line: 3414, Name: GetAttribute
                                -- upvalues: u572 (ref), u574 (copy)
                                return rawget(u572, u574):GetAttribute(p579);
                            end
                        };
                    end
                });
                local u581 = {
                    _maid = {}
                };

                function u581._maid.give(p582, p583) -- Line: 3425
                    -- upvalues: u570 (ref)
                    if not table.find(u570, p583) then
                        table.insert(u570, p583);
                    end;

                    return p583;
                end;

                function u581._maid.giveTask(p584, p585) -- Line: 3432
                    -- upvalues: u570 (ref)
                    if not table.find(u570, p585) then
                        table.insert(u570, p585);
                    end;

                    return p585;
                end;

                local function sd() -- Line: 3439
                    -- upvalues: u580 (ref), u581 (ref), u572 (ref), u570 (ref)
                    if u580 and u581 then
                        table.clear(u580);
                        table.clear(u581);
                    end;

                    if u572 then
                        table.clear(u572);
                        u572 = nil;
                    end;

                    u581 = nil;
                    u580 = nil;

                    if u570 then
                        for i, v in pairs(u570) do
                            if typeof(v) == "RBXScriptConnection" then
                                v:Disconnect();
                            elseif typeof(v) == "Instance" then
                                v:Destroy();
                            end;

                            u570[i] = nil;
                        end;

                        table.clear(u570);
                    end;

                    u570 = nil;
                end;

                local v586 = 10;

                if p571 == nil then
                    p571 = v586;
                elseif typeof(p571) ~= "number" then
                    p571 = v586;
                end;

                task.delay(p571, sd);

                return u580, u581, sd;
            end;

            function Shared2.RenderCrescent(p587: userdata, p588: string, p589: number, p590: userdata) -- Line: 3514
                -- upvalues: u479 (copy), ts (copy)
                local v591 = u479[p588];
                local u592 = p590:Clone();
                u592.Parent = workspace.Thrown;
                u592:WaitForChild("Weld").Part0 = p587:WaitForChild("HumanoidRootPart");
                u592.Decal.Transparency = 1;
                u592.Weld.C0 = v591.CF[1].Value;
                local u593 = p589 or 1;

                for i, v in pairs(v591.CF) do
                    local u594 = v.Time - (v591.CF[i - 1] and (v591.CF[i - 1].Time or 0) or 0);
                    task.delay((v591.CF[i - 1] and (v591.CF[i - 1].Time or 0) or 0) / u593, function() -- Line: 3536
                        -- upvalues: ts (ref), u592 (copy), u594 (copy), u593 (copy), v (copy)
                        ts:Create(u592.Weld, TweenInfo.new(u594 / u593, Enum.EasingStyle.Linear), {
                            C0 = v.Value
                        }):Play();
                    end);
                end;

                for i, v in pairs(v591.Transparency) do
                    local u595 = v.Time - (v591.Transparency[i - 1] and (v591.Transparency[i - 1].Time or 0) or 0);
                    task.delay((v591.Transparency[i - 1] and (v591.Transparency[i - 1].Time or 0) or 0) / u593, function() -- Line: 3545
                        -- upvalues: ts (ref), u592 (copy), u595 (copy), u593 (copy), v (copy)
                        ts:Create(u592.Decal, TweenInfo.new(u595 / u593, Enum.EasingStyle.Linear), {
                            Transparency = v.Value
                        }):Play();
                    end);
                end;

                task.delay(v591.Length / u593, function() -- Line: 3550
                    -- upvalues: u592 (copy)
                    u592:Destroy();
                end);
            end;

            return true;
        end },
    { "C19_SkillBuilderDarken", function() -- Line: 3634
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local ts = Shared2.ts;
            local u596 = {};
            local u597 = {
                token = 0,
                conn = nil,
                baseLightingState = nil,
                pointLight = nil,
                root = nil
            };
            local RunService = game:GetService("RunService");

            local function _warnSkillBuilderDarkenThrottled(p598: string, p599: number, p600: string) -- Line: 3648
                -- upvalues: u596 (copy)
                local os_clock_ret = os.clock();

                if ((type(p599) ~= "number" or (p599 <= 0 or not p599)) and 0.5 or p599) > os_clock_ret - (u596[p598] or 0) then
                    return;
                end;

                u596[p598] = os_clock_ret;
            end;

            local function _skillBuilderDarkenToNumber(p601: any, p602: number, p603: number?, p604: number?) -- Line: 3659
                local v605 = tonumber(p601);

                if type(v605) == "number" and v605 == v605 then
                    p602 = v605;
                end;

                if type(p603) == "number" then
                    p602 = math.max(p603, p602);
                end;

                if type(p604) == "number" then
                    p602 = math.min(p604, p602);
                end;

                return p602;
            end;

            local function _skillBuilderDarkenToColor3(p606: any, p607) -- Line: 3673
                if typeof(p606) == "Color3" then
                    return p606;
                end;

                if typeof(p606) ~= "Vector3" then
                    return p607;
                end;

                local Color3_fromRGB = Color3.fromRGB;
                local math_floor_ret = math.floor(p606.X + 0.5);
                local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
                local math_floor_ret2 = math.floor(p606.Y + 0.5);
                local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 255);
                local math_floor_ret3 = math.floor(p606.Z + 0.5);

                return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(math_floor_ret3, 0, 255)));
            end;

            local function _resolveSkillBuilderDarkenEase(p608) -- Line: 3687
                if typeof(p608) == "EnumItem" and p608.EnumType == Enum.EasingStyle then
                    return p608;
                end;

                if type(p608) == "string" and Enum.EasingStyle[p608] then
                    return Enum.EasingStyle[p608];
                end;

                return Enum.EasingStyle.Sine;
            end;

            local function _captureSkillBuilderDarkenLightingState() -- Line: 3697
                local game_Lighting = game.Lighting;
                local v609 = {};
                local v610 = tonumber(game_Lighting.Brightness);
                local v611 = (type(v610) ~= "number" or v610 ~= v610) and 2 or v610;
                local math_max_ret = math.max(-10, v611);
                v609.Brightness = math.min(10, math_max_ret);
                v609.Ambient = game_Lighting.Ambient;
                v609.OutdoorAmbient = game_Lighting.OutdoorAmbient;
                local v612 = tonumber(game_Lighting.ClockTime);
                local v613 = (type(v612) ~= "number" or v612 ~= v612) and 12 or v612;
                local math_max_ret2 = math.max(0, v613);
                v609.ClockTime = math.min(24, math_max_ret2);
                local v614 = tonumber(game_Lighting.ExposureCompensation);
                local v615 = (type(v614) ~= "number" or v614 ~= v614) and 0 or v614;
                local math_max_ret3 = math.max(-10, v615);
                v609.ExposureCompensation = math.min(10, math_max_ret3);
                local v616 = tonumber(game_Lighting.EnvironmentDiffuseScale);
                local v617 = (type(v616) ~= "number" or v616 ~= v616) and 0 or v616;
                local math_max_ret4 = math.max(0, v617);
                v609.EnvironmentDiffuseScale = math.min(1, math_max_ret4);
                local v618 = tonumber(game_Lighting.EnvironmentSpecularScale);
                local v619 = (type(v618) ~= "number" or v618 ~= v618) and 0 or v618;
                local math_max_ret5 = math.max(0, v619);
                v609.EnvironmentSpecularScale = math.min(1, math_max_ret5);

                return v609;
            end;

            local function _applySkillBuilderDarkenLightingState(p620) -- Line: 3710
                -- upvalues: _skillBuilderDarkenToColor3 (copy)
                if type(p620) ~= "table" then
                    return;
                end;

                local game_Lighting = game.Lighting;
                local Brightness = game_Lighting.Brightness;
                local v621 = tonumber(p620.Brightness);

                if type(v621) == "number" and v621 == v621 then
                    Brightness = v621;
                end;

                local math_max_ret = math.max(-10, Brightness);
                game_Lighting.Brightness = math.min(10, math_max_ret);
                game_Lighting.Ambient = _skillBuilderDarkenToColor3(p620.Ambient, game_Lighting.Ambient);
                game_Lighting.OutdoorAmbient = _skillBuilderDarkenToColor3(p620.OutdoorAmbient, game_Lighting.OutdoorAmbient);
                local ClockTime = game_Lighting.ClockTime;
                local v622 = tonumber(p620.ClockTime);

                if type(v622) == "number" and v622 == v622 then
                    ClockTime = v622;
                end;

                local math_max_ret2 = math.max(0, ClockTime);
                game_Lighting.ClockTime = math.min(24, math_max_ret2);
                local ExposureCompensation = game_Lighting.ExposureCompensation;
                local v623 = tonumber(p620.ExposureCompensation);

                if type(v623) == "number" and v623 == v623 then
                    ExposureCompensation = v623;
                end;

                local math_max_ret3 = math.max(-10, ExposureCompensation);
                game_Lighting.ExposureCompensation = math.min(10, math_max_ret3);
                local EnvironmentDiffuseScale = game_Lighting.EnvironmentDiffuseScale;
                local v624 = tonumber(p620.EnvironmentDiffuseScale);

                if type(v624) == "number" and v624 == v624 then
                    EnvironmentDiffuseScale = v624;
                end;

                local math_max_ret4 = math.max(0, EnvironmentDiffuseScale);
                game_Lighting.EnvironmentDiffuseScale = math.min(1, math_max_ret4);
                local EnvironmentSpecularScale = game_Lighting.EnvironmentSpecularScale;
                local v625 = tonumber(p620.EnvironmentSpecularScale);

                if type(v625) == "number" and v625 == v625 then
                    EnvironmentSpecularScale = v625;
                end;

                local math_max_ret5 = math.max(0, EnvironmentSpecularScale);
                game_Lighting.EnvironmentSpecularScale = math.min(1, math_max_ret5);
            end;

            local function _cleanupSkillBuilderDarkenPointLight() -- Line: 3724
                -- upvalues: u597 (copy)
                local v626 = u597;
                local pointLight = v626.pointLight;
                v626.pointLight = nil;
                v626.root = nil;

                if pointLight and pointLight.Parent then
                    pointLight:Destroy();
                end;
            end;

            local function _cancelSkillBuilderDarkenRuntime(p627: boolean?) -- Line: 3734
                -- upvalues: u597 (copy), _applySkillBuilderDarkenLightingState (copy)
                local v628 = u597;
                v628.token = v628.token + 1;

                if v628.conn then
                    v628.conn:Disconnect();
                    v628.conn = nil;
                end;

                local v629 = u597;
                local pointLight = v629.pointLight;
                v629.pointLight = nil;
                v629.root = nil;

                if pointLight and pointLight.Parent then
                    pointLight:Destroy();
                end;

                if p627 == true and type(v628.baseLightingState) == "table" then
                    _applySkillBuilderDarkenLightingState(v628.baseLightingState);
                end;

                v628.baseLightingState = nil;
            end;

            local function _resolveSkillBuilderDarkenRoot(p630) -- Line: 3748
                if typeof(p630) ~= "Instance" then
                    return nil;
                end;

                if p630:IsA("BasePart") then
                    return p630;
                end;

                if p630:IsA("Model") then
                    return p630:FindFirstChild("HumanoidRootPart") or p630.PrimaryPart;
                end;

                return nil;
            end;

            local function _getSkillBuilderDarkenTimings(p631) -- Line: 3761
                local v632 = rawget(p631, "TweenIn");
                local v633 = tonumber(v632);
                local v634 = (type(v633) ~= "number" or v633 ~= v633) and 1 or v633;
                local math_max_ret = math.max(0, v634);
                local math_min_ret = math.min(60, math_max_ret);
                local v635 = rawget(p631, "HoldDuration");
                local v636 = tonumber(v635);
                local v637 = (type(v636) ~= "number" or v636 ~= v636) and 1.75 or v636;
                local math_max_ret2 = math.max(0, v637);
                local math_min_ret2 = math.min(60, math_max_ret2);
                local v638 = rawget(p631, "TweenOut");
                local v639 = tonumber(v638);
                local v640 = (type(v639) ~= "number" or v639 ~= v639) and 0.5 or v639;
                local math_max_ret3 = math.max(0, v640);
                local math_min_ret3 = math.min(60, math_max_ret3);

                return math_min_ret, math_min_ret2, math_min_ret3, math_min_ret + math_min_ret2 + math_min_ret3;
            end;

            local function _buildSkillBuilderDarkenTargetState(p641, p642) -- Line: 3768
                -- upvalues: _captureSkillBuilderDarkenLightingState (copy), _skillBuilderDarkenToColor3 (copy)
                local v643 = type(p641) == "table" and p641 and p641 or _captureSkillBuilderDarkenLightingState();
                local v644 = rawget(p642, "AffectClockTime") == true;
                local v645 = rawget(p642, "AffectExposure") == true;
                local v646 = rawget(p642, "AffectEnvironmentScales") == true;
                local v647 = {};
                local v648 = rawget(p642, "Brightness");
                local Brightness = v643.Brightness;
                local v649 = tonumber(v648);

                if type(v649) ~= "number" or v649 ~= v649 then
                    v649 = Brightness;
                end;

                local math_max_ret = math.max(-10, v649);
                v647.Brightness = math.min(10, math_max_ret);
                v647.Ambient = _skillBuilderDarkenToColor3(rawget(p642, "Ambient"), v643.Ambient);
                v647.OutdoorAmbient = _skillBuilderDarkenToColor3(rawget(p642, "OutdoorAmbient"), v643.OutdoorAmbient);
                local v650;

                if v644 then
                    local v651 = rawget(p642, "ClockTime");
                    local ClockTime = v643.ClockTime;
                    local v652 = tonumber(v651);

                    if type(v652) == "number" and v652 == v652 then
                        ClockTime = v652;
                    end;

                    local math_max_ret2 = math.max(0, ClockTime);
                    v650 = math.min(24, math_max_ret2) or v643.ClockTime;
                else
                    v650 = v643.ClockTime;
                end;

                v647.ClockTime = v650;
                local v653;

                if v645 then
                    local v654 = rawget(p642, "ExposureCompensation");
                    local ExposureCompensation = v643.ExposureCompensation;
                    local v655 = tonumber(v654);

                    if type(v655) == "number" and v655 == v655 then
                        ExposureCompensation = v655;
                    end;

                    local math_max_ret2 = math.max(-10, ExposureCompensation);
                    v653 = math.min(10, math_max_ret2) or v643.ExposureCompensation;
                else
                    v653 = v643.ExposureCompensation;
                end;

                v647.ExposureCompensation = v653;
                local v656;

                if v646 then
                    local v657 = rawget(p642, "EnvironmentDiffuseScale");
                    local EnvironmentDiffuseScale = v643.EnvironmentDiffuseScale;
                    local v658 = tonumber(v657);

                    if type(v658) == "number" and v658 == v658 then
                        EnvironmentDiffuseScale = v658;
                    end;

                    local math_max_ret2 = math.max(0, EnvironmentDiffuseScale);
                    v656 = math.min(1, math_max_ret2) or v643.EnvironmentDiffuseScale;
                else
                    v656 = v643.EnvironmentDiffuseScale;
                end;

                v647.EnvironmentDiffuseScale = v656;
                local v659;

                if v646 then
                    local v660 = rawget(p642, "EnvironmentSpecularScale");
                    local EnvironmentSpecularScale = v643.EnvironmentSpecularScale;
                    local v661 = tonumber(v660);

                    if type(v661) == "number" and v661 == v661 then
                        EnvironmentSpecularScale = v661;
                    end;

                    local math_max_ret2 = math.max(0, EnvironmentSpecularScale);
                    v659 = math.min(1, math_max_ret2) or v643.EnvironmentSpecularScale;
                else
                    v659 = v643.EnvironmentSpecularScale;
                end;

                v647.EnvironmentSpecularScale = v659;

                return v647;
            end;

            local function _sampleSkillBuilderDarkenBlend(p662: any, p663: number) -- Line: 3784
                -- upvalues: ts (copy)
                local v664 = rawget(p662, "TweenIn");
                local v665 = tonumber(v664);
                local v666 = (type(v665) ~= "number" or v665 ~= v665) and 1 or v665;
                local math_max_ret = math.max(0, v666);
                local math_min_ret = math.min(60, math_max_ret);
                local v667 = rawget(p662, "HoldDuration");
                local v668 = tonumber(v667);
                local v669 = (type(v668) ~= "number" or v668 ~= v668) and 1.75 or v668;
                local math_max_ret2 = math.max(0, v669);
                local math_min_ret2 = math.min(60, math_max_ret2);
                local v670 = rawget(p662, "TweenOut");
                local v671 = tonumber(v670);
                local v672 = (type(v671) ~= "number" or v671 ~= v671) and 0.5 or v671;
                local math_max_ret3 = math.max(0, v672);
                local math_min_ret3 = math.min(60, math_max_ret3);
                local _ = math_min_ret + math_min_ret2 + math_min_ret3;
                local v673 = tonumber(p663) or 0;
                local math_max_ret4 = math.max(0, v673);
                local v674 = rawget(p662, "EaseType");

                if typeof(v674) ~= "EnumItem" or v674.EnumType ~= Enum.EasingStyle then
                    if type(v674) == "string" and Enum.EasingStyle[v674] then
                        v674 = Enum.EasingStyle[v674];
                    else
                        v674 = Enum.EasingStyle.Sine;
                    end;
                end;

                if math_min_ret <= 0 then
                    return math_max_ret4 <= math_min_ret2 and 1 or (math_min_ret3 <= 0 and 0 or 1 - ts:GetValue(math.clamp((math_max_ret4 - math_min_ret2) / math_min_ret3, 0, 1), v674, Enum.EasingDirection.Out));
                end;

                if math_max_ret4 < math_min_ret then
                    return ts:GetValue(math.clamp(math_max_ret4 / math_min_ret, 0, 1), v674, Enum.EasingDirection.Out);
                end;

                local v675 = math_min_ret + math_min_ret2;

                return math_max_ret4 <= v675 and 1 or (math_min_ret3 <= 0 and 0 or 1 - ts:GetValue(math.clamp((math_max_ret4 - v675) / math_min_ret3, 0, 1), v674, Enum.EasingDirection.Out));
            end;

            local function _applySkillBuilderDarkenSample(p676: any, p677: any, p678: any, p679: number) -- Line: 3819
                -- upvalues: _captureSkillBuilderDarkenLightingState (copy), _buildSkillBuilderDarkenTargetState (copy), _sampleSkillBuilderDarkenBlend (copy), _applySkillBuilderDarkenLightingState (copy), u597 (copy), u596 (copy), _skillBuilderDarkenToColor3 (copy)
                local v680 = type(p676) == "table" and p676 and p676 or _captureSkillBuilderDarkenLightingState();
                local v681 = type(p677) == "table" and p677 and p677 or _buildSkillBuilderDarkenTargetState(v680, p678);
                local v682 = _sampleSkillBuilderDarkenBlend(p678, p679);
                local math_clamp_ret = math.clamp(v682, 0, 1);
                _applySkillBuilderDarkenLightingState({
                    Brightness = v680.Brightness + (v681.Brightness - v680.Brightness) * math_clamp_ret,
                    Ambient = v680.Ambient:Lerp(v681.Ambient, math_clamp_ret),
                    OutdoorAmbient = v680.OutdoorAmbient:Lerp(v681.OutdoorAmbient, math_clamp_ret),
                    ClockTime = v680.ClockTime + (v681.ClockTime - v680.ClockTime) * math_clamp_ret,
                    ExposureCompensation = v680.ExposureCompensation + (v681.ExposureCompensation - v680.ExposureCompensation) * math_clamp_ret,
                    EnvironmentDiffuseScale = v680.EnvironmentDiffuseScale + (v681.EnvironmentDiffuseScale - v680.EnvironmentDiffuseScale) * math_clamp_ret,
                    EnvironmentSpecularScale = v680.EnvironmentSpecularScale + (v681.EnvironmentSpecularScale - v680.EnvironmentSpecularScale) * math_clamp_ret
                });
                local v683 = u597;
                local v684 = rawget(p678, "UsePointLight") == true;
                local v685 = rawget(p678, "Root");

                if typeof(v685) == "Instance" then
                    if not v685:IsA("BasePart") then
                        if v685:IsA("Model") then
                            v685 = v685:FindFirstChild("HumanoidRootPart") or v685.PrimaryPart;
                        else
                            v685 = nil;
                        end;
                    end;
                else
                    v685 = nil;
                end;

                if v684 and not v685 then
                    local os_clock_ret = os.clock();

                    if os_clock_ret - (u596.missing_root or 0) >= 0.75 then
                        u596.missing_root = os_clock_ret;
                    end;
                end;

                if not (v684 and (v685 and math_clamp_ret > 0.0001)) then
                    local v686 = u597;
                    local pointLight = v686.pointLight;
                    v686.pointLight = nil;
                    v686.root = nil;

                    if pointLight and pointLight.Parent then
                        pointLight:Destroy();
                    end;

                    return;
                end;

                local pointLight = v683.pointLight;

                if not pointLight or pointLight.Parent ~= v685 then
                    local v687 = u597;
                    local pointLight2 = v687.pointLight;
                    v687.pointLight = nil;
                    v687.root = nil;

                    if pointLight2 and pointLight2.Parent then
                        pointLight2:Destroy();
                    end;

                    pointLight = Instance.new("PointLight");
                    pointLight.Name = "__SkillBuilderDarkenPointLight";
                    pointLight.Parent = v685;
                    v683.pointLight = pointLight;
                    v683.root = v685;
                end;

                pointLight.Enabled = true;
                pointLight.Color = _skillBuilderDarkenToColor3(rawget(p678, "PointLightColor"), Color3.new(1, 1, 1));
                local v688 = rawget(p678, "PointLightRange");
                local v689 = tonumber(v688);
                local v690 = (type(v689) ~= "number" or v689 ~= v689) and 6 or v689;
                local math_max_ret = math.max(0, v690);
                pointLight.Range = math.min(120, math_max_ret) * math_clamp_ret;
                local v691 = rawget(p678, "PointLightBrightness");
                local v692 = tonumber(v691);
                local v693 = (type(v692) ~= "number" or v692 ~= v692) and 1 or v692;
                local math_max_ret2 = math.max(0, v693);
                pointLight.Brightness = math.min(25, math_max_ret2) * math_clamp_ret;
            end;

            function Shared2._playSkillBuilderDarkenEnvironment(u694) -- Line: 3863
                -- upvalues: u597 (copy), _applySkillBuilderDarkenLightingState (copy), _captureSkillBuilderDarkenLightingState (copy), _buildSkillBuilderDarkenTargetState (copy), _applySkillBuilderDarkenSample (copy), RunService (copy)
                if type(u694) ~= "table" then
                    return;
                end;

                if rawget(u694, "Cancel") == true then
                    local v695 = u597;
                    v695.token = v695.token + 1;

                    if v695.conn then
                        v695.conn:Disconnect();
                        v695.conn = nil;
                    end;

                    local v696 = u597;
                    local pointLight = v696.pointLight;
                    v696.pointLight = nil;
                    v696.root = nil;

                    if pointLight and pointLight.Parent then
                        pointLight:Destroy();
                    end;

                    if type(v695.baseLightingState) == "table" then
                        _applySkillBuilderDarkenLightingState(v695.baseLightingState);
                    end;

                    v695.baseLightingState = nil;

                    return;
                end;

                local u697 = u597;
                u697.token = u697.token + 1;
                local token = u697.token;

                if u697.conn then
                    u697.conn:Disconnect();
                    u697.conn = nil;
                end;

                local baseLightingState = u697.baseLightingState;

                if type(baseLightingState) ~= "table" then
                    baseLightingState = _captureSkillBuilderDarkenLightingState();
                    u697.baseLightingState = baseLightingState;
                end;

                local u698 = _buildSkillBuilderDarkenTargetState(baseLightingState, u694);
                local v699 = rawget(u694, "StartOffsetSecs");
                local v700 = tonumber(v699) or 0;
                local math_max_ret = math.max(0, v700);
                local v701 = rawget(u694, "SampleOnly") == true;
                local v702 = rawget(u694, "TweenIn");
                local v703 = tonumber(v702);
                local v704 = (type(v703) ~= "number" or v703 ~= v703) and 1 or v703;
                local math_max_ret2 = math.max(0, v704);
                local math_min_ret = math.min(60, math_max_ret2);
                local v705 = rawget(u694, "HoldDuration");
                local v706 = tonumber(v705);
                local v707 = (type(v706) ~= "number" or v706 ~= v706) and 1.75 or v706;
                local math_max_ret3 = math.max(0, v707);
                local math_min_ret2 = math.min(60, math_max_ret3);
                local v708 = rawget(u694, "TweenOut");
                local v709 = tonumber(v708);
                local v710 = (type(v709) ~= "number" or v709 ~= v709) and 0.5 or v709;
                local math_max_ret4 = math.max(0, v710);
                local math_min_ret3 = math.min(60, math_max_ret4);
                local u711 = math_min_ret + math_min_ret2 + math_min_ret3;

                if u711 > 0 then
                    if u711 > math_max_ret then
                        _applySkillBuilderDarkenSample(baseLightingState, u698, u694, math_max_ret);

                        if v701 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        local u712 = nil;
                        u712 = RunService.Heartbeat:Connect(function() -- Line: 3918
                            -- upvalues: u697 (copy), token (copy), u712 (ref), math_max_ret (copy), os_clock_ret (copy), u711 (copy), _applySkillBuilderDarkenLightingState (ref), baseLightingState (ref), u597 (ref), _applySkillBuilderDarkenSample (ref), u698 (copy), u694 (copy)
                            if u697.token ~= token then
                                if u712 then
                                    u712:Disconnect();
                                end;

                                if u697.conn == u712 then
                                    u697.conn = nil;
                                end;

                                return;
                            end;

                            local v713 = math_max_ret + (os.clock() - os_clock_ret);

                            if u711 > v713 then
                                _applySkillBuilderDarkenSample(baseLightingState, u698, u694, v713);

                                return;
                            end;

                            if u712 then
                                u712:Disconnect();
                            end;

                            if u697.conn == u712 then
                                u697.conn = nil;
                            end;

                            _applySkillBuilderDarkenLightingState(baseLightingState);
                            local v714 = u597;
                            local pointLight = v714.pointLight;
                            v714.pointLight = nil;
                            v714.root = nil;

                            if pointLight and pointLight.Parent then
                                pointLight:Destroy();
                            end;

                            if u697.token == token then
                                u697.baseLightingState = nil;
                            end;
                        end);
                        u697.conn = u712;

                        return;
                    end;

                    _applySkillBuilderDarkenLightingState(baseLightingState);
                    local v715 = u597;
                    local pointLight = v715.pointLight;
                    v715.pointLight = nil;
                    v715.root = nil;

                    if pointLight and pointLight.Parent then
                        pointLight:Destroy();
                    end;

                    u697.baseLightingState = nil;

                    return;
                end;

                _applySkillBuilderDarkenSample(baseLightingState, u698, u694, 0);

                if v701 then
                    return;
                end;

                _applySkillBuilderDarkenLightingState(baseLightingState);
                local v716 = u597;
                local pointLight = v716.pointLight;
                v716.pointLight = nil;
                v716.root = nil;

                if pointLight and pointLight.Parent then
                    pointLight:Destroy();
                end;

                u697.baseLightingState = nil;
            end;

            return true;
        end },
    { "C20_RepfireStateAndAuraBinds", function() -- Line: 3955
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            Shared2.lastntween = 0;
            local MechCache = require(game.ReplicatedStorage.Resources:FindFirstChild("MechCache"));
            Shared2.zombieFlashState = {};
            Shared2.mechCache = MechCache;
            Shared2.MechCache = MechCache;

            function Shared2.aurabind(u717, p718, u719) -- Line: 3964
                if not (u717 and (p718 and (u719 and not u717:GetAttribute("bound")))) then
                    return;
                end;

                u717:SetAttribute("bound", true);
                local HumanoidRootPart = p718:FindFirstChild("HumanoidRootPart");

                if not HumanoidRootPart then
                    return;
                end;

                local u720 = {};

                for _, descendant in pairs(u719:GetDescendants()) do
                    if descendant:IsA("Attachment") and descendant.Name == "Wane" then
                        table.insert(u720, {
                            drag = Vector3.new(0, 0, 0),
                            att = descendant,
                            basepos = descendant.Position,
                            baserot = descendant.Rotation,
                            pos = descendant.Position,
                            rot = descendant.Rotation,
                            phase = (#u720 + 1) * 1.37
                        });
                    end;
                end;

                if #u720 == 0 then
                    return;
                end;

                local Position = HumanoidRootPart.Position;
                local u721 = Vector3.new(0, 0, 0);
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local Attribute = u719:GetAttribute("BreathRef");
                local u722;

                if typeof(Attribute) == "Color3" then
                    local CosmeticEdit = require(game.ReplicatedStorage.Resources.CosmeticEdit);
                    local u723 = {};

                    for _, descendant in ipairs(u719:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                            local v724 = descendant:GetAttribute("EditColor") or descendant.Color;

                            if CosmeticEdit.colored(v724) then
                                table.insert(u723, { descendant, v724 });
                            end;
                        end;
                    end;

                    local u725 = 0;
                    local u726 = nil;

                    u722 = function(p727, p728) -- Line: 4015
                        -- upvalues: u719 (copy), Attribute (copy), u726 (ref), u723 (copy), CosmeticEdit (copy), u725 (ref)
                        local v729 = u719:GetAttribute("BreathMain") or Attribute;

                        if u719:GetAttribute("BreathOff") then
                            if u726 ~= v729 then
                                u726 = v729;

                                for _, v in ipairs(u723) do
                                    v[1].Color = v729 == Attribute and v[2] or CosmeticEdit.recolor(v[2], Attribute, v729);
                                end;
                            end;

                            return;
                        end;

                        u726 = nil;

                        if p728 then
                            return;
                        end;

                        u725 = u725 + p727;

                        if u725 < 0.06666666666666667 then
                            return;
                        end;

                        u725 = 0;
                        local v730 = os.clock() / 3 % 1;
                        local v731 = v730 < 0.5 and v730 * 2 or 2 - v730 * 2;
                        local v732 = v729:Lerp(u719:GetAttribute("BreathAlt") or v729, v731 * v731 * (3 - 2 * v731));

                        for _, v in ipairs(u723) do
                            v[1].Color = CosmeticEdit.recolor(v[2], Attribute, v732);
                        end;
                    end;
                else
                    u722 = nil;
                end;

                local u733 = nil;
                u733 = game:GetService("RunService").RenderStepped:Connect(function(p734) -- Line: 4044
                    -- upvalues: u717 (copy), u733 (ref), u720 (copy), HumanoidRootPart (copy), Position (ref), u721 (ref), workspace_CurrentCamera (copy), u722 (ref)
                    if not u717:IsDescendantOf(workspace) then
                        u733:Disconnect();
                        table.clear(u720);

                        return;
                    end;

                    local Position2 = HumanoidRootPart.Position;
                    local v735 = HumanoidRootPart.CFrame:VectorToObjectSpace((Position2 - Position) / math.max(p734, 0.0001));
                    Position = Position2;
                    u721 = u721:Lerp(v735, 1 - math.exp(-8 * p734));
                    local v736 = (workspace_CurrentCamera.CFrame.Position - Position2).Magnitude > 150;

                    if u722 then
                        u722(p734, v736);
                    end;

                    if v736 then
                        return;
                    end;

                    local v737 = os.clock() * 3;
                    local v738 = 1 - math.exp(-6 * p734);
                    local v739 = 1 - math.exp(-12 * p734);
                    local Vector3_new_ret = Vector3.new(-u721.X * 0.01, -u721.Y * 0.005, -u721.Z * 0.01);
                    local math_rad_ret = math.rad(-u721.Z * 0.02);
                    local math_rad_ret2 = math.rad(u721.X * 0.02);
                    local Vector3_new_ret2 = Vector3.new(math_rad_ret, 0, math_rad_ret2);

                    for _, v in pairs(u720) do
                        local phase = v.phase;
                        local v740 = math.sin(v737 + phase) * 0.25;
                        local v741 = math.sin(v737 * 1.3 + phase * 0.7) * 0.25 * 0.5;
                        local v742 = math.cos(v737 * 0.9 + phase * 1.2) * 0.25;
                        local Vector3_new_ret3 = Vector3.new(v740, v741, v742);
                        local v743 = math.sin(v737 * 1.1 + phase * 0.5) * 25;
                        local math_rad_ret3 = math.rad(v743);
                        local v744 = math.cos(v737 * 0.8 + phase) * 25 * 0.4;
                        local math_rad_ret4 = math.rad(v744);
                        local v745 = math.sin(v737 * 1.4 + phase * 1.5) * 25;
                        local math_rad_ret5 = math.rad(v745);
                        local Vector3_new_ret4 = Vector3.new(math_rad_ret3, math_rad_ret4, math_rad_ret5);
                        v.drag = v.drag:Lerp(Vector3_new_ret, v738);
                        v.pos = v.pos:Lerp(v.basepos + Vector3_new_ret3 + v.drag, v739);
                        v.rot = v.rot:Lerp(v.baserot + Vector3_new_ret4 + Vector3_new_ret2, v739);
                        v.att.Position = v.pos;
                        v.att.Rotation = v.rot;
                    end;
                end);
            end;

            function Shared2.shermybind(u746, p747, p748) -- Line: 4093
                if not (u746 and (p747 and (p748 and not u746:GetAttribute("bound")))) then
                    return;
                end;

                u746:SetAttribute("bound", true);
                local Torso = p747:FindFirstChild("Torso");

                if not Torso then
                    return;
                end;

                local u749 = {};

                for _, child in pairs(p748:GetChildren()) do
                    local Attribute = child:GetAttribute("Float");
                    local Float = child:FindFirstChild("Float");

                    if Attribute and Float then
                        local v750 = CFrame.new(Attribute.X > 0 and 1 or -1, 0, 0) * Attribute;
                        table.insert(u749, {
                            weld = Float,
                            cfr = Torso.CFrame * v750,
                            offset = v750,
                            phase = v750.X > 0 and 0 or 1.6
                        });
                    end;
                end;

                if #u749 == 0 then
                    return;
                end;

                local u751 = 0;
                local u752 = nil;
                u752 = game:GetService("RunService").RenderStepped:Connect(function(p753) -- Line: 4124
                    -- upvalues: u746 (copy), u752 (ref), u749 (copy), Torso (copy), u751 (ref)
                    if not u746:IsDescendantOf(workspace) then
                        u752:Disconnect();
                        table.clear(u749);

                        return;
                    end;

                    local v754 = Torso.AssemblyLinearVelocity.Magnitude > 2;
                    u751 = u751 + p753 * (v754 and 2.2 or 1.3);
                    local v755 = 1 - math.exp(-(v754 and 32 or 12) * p753);
                    local CFrame2 = Torso.CFrame;

                    for _, v in pairs(u749) do
                        local v756 = CFrame2 * CFrame.new(0, math.sin(u751 + v.phase) * 0.3, 0) * v.offset;
                        v.cfr = v.cfr:Lerp(v756, v755);
                        v.weld.C0 = CFrame2:ToObjectSpace(v.cfr);
                    end;
                end);
            end;

            return true;
        end },
    { "Dispatcher", function() -- Line: 4154
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local Dispatch = require(script_Parent.Dispatch);
            local plr = Shared2.plr;

            function Shared2.repfire(p757) -- Line: 4160
                -- upvalues: plr (copy), Shared2 (copy), Dispatch (copy)
                if typeof(p757) == "table" then
                    local v758 = rawget(p757, "Effect");
                    local Character = plr.Character;

                    if not Shared2.g_safasfasfasf then
                        function Shared2.g_safasfasfasf() -- Line: 4241
                        end;
                    end;

                    local v759 = tick();

                    return Dispatch.run(p757, v758, Character, v759);
                end;
            end;

            return true;
        end },
    { "C21_DispatcherHookup", function() -- Line: 4255
            -- upvalues: script_Parent (copy)
            local Shared2 = require(script_Parent.Shared);
            local aurabind = Shared2.aurabind;
            local shermybind = Shared2.shermybind;
            local Destruction = require(game.ReplicatedStorage:WaitForChild("Destruction"));
            game.ReplicatedStorage.Replication.OnClientEvent:Connect(function(p760, ...) -- Line: 4261
                -- upvalues: Destruction (copy), Shared2 (copy)
                local RideMap = Destruction.RideMap;

                if RideMap and (type(p760) == "table" and p760.Effect ~= "Destruction") then
                    local success, result = pcall(RideMap, p760);

                    if success then
                        p760 = result or p760;
                    end;
                end;

                return Shared2.repfire(p760, ...);
            end);

            for _, child in pairs(workspace.Live:GetChildren()) do
                local v761 = child;

                for _, child2 in ipairs(child:GetChildren()) do
                    if child2.Name == "AuraBind" then
                        aurabind(child2, v761, v761:FindFirstChild(child2:GetAttribute("For") or "Cursed Aura") or v761:FindFirstChild("Eternal Flame Aura"));
                    end;
                end;

                shermybind(v761:FindFirstChild("ShermyBind"), v761, v761:FindFirstChild("Shermy"));
            end;

            shared.repfire = Shared2.repfire;

            return true;
        end }
}) do
    Bench.call("NR load " .. v[1], "NR " .. v[1], v[2]);
end;

if Shared.Config.PreloadEffects then
    task.delay(1, require(script_Parent.Dispatch).preload);
end;

return Shared;