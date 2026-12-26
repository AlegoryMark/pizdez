-- ModuleScript: Robot4thM1
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Robot4thM1

-- Decompiled with Potassium's decompiler.

local v1 = {};
local MechCache = require(game.ReplicatedStorage.Resources.MechCache);
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local _ = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
require(game.ReplicatedStorage.Utility);
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local Meshh = require(game.ReplicatedStorage.Resources.Meshh);

function v1.FirstEvent(p3) -- Line: 45
    -- upvalues: u2 (copy), Maid (copy), script_vfx (ref), QuickFX (copy), Able (copy), PlayAttachment (copy), dtwait (copy), MechCache (copy), Meshh (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 58
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    local Mech = Char.Mech;
    local u6 = Mech:IsA("BasePart") and Char.Parent or Mech.Parent;

    local function _() -- Line: 67
        -- upvalues: u6 (copy)
        local Freeze = u6:FindFirstChild("Freeze");

        if u6:FindFirstChild("RootAnchor") or Freeze and Freeze:GetAttribute("MechStun") then
            return true;
        end;
    end;

    task.delay(6, function() -- Line: 74
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);

    if not Data.HitMove then
        if Data.HitMove then
            return;
        end;

        local u7 = MechCache.Get(Char);
        local _ = {
            Toe = u7.Toe,
            ["Sole R"] = u7["Sole R"],
            ["Sole L"] = u7["Sole L"],
            ["Extra R"] = u7["Extra R"],
            ["Extra L"] = u7["Extra L"],
            ["LowerlegBackPropulsor L1"] = u7["LowerlegBackPropulsor L1"],
            ["LowerlegBackPropulsor L2"] = u7["LowerlegBackPropulsor L2"],
            ["LowerlegBackPropulsor R1"] = u7["LowerlegBackPropulsor R1"],
            ["LowerlegBackPropulsor R2"] = u7["LowerlegBackPropulsor R2"]
        };
        local Decrease = Data.Decrease;

        local function FirstEvent2() -- Line: 359
            -- upvalues: dtwait (ref), u6 (copy), u7 (copy), MechCache (ref), Char (copy)
            dtwait(0.19375);
            local Freeze = u6:FindFirstChild("Freeze");

            if (u6:FindFirstChild("RootAnchor") or Freeze and Freeze:GetAttribute("MechStun")) and true or nil then
                return;
            end;

            local MechSlice = u7.MechSlice;
            local v8 = {};

            for _, child in pairs(script.vfx2.MechStuff:GetChildren()) do
                if MechSlice[child.Name] then
                    MechCache.GetVFXChildren(Char, "Robot4thM1.MechStuff." .. child.Name, child, MechSlice[child.Name]);

                    if not v8[child.Name] then
                        v8[child.Name] = MechSlice[child.Name];
                    end;
                else
                    warn(child.Name .. " NOT FOUND");
                end;
            end;

            local TweenService = game:GetService("TweenService");
            local u9 = true;
            task.delay(1.15, function() -- Line: 385
                -- upvalues: u9 (ref)
                u9 = false;
            end);

            for _, v in pairs(v8) do
                for _, descendant in pairs(v:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        task.spawn(function() -- Line: 392
                            -- upvalues: descendant (copy)
                            if descendant:GetAttribute("EmitDelay") then
                                task.wait(descendant:GetAttribute("EmitDelay"));
                            end;

                            if descendant:GetAttribute("EmitDuration") then
                                descendant.Enabled = true;
                                task.wait(descendant:GetAttribute("EmitDuration"));
                                descendant.Enabled = false;
                            end;
                        end);
                    end;

                    if descendant:IsA("ParticleEmitter") and u9 then
                        task.spawn(function() -- Line: 405
                            -- upvalues: descendant (copy), u9 (ref)
                            if descendant:GetAttribute("EmitDelay") then
                                task.wait(descendant:GetAttribute("EmitDelay"));
                            end;

                            if not u9 then
                                return;
                            end;

                            descendant:Emit(descendant:GetAttribute("EmitCount"));

                            if descendant:GetAttribute("EmitDuration") then
                                descendant.Enabled = true;
                                task.wait(descendant:GetAttribute("EmitDuration") / 1.8);
                                descendant.Enabled = false;
                            end;
                        end);
                    end;

                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Brightness = 5
                        }):Play();
                        task.delay(0.7, function() -- Line: 422
                            -- upvalues: TweenService (copy), descendant (copy)
                            TweenService:Create(descendant, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end);
                    end;

                    if descendant:IsA("PointLight") then
                        descendant.Brightness = 5;
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 1.5
                        }):Play();
                        task.delay(0.7, function() -- Line: 429
                            -- upvalues: TweenService (copy), descendant (copy)
                            TweenService:Create(descendant, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end);
                    end;
                end;
            end;
        end;

        task.spawn(function() -- Line: 212, Name: FirstEvent
            -- upvalues: dtwait (ref), MechCache (ref), Char (copy), u7 (copy), Able (ref), u6 (copy), PrimaryPart (copy), Clean (copy), u4 (copy), Meshh (ref), QuickFX (ref), Decrease (copy)
            local u10 = nil;
            local u11 = nil;

            local function v12() -- Line: 216
                -- upvalues: u11 (ref), u10 (ref)
                if u11 then
                    for _, descendant in pairs(u11:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end;

                if u10 then
                    for _, descendant in pairs(u10:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                            descendant.Enabled = false;
                        end;
                    end;
                end;
            end;

            spawn(function() -- Line: 233
                -- upvalues: dtwait (ref), u10 (ref), MechCache (ref), Char (ref), u7 (ref), u11 (ref)
                dtwait(0.1);
                u10 = MechCache.GetVFX(Char, "Robot4thM1.Bone", script.vfx.Attachments.Bone, u7.Bone);
                u11 = MechCache.GetVFX(Char, "Robot4thM1.Bone034", script.vfx.Attachments["Bone.034"], u7["Bone.034"]);

                for _, descendant in pairs(u11:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                        descendant.Enabled = true;
                    end;
                end;
            end);
            dtwait(0.31000000000000005);
            dtwait(0.15500000000000003);
            Able({
                On = false,
                FX = u11
            });
            local Freeze = u6:FindFirstChild("Freeze");

            if (u6:FindFirstChild("RootAnchor") or Freeze and Freeze:GetAttribute("MechStun")) and true or nil then
                return v12();
            end;

            for _, descendant in pairs(u10:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;

            dtwait(0.07750000000000001);
            dtwait(0.5425);
            dtwait(0.096875);
            local Freeze2 = u6:FindFirstChild("Freeze");

            if (u6:FindFirstChild("RootAnchor") or Freeze2 and Freeze2:GetAttribute("MechStun")) and true or nil then
                return v12();
            end;

            if not shared.OnScreen(PrimaryPart.Position) then
                for _, descendant in pairs(u11:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                for _, descendant in pairs(u10:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                        descendant.Enabled = false;
                    end;
                end;

                return Clean();
            end;

            local Freeze3 = u6:FindFirstChild("Freeze");

            if (u6:FindFirstChild("RootAnchor") or Freeze3 and Freeze3:GetAttribute("MechStun")) and true or nil then
                return v12();
            end;

            local v13 = u4._maid:give(script.vfx.MN2:Clone());

            for _, child in pairs(v13:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0) * child:GetAttribute("Offset"):Inverse());
                Meshh(child);
            end;

            local v14 = QuickFX({
                FX = script.vfx.SlashFx,
                Maid = u4._maid,
                Anchor = PrimaryPart.CFrame * script.vfx.SlashFx:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v14:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
                    descendant:Emit(descendant:GetAttribute("EmitCount") / (1.35 + Decrease));
                end;
            end;

            dtwait(0.07750000000000001);
            dtwait(0.19375);
            local Freeze4 = u6:FindFirstChild("Freeze");

            if (u6:FindFirstChild("RootAnchor") or Freeze4 and Freeze4:GetAttribute("MechStun")) and true or nil then
                return v12();
            end;

            for _, descendant in pairs(u11:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    task.delay(0.485, function() -- Line: 331
                        -- upvalues: descendant (copy), Decrease (ref)
                        if tostring(descendant) == "Wave" then
                            descendant:Emit(descendant:GetAttribute("EmitCount") / Decrease);
                        end;
                    end);
                    descendant.Enabled = false;
                end;
            end;

            for _, descendant in pairs(u10:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                    descendant.Enabled = false;
                end;
            end;
        end);
        wait(10);

        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;

        return;
    end;

    local Part = Data.Part;

    local function _(u15) -- Line: 93
        task.delay(5, function() -- Line: 94
            -- upvalues: u15 (copy)
            if u15 and u15.Parent then
                u15:Destroy();
            end;
        end);
    end;

    script_vfx = script.vfx2;
    local u16 = QuickFX({
        FX = script_vfx.Slash,
        Maid = u4._maid,
        Anchor = PrimaryPart.CFrame * CFrame.new(0, -14, 0)
    });
    task.delay(5, function() -- Line: 94
        -- upvalues: u16 (copy)
        if u16 and u16.Parent then
            u16:Destroy();
        end;
    end);
    local Freeze = u6:FindFirstChild("Freeze");

    if not (u6:FindFirstChild("RootAnchor") or Freeze and Freeze:GetAttribute("MechStun")) then
        Able({
            On = true,
            FX = u16
        });
    end;

    local u17 = QuickFX({
        FX = script_vfx.JustMeshes,
        Maid = u4._maid,
        Anchor = PrimaryPart.CFrame * CFrame.new(0, -14, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
    });
    Able({
        On = true,
        FX = u17
    });
    task.delay(5, function() -- Line: 94
        -- upvalues: u17 (copy)
        if u17 and u17.Parent then
            u17:Destroy();
        end;
    end);
    local _ = Char.PrimaryPart;
    tick();
    Part.ChildAdded:Once(function() -- Line: 121
        -- upvalues: Part (copy), QuickFX (ref), u4 (copy), PrimaryPart (copy), u16 (copy), PlayAttachment (ref), script_vfx (ref), Able (ref), u17 (copy)
        if not shared.OnScreen(Part.Position) then
            return;
        end;

        local u18 = QuickFX({
            FX = script.vfx2.My6thBetterTemp,
            Maid = u4._maid,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, -14, -20) * CFrame.Angles(-3.141592653589793, 0, 0)
        });
        task.delay(5, function() -- Line: 94
            -- upvalues: u18 (copy)
            if u18 and u18.Parent then
                u18:Destroy();
            end;
        end);
        u18:PivotTo(u16.PrimaryPart.CFrame * CFrame.new(0, 8, 0));
        PlayAttachment(u18);
        (function(p19, p20) -- Line: 134
            -- upvalues: u18 (copy)
            local v21 = u18["6th"];
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            local v22 = workspace:Raycast(v21.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

            if v22 then
                for _, v in pairs(p20 or v21:GetDescendants()) do
                    if v:IsA("ParticleEmitter") and tostring(v) == "Smoke" or tostring(v) == "AshForward" then
                        v.Color = ColorSequence.new(v22.Instance.Color);
                    end;
                end;
            end;
        end)();
        local v23 = QuickFX({
            FX = script_vfx.ParticlesEmit,
            Maid = u4._maid,
            Anchor = u16.PrimaryPart.CFrame * CFrame.new(0, 8, -5)
        });
        v23:ScaleTo(0.8);
        PlayAttachment(v23);
        Able({
            On = false,
            FX = u16
        });
        Able({
            On = false,
            FX = u17
        });
    end);

    for _, v in pairs({ u16, u17 }) do
        v.PrimaryPart.Anchored = false;
        v.PrimaryPart.Massless = true;
        local v24 = v;

        for _, descendant in pairs(v:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = false;
                descendant.Massless = true;
            end;
        end;

        local Weld = Instance.new("Weld");
        Weld.Parent = v24;
        Weld.Part0 = Part;
        Weld.Part1 = v24.PrimaryPart;
        Weld.C0 = CFrame.new(0, 0, 9) * CFrame.Angles(-1.5707963267948966, 0, 0);
    end;

    dtwait(0.6);
    Able({
        On = false,
        FX = u16
    });
    Able({
        On = false,
        FX = u17
    });
end;

return v1;