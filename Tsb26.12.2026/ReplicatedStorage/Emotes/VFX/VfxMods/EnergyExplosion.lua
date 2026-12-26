-- ModuleScript: EnergyExplosion
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/EnergyExplosion

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local script_vfx = script.vfx;
local Lib2 = require(game.ReplicatedStorage.Emotes.VFX.Lib2);
local u2 = Lib2();
local script_vfx2 = script.vfx;
local workspace_Thrown = workspace.Thrown;
local u3 = {
    Impact = { "rbxassetid://106664976367925", "rbxassetid://71765592906181", "rbxassetid://79719344446876", "rbxassetid://132733088571132", "rbxassetid://83233321709784", "rbxassetid://95246585410151", "rbxassetid://123006165133873", "rbxassetid://83725194995031", "rbxassetid://129121873304280", "rbxassetid://79935755942879", "rbxassetid://132703928248301", "rbxassetid://83243683845845", "rbxassetid://74111006293552", "rbxassetid://133845818301089", "rbxassetid://126169370642070", "rbxassetid://97021752999443" },
    Impact2 = { "rbxassetid://110091265914150", "rbxassetid://108527533405790", "rbxassetid://108798245015964", "rbxassetid://100715160168486", "rbxassetid://129949690794057", "rbxassetid://128886793425843", "rbxassetid://116575182138419", "rbxassetid://84591074918060", "rbxassetid://91974247111020", "rbxassetid://110137620529602", "rbxassetid://117831600855380", "rbxassetid://120782578823321", "rbxassetid://80679207524741", "rbxassetid://132071006138456", "rbxassetid://97987422146342", "rbxassetid://122168517721852" },
    Impact3 = { "rbxassetid://74792321372714", "rbxassetid://111123263786009", "rbxassetid://92074297826411", "rbxassetid://90710595909415", "rbxassetid://108829763144304", "rbxassetid://76087157547102", "rbxassetid://129185846691161", "rbxassetid://97007021188589", "rbxassetid://128262822657347", "rbxassetid://96413022282088", "rbxassetid://127574221682297", "rbxassetid://127809218973812", "rbxassetid://139161045286719", "rbxassetid://125964490496383", "rbxassetid://123723458084124", "rbxassetid://87959838367640", "rbxassetid://122196298114674", "rbxassetid://102176595225829", "rbxassetid://133444657588539", "rbxassetid://70971382162750", "rbxassetid://92370290320944", "rbxassetid://92323997751766", "rbxassetid://84519809803015", "rbxassetid://98061333637769", "rbxassetid://18799643112" },
    Wave = { "rbxassetid://100370887002617", "rbxassetid://72492977178869", "rbxassetid://106404455011208", "rbxassetid://79203681926490", "rbxassetid://89162895650237", "rbxassetid://93791691215226", "rbxassetid://85376147474064", "rbxassetid://98489229968116", "rbxassetid://81445417122031", "rbxassetid://128263847970739", "rbxassetid://116958305778798", "rbxassetid://132429934078882", "rbxassetid://105647402811414", "rbxassetid://88156787163936", "rbxassetid://115788107741493", "rbxassetid://116159234159441" },
    Wave2 = { "rbxassetid://70852108226661", "rbxassetid://91377459914719", "rbxassetid://137402227089428", "rbxassetid://96157302223028", "rbxassetid://85300562445395", "rbxassetid://122388348117815", "rbxassetid://130373941580287", "rbxassetid://112733511254104", "rbxassetid://138968282617917", "rbxassetid://100348772649803", "rbxassetid://80096017417135", "rbxassetid://83606175318693" },
    Charge = { "rbxassetid://86340507223546", "rbxassetid://88437284509595", "rbxassetid://92941104464639", "rbxassetid://91709417463600", "rbxassetid://81674790143007", "rbxassetid://120537586425061", "rbxassetid://76045187432656", "rbxassetid://71300106842355", "rbxassetid://131813031508433", "rbxassetid://109981523392334", "rbxassetid://108124429116460", "rbxassetid://129535898411757", "rbxassetid://108276995334466", "rbxassetid://109438108226414", "rbxassetid://135481062034181", "rbxassetid://124266797425085" },
    Charge2 = { "rbxassetid://84659822092556", "rbxassetid://104117709872428", "rbxassetid://104117709872428", "rbxassetid://116255742564444" },
    Charge3 = { "rbxassetid://112245068205445", "rbxassetid://119198455210527", "rbxassetid://84904883784866", "rbxassetid://122177476722225", "rbxassetid://101041511436477", "rbxassetid://112119915556684", "rbxassetid://107632803336473", "rbxassetid://114597508674551" },
    Wave3 = { "rbxassetid://99834031866989", "rbxassetid://136650461169060", "rbxassetid://104648534551813", "rbxassetid://107254318604459", "rbxassetid://79361990935196", "rbxassetid://113161239582640", "rbxassetid://77996887818203", "rbxassetid://126858211297496", "rbxassetid://111425960467621", "rbxassetid://125348439766185", "rbxassetid://93778413726842", "rbxassetid://135378773639395", "rbxassetid://113546728720688", "rbxassetid://115093549515032", "rbxassetid://78719515698588", "rbxassetid://80138668842049" },
    Wind = { "rbxassetid://130547692576652", "rbxassetid://90229743412352", "rbxassetid://135186751400808", "rbxassetid://85382871614552", "rbxassetid://127283097110814", "rbxassetid://101410319717525", "rbxassetid://131180070196745", "rbxassetid://93898667791599", "rbxassetid://70947684104777", "rbxassetid://140704764645664", "rbxassetid://87427643612466", "rbxassetid://80629644320444", "rbxassetid://128951743755092", "rbxassetid://82036969307700", "rbxassetid://121430938534330", "rbxassetid://111149835722062", "rbxassetid://79533461920331", "rbxassetid://74879912619636", "rbxassetid://89542284500297", "rbxassetid://71628555866066", "rbxassetid://125947519278329", "rbxassetid://80169495687296", "rbxassetid://128142051306944", "rbxassetid://74368375877700", "rbxassetid://18799643112" },
    Burst = { "rbxassetid://108414265619536", "rbxassetid://136675240549192", "rbxassetid://126605259976576", "rbxassetid://107627927830276", "rbxassetid://103087089721257", "rbxassetid://74603835630541", "rbxassetid://115134854951999", "rbxassetid://109939029547363" }
};

local function u8(p4, p5, u6) -- Line: 207
    -- upvalues: Lib2 (copy), u3 (copy), u2 (copy)
    local function handle(u7) -- Line: 209
        -- upvalues: Lib2 (ref), u6 (copy), u3 (ref), u2 (ref)
        if u7:FindFirstChild("info") then
            Lib2("MovieeTweenMethod")(u7).play();

            if u7:GetAttribute("Destroy") or u6 then
                task.delay(u7.info:GetAttribute("time"), u7.Destroy, u7);
            end;
        end;

        local Attribute = u7:GetAttribute("Flipbook");

        if Attribute and (u7:FindFirstChild("tweeninfo") and u3[Attribute]) then
            u2.TweenMeshFlipbook(u7, u3[Attribute], u2.Utils:createinfo(u7:FindFirstChild("tweeninfo")) or TweenInfo.new(0.5), function() -- Line: 221
                -- upvalues: u7 (copy)
                u7:Destroy();
            end);
        end;
    end;

    if p4:IsA("Model") then
        for _, child in p4:GetChildren() do
            handle(child);
        end;
    else
        handle(p4);
    end;

    u2.Utils:FixMesh(p4);
end;

local function u11(p9) -- Line: 238
    -- upvalues: Lib2 (copy), u3 (copy), u2 (copy)
    for _, descendant in p9:GetDescendants() do
        local v10 = 0;

        while true do
            if v10 == 0 then
                v10 = -1;

                if descendant:IsA("Beam") then
                    v10 = 2;
                    continue;
                end;

                v10 = 1;
                continue;
            elseif v10 == 1 then
                v10 = -1;

                if descendant:IsA("CFrameValue") then
                    local Parent = descendant.Parent;
                    Lib2("Services").ts:Create(Parent, u2.Utils:createinfo(descendant:FindFirstChild("info")) or TweenInfo.new(0.5), {
                        CFrame = Parent:FindFirstChildOfClass("CFrameValue").Value
                    }):Play();
                end;

                v10 = 3;
                continue;
            elseif v10 == 2 then
                v10 = -1;

                if not descendant:FindFirstChild("info") then
                    local Attribute = descendant:GetAttribute("Flipbook");

                    if Attribute and (descendant:FindFirstChild("tweeninfo") and u3[Attribute]) then
                        u2.TweenFlipbook(descendant, u3[Attribute], u2.Utils:createinfo(descendant:FindFirstChild("tweeninfo")) or TweenInfo.new(0.5));
                    end;

                    v10 = 1;
                    continue;
                end;

                Lib2("MovieeTweenMethod")(descendant).play();

                if descendant:GetAttribute("Destroy") then
                    task.delay(descendant.info:GetAttribute("time"), descendant.Destroy, descendant);
                end;

                v10 = 3;
                continue;
            elseif v10 == 3 then
                v10 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end;

local workspace_CurrentCamera = workspace.CurrentCamera;

local function u18(p12: userdata, p13: any, p14: any) -- Line: 268
    -- upvalues: Color3_fromRGB_ret (ref)
    local v15 = p14 or Color3_fromRGB_ret;

    for _, descendant in p12:GetDescendants() do
        if not descendant:GetAttribute("ks") then
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                descendant.Color = ColorSequence.new(Color3.new(v15.R, v15.G, v15.B));
            end;

            if descendant:IsA("PointLight") or (descendant:IsA("SpotLight") or descendant:IsA("SurfaceLight")) then
                local v16 = p13 or 1.3;
                descendant.Brightness = descendant.Brightness * v16;
                descendant.Color = Color3.new(v15.R * v16, v15.G * v16, v15.B * v16);
            end;

            if descendant:IsA("Decal") then
                local v17 = p13 or 1.3;
                descendant.Color3 = Color3.new(v15.R * v17, v15.G * v17, v15.B * v17);
            end;
        end;
    end;
end;

local u19 = {};
u19.__index = u19;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p20) -- Line: 302
    -- upvalues: Color3_fromRGB_ret (ref), u19 (copy), Maid (copy), script_vfx (copy), TweenService (copy), u2 (copy), script_vfx2 (copy), workspace_Thrown (copy), u18 (copy), u8 (copy), u11 (copy), workspace_CurrentCamera (copy)
    local Char = p20.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u21 = game.Players.LocalPlayer.Character == Char;
    local u22 = p20.Colour or Color3.fromRGB(255, 255, 255);
    Color3_fromRGB_ret = u22 or Color3.fromRGB(255, 255, 255);
    local u23 = setmetatable({}, u19);
    u23._maid = Maid.new();
    local CleanupTable = p20.CleanupTable;
    local _ = p20.RealAnim;
    local Bind = p20.Bind;
    local u24 = false;

    local function Clean() -- Line: 335
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end;

    local function thingable(p25, p26, p27) -- Line: 342
        if not (p25 and p25.Parent) then
            return;
        end;

        for _, descendant in pairs(p25:GetDescendants()) do
            if descendant:IsA(p27) then
                descendant.Enabled = p26;
            end;
        end;
    end;

    local u28 = false;

    local function _() -- Line: 355
        -- upvalues: u28 (ref), Bind (copy)
        if not u28 and (Bind and Bind.Parent) then
            return true;
        end;

        u28 = true;

        return false;
    end;

    task.delay(0.4, function() -- Line: 363
        -- upvalues: u28 (ref), Bind (copy), script_vfx (ref), CleanupTable (copy), HumanoidRootPart (copy), u24 (ref)
        local v29;

        if u28 or not (Bind and Bind.Parent) then
            u28 = true;
            v29 = false;
        else
            v29 = true;
        end;

        if not v29 then
            return;
        end;

        local v30 = script_vfx.ImpactGlow:Clone();
        table.insert(CleanupTable, v30);
        v30.Parent = HumanoidRootPart;
        game:GetService("Debris"):AddItem(v30, 3);

        for i = 1, 3 do
            if u24 then
                return;
            end;

            v30:Emit(1);
            task.wait(0.075);
            local _ = i;
        end;

        task.wait(0.5);

        if v30 and v30.Parent then
            v30:Destroy();
        end;
    end);
    local u31 = nil;
    local u32 = {};

    local function _() -- Line: 385
        -- upvalues: u32 (copy)
        if #u32 ~= 0 then
            local v33 = false;

            for _, v in pairs(u32) do
                if v.IsPlaying then
                    v33 = true;
                end;
            end;

            return v33;
        end;
    end;

    tick();
    local u34 = {};
    local u35 = {};

    local function u37(p36) -- Line: 412
        -- upvalues: u34 (copy), u35 (ref)
        game.Debris:AddItem(p36, 5);
        table.insert(u34, p36);

        for _, descendant in pairs(p36:GetDescendants()) do
            if descendant:IsA("BasePart") then
                table.insert(u34, descendant);
            end;

            if descendant:IsA("Beam") or (descendant:IsA("PointLight") or descendant:IsA("ParticleEmitter")) then
                table.insert(u35, descendant);
            end;
        end;
    end;

    u31 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 430
        -- upvalues: Bind (copy), Char (copy), u21 (copy), u34 (copy), u35 (ref), u24 (ref), u23 (copy), u31 (ref)
        if not (Bind and Bind.Parent) then
            for _, descendant in pairs(Char:GetDescendants()) do
                if (descendant:IsA("PointLight") or descendant:IsA("ParticleEmitter")) and descendant:GetAttribute("InnerRageAura") then
                    descendant.Enabled = true;
                end;
            end;

            if u21 then
                task.delay(0.5, function() -- Line: 444
                    if workspace.CurrentCamera.CameraType == Enum.CameraType.Custom and workspace.CurrentCamera.FieldOfView ~= 70 then
                        game:GetService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(0.35), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end;
                end);
            end;

            for _, v in pairs(u34) do
                if v:IsA("IntValue") then
                    v:Destroy("");
                elseif v:IsA("MeshPart") or v:IsA("BasePart") then
                    game:GetService("TweenService"):Create(v, TweenInfo.new(0.5), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            for _, v in pairs(u35) do
                v.Enabled = false;
            end;

            u35 = true;
            workspace.Camera:SetAttribute("paused", false);

            if not u24 then
                u24 = true;
                u23._maid:doCleaning();
            end;

            return u31:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 477
        -- upvalues: u31 (ref)
        if u31 then
            return u31:Disconnect();
        end;
    end);
    task.delay(10, function() -- Line: 483
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end);
    local _ = game.Players.LocalPlayer.Character == Char;
    task.delay(1.3, function() -- Line: 490
        -- upvalues: u28 (ref), Bind (copy), Char (copy), u22 (copy), TweenService (ref), u21 (copy), u2 (ref), script_vfx2 (ref), u37 (copy), workspace_Thrown (ref), u18 (ref), u8 (ref), u11 (ref)
        local v38;

        if u28 or not (Bind and Bind.Parent) then
            u28 = true;
            v38 = false;
        else
            v38 = true;
        end;

        if not v38 then
            return;
        end;

        local u39 = {
            maxtime = 3.6,
            start = os.clock()
        };

        local function excesedtime() -- Line: 500
            -- upvalues: u39 (copy)
            return os.clock() - u39.start >= u39.maxtime;
        end;

        local function excesedtime2() -- Line: 503
            -- upvalues: u39 (copy)
            return os.clock() - u39.start >= u39.maxtime + 0.35;
        end;

        spawn(function() -- Line: 508
            -- upvalues: Char (ref), u22 (ref), TweenService (ref), u39 (copy), u28 (ref), Bind (ref)
            local function raycast(p40, p41, p42, p43) -- Line: 509
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = p42;
                RaycastParams_new_ret.FilterDescendantsInstances = p43;
                RaycastParams_new_ret.RespectCanCollide = true;
                local v44 = game:GetService("Workspace"):Raycast(p40, p41, RaycastParams_new_ret);

                return v44 == nil and "Nothing was hit" or v44;
            end;

            local v45 = {};

            while true do
                task.wait(Random.new():NextNumber(0.08, 0.2));

                if game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character.PrimaryPart and Char.PrimaryPart) then
                    local Magnitude = (Char.PrimaryPart.Position - game.Players.LocalPlayer.Character.PrimaryPart.Position).Magnitude;
                    local _, v46 = workspace.CurrentCamera:WorldToScreenPoint(Char.PrimaryPart.Position);

                    if Char == game.Players.LocalPlayer.Character and true or (v46 and Magnitude < 130 and true or false) then
                        local CFrame_new_ret = CFrame.new(Char.PrimaryPart.Position.X, Char.PrimaryPart.Position.Y, Char.PrimaryPart.Position.Z);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-180, 180);
                        local v47 = CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0);
                        local math_random_ret2 = math.random(15, 30);
                        local Position = (v47 * CFrame.new(0, 0, (math.random(-math_random_ret2, math_random_ret2)))).Position;
                        local Exclude = Enum.RaycastFilterType.Exclude;
                        local v48 = { workspace.Live, workspace.Thrown };
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = v48;
                        RaycastParams_new_ret.RespectCanCollide = true;
                        local v49 = game:GetService("Workspace"):Raycast(Position, Vector3.new(0, -15, 0), RaycastParams_new_ret);
                        local v50 = v49 == nil and "Nothing was hit" or v49;

                        if v50 ~= "Nothing was hit" then
                            local v51 = math.random(20, 100) / math.random(50, 80);
                            local v52 = script.Debris:Clone();
                            game.Debris:AddItem(v52, 9);
                            v52.CanCollide = false;
                            v52.Material = v50.Instance.Material;
                            v52.Color = v50.Instance.Color;
                            v52.Position = v50.Position;
                            local math_random_ret3 = math.random(-180, 180);
                            local math_random_ret4 = math.random(-180, 180);
                            v52.Orientation = Vector3.new(math_random_ret3, math_random_ret4, math.random(-180, 180));

                            if math.random(1, 3) == 4 and Char == game.Players.LocalPlayer.Character then
                                local Highlight = Instance.new("Highlight");
                                Highlight.Parent = v52;
                                Highlight.OutlineTransparency = 0;
                                Highlight.FillTransparency = 1;
                                Highlight.OutlineColor = u22;
                                game:GetService("TweenService"):Create(Highlight, TweenInfo.new(2), {
                                    OutlineTransparency = 1
                                }):Play();
                                game.Debris:AddItem(Highlight, 2);
                            end;

                            local v53 = v51 * (math.random(80, 120) / 100);
                            local v54 = v51 * (math.random(80, 120) / 100);
                            local v55 = v51 * (math.random(80, 120) / 100);
                            v52.Size = Vector3.new(v53, v54, v55);
                            table.insert(v45, v52);
                            v52.Parent = workspace.Thrown;
                            local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                            BodyAngularVelocity.MaxTorque = Vector3.new(25000, 25000, 25000);
                            local v56 = math.random(-50, 50) / 10;
                            local v57 = math.random(-50, 50) / 10;
                            local v58 = math.random(-50, 50) / 10;
                            BodyAngularVelocity.AngularVelocity = Vector3.new(v56, v57, v58);
                            local v59 = math.random(15, 70) / math.random(3, 10);
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(250000, 250000, 250000);
                            BodyVelocity.Velocity = Vector3.new(0, v59, 0);
                            BodyVelocity.Parent = v52;
                            BodyAngularVelocity.Parent = v52;
                        end;

                        for i, v in pairs(v45) do
                            if (Char.PrimaryPart.Position - v.Position).Magnitude > math_random_ret2 * 1.25 then
                                table.remove(v45, i);
                                game.Debris:AddItem(v, 1.5);
                                TweenService:Create(v, TweenInfo.new(Random.new():NextNumber(0.6, 1), Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;
                end;

                if os.clock() - u39.start >= u39.maxtime + 0.35 then
                    break;
                end;

                local v60;

                if u28 or not (Bind and Bind.Parent) then
                    u28 = true;
                    v60 = false;
                else
                    v60 = true;
                end;

                if not v60 then
                    break;
                end;
            end;

            for _, v in pairs(v45) do
                v.CanCollide = true;
                game.Debris:AddItem(v, 4);
                local u61 = v;

                for _, child in pairs(v:GetChildren()) do
                    if child:IsA("BodyVelocity") or child:IsA("BodyAngularVelocity") then
                        child:Destroy();
                    end;
                end;

                local u62 = nil;
                u62 = u61.Touched:Connect(function(p63) -- Line: 645
                    -- upvalues: u62 (ref), u61 (copy), TweenService (ref)
                    if p63:FindFirstAncestor("Map") then
                        u62:Disconnect();
                        local Children = u61:FindFirstChild("collisionSound"):GetChildren();
                        local v64 = Children[math.random(1, #Children)];

                        if math.random(1, 5) == 2 then
                            v64.PlaybackSpeed = math.random(80, 120) / 100;
                            v64:Play();
                        end;

                        coroutine.wrap(function() -- Line: 658
                            -- upvalues: u61 (ref), TweenService (ref)
                            wait(math.random(10, 35) / 10);
                            u61.Anchored = true;
                            u61.CanCollide = false;
                            game.Debris:AddItem(u61, 2.5);
                            local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Sine);
                            local v65 = {
                                Transparency = 1,
                                Position = u61.Position + Vector3.new(0, -2, 0)
                            };
                            local Orientation = u61.Orientation;
                            local math_random_ret = math.random(-90, 90);
                            local math_random_ret2 = math.random(-90, 90);
                            v65.Orientation = Orientation + Vector3.new(math_random_ret, math_random_ret2, math.random(-90, 90));
                            TweenService:Create(u61, TweenInfo_new_ret, v65):Play();
                        end)();
                    end;
                end);
                task.delay(5, function() -- Line: 680
                    -- upvalues: u62 (ref)
                    if u62 then
                        u62:Disconnect();
                    end;
                end);
            end;
        end);
        spawn(function() -- Line: 690
            -- upvalues: u21 (ref), u28 (ref), Bind (ref), u39 (copy), u2 (ref), script_vfx2 (ref), Char (ref), u37 (ref), workspace_Thrown (ref), u18 (ref), u22 (ref), u8 (ref)
            if not u21 then
                return;
            end;

            shared.repfire({
                Effect = "Camshake",
                Intensity = 6,
                Last = 0.6
            });
            task.delay(0.6, function() -- Line: 703
                -- upvalues: u28 (ref), Bind (ref), u39 (ref)
                local v66;

                if u28 or not (Bind and Bind.Parent) then
                    u28 = true;
                    v66 = false;
                else
                    v66 = true;
                end;

                if not v66 then
                    return;
                end;

                for i = 1, 9000000000 do
                    local v67;

                    if u28 or not (Bind and Bind.Parent) then
                        u28 = true;
                        v67 = false;
                    else
                        v67 = true;
                    end;

                    if not v67 then
                        return;
                    end;

                    if os.clock() - u39.start >= u39.maxtime + 0.35 then
                        break;
                    end;

                    shared.repfire({
                        Effect = "Camshake",
                        Intensity = 0.85,
                        Last = 0.1
                    });
                    task.wait(0.1);
                    local _ = i;
                end;
            end);
            task.spawn(function() -- Line: 725
                -- upvalues: u28 (ref), Bind (ref), u39 (ref), u2 (ref), script_vfx2 (ref), Char (ref), u37 (ref), workspace_Thrown (ref), u18 (ref), u22 (ref), u8 (ref)
                for i = 1, 9000000000 do
                    local v68;

                    if u28 or not (Bind and Bind.Parent) then
                        u28 = true;
                        v68 = false;
                    else
                        v68 = true;
                    end;

                    if not v68 then
                        return;
                    end;

                    if os.clock() - u39.start >= u39.maxtime then
                        break;
                    end;

                    local u69, _ = u2.AlignGroup(script_vfx2.Charging_MESH:Clone(), Char.PrimaryPart.CFrame * CFrame.Angles(0, math.random(0, 360) * 0.01, 0));
                    u37(u69);
                    u69.Parent = workspace_Thrown;
                    u18(u69, 4, u22);
                    task.spawn(function() -- Line: 737
                        -- upvalues: u28 (ref), Bind (ref), u69 (copy), u37 (ref), u2 (ref)
                        for i2 = 1, 15 do
                            local v70;

                            if u28 or not (Bind and Bind.Parent) then
                                u28 = true;
                                v70 = false;
                            else
                                v70 = true;
                            end;

                            if not v70 then
                                return;
                            end;

                            local Spin = u69.Mesh:FindFirstChild("Spin");

                            if not Spin then
                                break;
                            end;

                            u37(Spin);
                            local v71 = u2.Services.ts:Create(Spin, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                CFrame = Spin.CFrame * CFrame.Angles(0, -1.3439035240356338, 0)
                            });
                            v71:Play();
                            v71.Completed:Wait();
                            local _ = i2;
                        end;
                    end);
                    u8(u69.Mesh, true, false);
                    local _ = math.random(1, 6) * 0.1;
                    u2.PlayAttachment(u69, 5);
                    local v72;

                    if u28 or not (Bind and Bind.Parent) then
                        u28 = true;
                        v72 = false;
                    else
                        v72 = true;
                    end;

                    if not v72 then
                        return;
                    end;

                    task.wait(0.35);
                    local _ = i;
                end;
            end);
            task.spawn(function() -- Line: 764
                -- upvalues: u28 (ref), Bind (ref), u39 (ref), u2 (ref), script_vfx2 (ref), Char (ref), u37 (ref), workspace_Thrown (ref), u8 (ref)
                for i = 1, 9000000000 do
                    local v73;

                    if u28 or not (Bind and Bind.Parent) then
                        u28 = true;
                        v73 = false;
                    else
                        v73 = true;
                    end;

                    if not v73 then
                        return;
                    end;

                    if os.clock() - u39.start >= u39.maxtime then
                        break;
                    end;

                    local v74, _ = u2.AlignGroup(script_vfx2.Charging_MESH_Wind:Clone(), Char.PrimaryPart.CFrame * CFrame.Angles(0, math.random(0, 360) * 0.01, 0));
                    u37(v74);
                    v74.Parent = workspace_Thrown;
                    u2.Utils:scaleModel(v74, 0.7);
                    u8(v74.Mesh, true, false);
                    task.wait(0.15);
                    local _ = i;
                end;
            end);
        end);
        local v75;

        if u28 or not (Bind and Bind.Parent) then
            u28 = true;
            v75 = false;
        else
            v75 = true;
        end;

        if not v75 then
            return;
        end;

        local u76, _ = u2.AlignGroup(script_vfx2.Charging:Clone(), Char.PrimaryPart.CFrame);
        u37(u76);
        u76.Parent = workspace_Thrown;

        if u21 then
            u2.ImpactFrames({
                DisableTween = false,
                Number = 0.75,
                Blur = 0.5,
                Folder = script_vfx2.Screen.Color
            });
        end;

        u18(u76, nil, u22);
        u11(u76.Beams);
        task.delay(u39.maxtime, function() -- Line: 798
            -- upvalues: u28 (ref), Bind (ref), u76 (copy), u2 (ref)
            local v77;

            if u28 or not (Bind and Bind.Parent) then
                u28 = true;
                v77 = false;
            else
                v77 = true;
            end;

            if not v77 then
                return;
            end;

            for _, descendant in u76.Beams:GetDescendants() do
                if descendant:IsA("Beam") then
                    task.spawn(function() -- Line: 805
                        -- upvalues: u2 (ref), descendant (copy)
                        task.wait(0.25);
                        u2.TweenNumberSequence(descendant.Transparency, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) }), 50, 0.5, descendant, "Transparency", Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                    end);
                end;
            end;

            u2.ToggleFX(u76, false);
        end);
    end);
    task.delay(1.3, function() -- Line: 816
        -- upvalues: u28 (ref), Bind (copy), u2 (ref), script_vfx2 (ref), Char (copy), workspace_Thrown (ref), u37 (copy), u18 (ref), u22 (copy), u8 (ref), u11 (ref), u21 (copy), workspace_CurrentCamera (ref), u34 (copy)
        local v78;

        if u28 or not (Bind and Bind.Parent) then
            u28 = true;
            v78 = false;
        else
            v78 = true;
        end;

        if not v78 then
            return;
        end;

        local function u83() -- Line: 822
            -- upvalues: u28 (ref), Bind (ref), u2 (ref), script_vfx2 (ref), Char (ref), workspace_Thrown (ref), u37 (ref), u18 (ref), u22 (ref), u8 (ref), u11 (ref)
            local v79;

            if u28 or not (Bind and Bind.Parent) then
                u28 = true;
                v79 = false;
            else
                v79 = true;
            end;

            if not v79 then
                return;
            end;

            local u80, _ = u2.AlignGroup(script_vfx2.Start:Clone(), Char.PrimaryPart.CFrame);
            u80.Parent = workspace_Thrown;
            u37(u80);
            u18(u80, 4.7, u22);
            u2.PlayAttachment(u80, 5);
            u8(u80.Mesh, true, false);
            u11(u80.Beams);
            task.spawn(function() -- Line: 837
                -- upvalues: u80 (copy), u2 (ref), u28 (ref), Bind (ref)
                for _, descendant in u80.Beams:GetDescendants() do
                    if descendant:IsA("Beam") then
                        task.spawn(function() -- Line: 840
                            -- upvalues: u2 (ref), descendant (copy)
                            task.wait(0.25);
                            u2.TweenNumberSequence(descendant.Transparency, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) }), 50, 0.85, descendant, "Transparency", Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                        end);
                    end;
                end;

                for i = 1, 15 do
                    local v81;

                    if u28 or not (Bind and Bind.Parent) then
                        u28 = true;
                        v81 = false;
                    else
                        v81 = true;
                    end;

                    if not v81 then
                        return;
                    end;

                    if not u80.Parent then
                        break;
                    end;

                    local Attachment = u80.Beams.Root.Attachment;
                    local Attachment2 = u80.Beams.Root.Attachment2;

                    if u80.Mesh:FindFirstChild("End") then
                        u2.Services.ts:Create(u80.Mesh.End, TweenInfo.new(0.85, Enum.EasingStyle.Linear), {
                            CFrame = u80.Mesh.End.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                        }):Play();
                        u2.Services.ts:Create(u80.Mesh.End2, TweenInfo.new(0.95, Enum.EasingStyle.Linear), {
                            CFrame = u80.Mesh.End2.CFrame * CFrame.Angles(0, 2.0943951023931953, 0)
                        }):Play();
                    end;

                    u2.Services.ts:Create(Attachment2, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                        CFrame = Attachment2.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                    }):Play();
                    local v82 = u2.Services.ts:Create(Attachment, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        CFrame = Attachment.CFrame * CFrame.Angles(0, 1.3089969389957472, 0)
                    });
                    v82:Play();
                    v82.Completed:Wait();
                    local _ = i;
                end;
            end);
        end;

        task.delay(4, function() -- Line: 871
            -- upvalues: u28 (ref), Bind (ref), u21 (ref), workspace_CurrentCamera (ref), u2 (ref), script_vfx2 (ref), u83 (copy)
            local v84;

            if u28 or not (Bind and Bind.Parent) then
                u28 = true;
                v84 = false;
            else
                v84 = true;
            end;

            if not v84 then
                return;
            end;

            if u21 then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 4
                });
                workspace_CurrentCamera:FindFirstChild("FeildOfView"):Destroy();
                u2.ImpactFrames({
                    DisableTween = true,
                    Number = 0.015,
                    Blur = 0.06,
                    Folder = script_vfx2.Screen.Impact
                });
            end;

            u83();
        end);
        task.spawn(function() -- Line: 892
            -- upvalues: u21 (ref), workspace_CurrentCamera (ref), u34 (ref), u2 (ref), u28 (ref), Bind (ref)
            if not u21 then
                return;
            end;

            local IntValue = Instance.new("IntValue", workspace_CurrentCamera);
            IntValue.Name = "FeildOfView";
            table.insert(u34, IntValue);
            u2.Services.ts:Create(workspace_CurrentCamera, TweenInfo.new(0.75, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                FieldOfView = 75
            }):Play();
            IntValue.Destroying:Wait();
            u2.Services.ts:Create(workspace_CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                FieldOfView = 85
            }):Play();
            local v85;

            if u28 or not (Bind and Bind.Parent) then
                u28 = true;
                v85 = false;
            else
                v85 = true;
            end;

            if not v85 then
                return;
            end;

            task.wait(0.45);
            local v86;

            if u28 or not (Bind and Bind.Parent) then
                u28 = true;
                v86 = false;
            else
                v86 = true;
            end;

            if not v86 then
                return;
            end;

            u2.Services.ts:Create(workspace_CurrentCamera, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
            }):Play();
        end);
        u83();
    end);
end;

return v1;