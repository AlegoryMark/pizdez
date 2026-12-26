-- ModuleScript: Lighting
-- Path: ReplicatedStorage/TreeDonation/Lighting

-- Decompiled with Potassium's decompiler.

return {
    build = function(p1) -- Line: 1, Name: build
        local StarFX = p1.tree.StarNeon1.StarFX;
        local PointLight = p1.PointLight.StarLight.PointLight;
        local Chimes = script.Parent:WaitForChild("Chimes");
        local Body = p1.tree.Body;
        local u2 = {};

        for i = 1, 4 do
            u2[i] = Body:WaitForChild("TierAudio" .. i):WaitForChild("Chime");
            local _ = i;
        end;

        local u3 = { Chimes:WaitForChild("BulbOn1"), Chimes:WaitForChild("BulbOn2") };
        task.spawn(pcall, function() -- Line: 11
            -- upvalues: Chimes (copy), Body (copy)
            game:GetService("ContentProvider"):PreloadAsync({
                Chimes,
                Body.TierAudio1,
                Body.TierAudio2,
                Body.TierAudio3,
                Body.TierAudio4
            });
        end);
        local u4 = {};
        local u5 = {};
        local u6 = { {}, {}, {}, {} };
        local u7 = 0;
        local v8 = {};

        for _, child in Body:GetChildren() do
            if child:IsA("Attachment") and child.Name:match("^Aura%d+$") then
                for _, child2 in child:GetChildren() do
                    if child2:IsA("Beam") or child2:IsA("ParticleEmitter") then
                        table.insert(u4, child2);
                    end;

                    if child2:IsA("Beam") then
                        local Attribute = child2:GetAttribute("LitTransparency");

                        if typeof(Attribute) ~= "NumberSequence" then
                            Attribute = child2.Transparency;
                        end;

                        u5[child2] = Attribute;
                    end;
                end;
            end;
        end;

        for _, descendant in p1:GetDescendants() do
            local Attribute = descendant:GetAttribute("LightTier");

            if u6[Attribute] then
                local Attribute2 = descendant:GetAttribute("LitColor");
                local BulbFX = descendant:FindFirstChild("BulbFX");
                local v9 = u6[Attribute];
                local v10 = {
                    part = descendant,
                    position = Body.CFrame:PointToObjectSpace(descendant.Position),
                    color = Attribute2
                };
                local v11;

                if BulbFX then
                    v11 = Attribute2:Lerp(Color3.fromRGB(21, 24, 33), 0.7);
                else
                    v11 = Color3.fromRGB(147, 104, 47);
                end;

                v10.off = v11;
                local v12;

                if BulbFX then
                    v12 = BulbFX.LensFlare;
                else
                    v12 = BulbFX;
                end;

                v10.flare = v12;
                local v13;

                if BulbFX then
                    v13 = BulbFX:FindFirstChild("Glint");
                else
                    v13 = BulbFX;
                end;

                v10.glint = v13;

                if BulbFX then
                    BulbFX = BulbFX:FindFirstChild("Spill");
                end;

                v10.spill = BulbFX;
                table.insert(v9, v10);
            end;
        end;

        for _, v in u6 do
            table.sort(v, function(p14, p15) -- Line: 49
                local position = p14.position;
                local position2 = p15.position;

                if position.Y == position2.Y then
                    return math.atan2(position.Z, position.X) < math.atan2(position2.Z, position2.X);
                end;

                return position.Y < position2.Y;
            end);
        end;

        local function play(p16, p17) -- Line: 56
            p16:Stop();
            p16.PlaybackSpeed = p17;
            p16.TimePosition = 0;
            p16:Play();
        end;

        local u18 = {};
        local u19 = {
            [0] = 1,
            [90] = 1,
            [180] = 0.82,
            [320] = 0.58,
            [520] = 0.34,
            [760] = 0.15,
            [1000] = 0.05,
            [1200] = 0
        };

        for i, v in u2 do
            u18[i] = v.Volume;
        end;

        for _, child in Body:GetChildren() do
            if child.Name == "BulbVoice" then
                child:Destroy();
            end;
        end;

        local u20 = {};

        for i, v in u3 do
            u20[i] = {
                next = 1
            };
            local v21 = i;
            local v22 = v;

            for i2 = 1, 4 do
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "BulbVoice";
                Attachment.Archivable = false;
                local v23 = v22:Clone();
                v23.Parent = Attachment;
                Attachment.Parent = Body;
                u20[v21][i2] = {
                    anchor = Attachment,
                    player = v23
                };
                local _ = i2;
            end;
        end;

        local Random_new_ret = Random.new();

        local function pop(p24, p25, p26, p27) -- Line: 88
            -- upvalues: u20 (copy), u3 (copy), Random_new_ret (copy)
            local v28 = u20[p25];
            local v29 = v28[v28.next];
            v28.next = v28.next % 4 + 1;
            local v30 = Vector3.new(0, 0, 0);

            for _, v in p24 do
                v30 = v30 + v.part.Position;
            end;

            v29.anchor.WorldPosition = v30 / #p24;
            v29.player.Volume = u3[p25].Volume * (p27 or 1);
            local player = v29.player;
            local v31 = p26 * Random_new_ret:NextNumber(0.95, 1.06);
            player:Stop();
            player.PlaybackSpeed = v31;
            player.TimePosition = 0;
            player:Play();
        end;

        local u32 = {};

        local function playTier(p33) -- Line: 100
            -- upvalues: u2 (copy), u32 (copy), u18 (copy)
            local v34 = u2[p33];
            u32[v34] = nil;
            v34.Volume = u18[p33];
            v34:Stop();
            v34.PlaybackSpeed = 1;
            v34.TimePosition = 0;
            v34:Play();
        end;

        local function silence(u35) -- Line: 107
            -- upvalues: u2 (copy), u32 (copy), u18 (copy)
            for i, v in u2 do
                if v.IsPlaying then
                    local u36 = {};
                    u32[v] = u36;
                    local Volume = v.Volume;
                    local os_clock_ret = os.clock();
                    task.spawn(function() -- Line: 113
                        -- upvalues: u32 (ref), v (copy), u36 (copy), os_clock_ret (copy), u35 (copy), Volume (copy), u18 (ref), i (copy)
                        while u32[v] == u36 do
                            local v37 = (os.clock() - os_clock_ret) / u35;
                            local math_min_ret = math.min(v37, 1);
                            v.Volume = Volume * (1 - math_min_ret);

                            if math_min_ret == 1 then
                                v:Stop();
                                v.Volume = u18[i];
                                u32[v] = nil;

                                return;
                            end;

                            task.wait();
                        end;
                    end);
                end;
            end;
        end;

        local BaseFlash = Body:WaitForChild("BaseFlash");
        local Core = BaseFlash:WaitForChild("Core");
        local Glow = BaseFlash:WaitForChild("Glow");
        local Color = Core.Color;
        local u38 = {
            {
                core = 2.7,
                coreRange = 24,
                glow = 1,
                glowRange = 42,
                decay = 1.3
            },
            {
                core = 3.2,
                coreRange = 27,
                glow = 1.2,
                glowRange = 47,
                decay = 1.35
            },
            {
                core = 3.8,
                coreRange = 30,
                glow = 1.4,
                glowRange = 52,
                decay = 1.45
            },
            {
                core = 5.5,
                coreRange = 36,
                glow = 2.2,
                glowRange = 60,
                decay = 2.2,
                color = Color3.fromRGB(255, 232, 190)
            }
        };
        local Vector3_new_ret = Vector3.new(BaseFlash.Position.X, 4 - Body.Size.Y / 2, BaseFlash.Position.Z);
        BaseFlash.Position = Vector3_new_ret;
        local u39 = 0;

        local function flash(u40) -- Line: 144
            -- upvalues: u39 (ref), Core (copy), Glow (copy), Color (copy), BaseFlash (copy), Vector3_new_ret (copy)
            u39 = u39 + 1;
            local u41 = u39;
            local Brightness = Core.Brightness;
            local Brightness2 = Glow.Brightness;
            Core.Color = u40.color or Color;
            local glowRange = u40.glowRange;
            Core.Range = u40.coreRange;
            Glow.Range = glowRange;
            Core.Enabled = true;
            Glow.Enabled = true;
            BaseFlash.Position = Vector3_new_ret;
            local os_clock_ret = os.clock();
            local u42 = 0.13 + u40.decay;
            task.spawn(function() -- Line: 154
                -- upvalues: u39 (ref), u41 (copy), os_clock_ret (copy), u42 (copy), BaseFlash (ref), Vector3_new_ret (ref), Core (ref), Brightness (copy), u40 (copy), Glow (ref), Brightness2 (copy)
                while u39 == u41 do
                    local v43 = os.clock() - os_clock_ret;
                    local v44 = math.min(v43 / u42, 1) * 3.141592653589793 / 2;
                    local v45 = math.sin(v44) * 7;
                    BaseFlash.Position = Vector3_new_ret + Vector3.new(0, v45, 0);

                    if v43 < 0.07 then
                        local v46 = 1 - (1 - v43 / 0.07) ^ 2;
                        Core.Brightness = Brightness + (u40.core - Brightness) * v46;
                        Glow.Brightness = Brightness2 + (u40.glow - Brightness2) * v46;
                    else
                        local math_clamp_ret = math.clamp((v43 - 0.07 - 0.06) / u40.decay, 0, 1);
                        local v47 = math.exp(math_clamp_ret * -3) * (1 - math_clamp_ret);
                        Core.Brightness = u40.core * v47;
                        Core.Range = u40.coreRange * (v47 * 0.3 + 0.7);
                        Glow.Brightness = u40.glow * math.exp(math_clamp_ret * -2.2) * (1 - math_clamp_ret);

                        if math_clamp_ret == 1 then
                            Core.Enabled = false;
                            Glow.Enabled = false;
                            BaseFlash.Position = Vector3_new_ret;

                            return;
                        end;
                    end;

                    task.wait();
                end;
            end);
        end;

        local function stopFlash(u48) -- Line: 180
            -- upvalues: u39 (ref), Core (copy), Glow (copy), BaseFlash (copy), Vector3_new_ret (copy)
            u39 = u39 + 1;
            local u49 = u39;

            if not Core.Enabled then
                return;
            end;

            local Brightness = Core.Brightness;
            local Brightness2 = Glow.Brightness;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 185
                -- upvalues: u39 (ref), u49 (copy), u48 (copy), os_clock_ret (copy), Core (ref), Brightness (copy), Glow (ref), Brightness2 (copy), BaseFlash (ref), Vector3_new_ret (ref)
                while u39 == u49 do
                    local v50;

                    if u48 then
                        local v51 = (os.clock() - os_clock_ret) / u48;
                        v50 = math.min(v51, 1);
                    else
                        v50 = 1;
                    end;

                    Core.Brightness = Brightness * (1 - v50);
                    Glow.Brightness = Brightness2 * (1 - v50);

                    if v50 == 1 then
                        Core.Enabled = false;
                        Glow.Enabled = false;
                        BaseFlash.Position = Vector3_new_ret;

                        return;
                    end;

                    task.wait();
                end;
            end);
        end;

        local function toggle(p52, p53) -- Line: 200
            if p52.Enabled == p53 then
                return;
            end;

            p52.Enabled = p53;

            if p53 then
                p52:Emit(1);

                return;
            end;

            p52:Clear();
        end;

        local function light(p54, p55) -- Line: 210
            local part = p54.part;
            local v56;

            if p55 then
                v56 = Enum.Material.Neon;
            elseif p54.flare then
                v56 = Enum.Material.SmoothPlastic;
            else
                v56 = Enum.Material.Metal;
            end;

            part.Material = v56;
            local v57;

            if p55 then
                v57 = p54.color;
            else
                v57 = p54.off;
            end;

            part.Color = v57;

            if p54.spill then
                p54.spill.Enabled = p55;
            end;

            if p54.flare then
                local flare = p54.flare;

                if flare.Enabled == p55 then
                    return;
                end;

                flare.Enabled = p55;

                if p55 then
                    flare:Emit(1);

                    return;
                end;

                flare:Clear();
            end;
        end;

        local u58 = {};

        local function setLights(p59) -- Line: 218
            -- upvalues: u6 (copy), light (copy), PointLight (copy)
            for i, v in u6 do
                local v60 = i;

                for _, v2 in v do
                    light(v2, v60 <= p59);
                end;
            end;

            PointLight.Enabled = p59 == 4;
        end;

        for _, v in u6 do
            for _, v2 in v do
                if v2.flare then
                    table.insert(u58, {
                        emitter = v2.flare,
                        base = v2.flare.Brightness
                    });
                end;
            end;
        end;

        local function twinkle(p61) -- Line: 234
            -- upvalues: u7 (ref), u58 (copy), StarFX (copy)
            local u62 = u7;
            local Random_new_ret2 = Random.new(1225);

            for _, v in u58 do
                v.emitter.Brightness = v.base;

                if p61 then
                    v.start = Random_new_ret2:NextNumber(0.18, 4.8);
                    v.duration = Random_new_ret2:NextNumber(0.72, 1.02);
                end;
            end;

            if not p61 then
                return;
            end;

            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 247
                -- upvalues: u7 (ref), u62 (copy), StarFX (ref), os_clock_ret (copy), u58 (ref), Random_new_ret2 (copy)
                while u7 == u62 and StarFX.GoldRays.Enabled do
                    local v63 = os.clock() - os_clock_ret;

                    for _, v in u58 do
                        if v63 >= v.start then
                            local v64 = (v63 - v.start) / v.duration;

                            if v64 >= 1 then
                                v.emitter.Brightness = v.base;
                                v.start = v63 + Random_new_ret2:NextNumber(2.9, 5.4);
                            else
                                local v65 = math.sin(3.141592653589793 * v64) ^ 2;
                                v.emitter.Brightness = v.base * (v65 * 0.32 + 1);
                            end;
                        end;
                    end;

                    task.wait(0.03333333333333333);
                end;
            end);
        end;

        local function fadeRibbon(p66) -- Line: 266
            -- upvalues: u5 (copy)
            for i, v in u5 do
                if p66 >= 1 then
                    i.Transparency = v;
                else
                    local v67 = {};

                    for i2, v2 in v.Keypoints do
                        v67[i2] = NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * p66, v2.Envelope);
                    end;

                    i.Transparency = NumberSequence.new(v67);
                end;
            end;
        end;

        local function revealRibbon(u68) -- Line: 291
            -- upvalues: u7 (ref), fadeRibbon (copy), u4 (copy)
            local u69 = u7;
            fadeRibbon(0);

            for _, v in u4 do
                v.Enabled = true;
            end;

            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 296
                -- upvalues: u7 (ref), u69 (copy), os_clock_ret (copy), u68 (copy), fadeRibbon (ref)
                while u7 == u69 do
                    local v70 = (os.clock() - os_clock_ret) / u68;
                    local math_min_ret = math.min(v70, 1);
                    fadeRibbon(math_min_ret * math_min_ret * (3 - math_min_ret * 2));

                    if math_min_ret == 1 then
                        return;
                    end;

                    task.wait();
                end;
            end);
        end;

        local function setRibbon(p71) -- Line: 280
            -- upvalues: u5 (copy), u4 (copy)
            for i, v in u5 do
                i.Transparency = v;
            end;

            for _, v in u4 do
                if v:IsA("Beam") then
                    v.Enabled = p71;
                elseif v.Enabled ~= p71 then
                    v.Enabled = p71;

                    if p71 then
                        v:Emit(1);
                    else
                        v:Clear();
                    end;
                end;
            end;
        end;

        for _, child in p1:GetChildren() do
            if child.Name == "TreeWash" and child:IsA("Highlight") then
                child:Destroy();
            end;
        end;

        local Highlight = Instance.new("Highlight");
        Highlight.Name = "TreeWash";
        Highlight.Archivable = false;
        Highlight.FillColor = Color3.fromRGB(255, 238, 160);
        Highlight.FillTransparency = 1;
        Highlight.OutlineTransparency = 1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Enabled = false;
        Highlight.Parent = p1;
        local u72 = 0;

        local function washTree() -- Line: 321
            -- upvalues: u72 (ref), Highlight (copy)
            u72 = u72 + 1;
            local u73 = u72;
            Highlight.FillTransparency = 1;
            Highlight.Enabled = true;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 327
                -- upvalues: u72 (ref), u73 (copy), os_clock_ret (copy), Highlight (ref)
                while u72 == u73 do
                    local v74 = os.clock() - os_clock_ret;
                    local v75;

                    if v74 < 0.15 then
                        v75 = 0.22 * (1 - (1 - v74 / 0.15) ^ 2);
                    else
                        local math_clamp_ret = math.clamp((v74 - 0.15 - 0.05) / 0.9, 0, 1);
                        v75 = 0.22 * (1 - math_clamp_ret) ^ 2;

                        if math_clamp_ret == 1 then
                            Highlight.Enabled = false;
                            Highlight.FillTransparency = 1;

                            return;
                        end;
                    end;

                    Highlight.FillTransparency = 1 - v75;
                    task.wait();
                end;
            end);
        end;

        local function stopWash() -- Line: 347
            -- upvalues: u72 (ref), Highlight (copy)
            u72 = u72 + 1;
            Highlight.Enabled = false;
            Highlight.FillTransparency = 1;
        end;

        local function cue(p76, u77) -- Line: 371
            -- upvalues: u7 (ref)
            local u78 = u7;
            task.delay(p76, function() -- Line: 373
                -- upvalues: u7 (ref), u78 (copy), u77 (copy)
                if u7 == u78 then
                    u77();
                end;
            end);
        end;

        local u79 = Body.Size.Y / 137.737;

        local function heightOf(p80) -- Line: 381
            -- upvalues: Body (copy), u79 (copy)
            return (Body.CFrame:PointToObjectSpace(p80.Position).Y + Body.Size.Y * 0.5) / u79;
        end;

        local u81 = {};
        local u82 = {};
        local u83 = {};

        local function setAura(p84, p85, p86) -- Line: 352
            -- upvalues: setRibbon (copy), StarFX (copy), twinkle (copy), u6 (copy)
            local v87;

            if p84 then
                v87 = not p86;
            else
                v87 = p84;
            end;

            setRibbon(v87);
            local Halo = StarFX.Halo;

            if Halo.Enabled ~= p84 then
                Halo.Enabled = p84;

                if p84 then
                    Halo:Emit(1);
                else
                    Halo:Clear();
                end;
            end;

            local GoldRays = StarFX.GoldRays;

            if GoldRays.Enabled ~= p84 then
                GoldRays.Enabled = p84;

                if p84 then
                    GoldRays:Emit(1);
                else
                    GoldRays:Clear();
                end;
            end;

            twinkle(p84);

            if not p84 then
                StarFX.StarFlash:Clear();
            end;

            for _, v in u6 do
                for _, v2 in v do
                    if v2.glint then
                        v2.glint.Enabled = p84;

                        if not p84 then
                            v2.glint:Clear();
                        end;
                    end;
                end;
            end;

            if p85 then
                StarFX.StarFlash:Emit(1);
            end;
        end;

        local u88 = { -14, 53, 82, 106, 160 };
        local u89 = { 48, 27, 20, 14, 3 };

        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("Texture") and descendant.Name == "TreeShadow" then
                if descendant.Face == Enum.NormalId.Top or descendant.Face == Enum.NormalId.Bottom then
                    table.insert(u82, descendant);
                else
                    local v90 = {
                        mask = descendant,
                        height = (Body.CFrame:PointToObjectSpace(descendant.Parent.Position).Y + Body.Size.Y * 0.5) / u79
                    };
                    table.insert(u83, v90);
                end;
            elseif descendant:IsA("BasePart") then
                local Attribute = descendant:GetAttribute("UnshadedColor");

                if Attribute then
                    local v91 = {
                        part = descendant,
                        height = (Body.CFrame:PointToObjectSpace(descendant.Position).Y + Body.Size.Y * 0.5) / u79,
                        color = Attribute,
                        shade = Attribute:Lerp(Color3.fromRGB(16, 26, 46), 0.55)
                    };
                    table.insert(u81, v91);
                end;
            end;
        end;

        local u92 = 0;

        local function reveal(p93) -- Line: 405
            -- upvalues: u92 (ref), u88 (copy), u89 (copy), u79 (copy), u83 (copy), u82 (copy), u81 (copy)
            u92 = p93;
            local math_floor_ret = math.floor(p93);
            local math_min_ret = math.min(math_floor_ret, 3);
            local v94 = p93 - math_min_ret;
            local v95 = u88[math_min_ret] + (u88[math_min_ret + 1] - u88[math_min_ret]) * v94;
            local v96 = u79 * (u89[math_min_ret] + (u89[math_min_ret + 1] - u89[math_min_ret]) * v94) / 0.064;
            local math_clamp_ret = math.clamp((4 - p93) * 3, 0, 1);

            for _, v in u83 do
                local mask = v.mask;
                mask.OffsetStudsV = 0.154 * mask.StudsPerTileV + u79 * (v95 - v.height);
                mask.Transparency = 1 - math_clamp_ret * 0.615;
            end;

            for _, v in u82 do
                v.StudsPerTileU = v96;
                v.StudsPerTileV = v96;
                v.OffsetStudsU = 0.114 * v96;
                v.OffsetStudsV = 0.09 * v96;
                v.Transparency = 1 - math_clamp_ret * 0.575;
            end;

            for _, v in u81 do
                local math_clamp_ret2 = math.clamp(0.5 + (v95 - v.height) / 22, 0, 1);

                if math_clamp_ret2 ~= v.last then
                    v.part.Color = v.shade:Lerp(v.color, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
                    v.last = math_clamp_ret2;
                end;
            end;
        end;

        local function sweepShadow(u97, u98, u99) -- Line: 434
            -- upvalues: u7 (ref), u92 (ref), reveal (copy)
            local u100 = u7;
            local u101 = u92;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 436
                -- upvalues: u7 (ref), u100 (copy), os_clock_ret (copy), u98 (copy), reveal (ref), u97 (copy), u99 (copy), u101 (copy)
                while u7 == u100 do
                    local v102 = (os.clock() - os_clock_ret) / u98;
                    local math_min_ret = math.min(v102, 1);

                    if math_min_ret == 1 then
                        reveal(u97);

                        return;
                    end;

                    local v103;

                    if u99 then
                        v103 = u99(math_min_ret);
                    else
                        v103 = math_min_ret + (u97 == 1 and 0.6 or 0.18) * math_min_ret * (1 - math_min_ret);
                    end;

                    reveal(u101 + (u97 - u101) * v103);
                    task.wait();
                end;
            end);
        end;

        local function prepare(p104, p105) -- Line: 450
            -- upvalues: u7 (ref), setLights (copy), setAura (copy), u92 (ref), reveal (copy)
            u7 = u7 + 1;
            setLights(p104);
            setAura(p104 == 4, false);

            if not p105 or u92 <= 0 then
                reveal(p104);

                return;
            end;

            local u106 = u7;
            local u107 = u92;
            local os_clock_ret = os.clock();
            local u108 = 0.4;
            local u109 = 0;
            local u110 = nil;
            task.spawn(function() -- Line: 436
                -- upvalues: u7 (ref), u106 (copy), os_clock_ret (copy), u108 (copy), reveal (ref), u109 (copy), u110 (copy), u107 (copy)
                while u7 == u106 do
                    local v111 = (os.clock() - os_clock_ret) / u108;
                    local math_min_ret = math.min(v111, 1);

                    if math_min_ret == 1 then
                        reveal(u109);

                        return;
                    end;

                    local v112;

                    if u110 then
                        v112 = u110(math_min_ret);
                    else
                        v112 = math_min_ret + (u109 == 1 and 0.6 or 0.18) * math_min_ret * (1 - math_min_ret);
                    end;

                    reveal(u107 + (u109 - u107) * v112);
                    task.wait();
                end;
            end);
        end;

        local RunService = game:GetService("RunService");
        local Players = game:GetService("Players");
        local u113 = {
            tier = {
                shake = 0.9,
                shakeFade = 0.8,
                vignette = 0.2,
                vignetteFade = 1.8
            },
            crown = {
                shake = 1.4,
                shakeFade = 1.2,
                vignette = 0.27,
                vignetteFade = 2.4
            }
        };

        local function falloff(p114) -- Line: 470
            -- upvalues: u19 (copy)
            local v115 = nil;
            local v116 = nil;

            for i in u19 do
                if i <= p114 and (not v115 or v115 < i) then
                    v115 = i;
                end;

                if p114 <= i and (not v116 or i < v116) then
                    v116 = i;
                end;
            end;

            if not v116 then
                return u19[v115];
            end;

            if v115 and v116 ~= v115 then
                return u19[v115] + (u19[v116] - u19[v115]) * (p114 - v115) / (v116 - v115);
            end;

            return u19[v116];
        end;

        local function attention() -- Line: 481
            -- upvalues: Body (copy), falloff (copy)
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not workspace_CurrentCamera then
                return 0;
            end;

            local Position = workspace_CurrentCamera.CFrame.Position;
            local v117 = Body.Size.Y / 2;
            local Y = Body.CFrame:PointToObjectSpace(Position).Y;
            local math_clamp_ret = math.clamp(Y, -v117, v117 + 22);
            local v118 = Body.CFrame:PointToWorldSpace((Vector3.new(0, math_clamp_ret, 0))) - Position;
            local Magnitude = v118.Magnitude;

            if Magnitude < 12 then
                return 1;
            end;

            local v119 = (workspace_CurrentCamera.CFrame.LookVector:Dot(v118.Unit) - 0.4) / 0.35;
            local math_clamp_ret2 = math.clamp(v119, 0, 1);

            return falloff(Magnitude) * math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
        end;

        local function shake(p120, p121) -- Line: 495
            if shared.addshake then
                shared.addshake(p121 * p120);
            end;
        end;

        local u122 = 0;

        local function vignette(p123, p124, u125) -- Line: 500
            -- upvalues: Players (copy), u122 (ref)
            local u126 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

            if u126 then
                u126 = u126:FindFirstChild("TreeVignette");
            end;

            if not u126 then
                return;
            end;

            local u127 = {};

            for _, child in u126:GetChildren() do
                if child:IsA("ImageLabel") then
                    table.insert(u127, child);
                end;
            end;

            if #u127 == 0 then
                return;
            end;

            u122 = u122 + 1;
            local u128 = u122;
            local u129 = 1 - u127[1].ImageTransparency;
            local u130 = p124 * p123;
            u126.Enabled = true;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 514
                -- upvalues: u122 (ref), u128 (copy), os_clock_ret (copy), u129 (copy), u130 (copy), u125 (copy), u127 (copy), u126 (copy)
                while u122 == u128 do
                    local v131 = os.clock() - os_clock_ret;
                    local v132 = nil;
                    local v133;

                    if v131 < 0.08 then
                        v133 = u129 + (u130 - u129) * (1 - (1 - v131 / 0.08) ^ 2);
                    else
                        local math_clamp_ret = math.clamp((v131 - 0.13) / u125, 0, 1);
                        v133 = u130 * (1 - math_clamp_ret) ^ 2;

                        if math_clamp_ret == 1 then
                            v132 = true;
                        else
                            v132 = false;
                        end;
                    end;

                    for _, v in u127 do
                        v.ImageTransparency = 1 - v133;
                    end;

                    if v132 then
                        u126.Enabled = false;

                        return;
                    end;

                    task.wait();
                end;
            end);
        end;

        local function react(p134) -- Line: 535
            -- upvalues: RunService (copy), Players (copy), attention (copy), u113 (copy), vignette (copy)
            if not (RunService:IsRunning() and Players.LocalPlayer) then
                return;
            end;

            local v135 = attention();

            if v135 < 0.02 then
                return;
            end;

            local v136 = u113[p134];
            local shake2 = v136.shake;

            if shared.addshake then
                shared.addshake(shake2 * v135);
            end;

            vignette(v135, v136.vignette, v136.vignetteFade);
        end;

        if RunService:IsRunning() and Players.LocalPlayer then
            task.spawn(function() -- Line: 545
                -- upvalues: Players (copy)
                local TreeVignette = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("TreeVignette", 30);

                if TreeVignette then
                    pcall(function() -- Line: 548
                        -- upvalues: TreeVignette (copy)
                        game:GetService("ContentProvider"):PreloadAsync(TreeVignette:GetChildren());
                    end);
                end;
            end);
        end;

        local u137 = { {
                lean = 0.7,
                frequency = 0.85,
                damping = 0.8,
                length = 2.6
            }, {
                lean = 0.9,
                frequency = 0.8,
                damping = 0.95,
                length = 3
            }, {
                lean = 1.1,
                frequency = 0.75,
                damping = 1.1,
                length = 3.4
            }, {
                lean = 1.4,
                frequency = 0.7,
                damping = 1.35,
                length = 4.2
            } };
        local u138 = RunService:IsRunning() and Players.LocalPlayer ~= nil;
        local Tree = p1.tree:FindFirstChild("Tree");
        local v139 = not Tree and 0 or Body.CFrame:PointToObjectSpace(Tree.Position).Y - Tree.Size.Y / 2;
        local CFrame_new_ret = CFrame.new(Body.CFrame:PointToWorldSpace((Vector3.new(0, v139, 0))));
        local u140 = {};
        local u141 = {};

        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("BasePart") and descendant ~= Body then
                table.insert(u140, descendant);
                table.insert(u141, CFrame_new_ret:ToObjectSpace(descendant.CFrame));
            end;
        end;

        local table_create_ret = table.create(#u140);
        local u142 = {};
        local u143 = false;
        local Random_new_ret2 = Random.new();

        local function swayEnvelope(p144, p145) -- Line: 576
            if p145 <= 0 or p144.length <= p145 then
                return 0;
            end;

            local v146 = p144.length * 0.25;
            local math_clamp_ret = math.clamp((p145 - (p144.length - v146)) / v146, 0, 1);

            return math.exp(-p145 / p144.damping) * (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) * math.sin(6.283185307179586 * p144.frequency * p145);
        end;

        local function placeCrown(p147) -- Line: 583
            -- upvalues: CFrame_new_ret (copy), u141 (copy), table_create_ret (copy), u140 (copy)
            local v148 = CFrame_new_ret * p147;

            for i, v in u141 do
                table_create_ret[i] = v148 * v;
            end;

            workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        local function sway(p149) -- Line: 589
            -- upvalues: u138 (copy), u137 (copy), Random_new_ret2 (copy), u142 (copy), u143 (ref), swayEnvelope (copy), CFrame_new_ret (copy), u141 (copy), table_create_ret (copy), u140 (copy)
            if not u138 then
                return;
            end;

            local v150 = u137[p149];
            local v151 = Random_new_ret2:NextNumber(0, 6.283185307179586);
            local v152 = {
                spec = v150,
                start = os.clock()
            };
            local math_cos_ret = math.cos(v151);
            local math_sin_ret = math.sin(v151);
            v152.axis = Vector3.new(math_cos_ret, 0, math_sin_ret);
            v152.lean = math.rad(v150.lean);
            v152.twist = math.rad(v150.lean) * 0.6 * (Random_new_ret2:NextNumber() < 0.5 and -1 or 1);
            table.insert(u142, v152);

            if u143 then
                return;
            end;

            u143 = true;
            task.spawn(function() -- Line: 602
                -- upvalues: u142 (ref), swayEnvelope (ref), CFrame_new_ret (ref), u141 (ref), table_create_ret (ref), u140 (ref), u143 (ref)
                while #u142 > 0 do
                    local os_clock_ret = os.clock();
                    local v153 = Vector3.new(0, 0, 0);
                    local v154 = 0;

                    for i = #u142, 1, -1 do
                        local v155 = u142[i];
                        local v156 = os_clock_ret - v155.start;
                        local v157;

                        if v155.spec.length + 0.12 <= v156 then
                            table.remove(u142, i);
                            v157 = i;
                        else
                            v153 = v153 + v155.axis * (v155.lean * swayEnvelope(v155.spec, v156));
                            v154 = v154 + v155.twist * swayEnvelope(v155.spec, v156 - 0.12);
                            v157 = i;
                        end;
                    end;

                    local CFrame_Angles_ret = CFrame.Angles(0, v154, 0);

                    if v153.Magnitude > 1e-7 then
                        CFrame_Angles_ret = CFrame.fromAxisAngle(v153.Unit, v153.Magnitude) * CFrame_Angles_ret;
                    end;

                    local v158 = CFrame_new_ret * CFrame_Angles_ret;

                    for i, v in u141 do
                        table_create_ret[i] = v158 * v;
                    end;

                    workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
                    task.wait();
                end;

                local v159 = CFrame_new_ret * CFrame.identity;

                for i, v in u141 do
                    table_create_ret[i] = v159 * v;
                end;

                workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
                u143 = false;
            end);
        end;

        local function stopSway() -- Line: 626
            -- upvalues: u142 (copy)
            table.clear(u142);
        end;

        local function windupTime(p160) -- Line: 634
            return 1 - (1 - p160) ^ 1.3;
        end;

        local function windupProgress(p161) -- Line: 635
            return 1 - (1 - p161) ^ 0.7692307692307692;
        end;

        local ClimbLight = Body:WaitForChild("ClimbLight");
        local Glow2 = ClimbLight:WaitForChild("Glow");
        local Vector3_new_ret2 = Vector3.new(ClimbLight.Position.X, 4 - Body.Size.Y / 2, ClimbLight.Position.Z);
        ClimbLight.Position = Vector3_new_ret2;
        Glow2.Enabled = false;
        Glow2.Brightness = 0;
        local u162 = 0;

        local function reachAt(p163) -- Line: 645
            -- upvalues: Body (copy), u79 (copy), u89 (copy), u88 (copy)
            local v164 = (p163 + Body.Size.Y * 0.5) / u79;
            local v165 = u89[4];

            for i = 0, 3 do
                if v164 <= u88[i + 1] then
                    local math_clamp_ret = math.clamp((v164 - u88[i]) / (u88[i + 1] - u88[i]), 0, 1);
                    v165 = u89[i] + (u89[i + 1] - u89[i]) * math_clamp_ret;
                    break;
                end;

                local _ = i;
            end;

            return math.clamp(v165 * u79 * 0.8 + 8, 12, 34);
        end;

        local function climb(u166, u167) -- Line: 658
            -- upvalues: u162 (ref), Glow2 (copy), ClimbLight (copy), Vector3_new_ret2 (copy), reachAt (copy)
            u162 = u162 + 1;
            local u168 = u162;
            local os_clock_ret = os.clock();
            Glow2.Brightness = 0;
            Glow2.Enabled = true;
            task.spawn(function() -- Line: 664
                -- upvalues: u162 (ref), u168 (copy), os_clock_ret (copy), u166 (copy), u167 (copy), ClimbLight (ref), Vector3_new_ret2 (ref), Glow2 (ref), reachAt (ref)
                while u162 == u168 do
                    local v169 = os.clock() - os_clock_ret;
                    local math_clamp_ret = math.clamp((v169 - 0.085) / u166, 0, 1);
                    local v170 = u167(v169);
                    ClimbLight.Position = Vector3.new(Vector3_new_ret2.X, v170, Vector3_new_ret2.Z);
                    Glow2.Range = reachAt(v170);
                    local v171 = math.min(v169 / 0.3, 1) * (math_clamp_ret * 0.35 + 0.65);
                    local v172 = v169 - 0.085 - u166;

                    if v172 > 0 then
                        local v173 = v172 / 0.6;

                        if v173 >= 1 then
                            Glow2.Enabled = false;
                            Glow2.Brightness = 0;
                            ClimbLight.Position = Vector3_new_ret2;

                            return;
                        end;

                        v171 = v171 * (1 - v173) ^ 2;
                    end;

                    Glow2.Brightness = 1.3 * v171;
                    task.wait();
                end;
            end);
        end;

        local function stopClimb(u174) -- Line: 688
            -- upvalues: u162 (ref), Glow2 (copy), ClimbLight (copy), Vector3_new_ret2 (copy)
            u162 = u162 + 1;
            local u175 = u162;

            if not Glow2.Enabled then
                return;
            end;

            local Brightness = Glow2.Brightness;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 693
                -- upvalues: u162 (ref), u175 (copy), u174 (copy), os_clock_ret (copy), Glow2 (ref), Brightness (copy), ClimbLight (ref), Vector3_new_ret2 (ref)
                while u162 == u175 do
                    local v176;

                    if u174 then
                        local v177 = (os.clock() - os_clock_ret) / u174;
                        v176 = math.min(v177, 1);
                    else
                        v176 = 1;
                    end;

                    Glow2.Brightness = Brightness * (1 - v176);

                    if v176 == 1 then
                        Glow2.Enabled = false;
                        ClimbLight.Position = Vector3_new_ret2;

                        return;
                    end;

                    task.wait();
                end;
            end);
        end;

        local u178 = {};

        for _, v in u6 do
            for _, v2 in v do
                if v2.flare then
                    u178[v2.flare] = v2.flare.Size.Keypoints[1].Value;
                end;
            end;
        end;

        local u179 = 0;
        local u180 = {};

        local function scaleFlare(p181, p182) -- Line: 716
            -- upvalues: u178 (copy)
            p181.Size = NumberSequence.new(u178[p181] * p182);
        end;

        local function stopPulse() -- Line: 720
            -- upvalues: u179 (ref), u180 (copy), u178 (copy)
            u179 = u179 + 1;

            for i in u180 do
                i.Size = NumberSequence.new(u178[i] * 1);
            end;

            table.clear(u180);
        end;

        local function pulseFlares(p183) -- Line: 726
            -- upvalues: u179 (ref), u180 (copy), u178 (copy), u6 (copy)
            u179 = u179 + 1;

            for i in u180 do
                i.Size = NumberSequence.new(u178[i] * 1);
            end;

            table.clear(u180);
            local u184 = u179;
            local Random_new_ret3 = Random.new();
            local v185 = {};

            for i = 1, p183 do
                local _ = i;

                for _, v in u6[i] do
                    if v.flare and v.flare.Enabled then
                        table.insert(v185, v.flare);
                    end;
                end;
            end;

            local u186 = {};

            for i = 1, math.ceil(#v185 * 0.7) do
                local table_remove_ret = table.remove(v185, Random_new_ret3:NextInteger(1, #v185));
                local v187 = {
                    emitter = table_remove_ret,
                    delay = Random_new_ret3:NextNumber(0, 0.12),
                    peak = Random_new_ret3:NextNumber(1.45, 1.8)
                };
                table.insert(u186, v187);
                u180[table_remove_ret] = true;
                local _ = i;
            end;

            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 747
                -- upvalues: u179 (ref), u184 (copy), os_clock_ret (copy), u186 (copy), u178 (ref), u180 (ref)
                while u179 == u184 do
                    local v188 = os.clock() - os_clock_ret;
                    local v189 = false;

                    for _, v in u186 do
                        local v190 = v188 - v.delay;
                        local v191 = 1;

                        if v190 <= 0 then
                            v189 = true;
                        elseif v190 < 0.16 then
                            v191 = 1 + (v.peak - 1) * (1 - (1 - v190 / 0.16) ^ 2);
                            v189 = true;
                        elseif v190 < 0.66 then
                            local v192 = (v190 - 0.16) / 0.5;
                            v191 = v.peak + (1 - v.peak) * v192 * v192 * (3 - 2 * v192);
                            v189 = true;
                        end;

                        local emitter = v.emitter;
                        emitter.Size = NumberSequence.new(u178[emitter] * v191);
                    end;

                    if not v189 then
                        table.clear(u180);

                        return;
                    end;

                    task.wait();
                end;
            end);
        end;

        local function sweep(u193, u194) -- Line: 776
            -- upvalues: u7 (ref), setLights (copy), setAura (copy), reveal (copy), u6 (copy), Vector3_new_ret2 (copy), u88 (copy), Body (copy), u79 (copy), u92 (ref), light (copy), pop (copy), u162 (ref), Glow2 (copy), ClimbLight (copy), reachAt (copy), u2 (copy), u32 (copy), u18 (copy), flash (copy), u38 (copy), pulseFlares (copy), sway (copy), RunService (copy), Players (copy), attention (copy), u113 (copy), vignette (copy)
            local v195 = u193 - 1;
            u7 = u7 + 1;
            setLights(v195);
            setAura(v195 == 4, false);
            reveal(v195);
            local v196 = u6[u193];
            local v197 = u6[u193 - 1];
            local Y = v196[1].position.Y;
            local Y2 = v196[#v196].position.Y;
            local u198;

            if v197 then
                u198 = v197[#v197].position.Y;
            else
                u198 = Vector3_new_ret2.Y;
            end;

            local u199 = 0.085 + u194;
            local u200 = u88[u193 - 1];
            local u201 = u88[u193];

            local function u205(p202) -- Line: 787
                -- upvalues: u199 (copy), u198 (copy), Y2 (copy), u194 (copy), Body (ref), u79 (ref), u200 (copy), u201 (copy)
                local v203 = p202 * u199;
                local v204 = (u198 + (Y2 - u198) * (1 - (1 - math.clamp((v203 - 0.085) / u194, 0, 1)) ^ 0.7692307692307692) + Body.Size.Y * 0.5) / u79 + 3;
                local math_min_ret = math.min(v203 / 0.3, 1);

                return math.clamp((u200 + (v204 - u200) * math_min_ret * math_min_ret * (3 - math_min_ret * 2) - u200) / (u201 - u200), 0, 1);
            end;

            local u206 = u7;
            local u207 = u92;
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 436
                -- upvalues: u7 (ref), u206 (copy), os_clock_ret (copy), u199 (copy), reveal (ref), u193 (copy), u205 (copy), u207 (copy)
                while u7 == u206 do
                    local v208 = (os.clock() - os_clock_ret) / u199;
                    local math_min_ret = math.min(v208, 1);

                    if math_min_ret == 1 then
                        reveal(u193);

                        return;
                    end;

                    local v209;

                    if u205 then
                        v209 = u205(math_min_ret);
                    else
                        v209 = math_min_ret + (u193 == 1 and 0.6 or 0.18) * math_min_ret * (1 - math_min_ret);
                    end;

                    reveal(u207 + (u193 - u207) * v209);
                    task.wait();
                end;
            end);
            local v210 = {};

            local function waveAt(p211) -- Line: 781
                -- upvalues: u198 (copy), Y2 (copy), u194 (copy)
                return u198 + (Y2 - u198) * (1 - (1 - math.clamp((p211 - 0.085) / u194, 0, 1)) ^ 0.7692307692307692);
            end;

            for _, v in v196 do
                local Y3 = v.position.Y;
                local v212 = 0.085 + u194 * (1 - (1 - (u198 >= Y2 and 1 or math.clamp((Y3 - u198) / (Y2 - u198), 0, 1))) ^ 1.3);

                local function u213() -- Line: 800
                    -- upvalues: light (ref), v (copy)
                    light(v, true);
                end;

                local u214 = u7;
                task.delay(v212, function() -- Line: 373
                    -- upvalues: u7 (ref), u214 (copy), u213 (copy)
                    if u7 == u214 then
                        u213();
                    end;
                end);
                local v215 = Y >= Y2 and 1 or (Y3 - Y) / (Y2 - Y);
                local v216 = v210[#v210];

                if v216 and v212 - v216.at < 0.06 then
                    table.insert(v216.lamps, v);
                else
                    table.insert(v210, {
                        at = v212,
                        q = v215,
                        lamps = { v }
                    });
                end;
            end;

            for i, v in v210 do
                local function u217() -- Line: 810
                    -- upvalues: pop (ref), v (copy), i (copy), u193 (copy)
                    pop(v.lamps, (i - 1) % 2 + 1, (0.94 + u193 * 0.03) * (0.97 + 0.06 * v.q), 0.6 + 0.4 * v.q);
                end;

                local u218 = u7;
                task.delay(v.at, function() -- Line: 373
                    -- upvalues: u7 (ref), u218 (copy), u217 (copy)
                    if u7 == u218 then
                        u217();
                    end;
                end);
            end;

            u162 = u162 + 1;
            local u219 = u162;
            local os_clock_ret2 = os.clock();
            Glow2.Brightness = 0;
            Glow2.Enabled = true;
            task.spawn(function() -- Line: 664
                -- upvalues: u162 (ref), u219 (copy), os_clock_ret2 (copy), u194 (copy), waveAt (copy), ClimbLight (ref), Vector3_new_ret2 (ref), Glow2 (ref), reachAt (ref)
                while u162 == u219 do
                    local v220 = os.clock() - os_clock_ret2;
                    local math_clamp_ret = math.clamp((v220 - 0.085) / u194, 0, 1);
                    local v221 = waveAt(v220);
                    ClimbLight.Position = Vector3.new(Vector3_new_ret2.X, v221, Vector3_new_ret2.Z);
                    Glow2.Range = reachAt(v221);
                    local v222 = math.min(v220 / 0.3, 1) * (math_clamp_ret * 0.35 + 0.65);
                    local v223 = v220 - 0.085 - u194;

                    if v223 > 0 then
                        local v224 = v223 / 0.6;

                        if v224 >= 1 then
                            Glow2.Enabled = false;
                            Glow2.Brightness = 0;
                            ClimbLight.Position = Vector3_new_ret2;

                            return;
                        end;

                        v222 = v222 * (1 - v224) ^ 2;
                    end;

                    Glow2.Brightness = 1.3 * v222;
                    task.wait();
                end;
            end);

            if u193 < 4 then
                local function u228() -- Line: 816
                    -- upvalues: u193 (copy), u2 (ref), u32 (ref), u18 (ref), flash (ref), u38 (ref), pulseFlares (ref), sway (ref), RunService (ref), Players (ref), attention (ref), u113 (ref), vignette (ref)
                    local v225 = u193;
                    local v226 = u2[v225];
                    u32[v226] = nil;
                    v226.Volume = u18[v225];
                    v226:Stop();
                    v226.PlaybackSpeed = 1;
                    v226.TimePosition = 0;
                    v226:Play();
                    flash(u38[u193]);
                    pulseFlares(u193);
                    sway(u193);

                    if RunService:IsRunning() then
                        if not Players.LocalPlayer then
                            return;
                        end;

                        local v227 = attention();

                        if v227 < 0.02 then
                            return;
                        end;

                        local tier = u113.tier;
                        local shake2 = tier.shake;

                        if shared.addshake then
                            shared.addshake(shake2 * v227);
                        end;

                        vignette(v227, tier.vignette, tier.vignetteFade);
                    end;
                end;

                local u229 = u7;
                task.delay(u199, function() -- Line: 373
                    -- upvalues: u7 (ref), u229 (copy), u228 (copy)
                    if u7 == u229 then
                        u228();
                    end;
                end);
            end;

            return u199;
        end;

        local u230 = {};

        for _, v in u6 do
            for _, v2 in v do
                table.insert(u230, v2);
            end;
        end;

        function v8.Tier1() -- Line: 832
            -- upvalues: sweep (copy)
            sweep(1, 1.15);
        end;

        function v8.Tier2() -- Line: 836
            -- upvalues: sweep (copy)
            sweep(2, 1.05);
        end;

        function v8.Tier3() -- Line: 840
            -- upvalues: sweep (copy)
            sweep(3, 1);
        end;

        function v8.Tier4() -- Line: 846
            -- upvalues: sweep (copy), PointLight (copy), u7 (ref), setLights (copy), u162 (ref), Glow2 (copy), ClimbLight (copy), Vector3_new_ret2 (copy), pop (copy), u230 (copy), setAura (copy), u2 (copy), u32 (copy), u18 (copy), flash (copy), u38 (copy), pulseFlares (copy), sway (copy), RunService (copy), Players (copy), attention (copy), u113 (copy), vignette (copy), revealRibbon (copy), u72 (ref), Highlight (copy)
            local v231 = sweep(4, 0.8);

            local function u232() -- Line: 848
                -- upvalues: PointLight (ref)
                PointLight.Enabled = true;
            end;

            local u233 = u7;
            task.delay(v231, function() -- Line: 373
                -- upvalues: u7 (ref), u233 (copy), u232 (copy)
                if u7 == u233 then
                    u232();
                end;
            end);

            local function u238() -- Line: 849
                -- upvalues: setLights (ref), u162 (ref), Glow2 (ref), ClimbLight (ref), Vector3_new_ret2 (ref)
                setLights(0);
                u162 = u162 + 1;
                local u234 = u162;

                if not Glow2.Enabled then
                    return;
                end;

                local Brightness = Glow2.Brightness;
                local os_clock_ret = os.clock();
                local u235 = 0.05;
                task.spawn(function() -- Line: 693
                    -- upvalues: u162 (ref), u234 (copy), u235 (copy), os_clock_ret (copy), Glow2 (ref), Brightness (copy), ClimbLight (ref), Vector3_new_ret2 (ref)
                    while u162 == u234 do
                        local v236;

                        if u235 then
                            local v237 = (os.clock() - os_clock_ret) / u235;
                            v236 = math.min(v237, 1);
                        else
                            v236 = 1;
                        end;

                        Glow2.Brightness = Brightness * (1 - v236);

                        if v236 == 1 then
                            Glow2.Enabled = false;
                            ClimbLight.Position = Vector3_new_ret2;

                            return;
                        end;

                        task.wait();
                    end;
                end);
            end;

            local u239 = u7;
            task.delay(v231 + 0.175, function() -- Line: 373
                -- upvalues: u7 (ref), u239 (copy), u238 (copy)
                if u7 == u239 then
                    u238();
                end;
            end);

            local function u240() -- Line: 853
                -- upvalues: setLights (ref), pop (ref), u230 (ref)
                setLights(4);
                pop(u230, 2, 1.02);
            end;

            local u241 = u7;
            task.delay(v231 + 0.275, function() -- Line: 373
                -- upvalues: u7 (ref), u241 (copy), u240 (copy)
                if u7 == u241 then
                    u240();
                end;
            end);

            local function u242() -- Line: 857
                -- upvalues: setLights (ref)
                setLights(0);
            end;

            local u243 = u7;
            task.delay(v231 + 0.485, function() -- Line: 373
                -- upvalues: u7 (ref), u243 (copy), u242 (copy)
                if u7 == u243 then
                    u242();
                end;
            end);
            local v244 = v231 + 0.645;

            local function u247() -- Line: 859
                -- upvalues: setLights (ref), setAura (ref), u2 (ref), u32 (ref), u18 (ref), flash (ref), u38 (ref), pulseFlares (ref), sway (ref), RunService (ref), Players (ref), attention (ref), u113 (ref), vignette (ref), pop (ref), u230 (ref)
                setLights(4);
                setAura(true, true, true);
                local v245 = u2[4];
                u32[v245] = nil;
                v245.Volume = u18[4];
                v245:Stop();
                v245.PlaybackSpeed = 1;
                v245.TimePosition = 0;
                v245:Play();
                flash(u38[4]);
                pulseFlares(4);
                sway(4);

                if RunService:IsRunning() and Players.LocalPlayer then
                    local v246 = attention();

                    if v246 >= 0.02 then
                        local crown = u113.crown;
                        local shake2 = crown.shake;

                        if shared.addshake then
                            shared.addshake(shake2 * v246);
                        end;

                        vignette(v246, crown.vignette, crown.vignetteFade);
                    end;
                end;

                pop(u230, 1, 1);
                pop(u230, 2, 0.9);
            end;

            local u248 = u7;
            task.delay(v244, function() -- Line: 373
                -- upvalues: u7 (ref), u248 (copy), u247 (copy)
                if u7 == u248 then
                    u247();
                end;
            end);

            local function u252() -- Line: 870
                -- upvalues: revealRibbon (ref), u72 (ref), Highlight (ref)
                revealRibbon(0.6);
                u72 = u72 + 1;
                local u249 = u72;
                Highlight.FillTransparency = 1;
                Highlight.Enabled = true;
                local os_clock_ret = os.clock();
                task.spawn(function() -- Line: 327
                    -- upvalues: u72 (ref), u249 (copy), os_clock_ret (copy), Highlight (ref)
                    while u72 == u249 do
                        local v250 = os.clock() - os_clock_ret;
                        local v251;

                        if v250 < 0.15 then
                            v251 = 0.22 * (1 - (1 - v250 / 0.15) ^ 2);
                        else
                            local math_clamp_ret = math.clamp((v250 - 0.15 - 0.05) / 0.9, 0, 1);
                            v251 = 0.22 * (1 - math_clamp_ret) ^ 2;

                            if math_clamp_ret == 1 then
                                Highlight.Enabled = false;
                                Highlight.FillTransparency = 1;

                                return;
                            end;
                        end;

                        Highlight.FillTransparency = 1 - v251;
                        task.wait();
                    end;
                end);
            end;

            local u253 = u7;
            task.delay(v244 + 0.9, function() -- Line: 373
                -- upvalues: u7 (ref), u253 (copy), u252 (copy)
                if u7 == u253 then
                    u252();
                end;
            end);
        end;

        function v8.Reset(p254) -- Line: 876
            -- upvalues: u7 (ref), setLights (copy), setAura (copy), u92 (ref), reveal (copy), silence (copy), u39 (ref), Core (copy), Glow (copy), BaseFlash (copy), Vector3_new_ret (copy), u162 (ref), Glow2 (copy), ClimbLight (copy), Vector3_new_ret2 (copy), u179 (ref), u180 (copy), u178 (copy), u72 (ref), Highlight (copy)
            u7 = u7 + 1;
            setLights(0);
            setAura(false, false);

            if p254 or u92 <= 0 then
                reveal(0);
            else
                local u255 = u7;
                local u256 = u92;
                local os_clock_ret = os.clock();
                local u257 = 0.4;
                local u258 = 0;
                local u259 = nil;
                task.spawn(function() -- Line: 436
                    -- upvalues: u7 (ref), u255 (copy), os_clock_ret (copy), u257 (copy), reveal (ref), u258 (copy), u259 (copy), u256 (copy)
                    while u7 == u255 do
                        local v260 = (os.clock() - os_clock_ret) / u257;
                        local math_min_ret = math.min(v260, 1);

                        if math_min_ret == 1 then
                            reveal(u258);

                            return;
                        end;

                        local v261;

                        if u259 then
                            v261 = u259(math_min_ret);
                        else
                            v261 = math_min_ret + (u258 == 1 and 0.6 or 0.18) * math_min_ret * (1 - math_min_ret);
                        end;

                        reveal(u256 + (u258 - u256) * v261);
                        task.wait();
                    end;
                end);
            end;

            silence(p254 and 0.05 or 0.35);
            local u262 = not p254 and 0.3 or nil;
            u39 = u39 + 1;
            local u263 = u39;

            if Core.Enabled then
                local Brightness = Core.Brightness;
                local Brightness2 = Glow.Brightness;
                local os_clock_ret = os.clock();
                task.spawn(function() -- Line: 185
                    -- upvalues: u39 (ref), u263 (copy), u262 (copy), os_clock_ret (copy), Core (ref), Brightness (copy), Glow (ref), Brightness2 (copy), BaseFlash (ref), Vector3_new_ret (ref)
                    while u39 == u263 do
                        local v264;

                        if u262 then
                            local v265 = (os.clock() - os_clock_ret) / u262;
                            v264 = math.min(v265, 1);
                        else
                            v264 = 1;
                        end;

                        Core.Brightness = Brightness * (1 - v264);
                        Glow.Brightness = Brightness2 * (1 - v264);

                        if v264 == 1 then
                            Core.Enabled = false;
                            Glow.Enabled = false;
                            BaseFlash.Position = Vector3_new_ret;

                            return;
                        end;

                        task.wait();
                    end;
                end);
            end;

            local u266 = not p254 and 0.3 or nil;
            u162 = u162 + 1;
            local u267 = u162;

            if Glow2.Enabled then
                local Brightness = Glow2.Brightness;
                local os_clock_ret = os.clock();
                task.spawn(function() -- Line: 693
                    -- upvalues: u162 (ref), u267 (copy), u266 (copy), os_clock_ret (copy), Glow2 (ref), Brightness (copy), ClimbLight (ref), Vector3_new_ret2 (ref)
                    while u162 == u267 do
                        local v268;

                        if u266 then
                            local v269 = (os.clock() - os_clock_ret) / u266;
                            v268 = math.min(v269, 1);
                        else
                            v268 = 1;
                        end;

                        Glow2.Brightness = Brightness * (1 - v268);

                        if v268 == 1 then
                            Glow2.Enabled = false;
                            ClimbLight.Position = Vector3_new_ret2;

                            return;
                        end;

                        task.wait();
                    end;
                end);
            end;

            u179 = u179 + 1;

            for i in u180 do
                i.Size = NumberSequence.new(u178[i] * 1);
            end;

            table.clear(u180);
            u72 = u72 + 1;
            Highlight.Enabled = false;
            Highlight.FillTransparency = 1;
        end;

        local u270 = {
            v8.Reset,
            v8.Tier1,
            v8.Tier2,
            v8.Tier3,
            v8.Tier4
        };

        function v8.SetTier(p271, p272) -- Line: 886
            -- upvalues: u270 (copy), u7 (ref), setLights (copy), setAura (copy), reveal (copy), u39 (ref), Core (copy), Glow (copy), BaseFlash (copy), Vector3_new_ret (copy), u162 (ref), Glow2 (copy), ClimbLight (copy), Vector3_new_ret2 (copy), u179 (ref), u180 (copy), u178 (copy), u142 (copy), u72 (ref), Highlight (copy)
            if not u270[p271] then
                return;
            end;

            if not p272 then
                u270[p271]();

                return;
            end;

            u7 = u7 + 1;
            setLights(p271);
            setAura(p271 == 4, false);
            reveal(p271);
            u39 = u39 + 1;
            local u273 = u39;

            if Core.Enabled then
                local Brightness = Core.Brightness;
                local Brightness2 = Glow.Brightness;
                local os_clock_ret = os.clock();
                local u274 = nil;
                task.spawn(function() -- Line: 185
                    -- upvalues: u39 (ref), u273 (copy), u274 (copy), os_clock_ret (copy), Core (ref), Brightness (copy), Glow (ref), Brightness2 (copy), BaseFlash (ref), Vector3_new_ret (ref)
                    while u39 == u273 do
                        local v275;

                        if u274 then
                            local v276 = (os.clock() - os_clock_ret) / u274;
                            v275 = math.min(v276, 1);
                        else
                            v275 = 1;
                        end;

                        Core.Brightness = Brightness * (1 - v275);
                        Glow.Brightness = Brightness2 * (1 - v275);

                        if v275 == 1 then
                            Core.Enabled = false;
                            Glow.Enabled = false;
                            BaseFlash.Position = Vector3_new_ret;

                            return;
                        end;

                        task.wait();
                    end;
                end);
            end;

            u162 = u162 + 1;
            local u277 = u162;

            if Glow2.Enabled then
                local Brightness = Glow2.Brightness;
                local os_clock_ret = os.clock();
                local u278 = nil;
                task.spawn(function() -- Line: 693
                    -- upvalues: u162 (ref), u277 (copy), u278 (copy), os_clock_ret (copy), Glow2 (ref), Brightness (copy), ClimbLight (ref), Vector3_new_ret2 (ref)
                    while u162 == u277 do
                        local v279;

                        if u278 then
                            local v280 = (os.clock() - os_clock_ret) / u278;
                            v279 = math.min(v280, 1);
                        else
                            v279 = 1;
                        end;

                        Glow2.Brightness = Brightness * (1 - v279);

                        if v279 == 1 then
                            Glow2.Enabled = false;
                            ClimbLight.Position = Vector3_new_ret2;

                            return;
                        end;

                        task.wait();
                    end;
                end);
            end;

            u179 = u179 + 1;

            for i in u180 do
                i.Size = NumberSequence.new(u178[i] * 1);
            end;

            table.clear(u180);
            table.clear(u142);
            u72 = u72 + 1;
            Highlight.Enabled = false;
            Highlight.FillTransparency = 1;
        end;

        function v8.Stop() -- Line: 900
            -- upvalues: u7 (ref), u39 (ref), u162 (ref), u179 (ref), u72 (ref), u142 (copy)
            u7 = u7 + 1;
            u39 = u39 + 1;
            u162 = u162 + 1;
            u179 = u179 + 1;
            u72 = u72 + 1;
            table.clear(u142);
        end;

        return v8;
    end
};