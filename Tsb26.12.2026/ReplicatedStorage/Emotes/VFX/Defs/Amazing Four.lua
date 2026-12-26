-- ModuleScript: Amazing Four
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Amazing Four

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local TweenService = game:GetService("TweenService");
    local AssetService = game:GetService("AssetService");
    local SoundService = game:GetService("SoundService");
    local u2 = require(script.Defs["Let Us Groove"])(p1);
    local u3 = { CFrame.new(-3.7258, 0, -0.50978, 0.9974, 0, -0.072059, 0, 1, 0, 0.072059, 0, 0.9974), CFrame.new(-8.19473, 0, -1.63838, 0.972063, 0, 0.23472, 0, 1, 0, -0.23472, 0, 0.972063), CFrame.new(-12.20584, 0.84167, -2.94358, 0.869193, 0, -0.494472, 0, 1, 0, 0.494472, 0, 0.869193) };
    local u4 = { "RightHandleMain", "RThumb2", "RIndex2", "RMiddle2", "RRing2", "RPinky2" };
    local Color3_fromRGB_ret = Color3.fromRGB(190, 84, 24);
    local EnumItems = Enum.NormalId:GetEnumItems();
    local Vector2_new_ret = Vector2.new(585, 559);
    local u5 = {
        Front = { 231, 74, 128, 128 },
        Back = { 427, 74, 128, 128 },
        Right = { 165, 74, 64, 128 },
        Left = { 361, 74, 64, 128 },
        Top = { 231, 8, 128, 64 },
        Bottom = { 231, 204, 128, 64 }
    };
    local u6 = {
        Front = { 217, 355, 64, 128 },
        Back = { 85, 355, 64, 128 },
        Right = { 151, 355, 64, 128 },
        Left = { 19, 355, 64, 128 },
        Top = { 217, 289, 64, 64 },
        Bottom = { 217, 485, 64, 64 }
    };
    local u7 = {
        Front = { 308, 355, 64, 128 },
        Back = { 440, 355, 64, 128 },
        Right = { 506, 355, 64, 128 },
        Left = { 374, 355, 64, 128 },
        Top = { 308, 289, 64, 64 },
        Bottom = { 308, 485, 64, 64 }
    };

    local function addHands(p8) -- Line: 28
        -- upvalues: script (copy)
        local v9 = {};

        for _, v in { "Left", "Right" } do
            local v10 = p8:FindFirstChild(v .. " Arm");

            if v10 then
                local v11 = script.Parent[v .. "Handle"]:Clone();
                local m6d = v11.m6d;
                local v12 = v11[v .. "HandleMain"];
                m6d.Part0 = v10;
                m6d.Part1 = v12;
                m6d.Parent = m6d.Part1;

                for _, descendant in v11:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Color = v10.Color;
                        descendant.Massless = true;
                    end;
                end;

                v11.Parent = p8;
                v9[v] = v11;
            end;
        end;

        for _, child in p8:GetChildren() do
            if child:IsA("CharacterMesh") and (child.BodyPart == Enum.BodyPart.LeftArm or child.BodyPart == Enum.BodyPart.RightArm) then
                child:Destroy();
            end;
        end;

        return v9;
    end;

    local function ghost(p13, p14) -- Line: 55
        for i, v in p14 do
            p13[i .. " Arm"].Transparency = 0.4;

            for _, descendant in v:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 0.65;
                end;
            end;
        end;
    end;

    local function holderCount(p15) -- Line: 66
        -- upvalues: Players (copy), u4 (copy)
        local LocalPlayer = Players.LocalPlayer;

        return (LocalPlayer:GetAttribute("S_FastMode") == true or LocalPlayer:GetAttribute("S_PotatoMode") == true) and 0 or (p15 == LocalPlayer.Character and #u4 or 1);
    end;

    local function addFire(p16, p17, p18) -- Line: 74
        -- upvalues: script (copy), Players (copy), u4 (copy), SoundService (copy), TweenService (copy)
        local Right = p18.Right;

        if Right then
            local AmazingFour = script.RealAssets.AmazingFour;
            local u19 = {};

            local function add(p20, p21) -- Line: 81
                -- upvalues: u19 (copy)
                for _, child in p20:GetChildren() do
                    local v22 = child:Clone();
                    v22.Enabled = false;
                    v22.Parent = p21;
                    table.insert(u19, v22);
                end;
            end;

            add(AmazingFour.ArmFire, p17["Right Arm"]);
            local LocalPlayer = Players.LocalPlayer;
            local u23 = {};

            for i = 1, (LocalPlayer:GetAttribute("S_FastMode") == true or LocalPlayer:GetAttribute("S_PotatoMode") == true) and 0 or (p16 == LocalPlayer.Character and #u4 or 1) do
                local v24 = Right:FindFirstChild(u4[i], true);
                local v25;

                if v24 then
                    add(AmazingFour.HandFire, v24);
                    v25 = i;
                else
                    v25 = i;
                end;
            end;

            local v26 = AmazingFour.HandFlame:Clone();

            for _, descendant in v26:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                    table.insert(u19, descendant);
                elseif descendant:IsA("Light") then
                    descendant.Enabled = false;
                    table.insert(u23, descendant);
                end;
            end;

            v26.Anchored = false;
            v26.CanCollide = false;
            v26.CanTouch = false;
            v26.CanQuery = false;
            v26.Massless = true;
            local Weld = Instance.new("Weld");
            Weld.Part0 = Right.RightHandleMain;
            Weld.Part1 = v26;
            Weld.C0 = v26:GetAttribute("Offset");
            Weld.Parent = v26;
            v26.Parent = Right;
            local Sound = Instance.new("Sound");
            Sound.Name = "AmazingFourFire";
            Sound.SoundId = "rbxassetid://" .. 93229303728430;
            Sound.Looped = true;
            Sound.Volume = 0;
            Sound.RollOffMinDistance = 6;
            Sound.RollOffMaxDistance = 45;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = v26;

            return function() -- Line: 122
                -- upvalues: u19 (copy), u23 (copy), Sound (copy), TweenService (ref)
                for _, v in u19 do
                    v.Enabled = true;
                end;

                for _, v in u23 do
                    v.Enabled = true;
                end;

                Sound:Play();
                TweenService:Create(Sound, TweenInfo.new(0.5), {
                    Volume = 0.25
                }):Play();
            end;
        end;
    end;

    local function addTexture(p27, p28, p29, p30, p31) -- Line: 134
        -- upvalues: script (copy), Vector2_new_ret (copy)
        local v32 = script.RealAssets.AmazingFour.Rock:Clone();
        v32.Face = Enum.NormalId[p28];
        v32.ZIndex = p30;

        if p31 then
            local Size = p27.Size;
            local v33 = (p28 == "Left" or p28 == "Right") and Size.Z or Size.X;
            local v34 = (p28 == "Top" or p28 == "Bottom") and Size.Z or Size.Y;
            v32.Name = "Clothes";
            v32.Texture = p29;
            local v35 = v34 * Vector2_new_ret.Y / p31[4];
            v32.StudsPerTileU = v33 * Vector2_new_ret.X / p31[3];
            v32.StudsPerTileV = v35;
            local v36 = v34 * p31[2] / p31[4];
            v32.OffsetStudsU = v33 * p31[1] / p31[3];
            v32.OffsetStudsV = v36;
        end;

        v32.Parent = p27;

        return v32;
    end;

    local function rockLimb(p37, p38, p39) -- Line: 149
        -- upvalues: script (copy), addTexture (copy)
        if not p37 then
            return;
        end;

        for i, v in p38 do
            local v40 = script.RealAssets.AmazingFour.Rock:Clone();
            v40.Face = Enum.NormalId[i];
            v40.ZIndex = 1;
            v40.Parent = p37;
            local v41 = v;
            local v42 = i;

            for i2, v2 in p39 do
                addTexture(p37, v42, v2, 1 + i2, v41);
            end;
        end;
    end;

    local function rockHead(p43) -- Line: 161
        -- upvalues: AssetService (copy), EnumItems (copy), script (copy), Color3_fromRGB_ret (copy)
        local Head = p43:FindFirstChild("Head");
        local u44;

        if Head then
            u44 = Head:FindFirstChildOfClass("SpecialMesh");
        else
            u44 = Head;
        end;

        if not u44 then
            return;
        end;

        local u45;

        if u44.MeshType == Enum.MeshType.FileMesh then
            u45 = u44.MeshId ~= "";
        else
            u45 = false;
        end;

        local success, result = pcall(function() -- Line: 168
            -- upvalues: AssetService (ref), u45 (copy), u44 (copy)
            return AssetService:CreateMeshPartAsync(Content.fromUri(u45 and u44.MeshId or "rbxasset://avatar/heads/head.mesh"));
        end);

        if not p43.Parent then
            if success then
                result:Destroy();
            end;

            return;
        end;

        local face = Head:FindFirstChild("face");

        if not success then
            for _, v in EnumItems do
                local Name = v.Name;
                local v46 = script.RealAssets.AmazingFour.Rock:Clone();
                v46.Face = Enum.NormalId[Name];
                v46.ZIndex = 1;
                v46.Parent = Head;
            end;

            if face then
                face.ZIndex = 3;
            end;

            return;
        end;

        result.Name = "RockHead";
        result.Size = result.Size * (u45 and (u44.Scale or Vector3.new(1.2805587, 1.2805587, 1.2805587)) or Vector3.new(1.2805587, 1.2805587, 1.2805587));
        local SmoothPlastic = Enum.Material.SmoothPlastic;
        result.Color = Color3_fromRGB_ret;
        result.Material = SmoothPlastic;
        result.CanCollide = false;
        result.CanTouch = false;
        result.CanQuery = false;
        result.Massless = true;

        if u45 then
            u45 = u44.TextureId ~= "";
        end;

        if u45 then
            result.Size = result.Size * 1.015;
            result.Transparency = 1;
        elseif face then
            local v47 = face:Clone();
            v47.ZIndex = 3;
            v47.Parent = result;
        end;

        for _, v in EnumItems do
            local Name = v.Name;
            local v48 = script.RealAssets.AmazingFour.Rock:Clone();
            v48.Face = Enum.NormalId[Name];
            v48.ZIndex = 1;
            v48.Parent = result;
            v48.Transparency = u45 and 0.62 or 0;
        end;

        local Weld = Instance.new("Weld");
        local CFrame_new_ret = CFrame.new(u44.Offset);
        Weld.Part0 = Head;
        Weld.Part1 = result;
        Weld.C0 = CFrame_new_ret;
        Weld.Parent = result;
        result.CFrame = Head.CFrame * Weld.C0;
        result.Parent = p43;

        if not u45 then
            Head.Transparency = 1;

            if face then
                face.Transparency = 1;
            end;
        end;
    end;

    local function rock(p49, p50) -- Line: 216
        -- upvalues: Color3_fromRGB_ret (copy), rockLimb (copy), u5 (copy), u6 (copy), u7 (copy), script (copy), EnumItems (copy), rockHead (copy)
        local v51 = p49:FindFirstChildOfClass("Shirt");
        local v52 = p49:FindFirstChildOfClass("Pants");

        if v51 then
            v51 = v51.ShirtTemplate:match("%d+");
        end;

        if v52 then
            v52 = v52.PantsTemplate:match("%d+");
        end;

        local v53 = {};
        local v54 = {};
        local v55 = {};

        if v52 then
            table.insert(v53, "rbxassetid://" .. v52);
            table.insert(v55, "rbxassetid://" .. v52);
        end;

        if v51 then
            table.insert(v53, "rbxassetid://" .. v51);
            table.insert(v54, "rbxassetid://" .. v51);
        end;

        for _, child in p49:GetChildren() do
            if child:IsA("CharacterMesh") or (child:IsA("Clothing") or child:IsA("BodyColors")) then
                child:Destroy();
            end;
        end;

        p49:ScaleTo(1.2805587);

        for _, child in p49:GetChildren() do
            if child:IsA("BasePart") then
                child.Color = Color3_fromRGB_ret;
            end;
        end;

        local Torso = p49:FindFirstChild("Torso");
        rockLimb(Torso, u5, v53);
        rockLimb(p49:FindFirstChild("Right Arm"), u6, v54);
        rockLimb(p49:FindFirstChild("Left Arm"), u7, v54);
        rockLimb(p49:FindFirstChild("Right Leg"), u6, v55);
        rockLimb(p49:FindFirstChild("Left Leg"), u7, v55);

        if Torso then
            for _, child in Torso:GetChildren() do
                if child.ClassName == "Decal" then
                    child.ZIndex = 5;
                end;
            end;
        end;

        local Texture = script.RealAssets.AmazingFour.Rock.Texture;

        for _, v in p50 do
            for _, descendant in v:GetDescendants() do
                if descendant:IsA("MeshPart") then
                    descendant.TextureID = Texture;
                elseif descendant:IsA("BasePart") then
                    descendant.Color = Color3_fromRGB_ret;
                    local v56 = descendant;

                    for _, v2 in EnumItems do
                        local Name = v2.Name;
                        local v57 = script.RealAssets.AmazingFour.Rock:Clone();
                        v57.Face = Enum.NormalId[Name];
                        v57.ZIndex = 1;
                        v57.Parent = v56;
                    end;
                end;
            end;
        end;

        task.spawn(rockHead, p49);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u58) -- Line: 273, Name: StartupFunction
            -- upvalues: u2 (copy), u3 (copy), addHands (copy), ghost (copy), addFire (copy), rock (copy)
            u2.CallFriends(u58, {
                Gap = 0.8,
                Spots = u3,

                Dress = function(p59, p60) -- Line: 277, Name: Dress
                    -- upvalues: addHands (ref), ghost (ref), addFire (ref), u58 (copy), rock (ref)
                    local v61 = addHands(p60);

                    if p59 == 1 then
                        ghost(p60, v61);

                        return;
                    end;

                    if p59 == 2 then
                        return addFire(u58.Char, p60, v61);
                    end;

                    if p59 == 3 then
                        rock(p60, v61);
                    end;
                end
            });
        end
    };
end;