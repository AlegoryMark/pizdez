-- ModuleScript: LastWill
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LastWill

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local QuickWeld = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local workspace_Thrown = workspace.Thrown;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");

function v1.FirstEvent(u3) -- Line: 36
    -- upvalues: u2 (copy), Maid (copy), dtwait (copy), TweenService (copy), workspace_Thrown (copy), QuickWeld (copy), script_vfx (copy), PlayAttachment (copy), Able (copy)
    local Char = u3.Char;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local _ = Char == game.Players.LocalPlayer.Character;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = u3.CleanupTable;
    local RealAnim = u3.RealAnim;
    local Bind = u3.Bind;
    tick();
    local _ = Char.Humanoid;
    local _ = Char.HumanoidRootPart;
    local _ = Char == game.Players.LocalPlayer.Character;

    local function GetTorsoCF() -- Line: 66
        -- upvalues: Char (copy)
        local _, v4, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v4, 0);
    end;

    local u5 = false;

    local function _() -- Line: 72
        -- upvalues: u5 (ref), RealAnim (copy), Bind (copy)
        if not u5 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u5 = true;

        return false;
    end;

    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = nil;
    local u8 = false;

    local function Clean() -- Line: 88
        -- upvalues: u8 (ref), u7 (ref), u6 (copy)
        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;
    end;

    local u9 = nil;
    local u10 = false;
    local u11 = nil;
    u7 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 104
        -- upvalues: Bind (copy), u5 (ref), u9 (ref), u10 (ref), u8 (ref), u7 (ref), u6 (copy), u11 (ref)
        if not (Bind and Bind.Parent) then
            u5 = true;

            if u9 then
                u9:Destroy("");
            end;

            if not (u10 or u8) then
                u8 = true;

                if u7 then
                    u7:Disconnect();
                end;

                u6._maid:doCleaning();
            end;

            if u11 then
                game.Debris:AddItem(u11, 0.5);
                game:GetService("TweenService"):Create(u11, TweenInfo.new(0.5), {
                    Contrast = 0,
                    Saturation = 0,
                    Brightness = 0,
                    TintColor = Color3.fromRGB(255, 255, 255)
                }):Play();
            end;

            return u7:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 130
        -- upvalues: u7 (ref)
        if u7 then
            return u7:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 136
        -- upvalues: u8 (ref), u7 (ref), u6 (copy)
        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;
    end);
    local v12;

    if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u5 = true;
        v12 = false;
    else
        v12 = true;
    end;

    if not v12 then
        return;
    end;

    local function tween(u13, u14, u15, u16) -- Line: 146
        -- upvalues: dtwait (ref), TweenService (ref)
        task.spawn(function() -- Line: 147
            -- upvalues: u16 (copy), dtwait (ref), u13 (copy), TweenService (ref), u14 (copy), u15 (copy)
            dtwait(u16 or 0);

            if u13:FindFirstChildWhichIsA("SpecialMesh") then
                TweenService:Create(u13, u14, {
                    CFrame = u15.cframe
                }):Play();
                TweenService:Create(u13:FindFirstChildWhichIsA("SpecialMesh"), u14, {
                    Scale = u15.scale
                }):Play();
            else
                TweenService:Create(u13, u14, {
                    CFrame = u15.cframe,
                    Size = u15.size,
                    Transparency = u15.transparency1
                }):Play();
                dtwait(u14.Time);
            end;

            for _, child in pairs(u13:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, u14, {
                        Transparency = u15.transparency2
                    }):Play();
                end;
            end;
        end);
    end;

    local function makemesh(p17) -- Line: 170
        -- upvalues: u5 (ref), RealAnim (copy), Bind (copy), workspace_Thrown (ref), u6 (copy)
        local v18;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v18 = false;
        else
            v18 = true;
        end;

        if v18 then
            local v19 = p17.mesh:Clone();
            game.Debris:AddItem(v19, 15);
            v19.Parent = workspace_Thrown;
            u6._maid:give(v19);
            v19.CFrame = p17.cframe;

            if v19:FindFirstChildWhichIsA("SpecialMesh") and p17.scale then
                v19:FindFirstChildWhichIsA("SpecialMesh").Scale = p17.scale;
            elseif p17.size then
                v19.Size = p17.size;
            end;

            local v20 = nil;

            for _, child in pairs(v19:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = p17.transparency;
                    v20 = true;
                end;
            end;

            if not v20 then
                v19.Transparency = p17.transparency;
            end;

            return v19;
        end;
    end;

    task.spawn(function() -- Line: 204, Name: FirstEvent
        -- upvalues: CleanupTable (copy), u5 (ref), RealAnim (copy), Bind (copy), u3 (copy), Char (copy), workspace_CurrentCamera (ref), u9 (ref), dtwait (ref), QuickWeld (ref), script_vfx (ref), u6 (copy), PlayAttachment (ref), TweenService (ref), Able (ref), workspace_Thrown (ref), makemesh (copy), u11 (ref), u10 (ref)
        local function _(p21) -- Line: 205
            -- upvalues: CleanupTable (ref)
            game.Debris:AddItem(p21, 15);
            table.insert(CleanupTable, p21);
        end;

        local u22 = {};
        local u23 = {};

        local function parent(p24, p25) -- Line: 213
            -- upvalues: u22 (copy), u5 (ref), RealAnim (ref), Bind (ref), CleanupTable (ref), u23 (copy)
            local v26 = p25[tostring(p24)];

            if not v26 then
                return;
            end;

            if not u22[p25] then
                u22[p25] = {};
            end;

            for _, child in pairs(p24:GetChildren()) do
                local v27;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v27 = false;
                else
                    v27 = true;
                end;

                if not v27 then
                    return;
                end;

                local v28 = child:Clone();
                game.Debris:AddItem(v28, 15);
                table.insert(CleanupTable, v28);
                v28.Parent = v26;
                table.insert(u22[p25], v28);

                for _, descendant in pairs(v28:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        table.insert(u22[p25], descendant);

                        if descendant.Attachment0 and descendant.Attachment1 then
                            u23[descendant] = {
                                Attachment0 = descendant.Attachment0.CFrame,
                                Attachment1 = descendant.Attachment1.CFrame
                            };
                        end;
                    end;
                end;
            end;

            if next(u23) then
                for i, v in pairs(u23) do
                    local v29;

                    if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u5 = true;
                        v29 = false;
                    else
                        v29 = true;
                    end;

                    if not v29 then
                        return;
                    end;

                    local Attachment0 = v.Attachment0;
                    local Attachment1 = v.Attachment1;

                    if i.Parent and i.Parent.Parent then
                        local v30 = i;

                        for _, descendant in pairs(p25:GetDescendants()) do
                            if descendant:IsA("Attachment") then
                                local CFrame2 = descendant.CFrame;

                                if CFrame2 == Attachment0 then
                                    v30.Attachment0 = descendant;
                                elseif CFrame2 == Attachment1 then
                                    v30.Attachment1 = descendant;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local u31 = {};
        local u32 = {};
        local targChar = u3.targChar;
        local u34 = Char.DescendantAdded:Connect(function(p33) -- Line: 270
            -- upvalues: u31 (copy), CleanupTable (ref)
            if p33:IsA("ParticleEmitter") or (p33:IsA("Trail") or p33:IsA("Beam")) then
                if not p33:GetAttribute("Made") then
                    return;
                end;

                table.insert(u31, p33);
                game.Debris:AddItem(p33, 15);
                table.insert(CleanupTable, p33);
            end;
        end);
        table.insert(CleanupTable, u34);
        local u36 = targChar.DescendantAdded:Connect(function(p35) -- Line: 282
            -- upvalues: u32 (copy), CleanupTable (ref)
            if p35:IsA("ParticleEmitter") or (p35:IsA("Trail") or p35:IsA("Beam")) then
                if not p35:GetAttribute("Made") then
                    return;
                end;

                table.insert(u32, p35);
                game.Debris:AddItem(p35, 15);
                table.insert(CleanupTable, p35);
            end;
        end);
        table.insert(CleanupTable, u36);
        task.delay(5, function() -- Line: 294
            -- upvalues: u34 (ref), u36 (ref)
            for _, v in pairs({ u34, u36 }) do
                if v then
                    v:Disconnect();
                end;
            end;
        end);

        for _, child in pairs(Char:GetChildren()) do
            local v37;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v37 = false;
            else
                v37 = true;
            end;

            if not v37 then
                return;
            end;

            local v38 = script.Char:FindFirstChild((tostring(child)));

            if v38 then
                local v39;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v39 = false;
                else
                    v39 = true;
                end;

                if not v39 then
                    return;
                end;

                parent(v38, Char);
            end;
        end;

        for _, child in pairs(targChar:GetChildren()) do
            local v40;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v40 = false;
            else
                v40 = true;
            end;

            if not v40 then
                return;
            end;

            local v41 = script.Victim:FindFirstChild((tostring(child)));

            if v41 then
                parent(v41, targChar);
            end;
        end;

        local function thingable(p42, p43, p44) -- Line: 320
            -- upvalues: Char (ref), targChar (copy), u32 (copy), u31 (copy), u5 (ref), RealAnim (ref), Bind (ref)
            if p42.Parent == Char or p42.Parent == targChar then
                for _, v in pairs(p42.Parent == targChar and u32 or u31) do
                    local v45;

                    if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u5 = true;
                        v45 = false;
                    else
                        v45 = true;
                    end;

                    if not v45 then
                        return;
                    end;

                    if v:IsA(p44) and v:GetAttribute("Made") then
                        v.Enabled = p43;
                    end;
                end;

                return;
            end;

            for _, descendant in pairs(p42:GetDescendants()) do
                if descendant:IsA(p44) then
                    descendant.Enabled = p43;
                end;
            end;
        end;

        local v46;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v46 = false;
        else
            v46 = true;
        end;

        if not v46 then
            return;
        end;

        local v47 = script.Ball:Clone();
        game.Debris:AddItem(v47, 15);
        table.insert(CleanupTable, v47);
        v47.Parent = Char;
        local Ball = v47.Ball;
        Ball.Parent = Char["Right Arm"];
        Ball.Part0 = Char["Right Arm"];
        Ball.Part1 = v47;
        local u48 = Char;
        local u49 = nil;
        local u50 = nil;
        local u51 = nil;
        task.delay(2, function() -- Line: 357
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u48 (copy), u49 (ref), workspace_CurrentCamera (ref), u9 (ref), u50 (ref), u51 (ref)
            local v52;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v52 = false;
            else
                v52 = true;
            end;

            if not v52 then
                return;
            end;

            local v53 = tick();

            while true do
                task.wait();

                for _, child in pairs(u48:GetChildren()) do
                    if tostring(child) == "CamRigWithLetterBox" then
                        u49 = child;
                        workspace_CurrentCamera = child;
                        u9 = child;
                    end;
                end;

                if u49 ~= nil or tick() - v53 >= 0.1 then
                    if not u49 then
                        return;
                    end;

                    wait(0.2);

                    if u49 then
                        for _, child in pairs(script.Folder.Part:GetChildren()) do
                            child:Clone().Parent = u49.camera;
                        end;

                        u50 = u49.camera.A1;
                        u51 = u49.camera.A;
                    end;

                    return;
                end;
            end;
        end);
        local v54;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v54 = false;
        else
            v54 = true;
        end;

        if not v54 then
            return;
        end;

        dtwait(0.167);
        local v55;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v55 = false;
        else
            v55 = true;
        end;

        if not v55 then
            return;
        end;

        local v56 = QuickWeld({
            FX = script_vfx.StepFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.607, 3, 0.566)
        });
        game.Debris:AddItem(v56, 15);
        table.insert(CleanupTable, v56);
        PlayAttachment(v56);
        dtwait(0.74);
        local v57;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v57 = false;
        else
            v57 = true;
        end;

        if not v57 then
            return;
        end;

        local v58 = QuickWeld({
            FX = script_vfx.Step1Fx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(0.505, 3, 2.049)
        });
        game.Debris:AddItem(v58, 15);
        table.insert(CleanupTable, v58);
        PlayAttachment(v58);
        dtwait(0.167);
        local v59;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v59 = false;
        else
            v59 = true;
        end;

        if not v59 then
            return;
        end;

        local v60 = QuickWeld({
            FX = script_vfx.SlamFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(0.653, 3, -3.881)
        });
        game.Debris:AddItem(v60, 15);
        table.insert(CleanupTable, v60);
        PlayAttachment(v60);
        dtwait(0.82);
        local v61;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v61 = false;
        else
            v61 = true;
        end;

        if not v61 then
            return;
        end;

        local v62 = QuickWeld({
            FX = script_vfx.Step2Fx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.607, 3, 3.718)
        });
        PlayAttachment(v62);
        game.Debris:AddItem(v62, 15);
        table.insert(CleanupTable, v62);
        PlayAttachment(targChar.Head);
        thingable(targChar["Right Arm"], true, "Trail");
        task.delay(0.669, function() -- Line: 429
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), thingable (copy), targChar (copy)
            local v63;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v63 = false;
            else
                v63 = true;
            end;

            if not v63 then
                return;
            end;

            thingable(targChar["Right Arm"], false, "Trail");
        end);
        dtwait(0.37);
        local v64;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v64 = false;
        else
            v64 = true;
        end;

        if not v64 then
            return;
        end;

        local v65 = QuickWeld({
            FX = script_vfx.DashFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(0.17, 2.75, -3.233)
        });
        PlayAttachment(v65);
        game.Debris:AddItem(v65, 15);
        table.insert(CleanupTable, v65);
        local v66;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v66 = false;
        else
            v66 = true;
        end;

        if not v66 then
            return;
        end;

        task.spawn(function() -- Line: 446
            -- upvalues: workspace_CurrentCamera (ref), TweenService (ref), u5 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            if workspace_CurrentCamera ~= workspace.CurrentCamera then
                workspace_CurrentCamera.camera.B1.ParticleEmitter.Enabled = true;
                workspace_CurrentCamera.camera.B.ParticleEmitter.Enabled = true;
                TweenService:Create(workspace_CurrentCamera.camera.B1.ParticleEmitter, TweenInfo.new(0.28), {
                    TimeScale = 0.1
                }):Play();
                TweenService:Create(workspace_CurrentCamera.camera.B.ParticleEmitter, TweenInfo.new(0.28), {
                    TimeScale = 0.1
                }):Play();
                local v67;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v67 = false;
                else
                    v67 = true;
                end;

                if not v67 then
                    return;
                end;

                dtwait(0.58);
                local v68;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v68 = false;
                else
                    v68 = true;
                end;

                if not v68 then
                    return;
                end;

                TweenService:Create(workspace_CurrentCamera.camera.B1.ParticleEmitter, TweenInfo.new(0.41), {
                    TimeScale = 1
                }):Play();
                TweenService:Create(workspace_CurrentCamera.camera.B.ParticleEmitter, TweenInfo.new(0.41), {
                    TimeScale = 1
                }):Play();
                dtwait(0.366);
                local v69;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v69 = false;
                else
                    v69 = true;
                end;

                if not v69 then
                    return;
                end;

                workspace_CurrentCamera.camera.B1.ParticleEmitter.Enabled = false;
                workspace_CurrentCamera.camera.B.ParticleEmitter.Enabled = false;
            end;
        end);
        dtwait(0.167);
        local v70;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v70 = false;
        else
            v70 = true;
        end;

        if not v70 then
            return;
        end;

        thingable(u48["Left Leg"], true, "Trail");
        task.delay(0.08, function() -- Line: 479
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), workspace_CurrentCamera (ref), dtwait (ref)
            local v71;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v71 = false;
            else
                v71 = true;
            end;

            if not v71 then
                return;
            end;

            if workspace_CurrentCamera ~= workspace.CurrentCamera then
                for _, child in pairs(workspace_CurrentCamera.camera:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = true;
                    end;
                end;
            end;

            dtwait(0.28);
            local v72;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v72 = false;
            else
                v72 = true;
            end;

            if v72 then
            end;
        end);
        dtwait(1.41);
        local v73;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v73 = false;
        else
            v73 = true;
        end;

        if not v73 then
            return;
        end;

        local v74 = QuickWeld({
            FX = script_vfx.Hit1Fx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-1.067, 0.6, 4.594)
        });
        PlayAttachment(v74);
        game.Debris:AddItem(v74, 15);
        table.insert(CleanupTable, v74);
        local v75 = QuickWeld({
            FX = script_vfx.LinesFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(1.229, 0.2, 4.017)
        });
        Able({
            On = true,
            FX = v75
        });
        game.Debris:AddItem(v75, 15);
        table.insert(CleanupTable, v75);
        local u76 = script_vfx.Trail1Part:Clone();
        game.Debris:AddItem(u76, 15);
        table.insert(CleanupTable, u76);
        u76.Parent = workspace_Thrown;
        u76.CFrame = u48.PrimaryPart.CFrame * CFrame.new(0.068, -3, -4.274) * CFrame.Angles(-1.5707963267948966, 0, 0);
        u6._maid:give(u76);
        thingable(u76, true, "Trail");
        local u77 = makemesh({
            transparency = 1,
            size = Vector3.new(0.001, 0.001, 0.001),
            mesh = script.Folder1.glass1,
            cframe = u48.PrimaryPart.CFrame * CFrame.new(0, -3, -3.389)
        });
        game.Debris:AddItem(u77, 15);
        table.insert(CleanupTable, u77);
        local Highlight = Instance.new("Highlight");
        Highlight.Enabled = false;
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
        Highlight.FillTransparency = 0.5;
        Highlight.FillColor = Color3.fromRGB(255, 0, 0);
        Highlight.OutlineTransparency = 0;
        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
        Highlight.Parent = u77;
        task.spawn(function() -- Line: 528
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u77 (copy), dtwait (ref), TweenService (ref)
            local v78;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v78 = false;
            else
                v78 = true;
            end;

            if not v78 then
                return;
            end;

            local u79 = u77;
            local TweenInfo_new_ret = TweenInfo.new(0.734, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local u80 = {
                size = Vector3.new(45, 45, 45)
            };
            local u81 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u81 (copy), dtwait (ref), u79 (copy), TweenService (ref), TweenInfo_new_ret (copy), u80 (copy)
                dtwait(u81 or 0);

                if u79:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u79, TweenInfo_new_ret, {
                        CFrame = u80.cframe
                    }):Play();
                    TweenService:Create(u79:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                        Scale = u80.scale
                    }):Play();
                else
                    TweenService:Create(u79, TweenInfo_new_ret, {
                        CFrame = u80.cframe,
                        Size = u80.size,
                        Transparency = u80.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret.Time);
                end;

                for _, child in pairs(u79:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret, {
                            Transparency = u80.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u82 = u77;
            local TweenInfo_new_ret2 = TweenInfo.new(0.334);
            local u83 = {
                transparency1 = 3
            };
            local u84 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u84 (copy), dtwait (ref), u82 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u83 (copy)
                dtwait(u84 or 0);

                if u82:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u82, TweenInfo_new_ret2, {
                        CFrame = u83.cframe
                    }):Play();
                    TweenService:Create(u82:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u83.scale
                    }):Play();
                else
                    TweenService:Create(u82, TweenInfo_new_ret2, {
                        CFrame = u83.cframe,
                        Size = u83.size,
                        Transparency = u83.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u82:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u83.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u85 = u77;
            local TweenInfo_new_ret3 = TweenInfo.new(0.2);
            local u86 = {
                transparency1 = 1
            };
            local u87 = 0.335;
            task.spawn(function() -- Line: 147
                -- upvalues: u87 (copy), dtwait (ref), u85 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u86 (copy)
                dtwait(u87 or 0);

                if u85:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u85, TweenInfo_new_ret3, {
                        CFrame = u86.cframe
                    }):Play();
                    TweenService:Create(u85:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u86.scale
                    }):Play();
                else
                    TweenService:Create(u85, TweenInfo_new_ret3, {
                        CFrame = u86.cframe,
                        Size = u86.size,
                        Transparency = u86.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u85:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u86.transparency2
                        }):Play();
                    end;
                end;
            end);
            dtwait(0.766);
            local v88;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v88 = false;
            else
                v88 = true;
            end;

            if not v88 then
                return;
            end;

            u77.Size = Vector3.new(0.001, 0.001, 0.001);
            dtwait(0.09);
            local v89;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v89 = false;
            else
                v89 = true;
            end;

            if not v89 then
                return;
            end;

            local u90 = u77;
            local TweenInfo_new_ret4 = TweenInfo.new(0.116);
            local u91 = {
                transparency1 = 6
            };
            local u92 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u92 (copy), dtwait (ref), u90 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u91 (copy)
                dtwait(u92 or 0);

                if u90:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u90, TweenInfo_new_ret4, {
                        CFrame = u91.cframe
                    }):Play();
                    TweenService:Create(u90:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u91.scale
                    }):Play();
                else
                    TweenService:Create(u90, TweenInfo_new_ret4, {
                        CFrame = u91.cframe,
                        Size = u91.size,
                        Transparency = u91.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u90:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u91.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u93 = u77;
            local TweenInfo_new_ret5 = TweenInfo.new(0.734, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local u94 = {
                size = Vector3.new(75, 75, 75)
            };
            local u95 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u95 (copy), dtwait (ref), u93 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u94 (copy)
                dtwait(u95 or 0);

                if u93:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u93, TweenInfo_new_ret5, {
                        CFrame = u94.cframe
                    }):Play();
                    TweenService:Create(u93:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                        Scale = u94.scale
                    }):Play();
                else
                    TweenService:Create(u93, TweenInfo_new_ret5, {
                        CFrame = u94.cframe,
                        Size = u94.size,
                        Transparency = u94.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret5.Time);
                end;

                for _, child in pairs(u93:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret5, {
                            Transparency = u94.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u96 = u77;
            local TweenInfo_new_ret6 = TweenInfo.new(0.416);
            local u97 = {
                transparency1 = 1
            };
            local u98 = 0.117;
            task.spawn(function() -- Line: 147
                -- upvalues: u98 (copy), dtwait (ref), u96 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u97 (copy)
                dtwait(u98 or 0);

                if u96:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u96, TweenInfo_new_ret6, {
                        CFrame = u97.cframe
                    }):Play();
                    TweenService:Create(u96:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                        Scale = u97.scale
                    }):Play();
                else
                    TweenService:Create(u96, TweenInfo_new_ret6, {
                        CFrame = u97.cframe,
                        Size = u97.size,
                        Transparency = u97.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret6.Time);
                end;

                for _, child in pairs(u96:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret6, {
                            Transparency = u97.transparency2
                        }):Play();
                    end;
                end;
            end);
            dtwait(0.74);
            local v99;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v99 = false;
            else
                v99 = true;
            end;

            if not v99 then
                return;
            end;

            u77.Size = Vector3.new(0.001, 0.001, 0.001);
        end);
        task.delay(0.37, function() -- Line: 560
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u50 (ref), u51 (ref), dtwait (ref), u76 (copy), TweenService (ref), makemesh (ref), script_vfx (ref), u48 (copy), CleanupTable (ref)
            local v100;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v100 = false;
            else
                v100 = true;
            end;

            if not v100 then
                return;
            end;

            if u50 and u51 then
                u50.ParticleEmitter.Enabled = true;
                u51.ParticleEmitter.Enabled = true;
            end;

            dtwait(0.06);
            local v101;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v101 = false;
            else
                v101 = true;
            end;

            if not v101 then
                return;
            end;

            task.spawn(function() -- Line: 574
                -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u76 (ref), dtwait (ref), TweenService (ref)
                for i = 1, 6 do
                    local v102;

                    if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u5 = true;
                        v102 = false;
                    else
                        v102 = true;
                    end;

                    if not v102 then
                        return;
                    end;

                    local u103 = u76;
                    local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                    local u104 = {
                        cframe = u76.CFrame * CFrame.Angles(0, 0, -1.5707963267948966) * CFrame.new(0, 0, 4.6)
                    };
                    local u105 = nil;
                    task.spawn(function() -- Line: 147
                        -- upvalues: u105 (copy), dtwait (ref), u103 (copy), TweenService (ref), TweenInfo_new_ret (copy), u104 (copy)
                        dtwait(u105 or 0);

                        if u103:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u103, TweenInfo_new_ret, {
                                CFrame = u104.cframe
                            }):Play();
                            TweenService:Create(u103:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                Scale = u104.scale
                            }):Play();
                        else
                            TweenService:Create(u103, TweenInfo_new_ret, {
                                CFrame = u104.cframe,
                                Size = u104.size,
                                Transparency = u104.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret.Time);
                        end;

                        for _, child in pairs(u103:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret, {
                                    Transparency = u104.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.11);
                    local _ = i;
                end;
            end);
            dtwait(0.32);
            local v106;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v106 = false;
            else
                v106 = true;
            end;

            if not v106 then
                return;
            end;

            local u107 = makemesh({
                transparency = 1,
                size = Vector3.new(6.343, 8.023, 6.561),
                mesh = script_vfx.WindSpinMesh,
                cframe = u48.PrimaryPart.CFrame * CFrame.new(-0, 2.104, -4.054) * CFrame.Angles(0, -1.5707963267948966, 3.141592653589793)
            });
            game.Debris:AddItem(u107, 15);
            table.insert(CleanupTable, u107);
            local TweenInfo_new_ret = TweenInfo.new(0.75);
            local u108 = {
                size = Vector3.new(27.03, 52.943, 27.96),
                cframe = u107.CFrame * CFrame.new(0, -17, 0) * CFrame.Angles(0, -3.141592653589793, 0)
            };
            local u109 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u109 (copy), dtwait (ref), u107 (copy), TweenService (ref), TweenInfo_new_ret (copy), u108 (copy)
                dtwait(u109 or 0);

                if u107:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u107, TweenInfo_new_ret, {
                        CFrame = u108.cframe
                    }):Play();
                    TweenService:Create(u107:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                        Scale = u108.scale
                    }):Play();
                else
                    TweenService:Create(u107, TweenInfo_new_ret, {
                        CFrame = u108.cframe,
                        Size = u108.size,
                        Transparency = u108.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret.Time);
                end;

                for _, child in pairs(u107:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret, {
                            Transparency = u108.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret2 = TweenInfo.new(0.05);
            local u110 = {
                transparency1 = 0.9
            };
            local u111 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u111 (copy), dtwait (ref), u107 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u110 (copy)
                dtwait(u111 or 0);

                if u107:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u107, TweenInfo_new_ret2, {
                        CFrame = u110.cframe
                    }):Play();
                    TweenService:Create(u107:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u110.scale
                    }):Play();
                else
                    TweenService:Create(u107, TweenInfo_new_ret2, {
                        CFrame = u110.cframe,
                        Size = u110.size,
                        Transparency = u110.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u107:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u110.transparency2
                        }):Play();
                    end;
                end;
            end);
            task.delay(0.08, function() -- Line: 594
                -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u107 (copy), dtwait (ref), TweenService (ref)
                local v112;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v112 = false;
                else
                    v112 = true;
                end;

                if not v112 then
                    return;
                end;

                local u113 = u107;
                local TweenInfo_new_ret3 = TweenInfo.new(0.516);
                local u114 = {
                    transparency1 = 1
                };
                local u115 = nil;
                task.spawn(function() -- Line: 147
                    -- upvalues: u115 (copy), dtwait (ref), u113 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u114 (copy)
                    dtwait(u115 or 0);

                    if u113:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u113, TweenInfo_new_ret3, {
                            CFrame = u114.cframe
                        }):Play();
                        TweenService:Create(u113:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                            Scale = u114.scale
                        }):Play();
                    else
                        TweenService:Create(u113, TweenInfo_new_ret3, {
                            CFrame = u114.cframe,
                            Size = u114.size,
                            Transparency = u114.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret3.Time);
                    end;

                    for _, child in pairs(u113:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u114.transparency2
                            }):Play();
                        end;
                    end;
                end);
            end);
            local u116 = makemesh({
                transparency = 1,
                size = Vector3.new(5.165, 3.077, 5.38),
                mesh = script_vfx.WindMesh1,
                cframe = u48.PrimaryPart.CFrame * CFrame.new(0, 1.527, -4.241) * CFrame.Angles(0, 0, 3.141592653589793)
            });
            local TweenInfo_new_ret3 = TweenInfo.new(0.417);
            local u117 = {
                size = Vector3.new(14.426, 42.37, 15.027),
                cframe = u107.CFrame * CFrame.new(0, -19, 0) * CFrame.Angles(0, -3.141592653589793, 0)
            };
            local u118 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u118 (copy), dtwait (ref), u116 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u117 (copy)
                dtwait(u118 or 0);

                if u116:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u116, TweenInfo_new_ret3, {
                        CFrame = u117.cframe
                    }):Play();
                    TweenService:Create(u116:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u117.scale
                    }):Play();
                else
                    TweenService:Create(u116, TweenInfo_new_ret3, {
                        CFrame = u117.cframe,
                        Size = u117.size,
                        Transparency = u117.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u116:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u117.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret4 = TweenInfo.new(0.05);
            local u119 = {
                transparency1 = 0.3
            };
            local u120 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u120 (copy), dtwait (ref), u116 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u119 (copy)
                dtwait(u120 or 0);

                if u116:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u116, TweenInfo_new_ret4, {
                        CFrame = u119.cframe
                    }):Play();
                    TweenService:Create(u116:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u119.scale
                    }):Play();
                else
                    TweenService:Create(u116, TweenInfo_new_ret4, {
                        CFrame = u119.cframe,
                        Size = u119.size,
                        Transparency = u119.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u116:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u119.transparency2
                        }):Play();
                    end;
                end;
            end);
            task.delay(0.08, function() -- Line: 605
                -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u116 (copy), dtwait (ref), TweenService (ref)
                local v121;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v121 = false;
                else
                    v121 = true;
                end;

                if not v121 then
                    return;
                end;

                local u122 = u116;
                local TweenInfo_new_ret5 = TweenInfo.new(0.183);
                local u123 = {
                    transparency1 = 1
                };
                local u124 = nil;
                task.spawn(function() -- Line: 147
                    -- upvalues: u124 (copy), dtwait (ref), u122 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u123 (copy)
                    dtwait(u124 or 0);

                    if u122:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u122, TweenInfo_new_ret5, {
                            CFrame = u123.cframe
                        }):Play();
                        TweenService:Create(u122:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                            Scale = u123.scale
                        }):Play();
                    else
                        TweenService:Create(u122, TweenInfo_new_ret5, {
                            CFrame = u123.cframe,
                            Size = u123.size,
                            Transparency = u123.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret5.Time);
                    end;

                    for _, child in pairs(u122:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret5, {
                                Transparency = u123.transparency2
                            }):Play();
                        end;
                    end;
                end);
            end);
        end);
        local v125;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v125 = false;
        else
            v125 = true;
        end;

        if not v125 then
            return;
        end;

        dtwait(0.787);
        local v126;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v126 = false;
        else
            v126 = true;
        end;

        if not v126 then
            return;
        end;

        local v127 = QuickWeld({
            FX = script_vfx.SmokeFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-1, 3, 4.858)
        });
        game.Debris:AddItem(v127, 15);
        table.insert(CleanupTable, v127);
        PlayAttachment(v127);

        if workspace_CurrentCamera ~= workspace.CurrentCamera then
            for _, child in pairs(workspace_CurrentCamera.camera:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;
        end;

        local v128;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v128 = false;
        else
            v128 = true;
        end;

        if not v128 then
            return;
        end;

        dtwait(0.6);
        local v129;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v129 = false;
        else
            v129 = true;
        end;

        if not v129 then
            return;
        end;

        thingable(u76, false, "Trail");
        Able({
            On = false,
            FX = v75
        });
        local u130 = script_vfx.Lines2Fx:Clone();
        game.Debris:AddItem(u130, 15);
        table.insert(CleanupTable, u130);
        u130.Parent = workspace_Thrown;
        u130.CFrame = u48.PrimaryPart.CFrame * CFrame.new(1.055, 32.797, -4.126) * CFrame.Angles(0, 3.141592653589793, 3.141592653589793);
        u6._maid:give(u130);
        Able({
            On = true,
            FX = u130
        });
        local TweenInfo_new_ret = TweenInfo.new(0.6);
        local u131 = {
            cframe = u130.CFrame * CFrame.new(0, -37, 0)
        };
        local u132 = nil;
        task.spawn(function() -- Line: 147
            -- upvalues: u132 (copy), dtwait (ref), u130 (copy), TweenService (ref), TweenInfo_new_ret (copy), u131 (copy)
            dtwait(u132 or 0);

            if u130:FindFirstChildWhichIsA("SpecialMesh") then
                TweenService:Create(u130, TweenInfo_new_ret, {
                    CFrame = u131.cframe
                }):Play();
                TweenService:Create(u130:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                    Scale = u131.scale
                }):Play();
            else
                TweenService:Create(u130, TweenInfo_new_ret, {
                    CFrame = u131.cframe,
                    Size = u131.size,
                    Transparency = u131.transparency1
                }):Play();
                dtwait(TweenInfo_new_ret.Time);
            end;

            for _, child in pairs(u130:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, TweenInfo_new_ret, {
                        Transparency = u131.transparency2
                    }):Play();
                end;
            end;
        end);
        task.delay(0.667, function() -- Line: 650
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), workspace_CurrentCamera (ref)
            local v133;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v133 = false;
            else
                v133 = true;
            end;

            if not v133 then
                return;
            end;

            if workspace_CurrentCamera == workspace.CurrentCamera then
                return;
            end;

            for _, child in pairs(workspace_CurrentCamera.camera:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = true;
                end;
            end;
        end);
        local v134;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v134 = false;
        else
            v134 = true;
        end;

        if not v134 then
            return;
        end;

        dtwait(0.7);
        local v135;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v135 = false;
        else
            v135 = true;
        end;

        if not v135 then
            return;
        end;

        Able({
            On = false,
            FX = u130
        });

        if u50 and u51 then
            u50.ParticleEmitter.Enabled = false;
            u51.ParticleEmitter.Enabled = false;
        end;

        local u136 = nil;
        task.delay(0.684, function() -- Line: 680
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), workspace_CurrentCamera (ref), u136 (ref), TweenService (ref), dtwait (ref), u77 (copy)
            local v137;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v137 = false;
            else
                v137 = true;
            end;

            if not v137 then
                return;
            end;

            if workspace_CurrentCamera ~= workspace.CurrentCamera then
                u136 = workspace_CurrentCamera.camera.PointLight;
                TweenService:Create(u136, TweenInfo.new(0.182), {
                    Brightness = 15
                }):Play();
            end;

            dtwait(0.02);
            local v138;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v138 = false;
            else
                v138 = true;
            end;

            if not v138 then
                return;
            end;

            local u139 = u77;
            local TweenInfo_new_ret2 = TweenInfo.new(0.533, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local u140 = {
                size = Vector3.new(35, 35, 35)
            };
            local u141 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u141 (copy), dtwait (ref), u139 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u140 (copy)
                dtwait(u141 or 0);

                if u139:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u139, TweenInfo_new_ret2, {
                        CFrame = u140.cframe
                    }):Play();
                    TweenService:Create(u139:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u140.scale
                    }):Play();
                else
                    TweenService:Create(u139, TweenInfo_new_ret2, {
                        CFrame = u140.cframe,
                        Size = u140.size,
                        Transparency = u140.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u139:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u140.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u142 = u77;
            local TweenInfo_new_ret3 = TweenInfo.new(0.183);
            local u143 = {
                transparency1 = 15
            };
            local u144 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u144 (copy), dtwait (ref), u142 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u143 (copy)
                dtwait(u144 or 0);

                if u142:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u142, TweenInfo_new_ret3, {
                        CFrame = u143.cframe
                    }):Play();
                    TweenService:Create(u142:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u143.scale
                    }):Play();
                else
                    TweenService:Create(u142, TweenInfo_new_ret3, {
                        CFrame = u143.cframe,
                        Size = u143.size,
                        Transparency = u143.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u142:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u143.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u145 = u77;
            local TweenInfo_new_ret4 = TweenInfo.new(0.216);
            local u146 = {
                transparency1 = 1
            };
            local u147 = 0.184;
            task.spawn(function() -- Line: 147
                -- upvalues: u147 (copy), dtwait (ref), u145 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u146 (copy)
                dtwait(u147 or 0);

                if u145:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u145, TweenInfo_new_ret4, {
                        CFrame = u146.cframe
                    }):Play();
                    TweenService:Create(u145:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u146.scale
                    }):Play();
                else
                    TweenService:Create(u145, TweenInfo_new_ret4, {
                        CFrame = u146.cframe,
                        Size = u146.size,
                        Transparency = u146.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u145:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u146.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u148 = u77;
            local TweenInfo_new_ret5 = TweenInfo.new(0.232);
            local u149 = {
                transparency1 = 15
            };
            local u150 = 0.433;
            task.spawn(function() -- Line: 147
                -- upvalues: u150 (copy), dtwait (ref), u148 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u149 (copy)
                dtwait(u150 or 0);

                if u148:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u148, TweenInfo_new_ret5, {
                        CFrame = u149.cframe
                    }):Play();
                    TweenService:Create(u148:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                        Scale = u149.scale
                    }):Play();
                else
                    TweenService:Create(u148, TweenInfo_new_ret5, {
                        CFrame = u149.cframe,
                        Size = u149.size,
                        Transparency = u149.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret5.Time);
                end;

                for _, child in pairs(u148:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret5, {
                            Transparency = u149.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u151 = u77;
            local TweenInfo_new_ret6 = TweenInfo.new(0.8);
            local u152 = {
                size = Vector3.new(0, 0, 0)
            };
            local u153 = 0.633;
            task.spawn(function() -- Line: 147
                -- upvalues: u153 (copy), dtwait (ref), u151 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u152 (copy)
                dtwait(u153 or 0);

                if u151:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u151, TweenInfo_new_ret6, {
                        CFrame = u152.cframe
                    }):Play();
                    TweenService:Create(u151:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                        Scale = u152.scale
                    }):Play();
                else
                    TweenService:Create(u151, TweenInfo_new_ret6, {
                        CFrame = u152.cframe,
                        Size = u152.size,
                        Transparency = u152.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret6.Time);
                end;

                for _, child in pairs(u151:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret6, {
                            Transparency = u152.transparency2
                        }):Play();
                    end;
                end;
            end);
            local v154;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v154 = false;
            else
                v154 = true;
            end;

            if not v154 then
                return;
            end;

            dtwait(0.163);
            local v155;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v155 = false;
            else
                v155 = true;
            end;

            if not v155 then
                return;
            end;

            if u136 then
                TweenService:Create(u136, TweenInfo.new(0.682), {
                    Brightness = 5
                }):Play();
            end;
        end);
        dtwait(1);
        local v156;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v156 = false;
        else
            v156 = true;
        end;

        if not v156 then
            return;
        end;

        for _, v in pairs(u31) do
            if v:IsA("ParticleEmitter") and v:IsDescendantOf(u48.Torso) then
                v:Emit(v:GetAttribute("EmitCount"));
            end;
        end;

        local u157 = script.ColorCorrection:Clone();
        game.Debris:AddItem(u157, 15);
        table.insert(CleanupTable, u157);
        u11 = u157;

        if u48 == game.Players.LocalPlayer.Character or (targChar == game.Players.LocalPlayer.Character or u3.CutsceneBind and u3.CutsceneBind == game.Players.LocalPlayer.Character) then
            u157.Parent = game.Lighting;
        end;

        local u158 = TweenService:Create(u157, TweenInfo.new(0.4), {
            Contrast = 0.1,
            Saturation = 0.4
        });
        u158:Play();
        dtwait(0.38);
        local v159;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v159 = false;
        else
            v159 = true;
        end;

        if not v159 then
            return;
        end;

        local v160 = QuickWeld({
            FX = script_vfx.ChargeFx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.395, 3, 3.702)
        });
        Able({
            On = true,
            FX = v160
        });
        game.Debris:AddItem(v160, 15);
        table.insert(CleanupTable, v160);
        Able({
            On = true,
            FX = u48.Ball
        });

        if u50 and u51 then
            u50.ParticleEmitter.Enabled = true;
            u51.ParticleEmitter.Enabled = true;
        end;

        dtwait(0.8);
        local v161;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v161 = false;
        else
            v161 = true;
        end;

        if not v161 then
            return;
        end;

        local u162 = QuickWeld({
            FX = script_vfx.BeamBg,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.192, 2.75, 6.738)
        });
        game.Debris:AddItem(u162, 15);
        table.insert(CleanupTable, u162);
        local u163 = QuickWeld({
            FX = script_vfx.Bg,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(0.687, 0.4, -8.554) * CFrame.Angles(0, 0.3193952531149623, 0)
        });
        game.Debris:AddItem(u163, 15);
        table.insert(CleanupTable, u163);

        if u48 == game.Players.LocalPlayer.Character or (targChar == game.Players.LocalPlayer.Character or u3.CutsceneBind and u3.CutsceneBind == game.Players.LocalPlayer.Character) then
            thingable(u162, true, "Beam");
        end;

        if u50 and u51 then
            u50.ParticleEmitter.Enabled = false;
            u51.ParticleEmitter.Enabled = false;
        end;

        task.delay(0.41, function() -- Line: 772
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u31 (copy), u48 (copy)
            local v164;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v164 = false;
            else
                v164 = true;
            end;

            if not v164 then
                return;
            end;

            for _, v in pairs(u31) do
                if v:IsA("ParticleEmitter") and (v.Name == "Line" and v:IsDescendantOf(u48)) then
                    v.Enabled = true;
                end;
            end;
        end);
        task.delay(0.22, function() -- Line: 783
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u158 (ref), TweenService (ref), u157 (copy), dtwait (ref), thingable (copy), u48 (copy)
            local v165;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v165 = false;
            else
                v165 = true;
            end;

            if not v165 then
                return;
            end;

            u158 = TweenService:Create(u157, TweenInfo.new(0.583), {
                Contrast = 0,
                Saturation = 0
            });
            u158:Play();
            dtwait(0.264);
            local v166;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v166 = false;
            else
                v166 = true;
            end;

            if not v166 then
                return;
            end;

            thingable(u48["Right Arm"], true, "Beam");
        end);
        dtwait(0.62);
        local v167;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v167 = false;
        else
            v167 = true;
        end;

        if not v167 then
            return;
        end;

        Able({
            On = false,
            FX = v160
        });
        Able({
            On = false,
            FX = u48.Ball
        });

        if u136 then
            TweenService:Create(u136, TweenInfo.new(0.5), {
                Brightness = 0
            }):Play();
        end;

        local v168 = QuickWeld({
            FX = script_vfx.Hit2Fx,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.509, 0.7, 7.646)
        });
        PlayAttachment(v168);
        game.Debris:AddItem(v168, 15);
        table.insert(CleanupTable, v168);
        task.delay(0.217, function() -- Line: 811
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), workspace_CurrentCamera (ref)
            local v169;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v169 = false;
            else
                v169 = true;
            end;

            if not v169 then
                return;
            end;

            if workspace_CurrentCamera ~= workspace.CurrentCamera then
                for _, child in pairs(workspace_CurrentCamera.camera:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;
            end;
        end);
        dtwait(0.6);
        local v170;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v170 = false;
        else
            v170 = true;
        end;

        if not v170 then
            return warn("na");
        end;

        if u163 and u162 then
            task.delay(0.135, function() -- Line: 832
                -- upvalues: u163 (copy), thingable (copy), u162 (copy)
                if u163 and u163.Parent then
                    thingable(u162, false, "Beam");
                    u163.Transparency = 1;
                end;
            end);
        end;

        local function _(p171) -- Line: 840
            game.Debris:AddItem(p171, 9);
        end;

        local v172;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v172 = false;
        else
            v172 = true;
        end;

        if not v172 then
            return;
        end;

        local u173 = script_vfx.Trail2Part:Clone();
        game.Debris:AddItem(u173, 9);
        u173.Parent = workspace_Thrown;
        u173.CFrame = u48.PrimaryPart.CFrame * CFrame.new(0.315, 3.477, -14.838);
        u6._maid:give(u173);
        local v174 = script_vfx.Trail3Part:Clone();
        v174.Parent = workspace_Thrown;
        game.Debris:AddItem(v174, 9);
        v174.CFrame = u48.PrimaryPart.CFrame * CFrame.new(-0.339, 3.865, -15.527);
        u6._maid:give(v174);
        task.delay(0.083, function() -- Line: 860
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u173 (copy), dtwait (ref), TweenService (ref), makemesh (ref), script_vfx (ref), u48 (copy)
            local v175;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v175 = false;
            else
                v175 = true;
            end;

            if not v175 then
                return;
            end;

            task.spawn(function() -- Line: 864
                -- upvalues: u173 (ref), dtwait (ref), TweenService (ref)
                for i = 1, 6 do
                    local u176 = u173;
                    local TweenInfo_new_ret2 = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                    local u177 = {
                        cframe = u173.CFrame * CFrame.Angles(0, 0, -1.5707963267948966) * CFrame.new(0, 0, -8.5)
                    };
                    local u178 = nil;
                    task.spawn(function() -- Line: 147
                        -- upvalues: u178 (copy), dtwait (ref), u176 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u177 (copy)
                        dtwait(u178 or 0);

                        if u176:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u176, TweenInfo_new_ret2, {
                                CFrame = u177.cframe
                            }):Play();
                            TweenService:Create(u176:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                                Scale = u177.scale
                            }):Play();
                        else
                            TweenService:Create(u176, TweenInfo_new_ret2, {
                                CFrame = u177.cframe,
                                Size = u177.size,
                                Transparency = u177.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret2.Time);
                        end;

                        for _, child in pairs(u176:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret2, {
                                    Transparency = u177.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.11);
                    local _ = i;
                end;
            end);
            local u179 = makemesh({
                transparency = 1,
                size = Vector3.new(5.165, 3.077, 5.38),
                mesh = script_vfx.WindMesh3,
                cframe = u48.PrimaryPart.CFrame * CFrame.new(0.496, 2.206, -11.802) * CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)
            });
            game.Debris:AddItem(u179, 9);
            local TweenInfo_new_ret2 = TweenInfo.new(1.699);
            local u180 = {
                cframe = u179.CFrame * CFrame.new(0, 9, 0) * CFrame.Angles(0, -3.141592653589793, 0)
            };
            local u181 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u181 (copy), dtwait (ref), u179 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u180 (copy)
                dtwait(u181 or 0);

                if u179:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u179, TweenInfo_new_ret2, {
                        CFrame = u180.cframe
                    }):Play();
                    TweenService:Create(u179:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u180.scale
                    }):Play();
                else
                    TweenService:Create(u179, TweenInfo_new_ret2, {
                        CFrame = u180.cframe,
                        Size = u180.size,
                        Transparency = u180.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u179:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u180.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret3 = TweenInfo.new(1.634);
            local u182 = {
                size = Vector3.new(38.617, 46.319, 40.225)
            };
            local u183 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u183 (copy), dtwait (ref), u179 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u182 (copy)
                dtwait(u183 or 0);

                if u179:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u179, TweenInfo_new_ret3, {
                        CFrame = u182.cframe
                    }):Play();
                    TweenService:Create(u179:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u182.scale
                    }):Play();
                else
                    TweenService:Create(u179, TweenInfo_new_ret3, {
                        CFrame = u182.cframe,
                        Size = u182.size,
                        Transparency = u182.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u179:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u182.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret4 = TweenInfo.new(0.05);
            local u184 = {
                transparency1 = 0
            };
            local u185 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u185 (copy), dtwait (ref), u179 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u184 (copy)
                dtwait(u185 or 0);

                if u179:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u179, TweenInfo_new_ret4, {
                        CFrame = u184.cframe
                    }):Play();
                    TweenService:Create(u179:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u184.scale
                    }):Play();
                else
                    TweenService:Create(u179, TweenInfo_new_ret4, {
                        CFrame = u184.cframe,
                        Size = u184.size,
                        Transparency = u184.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u179:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u184.transparency2
                        }):Play();
                    end;
                end;
            end);
            dtwait(0.05);
            local v186;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v186 = false;
            else
                v186 = true;
            end;

            if not v186 then
                return;
            end;

            local TweenInfo_new_ret5 = TweenInfo.new(1.516);
            local u187 = {
                transparency1 = 1
            };
            local u188 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u188 (copy), dtwait (ref), u179 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u187 (copy)
                dtwait(u188 or 0);

                if u179:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u179, TweenInfo_new_ret5, {
                        CFrame = u187.cframe
                    }):Play();
                    TweenService:Create(u179:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                        Scale = u187.scale
                    }):Play();
                else
                    TweenService:Create(u179, TweenInfo_new_ret5, {
                        CFrame = u187.cframe,
                        Size = u187.size,
                        Transparency = u187.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret5.Time);
                end;

                for _, child in pairs(u179:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret5, {
                            Transparency = u187.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u189 = makemesh({
                transparency = 1,
                size = Vector3.new(5.165, 3.077, 5.38),
                mesh = script_vfx.WindMesh2,
                cframe = u48.PrimaryPart.CFrame * CFrame.new(0.496, 1.54, -12.783) * CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)
            });
            game.Debris:AddItem(u189, 9);
            local TweenInfo_new_ret6 = TweenInfo.new(0.417);
            local u190 = {
                cframe = u189.CFrame * CFrame.new(0, -45, 0) * CFrame.Angles(0, -3.141592653589793, 0)
            };
            local u191 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u191 (copy), dtwait (ref), u189 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u190 (copy)
                dtwait(u191 or 0);

                if u189:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u189, TweenInfo_new_ret6, {
                        CFrame = u190.cframe
                    }):Play();
                    TweenService:Create(u189:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                        Scale = u190.scale
                    }):Play();
                else
                    TweenService:Create(u189, TweenInfo_new_ret6, {
                        CFrame = u190.cframe,
                        Size = u190.size,
                        Transparency = u190.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret6.Time);
                end;

                for _, child in pairs(u189:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret6, {
                            Transparency = u190.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret7 = TweenInfo.new(0.05);
            local u192 = {
                transparency1 = 0
            };
            local u193 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u193 (copy), dtwait (ref), u189 (copy), TweenService (ref), TweenInfo_new_ret7 (copy), u192 (copy)
                dtwait(u193 or 0);

                if u189:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u189, TweenInfo_new_ret7, {
                        CFrame = u192.cframe
                    }):Play();
                    TweenService:Create(u189:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret7, {
                        Scale = u192.scale
                    }):Play();
                else
                    TweenService:Create(u189, TweenInfo_new_ret7, {
                        CFrame = u192.cframe,
                        Size = u192.size,
                        Transparency = u192.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret7.Time);
                end;

                for _, child in pairs(u189:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret7, {
                            Transparency = u192.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret8 = TweenInfo.new(0.782);
            local u194 = {
                size = Vector3.new(43.322, 68.645, 43.906)
            };
            local u195 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u195 (copy), dtwait (ref), u189 (copy), TweenService (ref), TweenInfo_new_ret8 (copy), u194 (copy)
                dtwait(u195 or 0);

                if u189:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u189, TweenInfo_new_ret8, {
                        CFrame = u194.cframe
                    }):Play();
                    TweenService:Create(u189:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret8, {
                        Scale = u194.scale
                    }):Play();
                else
                    TweenService:Create(u189, TweenInfo_new_ret8, {
                        CFrame = u194.cframe,
                        Size = u194.size,
                        Transparency = u194.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret8.Time);
                end;

                for _, child in pairs(u189:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret8, {
                            Transparency = u194.transparency2
                        }):Play();
                    end;
                end;
            end);
            dtwait(0.05);
            local v196;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v196 = false;
            else
                v196 = true;
            end;

            if not v196 then
                return;
            end;

            local TweenInfo_new_ret9 = TweenInfo.new(0.932);
            local u197 = {
                transparency1 = 0.85
            };
            local u198 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u198 (copy), dtwait (ref), u189 (copy), TweenService (ref), TweenInfo_new_ret9 (copy), u197 (copy)
                dtwait(u198 or 0);

                if u189:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u189, TweenInfo_new_ret9, {
                        CFrame = u197.cframe
                    }):Play();
                    TweenService:Create(u189:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret9, {
                        Scale = u197.scale
                    }):Play();
                else
                    TweenService:Create(u189, TweenInfo_new_ret9, {
                        CFrame = u197.cframe,
                        Size = u197.size,
                        Transparency = u197.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret9.Time);
                end;

                for _, child in pairs(u189:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret9, {
                            Transparency = u197.transparency2
                        }):Play();
                    end;
                end;
            end);
            task.delay(0.775, function() -- Line: 896
                -- upvalues: u189 (copy), dtwait (ref), TweenService (ref), u5 (ref), RealAnim (ref), Bind (ref)
                local u199 = u189;
                local TweenInfo_new_ret10 = TweenInfo.new(1);
                local u200 = {
                    size = Vector3.new(69.767, 143.601, 69.767)
                };
                local u201 = nil;
                task.spawn(function() -- Line: 147
                    -- upvalues: u201 (copy), dtwait (ref), u199 (copy), TweenService (ref), TweenInfo_new_ret10 (copy), u200 (copy)
                    dtwait(u201 or 0);

                    if u199:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u199, TweenInfo_new_ret10, {
                            CFrame = u200.cframe
                        }):Play();
                        TweenService:Create(u199:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret10, {
                            Scale = u200.scale
                        }):Play();
                    else
                        TweenService:Create(u199, TweenInfo_new_ret10, {
                            CFrame = u200.cframe,
                            Size = u200.size,
                            Transparency = u200.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret10.Time);
                    end;

                    for _, child in pairs(u199:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret10, {
                                Transparency = u200.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local v202;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v202 = false;
                else
                    v202 = true;
                end;

                if not v202 then
                    return;
                end;

                dtwait(0.25);
                local v203;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v203 = false;
                else
                    v203 = true;
                end;

                if not v203 then
                    return;
                end;

                local u204 = u189;
                local TweenInfo_new_ret11 = TweenInfo.new(0.75);
                local u205 = {
                    transparency1 = 1
                };
                local u206 = nil;
                task.spawn(function() -- Line: 147
                    -- upvalues: u206 (copy), dtwait (ref), u204 (copy), TweenService (ref), TweenInfo_new_ret11 (copy), u205 (copy)
                    dtwait(u206 or 0);

                    if u204:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u204, TweenInfo_new_ret11, {
                            CFrame = u205.cframe
                        }):Play();
                        TweenService:Create(u204:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret11, {
                            Scale = u205.scale
                        }):Play();
                    else
                        TweenService:Create(u204, TweenInfo_new_ret11, {
                            CFrame = u205.cframe,
                            Size = u205.size,
                            Transparency = u205.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret11.Time);
                    end;

                    for _, child in pairs(u204:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret11, {
                                Transparency = u205.transparency2
                            }):Play();
                        end;
                    end;
                end);
            end);
            dtwait(0.074);
            local v207;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v207 = false;
            else
                v207 = true;
            end;

            if not v207 then
                return;
            end;

            task.spawn(function() -- Line: 912
                -- upvalues: u173 (ref), dtwait (ref), TweenService (ref)
                for i = 1, 5 do
                    local u208 = u173;
                    local TweenInfo_new_ret10 = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                    local u209 = {
                        cframe = u173.CFrame * CFrame.Angles(0, 0, -1.5707963267948966) * CFrame.new(0, 0, -10)
                    };
                    local u210 = nil;
                    task.spawn(function() -- Line: 147
                        -- upvalues: u210 (copy), dtwait (ref), u208 (copy), TweenService (ref), TweenInfo_new_ret10 (copy), u209 (copy)
                        dtwait(u210 or 0);

                        if u208:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u208, TweenInfo_new_ret10, {
                                CFrame = u209.cframe
                            }):Play();
                            TweenService:Create(u208:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret10, {
                                Scale = u209.scale
                            }):Play();
                        else
                            TweenService:Create(u208, TweenInfo_new_ret10, {
                                CFrame = u209.cframe,
                                Size = u209.size,
                                Transparency = u209.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret10.Time);
                        end;

                        for _, child in pairs(u208:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret10, {
                                    Transparency = u209.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.11);
                    local _ = i;
                end;
            end);
        end);
        dtwait(0.16);
        local v211;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v211 = false;
        else
            v211 = true;
        end;

        if not v211 then
            return;
        end;

        local v212 = script_vfx.Smoke1Fx:Clone();
        v212.Anchored = true;
        v212.CFrame = u48.PrimaryPart.CFrame * CFrame.new(0, -2.7, -3);
        v212.Transparency = 1;
        v212.Parent = workspace.Thrown;
        game.Debris:AddItem(v212, 9);

        for _, descendant in pairs(v212:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;
        end;

        local v213 = QuickWeld({
            FX = script_vfx.Fx1,
            Maid = u6._maid,
            P = u48.PrimaryPart,
            C0 = CFrame.new(-0.383, 0.6, 14.761)
        });
        game.Debris:AddItem(v213, 9);
        PlayAttachment(v213);
        thingable(u173, true, "Trail");
        thingable(v174, true, "Trail");

        for _, v in pairs(u31) do
            if v:IsA("ParticleEmitter") and (v.Name == "Line" and v:IsDescendantOf(u48)) then
                v.Enabled = false;
            end;
        end;

        thingable(u48["Right Arm"], false, "Beam");
        task.spawn(function() -- Line: 953
            -- upvalues: makemesh (ref), script_vfx (ref), u48 (copy), dtwait (ref), TweenService (ref)
            local u214 = makemesh({
                transparency = 0,
                size = Vector3.new(0.001, 0.001, 0.001),
                mesh = script_vfx.ImpactBallMesh,
                cframe = u48.PrimaryPart.CFrame * CFrame.new(0.496, -0.4, -7.277)
            });
            game.Debris:AddItem(u214, 9);
            local TweenInfo_new_ret2 = TweenInfo.new(0.1);
            local u215 = {
                cframe = u214.CFrame * CFrame.new(0, 0, -14)
            };
            local u216 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u216 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u215 (copy)
                dtwait(u216 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret2, {
                        CFrame = u215.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u215.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret2, {
                        CFrame = u215.cframe,
                        Size = u215.size,
                        Transparency = u215.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u215.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret3 = TweenInfo.new(0.05);
            local u217 = {
                cframe = u214.CFrame * CFrame.new(0, 0, -35)
            };
            local u218 = 0.11;
            task.spawn(function() -- Line: 147
                -- upvalues: u218 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u217 (copy)
                dtwait(u218 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret3, {
                        CFrame = u217.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u217.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret3, {
                        CFrame = u217.cframe,
                        Size = u217.size,
                        Transparency = u217.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u217.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret4 = TweenInfo.new(0.06);
            local u219 = {
                cframe = u214.CFrame * CFrame.new(0, 0, -55)
            };
            local u220 = 0.17;
            task.spawn(function() -- Line: 147
                -- upvalues: u220 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u219 (copy)
                dtwait(u220 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret4, {
                        CFrame = u219.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u219.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret4, {
                        CFrame = u219.cframe,
                        Size = u219.size,
                        Transparency = u219.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u219.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret5 = TweenInfo.new(0.05);
            local u221 = {
                cframe = u214.CFrame * CFrame.new(0, 0, -60)
            };
            local u222 = 0.24;
            task.spawn(function() -- Line: 147
                -- upvalues: u222 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u221 (copy)
                dtwait(u222 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret5, {
                        CFrame = u221.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                        Scale = u221.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret5, {
                        CFrame = u221.cframe,
                        Size = u221.size,
                        Transparency = u221.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret5.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret5, {
                            Transparency = u221.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret6 = TweenInfo.new(0.066);
            local u223 = {
                size = Vector3.new(4.409, 4.409, 19.257)
            };
            local u224 = nil;
            task.spawn(function() -- Line: 147
                -- upvalues: u224 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u223 (copy)
                dtwait(u224 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret6, {
                        CFrame = u223.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                        Scale = u223.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret6, {
                        CFrame = u223.cframe,
                        Size = u223.size,
                        Transparency = u223.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret6.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret6, {
                            Transparency = u223.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret7 = TweenInfo.new(0.083);
            local u225 = {
                size = Vector3.new(11.96, 11.96, 69.033)
            };
            local u226 = 0.067;
            task.spawn(function() -- Line: 147
                -- upvalues: u226 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret7 (copy), u225 (copy)
                dtwait(u226 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret7, {
                        CFrame = u225.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret7, {
                        Scale = u225.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret7, {
                        CFrame = u225.cframe,
                        Size = u225.size,
                        Transparency = u225.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret7.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret7, {
                            Transparency = u225.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret8 = TweenInfo.new(0.063);
            local u227 = {
                size = Vector3.new(2.014, 2.014, 112.96)
            };
            local u228 = 0.15;
            task.spawn(function() -- Line: 147
                -- upvalues: u228 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret8 (copy), u227 (copy)
                dtwait(u228 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret8, {
                        CFrame = u227.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret8, {
                        Scale = u227.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret8, {
                        CFrame = u227.cframe,
                        Size = u227.size,
                        Transparency = u227.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret8.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret8, {
                            Transparency = u227.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret9 = TweenInfo.new(0.05);
            local u229 = {
                transparency1 = 1
            };
            local u230 = 0.2;
            task.spawn(function() -- Line: 147
                -- upvalues: u230 (copy), dtwait (ref), u214 (copy), TweenService (ref), TweenInfo_new_ret9 (copy), u229 (copy)
                dtwait(u230 or 0);

                if u214:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u214, TweenInfo_new_ret9, {
                        CFrame = u229.cframe
                    }):Play();
                    TweenService:Create(u214:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret9, {
                        Scale = u229.scale
                    }):Play();
                else
                    TweenService:Create(u214, TweenInfo_new_ret9, {
                        CFrame = u229.cframe,
                        Size = u229.size,
                        Transparency = u229.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret9.Time);
                end;

                for _, child in pairs(u214:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret9, {
                            Transparency = u229.transparency2
                        }):Play();
                    end;
                end;
            end);
        end);
        local v231;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v231 = false;
        else
            v231 = true;
        end;

        if v231 then
            u10 = true;
        end;

        dtwait(0.42);
        thingable(u173, false, "Trail");
        thingable(v174, false, "Trail");
    end);
end;

return v1;