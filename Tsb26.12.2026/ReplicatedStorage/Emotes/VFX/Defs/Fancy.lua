-- ModuleScript: Fancy
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Fancy

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local CollectionService = game:GetService("CollectionService");
    local Fancy = script.RealAssets.Fancy;
    local CloneGlow = script.Parent.CloneGlow;

    local function flash(p2) -- Line: 13
        -- upvalues: CloneGlow (copy), Debris (copy)
        local v3 = CloneGlow:Clone();
        v3.Parent = p2;
        v3:Emit(5);
        Debris:AddItem(v3, v3.Lifetime.Max + 1);
    end;

    local u4 = setmetatable({}, {
        __mode = "k"
    });

    return {
        CanRotate = true,

        Watch = function() -- Line: 24, Name: Watch
            -- upvalues: Fancy (copy), CloneGlow (copy)
            local u5 = { Fancy, CloneGlow };

            for _, v in { 101441170528931, 105892710920820, 118558808596960, 119781643239504, 102987100982712, 125158911068540, 104959648276666, 85546775465509, 113213576294924, 134310712823829, 122582927264959, 76039555607703, 102233323632029, 129727119657198, 78244992486175, 92735996552683, 73931772793149, 95684768800955, 99771083122213, 134072550974202 } do
                table.insert(u5, "rbxassetid://" .. v);
            end;

            pcall(function() -- Line: 34
                -- upvalues: u5 (copy)
                game:GetService("ContentProvider"):PreloadAsync(u5);
            end);
        end,

        StartupFunction = function(p6) -- Line: 38, Name: StartupFunction
            -- upvalues: u4 (copy), CloneGlow (copy), Debris (copy), Fancy (copy), SoundService (copy), CollectionService (copy), RunService (copy), TweenService (copy)
            local Char = p6.Char;
            local Bind = p6.Bind;
            local u7;

            if Char then
                u7 = Char:FindFirstChild("HumanoidRootPart");
            else
                u7 = Char;
            end;

            local u8;

            if Char then
                u8 = Char:FindFirstChildOfClass("Humanoid");
            else
                u8 = Char;
            end;

            if not (u7 and (u8 and (Bind and (Bind:IsDescendantOf(game) and not u4[Bind])))) then
                return;
            end;

            u4[Bind] = true;
            local v9 = CloneGlow:Clone();
            v9.Parent = u7;
            v9:Emit(5);
            Debris:AddItem(v9, v9.Lifetime.Max + 1);
            local u10 = Fancy.Music:Clone();
            u10.SoundGroup = SoundService:FindFirstChild("Sounds");
            CollectionService:AddTag(u10, "EmoteMusic");
            u10.Parent = u7;
            u10:Play();
            local string_split_ret = string.split(Bind:GetAttribute("Order"), ",");
            local u11 = Bind:GetAttribute("Changes") or 0;
            local os_clock_ret = os.clock();

            local function wear(p12) -- Line: 55
                -- upvalues: u11 (ref), string_split_ret (copy), Char (copy), u7 (copy), CloneGlow (ref), Debris (ref)
                u11 = p12;
                local string_split_ret2 = string.split(string_split_ret[(p12 - 1) % #string_split_ret + 1], "/");
                local v13 = Char:FindFirstChildOfClass("Shirt");
                local v14 = Char:FindFirstChildOfClass("Pants");

                if v13 then
                    v13.ShirtTemplate = "rbxassetid://" .. string_split_ret2[1];
                end;

                if v14 then
                    v14.PantsTemplate = "rbxassetid://" .. string_split_ret2[2];
                end;

                local v15 = CloneGlow:Clone();
                v15.Parent = u7;
                v15:Emit(5);
                Debris:AddItem(v15, v15.Lifetime.Max + 1);
            end;

            local u16 = p6.RealAnim:GetMarkerReachedSignal("Change"):Connect(function() -- Line: 67
                -- upvalues: os_clock_ret (ref), Bind (copy), wear (copy), u11 (ref)
                if os.clock() - os_clock_ret >= 0.3 and Bind:IsDescendantOf(game) then
                    os_clock_ret = os.clock();
                    wear(u11 + 1);
                end;
            end);
            local u17 = Bind:GetAttributeChangedSignal("Changes"):Connect(function() -- Line: 73
                -- upvalues: Bind (copy), u11 (ref), os_clock_ret (ref), wear (copy)
                local Attribute = Bind:GetAttribute("Changes");

                if Attribute and Attribute ~= u11 then
                    os_clock_ret = os.clock();
                    wear(Attribute);
                end;
            end);
            local u18 = nil;
            local u20 = RunService.RenderStepped:Connect(function() -- Line: 82
                -- upvalues: Char (copy), u18 (ref), u7 (copy)
                local FancyChair = Char:FindFirstChild("FancyChair");

                if not FancyChair then
                    return;
                end;

                if not u18 or u18.Parent ~= u7 then
                    u18 = nil;

                    for _, child in u7:GetChildren() do
                        if child:IsA("Motor6D") and (child.Part1 and child.Part1:IsDescendantOf(FancyChair)) then
                            u18 = child;
                        end;
                    end;

                    if not u18 then
                        return;
                    end;
                end;

                local v19 = u18.C0.Position.Y - u7.CFrame:PointToObjectSpace(u18.Part1.Position).Y > 1 and 1 or 0;

                for _, descendant in FancyChair:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.LocalTransparencyModifier = v19;
                    end;
                end;
            end);
            local u21 = nil;
            u21 = Bind.AncestryChanged:Connect(function() -- Line: 109
                -- upvalues: Bind (copy), u16 (copy), u17 (copy), u20 (copy), u21 (ref), TweenService (ref), u10 (copy), u7 (copy), Char (copy), u8 (copy), CloneGlow (ref), Debris (ref)
                if Bind:IsDescendantOf(game) then
                    return;
                end;

                u16:Disconnect();
                u17:Disconnect();
                u20:Disconnect();
                u21:Disconnect();
                local v22 = TweenService:Create(u10, TweenInfo.new(0.4), {
                    Volume = 0
                });
                v22.Completed:Once(function() -- Line: 118
                    -- upvalues: u10 (ref)
                    u10:Destroy();
                end);
                v22:Play();

                if u7.Parent == Char and (Char:IsDescendantOf(workspace) and u8.Health > 0) then
                    local v23 = CloneGlow:Clone();
                    v23.Parent = u7;
                    v23:Emit(5);
                    Debris:AddItem(v23, v23.Lifetime.Max + 1);
                end;
            end);
        end
    };
end;