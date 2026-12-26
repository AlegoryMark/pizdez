-- ModuleScript: FinalFinal
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FinalFinal

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local _ = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("RunService");
local Debris = game:GetService("Debris");
game:GetService("Players");
local Library = require(ReplicatedStorage.Resources.CosmicUtils.Library);
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local LightningModule = require(game.ReplicatedStorage.Resources.LightningModule);

function v1.FirstEvent(p3) -- Line: 45
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), Debris (copy), Library (copy), LifeScale (copy), TweenService (copy), PlayTween (copy), LightningModule (copy), Random_new_ret (copy)
    local Data = p3.Data;
    local Anchor = Data.Anchor;
    local Char = Data.Char;
    local _ = Data.Victim;
    local u4 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u5 = setmetatable({}, u2);
    u5._maid = Maid.new();
    local u6 = false;

    local function Clean() -- Line: 57
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end;

    task.delay(7, function() -- Line: 64
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
    task.spawn(function() -- Line: 75, Name: FirstEvent
        -- upvalues: Anchor (copy), EFP (ref), Debris (ref), Library (ref), u4 (copy), LifeScale (ref), Char (copy), u5 (copy), TweenService (ref), PlayTween (ref), LightningModule (ref), Random_new_ret (ref)
        local LocalPlayer = game.Players.LocalPlayer;
        local u7 = LocalPlayer:GetAttribute("S_FastMode") == true;
        local u8 = LocalPlayer:GetAttribute("S_PotatoMode") == true;
        local u9 = nil;
        task.spawn(function() -- Line: 81
            -- upvalues: Anchor (ref), EFP (ref), Debris (ref), Library (ref), u9 (ref), u4 (ref), LifeScale (ref)
            local v10 = script.WindUpFX:Clone();
            v10:PivotTo(Anchor * CFrame.new(0, 30, 0));
            v10.Parent = EFP;
            v10:ScaleTo(11);
            Debris:AddItem(v10, 10);
            task.wait(0.3);
            Library.Particles.disableParticles(v10);
            u9 = script.ExplosionFX:Clone();
            u9:PivotTo(Anchor);
            u9.Parent = EFP;
            Debris:AddItem(u9, 15);
            u9:ScaleTo(1.5);

            if u4 then
                Library.Lighting.colorCorrectionFlash(0, -3, -3, Color3.fromRGB(255, 255, 255), 0.2);
                Library.Lighting.colorCorrectionFlash(0.3, 0.56, 0.87, Color3.fromRGB(255, 144, 144), 0.3);
                Library.Lighting.colorCorrectionFlash(0.1, 0.32, 0.5, Color3.fromRGB(255, 143, 143), 0.6);
            end;

            task.wait(0.3);
            u9:ScaleTo(2);
            LifeScale({
                Scale = 3,
                FX = u9.ExplosionFX.Explosion
            });

            if u4 then
                Library.Lighting.colorCorrectionFlash(0.3, 0.56, 1, Color3.fromRGB(255, 110, 110), 0.3);
            end;

            Library.Particles.disableParticles(u9.ExplosionFX.Enabled);
            Library.Particles.emitParticles(u9.ExplosionFX.Explosion);
        end);
        task.wait(0.6);
        local v11 = game.Workspace.Thrown:FindFirstChild("EFPNUCLEAR_" .. Char.Name);

        if v11 then
            v11:Destroy();
        end;

        local u12 = u5._maid:give(Instance.new("NumberValue"));
        local u13 = u5._maid:give(script.TestModel:Clone());
        u13.Parent = EFP;
        local v14 = {};
        local u15 = {};

        for _, descendant in pairs(u13:GetDescendants()) do
            if descendant:HasTag("MeshEmitter") then
                descendant:SetAttribute("ogs", descendant:GetAttribute("MaxSize"));
                descendant:SetAttribute("ogsp", descendant:GetAttribute("Speed"));
                table.insert(v14, descendant);
            end;

            if descendant:IsA("Beam") then
                descendant:SetAttribute("ogs", descendant.TextureSpeed);
                table.insert(u15, descendant);
            end;
        end;

        tick();
        local u16 = {};

        for i = 1, #v14 do
            local v17 = v14[i];
            local Attribute = v17:GetAttribute("ogs");
            local Attribute2 = v17:GetAttribute("ogsp");
            table.insert(u16, {
                v = v17,
                ogsMin = Attribute.Min,
                ogsMax = Attribute.Max,
                ogspMin = Attribute2.Min,
                ogspMax = Attribute2.Max
            });
            local _ = i;
        end;

        u5._maid:giveTask(u12.Changed:Connect(function() -- Line: 165
            -- upvalues: u12 (copy), u13 (copy), u16 (copy), Anchor (ref)
            local Value = u12.Value;
            u13:ScaleTo(Value);

            for i = 1, #u16 do
                local v18 = u16[i];
                v18.v:SetAttribute("MaxSize", NumberRange.new(v18.ogsMin * Value, v18.ogsMax * Value));
                v18.v:SetAttribute("Speed", NumberRange.new(v18.ogspMin * Value, v18.ogspMax * Value));
                local _ = i;
            end;

            u13:PivotTo(Anchor * CFrame.new(0, 35 * Value, 0));
            u13.Others:PivotTo(Anchor * CFrame.new(0, 235 * Value, 0));
        end));
        u13:ScaleTo(0.01);
        TweenService:Create(u12, TweenInfo.new(5, Enum.EasingStyle.Exponential), {
            Value = 1.35
        }):Play();
        u12.Value = u13:GetScale();
        local u19 = u5._maid:give(Instance.new("NumberValue"));
        u19.Value = 18;
        TweenService:Create(u19, TweenInfo.new(5, Enum.EasingStyle.Exponential), {
            Value = 1
        }):Play();
        u5._maid:giveTask(function() -- Line: 187
            -- upvalues: u15 (copy), u12 (copy)
            for _, v in pairs(u15) do
                v.TextureSpeed = v:GetAttribute("ogs") * u12.Value;
            end;
        end);
        task.delay(4, function() -- Line: 193
            -- upvalues: u13 (copy)
            u13.Main.Attachment.Glow.Lifetime = NumberRange.new(0.3, 0.3);
        end);
        task.delay(3, function() -- Line: 198
            -- upvalues: u13 (copy)
            u13.Floor.Attachment.RealFloor.Enabled = false;
            u13.Floor.Attachment.GlowFloor.Enabled = false;
            u13.Floor.Attachment.DefinedFloor.Enabled = false;
        end);
        task.delay(3, function() -- Line: 206
            -- upvalues: u13 (copy), TweenService (ref), PlayTween (ref), u9 (ref)
            for _, descendant in pairs(u13:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                elseif descendant:HasTag("MeshEmitter") then
                    descendant:SetAttribute("Enabled", false);
                elseif descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    if descendant.Transparency < 1 then
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();

                        if descendant:IsA("BasePart") then
                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                        end;
                    elseif descendant.Transparency > 1 then
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Transparency = 1,
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                    end;
                elseif descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        Time = 0.6,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(descendant, 0.6);
                end;
            end;

            u9.ExplosionFX.Explosion.Main.ParticleEmitter:Destroy();

            for _, descendant in pairs(u9.ExplosionFX:GetDescendants()) do
                if descendant.Name == "Maybe" then
                    descendant:Destroy();
                end;
            end;

            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };
            local v20 = game.Workspace:Raycast(u9.ExplosionFX:GetPivot().Position, Vector3.new(0, -100, 0), RaycastParams_new_ret2);

            if v20 then
                u9.ExplosionFX:PivotTo(CFrame.new(v20.Position + Vector3.new(0, 0.1, 0)));
            end;
        end);
        task.spawn(function() -- Line: 249
            -- upvalues: u5 (ref), EFP (ref), u4 (ref), u7 (copy), u8 (copy), u12 (copy), LightningModule (ref), u13 (copy), Random_new_ret (ref), u19 (copy)
            if not game.Workspace:FindFirstChild("Test2") then
                local u21 = u5._maid:give(Instance.new("BoolValue"));
                u21.Name = "Test2";
                u21.Parent = EFP;

                if u4 and not (u7 or u8) then
                    task.spawn(function() -- Line: 280
                        -- upvalues: u21 (ref), u12 (ref), LightningModule (ref), u13 (ref), Random_new_ret (ref)
                        local v22 = tick();

                        while u21.Parent do
                            if tick() - v22 > 1 and tick() - v22 < 4.5 then
                                for i = 1, math.random(1, 2) do
                                    local Color3_fromRGB_ret = Color3.fromRGB(96, 218, 255);
                                    local v23 = 700 * u12.Value;
                                    LightningModule.Cast(u13:GetPivot().Position, u13:GetPivot() * CFrame.new(Random_new_ret:NextNumber(-v23, v23), Random_new_ret:NextNumber(v23, v23 * 2), Random_new_ret:NextNumber(-v23, v23)).Position, {
                                        JitterScale = 1,
                                        Duration = Random_new_ret:NextNumber(0.3, 0.6),
                                        Thickness = Random_new_ret:NextNumber(5, 11.05) * 2,
                                        Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                                    });
                                    local _ = i;
                                end;
                            end;

                            task.wait(0.3);
                        end;
                    end);
                end;

                task.spawn(function() -- Line: 300
                    -- upvalues: u13 (ref), u21 (ref), u19 (ref), u4 (ref), u7 (ref), u8 (ref), Random_new_ret (ref), LightningModule (ref)
                    local v24 = {};

                    for _, child in u13.Clouds:GetChildren() do
                        if child:IsA("BasePart") then
                            local v25 = {
                                part = child,
                                mult = tonumber(child.Name) or 0
                            };
                            table.insert(v24, v25);
                        end;
                    end;

                    local v26 = {};
                    local v27 = {};

                    for _, child in u13:GetChildren() do
                        if child.Name == "color" then
                            table.insert(v27, child);
                        elseif child.Name == "color2" then
                            table.insert(v26, child);
                        end;
                    end;

                    local v28 = tick();
                    local v29 = 0;

                    while u21.Parent do
                        v29 = v29 + 1;
                        local Value = u19.Value;

                        for i = 1, #v24 do
                            local v30 = v24[i];
                            v30.part:PivotTo(v30.part:GetPivot() * CFrame.Angles(math.rad(v30.mult * Value), 0, 0));
                            local _ = i;
                        end;

                        local math_rad_ret = math.rad(2 * Value);
                        local math_rad_ret2 = math.rad(-4 * Value);

                        for i = 1, #v27 do
                            v27[i]:PivotTo(v27[i]:GetPivot() * CFrame.Angles(0, math_rad_ret, 0));
                            local _ = i;
                        end;

                        for i = 1, #v26 do
                            v26[i]:PivotTo(v26[i]:GetPivot() * CFrame.Angles(0, math_rad_ret2, 0));
                            local _ = i;
                        end;

                        if u4 and not (u7 or (u8 or (v29 % 3 ~= 0 or tick() - v28 >= 1.5))) then
                            local Color3_fromRGB_ret = Color3.fromRGB(255, 115, 80);
                            local Pivot = u13:GetPivot();
                            local Position = Pivot.Position;
                            local Position2 = (Pivot * CFrame.new(Random_new_ret:NextNumber(-1, 1), 1000, Random_new_ret:NextNumber(-1, 1))).Position;
                            LightningModule.Cast(Position, Position2, {
                                JitterScale = 10,
                                Duration = Random_new_ret:NextNumber(0.3, 0.6),
                                Thickness = Random_new_ret:NextNumber(5, 11.05),
                                Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                            });
                        end;

                        task.wait(0.03);
                    end;
                end);
            end;
        end);
    end);
    wait(10);

    if not u6 then
        u6 = true;
        u5._maid:doCleaning();
    end;
end;

return v1;