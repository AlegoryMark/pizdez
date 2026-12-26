-- ModuleScript: Missiles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Missiles

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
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
local script_scriptvfx = script.scriptvfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

local function countOtherMechs(p3) -- Line: 36
    local v4 = 0;
    local Live = workspace:FindFirstChild("Live");

    if not Live then
        return 0;
    end;

    local Children = Live:GetChildren();

    for i = 1, #Children do
        local v5 = Children[i];
        local v6;

        if v5 == p3 or not (v5:FindFirstChild("Mech") and v5:FindFirstChild("missileusage")) then
            v6 = i;
        else
            v4 = v4 + 1;
            v6 = i;
        end;
    end;

    return v4;
end;

local function PlaceVFX(p7, p8) -- Line: 50
    p7:PivotTo(p8 * p7:GetAttribute("Offset"):Inverse());
end;

function v1.JumpEvent(p9) -- Line: 54
    -- upvalues: countOtherMechs (copy), u2 (copy), Maid (copy), Able (copy), TweenService (copy), script_scriptvfx (copy), VFXCoreEmitter (copy), RunService (copy), EFP (copy), dtwait (copy), QuickFX (copy), PlayAttachment (copy), libraryNew (copy)
    local Data = p9.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;

    if countOtherMechs(Char.Parent) >= 2 then
        return;
    end;

    local u10 = setmetatable({}, u2);
    u10._maid = Maid.new();
    local u11 = false;

    local function Clean() -- Line: 68
        -- upvalues: u11 (ref), u10 (copy)
        if not u11 then
            u11 = true;
            u10._maid:doCleaning();
        end;
    end;

    task.delay(15, Clean);
    local u12 = {};
    Data.bind.Destroying:Once(function() -- Line: 82
        -- upvalues: Clean (copy), u12 (copy), Able (ref), TweenService (ref)
        task.delay(1, Clean);

        for i = 1, #u12 do
            local v13 = u12[i];
            Able({
                On = false,
                FX = v13
            });
            local Descendants = v13:GetDescendants();
            local _ = i;

            for i2 = 1, #Descendants do
                local v14 = Descendants[i2];
                local v15;

                if v14:IsA("Beam") then
                    v14.Enabled = false;
                    v15 = i2;
                elseif v14:IsA("BasePart") and v14.Material == Enum.Material.Neon then
                    TweenService:Create(v14, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                    v15 = i2;
                else
                    v15 = i2;
                end;
            end;
        end;
    end);
    task.spawn(function() -- Line: 100, Name: JumpEvent
        -- upvalues: PrimaryPart (copy), Data (ref), script_scriptvfx (ref), VFXCoreEmitter (ref), RunService (ref), u10 (copy), EFP (ref), u12 (copy), dtwait (ref), Able (ref), TweenService (ref), QuickFX (ref), PlayAttachment (ref), libraryNew (ref), u11 (ref)
        local _ = PrimaryPart.MasterBone.Root.Waist;
        local bind = Data.bind;
        local u16 = script_scriptvfx:WaitForChild("missile MeshEmitter"):Clone();
        u16.Parent = workspace.Thrown;
        local u17 = VFXCoreEmitter.new(u16);
        u17:Play();
        u17:SetTime(1);
        game.Debris:AddItem(u16, 3);
        task.delay(0.2, function() -- Line: 111
            -- upvalues: bind (copy), u16 (copy)
            if not (bind and bind.Parent) then
                return;
            end;

            shared.vfx.emit(u16.Cframe3_Assembly.windmeshfollow);
        end);
        local CFrame_new_ret = CFrame.new(-3, 4, 3);
        task.spawn(function() -- Line: 118
            -- upvalues: RunService (ref), bind (copy), u17 (copy), PrimaryPart (ref), CFrame_new_ret (copy)
            local v18 = tick();
            local RenderStepped = RunService.RenderStepped;

            while tick() - v18 < 2 and (bind and bind.Parent) do
                u17:SetAnchor(PrimaryPart.CFrame * CFrame_new_ret);
                RenderStepped:Wait();
            end;
        end);
        (function() -- Line: 128, Name: Boostersss
            -- upvalues: u10 (ref), EFP (ref), PrimaryPart (ref), u12 (ref), bind (copy), dtwait (ref), Able (ref), TweenService (ref)
            local u19 = u10._maid:give(script.Parent.ConquestClient.vfx.boosters:Clone());
            u19.Parent = EFP;
            local Waist = PrimaryPart.MasterBone.Root.Waist;
            local v20 = {
                ["Foot.L"] = Waist["UpperLeg.L"]["LowerLeg.L"]["Foot.L"],
                ["Foot.R"] = Waist["UpperLeg.R"]["LowerLeg.R"]["Foot.R"]
            };
            local Children = script.Parent.ConquestClient.vfx.ats:GetChildren();

            for i = 1, #Children do
                local v21 = u10._maid:give(Children[i]:Clone());
                v21.Parent = v20[v21.Name];
                v21.Name = "Attachment";
                local _ = i;
            end;

            local Children2 = u19:GetChildren();
            local u22 = {};

            for i = 1, #Children2 do
                local v23 = Children2[i];
                local Attribute = v23:GetAttribute("Bone");
                local v24;

                if v20[Attribute] then
                    u22[v23] = {
                        Offset = v23:GetAttribute("Offset"),
                        Bone = v20[Attribute],
                        IsFoot = string.match(string.lower(v23.Name), "foot") ~= nil
                    };
                    u12[#u12 + 1] = v23;
                    v24 = i;
                else
                    v24 = i;
                end;
            end;

            local CFrame_new_ret2 = CFrame.new(0, 0.13, 0);
            local _ = CFrame.identity;
            task.spawn(function() -- Line: 167
                -- upvalues: bind (ref), u19 (copy), u22 (copy), CFrame_new_ret2 (copy), dtwait (ref)
                local v25 = tick();

                while tick() - v25 < 4 do
                    if not (bind and bind.Parent) then
                        u19:Destroy();
                        break;
                    end;

                    for i, v in pairs(u22) do
                        local WorldCFrame = v.Bone.Attachment.WorldCFrame;
                        local v26 = v.Offset:Inverse();

                        if v.IsFoot then
                            i:PivotTo(WorldCFrame * CFrame_new_ret2 * v26);
                        else
                            i:PivotTo(WorldCFrame * v26);
                        end;
                    end;

                    dtwait(0.01);
                end;

                u19:Destroy();
            end);
            local v27 = {
                ["LowerLeg.L"] = Waist["UpperLeg.L"]["LowerLeg.L"],
                ["LowerLeg.R"] = Waist["UpperLeg.R"]["LowerLeg.R"],
                ["Jetpack.Main"] = PrimaryPart.MasterBone.Root.UpperTorso["Jetpack.Main"]
            };
            local Children3 = script.Parent.ConquestClient.vfx.BoosterFolder:GetChildren();

            for i = 1, #Children3 do
                local v28 = Children3[i];
                local v29 = v27[v28.Name];
                local v30;

                if v29 then
                    local v31 = u10._maid:give(v28:Clone());
                    v31.Parent = v29;
                    local Children4 = v31:GetChildren();
                    v30 = i;

                    for i2 = 1, #Children4 do
                        local v32 = Children4[i2];
                        local v33;

                        if v32:IsA("ParticleEmitter") then
                            v32.LockedToPart = true;
                            v33 = i2;
                        else
                            v33 = i2;
                        end;
                    end;

                    u12[#u12 + 1] = v31;
                else
                    v30 = i;
                end;
            end;

            task.delay(2.4, function() -- Line: 218
                -- upvalues: bind (ref), u12 (ref), Able (ref), TweenService (ref)
                if not (bind and bind.Parent) then
                    return;
                end;

                for i = 1, #u12 do
                    local v34 = u12[i];
                    Able({
                        On = false,
                        FX = v34
                    });
                    local Descendants = v34:GetDescendants();
                    local _ = i;

                    for i2 = 1, #Descendants do
                        local v35 = Descendants[i2];
                        local v36;

                        if v35:IsA("Beam") then
                            v35.Enabled = false;
                            v36 = i2;
                        elseif v35:IsA("BasePart") and v35.Material == Enum.Material.Neon then
                            TweenService:Create(v35, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                            v36 = i2;
                        else
                            v36 = i2;
                        end;
                    end;
                end;
            end);
        end)();

        if not (bind and bind.Parent) then
            return;
        end;

        local u37 = QuickFX({
            FX = script_scriptvfx.ez.Float,
            Maid = u10._maid,
            Anchor = PrimaryPart.CFrame
        });
        local Descendants = u37:GetDescendants();

        for i = 1, #Descendants do
            local v38 = Descendants[i];
            local v39;

            if v38:IsA("ObjectValue") then
                local Attribute = v38:GetAttribute("EmitDuration");

                if Attribute then
                    v38:SetAttribute("EmitDuration", Attribute * 5);
                    v39 = i;
                else
                    v39 = i;
                end;
            else
                v39 = i;
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        local u40 = u10._maid:give(script_scriptvfx.GroundSmoke:Clone());
        u40.Parent = EFP;
        Able({
            On = false,
            FX = u40
        });
        local PointLight = u40.Part.PointLight;
        PointLight.Range = 0;
        task.delay(1, function() -- Line: 265
            -- upvalues: bind (copy), PlayAttachment (ref), u37 (copy), libraryNew (ref), Able (ref), u40 (copy), TweenService (ref), PointLight (copy)
            if not (bind and bind.Parent) then
                return;
            end;

            PlayAttachment(u37);
            libraryNew.MeshEmit.Emit(u37);
            Able({
                On = true,
                FX = u40
            });
            TweenService:Create(PointLight, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Range = 20
            }):Play();
        end);
        local u41 = u10._maid:give(Instance.new("NumberValue"));
        u41.Value = 25;
        TweenService:Create(u41, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Value = 0
        }):Play();
        local CFrame_new_ret2 = CFrame.new(0, 5, 0);
        local CFrame_new_ret3 = CFrame.new(0, 0, 4);
        task.spawn(function() -- Line: 281
            -- upvalues: bind (copy), Able (ref), u40 (copy), TweenService (ref), PointLight (copy), PrimaryPart (ref), RaycastParams_new_ret (copy), u37 (copy), CFrame_new_ret2 (copy), CFrame_new_ret3 (copy), u41 (copy), dtwait (ref), u11 (ref), u10 (ref)
            local v42 = tick();

            while tick() - v42 < 2.4 do
                if not (bind and bind.Parent) then
                    Able({
                        On = false,
                        FX = u40
                    });
                    TweenService:Create(PointLight, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Range = 0
                    }):Play();
                    break;
                end;

                local _, v43, _ = PrimaryPart.CFrame:ToOrientation();
                local v44 = workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

                if v44 then
                    local CFrame_new_ret4 = CFrame.new(v44.Position);
                    u37:PivotTo(CFrame_new_ret4 * CFrame_new_ret2 * CFrame.Angles(0, v43, 0) * CFrame_new_ret3 * CFrame.Angles(math.rad(u41.Value), 0, 0));
                    u40:PivotTo(CFrame_new_ret4);
                end;

                dtwait(0.01);
            end;

            Able({
                On = false,
                FX = u40
            });
            TweenService:Create(PointLight, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                Range = 0
            }):Play();
            task.wait(4);

            if not u11 then
                u11 = true;
                u10._maid:doCleaning();
            end;
        end);
        task.wait(0.03);

        if not (bind and bind.Parent) then
            return;
        end;

        local v45 = workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

        if v45 then
            if not (bind and bind.Parent) then
                return;
            end;

            PlayAttachment((QuickFX({
                FX = script_scriptvfx.ez.Bounce,
                Maid = u10._maid,
                Anchor = CFrame.new(v45.Position) * CFrame.new(0, 7, 0)
            })));
            local v46 = u10._maid:give(script_scriptvfx.jUMP:Clone());
            local Pivot = PrimaryPart:GetPivot();
            local Descendants2 = v46:GetDescendants();

            for i = 1, #Descendants2 do
                local v47 = Descendants2[i];
                local v48;

                if v47:IsA("Model") or v47:IsA("BasePart") then
                    v47:PivotTo(Pivot * v47:GetAttribute("Offset"):Inverse());
                    v48 = i;
                else
                    v48 = i;
                end;
            end;

            v46.Parent = EFP;
            shared.vfx.emit(v46);
        end;
    end);
    wait(10);

    if not u11 then
        u11 = true;
        u10._maid:doCleaning();
    end;
end;

function v1.FirstEvent(p49) -- Line: 336
    -- upvalues: countOtherMechs (copy), u2 (copy), Maid (copy), script_scriptvfx (copy), VFXCoreEmitter (copy), TweenService (copy), RunService (copy)
    local Data = p49.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;

    if countOtherMechs(Char.Parent) >= 2 then
        return;
    end;

    local u50 = setmetatable({}, u2);
    u50._maid = Maid.new();
    local u51 = false;

    local function u52() -- Line: 349
        -- upvalues: u51 (ref), u50 (copy)
        if not u51 then
            u51 = true;
            u50._maid:doCleaning();
        end;
    end;

    task.delay(15, u52);
    task.spawn(function() -- Line: 358, Name: FirstEvent
        -- upvalues: Data (ref), u52 (copy), script_scriptvfx (ref), VFXCoreEmitter (ref), u50 (copy), TweenService (ref), RunService (ref), PrimaryPart (copy)
        local bind = Data.bind;
        bind.Destroying:Once(u52);
        local u53 = script_scriptvfx:WaitForChild("NextEmitter"):Clone();
        u53.Parent = workspace.Thrown;
        local u54 = VFXCoreEmitter.new(u53);
        u54:Play();
        u54:SetTime(1.4);
        game.Debris:AddItem(u53, 3);
        local u55 = u50._maid:give(Instance.new("CFrameValue"));
        u55.Value = CFrame.new(0, 0, 0);
        TweenService:Create(u55, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = CFrame.new(0, 0, -6)
        }):Play();
        local CFrame_new_ret = CFrame.new(-3, 4, 3);
        task.spawn(function() -- Line: 375
            -- upvalues: RunService (ref), bind (copy), u54 (copy), u53 (copy), u55 (copy), PrimaryPart (ref), CFrame_new_ret (copy)
            local v56 = tick();
            local RenderStepped = RunService.RenderStepped;

            while tick() - v56 < 2 do
                if not (bind and bind.Parent) then
                    if u54.Parent then
                        u54:Destroy();
                    end;

                    if u53.Parent then
                        u53:Destroy();
                    end;

                    if u55.Parent then
                        u55:Destroy();

                        return;
                    end;

                    break;
                end;

                u54:SetAnchor(PrimaryPart.CFrame * CFrame_new_ret * u55.Value);
                RenderStepped:Wait();
            end;
        end);
    end);
    wait(10);

    if not u51 then
        u51 = true;
        u50._maid:doCleaning();
    end;
end;

return v1;