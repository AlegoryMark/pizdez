-- ModuleScript: Emotes
-- Path: ReplicatedStorage/Emotes

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = game:GetService("RunService"):IsServer() and game:GetService("ServerStorage").FROMRELPICATEDSTORAGE.Emotes;
local ActionCheck = require(game.ReplicatedStorage.ActionCheck);
local script_VFX = require(script.VFX);
local u3 = workspace:FindFirstChild("Duel Choice") and 37.5 or 85;
local u4 = {};
local v5 = game:GetService("RunService"):IsStudio();
local Info = require(game.ReplicatedStorage.Info);

if v5 then
    shared.friendcache = u4;
end;

local function v7(p6) -- Line: 19
    -- upvalues: u4 (copy)
    if u4[p6] then
        return table.clone(u4[p6]);
    end;

    return nil;
end;

if game:GetService("RunService"):IsServer() then
    game.Players.PlayerRemoving:Connect(function(p8) -- Line: 27
        -- upvalues: u4 (copy)
        u4[p8] = nil;
    end);
end;

local u9 = {};

local function _(p10, p11) -- Line: 33
    while p10 and p10 ~= p11 do
        local Attribute = p10:GetAttribute("EmoteAura");

        if Attribute then
            return Attribute;
        end;

        p10 = p10.Parent;
    end;
end;

local function u23(p12, p13, p14) -- Line: 43
    -- upvalues: u9 (copy)
    local v15;

    if u9[p12] and p13 == "Inner Rage" then
        local v16 = u9[p12];
        local hairs = v16.hairs;
        v15 = true;

        for _, v in pairs(v16.destroy) do
            v.Transparency = 1;
            game.Debris:AddItem(v, 0.5);
        end;

        for _, v in pairs(hairs) do
            if not p12:GetAttribute("InMech") and p12.Head.Transparency < 1 then
                v.Transparency = 0;
            end;

            for _, child in pairs(v:GetChildren()) do
                if child:IsA("SpecialMesh") or child:IsA("MeshPart") then
                    child.TextureId = child:GetAttribute("basetext");
                end;
            end;
        end;

        u9[p12] = nil;
    else
        v15 = false;
    end;

    local v17 = {};

    for _, descendant in pairs(p12:GetDescendants()) do
        local u18 = descendant;
        local v19 = u18;
        local v20 = u18;
        u18 = v19;
        v20 = v19;
        local v21;

        while true do
            if not v19 or v19 == p12 then
                v21 = nil;
                break;
            end;

            v21 = v19:GetAttribute("EmoteAura");

            if v21 then
                break;
            end;

            v19 = v19.Parent;
        end;

        if v21 then
            if v21 == p13 and u18:GetAttribute("EmoteAura") then
                table.insert(v17, u18);
            end;
        elseif not p14 then
            if u18:GetAttribute("EmoteEffect") then
                u18:Destroy("");
            end;

            if u18:IsA("Sound") and tostring(u18) == "CrushEmoteAmbience" then
                game:GetService("TweenService"):Create(u18, TweenInfo.new(0.75), {
                    Volume = 0
                }):Play();
                task.delay(0.756, function() -- Line: 89
                    -- upvalues: u18 (copy)
                    if u18 and u18.Parent then
                        u18:Destroy();
                    end;
                end);
            end;

            if (u18:IsA("Part") or u18:IsA("Folder")) and (u18:GetAttribute("LimAura") or u18:GetAttribute("LimitedAura")) then
                game.Debris:AddItem(u18, 3);
            end;

            if (u18:IsA("ParticleEmitter") or (u18:IsA("Beam") or u18:IsA("Attachment"))) and u18:GetAttribute("LimitedAura") then
                if u18:IsA("Part") then
                    for _, descendant2 in pairs(u18:GetDescendants()) do
                        if descendant2:IsA("Trail") or (descendant2:IsA("ParticleEmitter") or descendant2:IsA("Beam")) then
                            descendant2.Enabled = false;
                        end;
                    end;
                end;

                if u18:IsA("ParticleEmitter") or u18:IsA("Beam") then
                    u18.Enabled = false;
                elseif u18:IsA("Attachment") and #u18:GetChildren() > 0 then
                    for _, child in pairs(u18:GetChildren()) do
                        if child:IsA("ParticleEmitter") or child:IsA("Beam") then
                            child.Enabled = false;
                        end;
                    end;
                end;

                task.delay(3, function() -- Line: 119
                    -- upvalues: u18 (copy)
                    if u18 and u18.Parent then
                        u18:Destroy();
                    end;
                end);
            end;
        end;
    end;

    for _, v in ipairs(v17) do
        v:SetAttribute("EmoteAura", nil);
        local Descendants = v:GetDescendants();
        table.insert(Descendants, v);
        local v22 = v;
        v15 = true;

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("ParticleEmitter") or (v2:IsA("Beam") or (v2:IsA("Trail") or v2:IsA("Light"))) then
                v2.Enabled = false;
            elseif v2:IsA("Sound") then
                game:GetService("TweenService"):Create(v2, TweenInfo.new(0.75), {
                    Volume = 0
                }):Play();
            elseif (v2:IsA("BasePart") or v2:IsA("Decal")) and v2.Transparency < 1 then
                game:GetService("TweenService"):Create(v2, TweenInfo.new(0.3), {
                    Transparency = 1
                }):Play();
            end;
        end;

        game.Debris:AddItem(v22, v22:IsA("Sound") and 0.76 or 3);
    end;

    return v15;
end;

local function u28(p24, p25) -- Line: 147
    local v26 = p25 or {};
    local v27 = not v26.Multiplier and 1 or v26.Multiplier;

    for _, descendant in pairs(p24:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit((descendant:GetAttribute("EmitCount") or 1) * v27);
        end;
    end;
end;

local function u30(p29) -- Line: 168
    for _, descendant in pairs(p29:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.Transparency = 1;

            if descendant:IsA("BasePart") then
                descendant.CollisionGroup = "untouchable";
            end;
        elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Texture") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("BillboardGui")))) then
            descendant:Destroy();
        end;

        if descendant:IsA("Humanoid") then
            descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            descendant.HealthDisplayDistance = 0;
            descendant.NameDisplayDistance = 0;
        end;
    end;
end;

local u31 = setmetatable({}, {
    __mode = "k"
});

local function killLaunchVelocity(p32, p33, p34) -- Line: 189
    if p32 == "Frame Shatter" then
        return (p33.LookVector * Vector3.new(1, 0, 1)).Unit * 165 + Vector3.new(0, 120, 0);
    end;

    local v35 = p34 and Vector3.new(p34.X, 0, p34.Z) or Vector3.new(0, 0, 0);

    if v35.Magnitude < 10 then
        v35 = p33.LookVector * Vector3.new(1, 0, 1);
    end;

    return v35.Unit * (p32 == "Sky High Kick" and 130 or 150) + Vector3.new(0, p32 == "Sky High Kick" and 90 or 110, 0);
end;

local function killTreeOf(p36, p37) -- Line: 199
    local Parent = p36.Parent;
    local v38 = nil;

    while Parent and Parent ~= p37 do
        if Parent.Name == "Tree" then
            if Parent:IsA("Model") then
                v38 = Parent;
            end;
        end;

        Parent = Parent.Parent;
    end;

    return v38;
end;

local function killWatchFlight(p39, u40) -- Line: 208
    -- upvalues: killTreeOf (copy)
    local Torso = u40:FindFirstChild("Torso");

    if not Torso then
        return;
    end;

    local Map = workspace:FindFirstChild("Map");
    local u41 = { workspace.Live, workspace:FindFirstChild("Thrown") };
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = u41;
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    OverlapParams_new_ret.FilterDescendantsInstances = { Map };
    local u42 = {};
    local os_clock_ret = os.clock();
    local u43 = nil;
    u43 = game:GetService("RunService").Heartbeat:Connect(function(p44) -- Line: 220
        -- upvalues: os_clock_ret (copy), Torso (copy), u40 (copy), u43 (ref), Map (copy), OverlapParams_new_ret (copy), killTreeOf (ref), u42 (copy), u41 (copy), RaycastParams_new_ret (copy)
        local v45 = os.clock() - os_clock_ret;

        if not (Torso.Parent and (u40.Parent and v45 <= 4)) then
            u43:Disconnect();

            return;
        end;

        local AssemblyLinearVelocity = Torso.AssemblyLinearVelocity;

        if Map and (shared.BreakModel and AssemblyLinearVelocity.Magnitude > 20) then
            local v46 = AssemblyLinearVelocity * 0.25;
            local CFrame_lookAt_ret = CFrame.lookAt(Torso.Position + v46 / 2, Torso.Position + v46);

            for _, v in ipairs(workspace:GetPartBoundsInBox(CFrame_lookAt_ret, Vector3.new(7, 7, v46.Magnitude + 7), OverlapParams_new_ret)) do
                local v47 = killTreeOf(v, Map);

                if v47 and not u42[v47] then
                    u42[v47] = true;
                    table.insert(u41, v47);
                    RaycastParams_new_ret.FilterDescendantsInstances = u41;

                    if not v47:GetAttribute("Broken") then
                        shared.BreakModel({
                            Effect = "Break Model",
                            Original = v47,
                            Velocity = math.random(75, 100)
                        });
                    end;
                end;
            end;
        end;

        if v45 < 0.25 or AssemblyLinearVelocity.Y > 0 then
            return;
        end;

        local l_workspace = workspace;
        local Position = Torso.Position;
        local v48 = -(3 + math.abs(AssemblyLinearVelocity.Y) * p44 * 2);
        local u49 = l_workspace:Raycast(Position, Vector3.new(0, v48, 0), RaycastParams_new_ret);

        if not u49 then
            return;
        end;

        u43:Disconnect();
        local success, result = pcall(Torso.GetNetworkOwner, Torso);
        task.delay(success and not result and 0.15 or 0, function() -- Line: 244
            -- upvalues: u49 (copy)
            game.ReplicatedStorage.Replication:FireAllClients({
                Effect = "Ground Crater",
                Seed = math.random(1, 2000000000),
                start = u49.Position + Vector3.new(0, 0.1, 0),
                ["end"] = Vector3.new(0, -14, 0),
                amount = 8,
                sizemult = 1.35,
                size = 2
            });
        end);
    end);
end;

local function killThrow(u50, u51, u52, u53, u54, u55) -- Line: 251
    -- upvalues: killWatchFlight (copy)
    local u56 = os.clock() + 0.2;
    local u57 = nil;
    u57 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
        -- upvalues: u51 (copy), u57 (ref), u56 (copy), u55 (copy), u52 (copy), u53 (copy), u54 (copy), killWatchFlight (ref), u50 (copy)
        if not u51.Parent then
            u57:Disconnect();

            return;
        end;

        if not u51:FindFirstChild("Ragdoll") and os.clock() < u56 then
            return;
        end;

        u57:Disconnect();
        local HumanoidRootPart = u51:FindFirstChild("HumanoidRootPart");
        local Torso = u51:FindFirstChild("Torso");
        local v58;

        if HumanoidRootPart then
            v58 = HumanoidRootPart:FindFirstChild("RagdollRootWeld");
        else
            v58 = HumanoidRootPart;
        end;

        if u55 and (v58 and (v58.Part1 == Torso and not HumanoidRootPart.Anchored)) then
            HumanoidRootPart.CFrame = u55 * v58.C1 * v58.C0:Inverse();
        end;

        local v59 = {};

        for _, descendant in ipairs(u51:GetDescendants()) do
            local v60 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

            if v60 and not v59[v60] then
                v59[v60] = true;
                v60.AssemblyLinearVelocity = u52;
                v60.AssemblyAngularVelocity = u53;

                if v60:CanSetNetworkOwnership() then
                    v60:SetNetworkOwner(u54 and (u54.Parent and u54) or nil);
                end;
            end;
        end;

        killWatchFlight(u50, u51);
    end);
end;

local function killRelease(p61, p62) -- Line: 276
    local HumanoidRootPart = p61:FindFirstChild("HumanoidRootPart");
    local Torso = p61:FindFirstChild("Torso");

    if Torso then
        Torso = Torso.CFrame;
    end;

    local v63;

    if HumanoidRootPart then
        v63 = HumanoidRootPart:FindFirstChild("RootJoint");
    else
        v63 = HumanoidRootPart;
    end;

    if v63 and v63:IsA("Motor6D") then
        v63.Enabled = false;
    end;

    if HumanoidRootPart and (Torso and HumanoidRootPart.Anchored) then
        HumanoidRootPart.CFrame = Torso;
    end;

    p62:SetAttribute("ImportedEarlyRelease", true);
    p62:Destroy();
    shared.ragdoll({
        time = 15,
        hit = p61
    });

    for _, descendant in ipairs(p61:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
        end;
    end;

    return Torso;
end;

local function killRagdollOptions(p64, p65, p66) -- Line: 291
    -- upvalues: u31 (copy), killLaunchVelocity (copy)
    local v67 = u31[p66];
    u31[p66] = nil;
    local v68;

    if v67 then
        if v67.name == p64 and v67.character == p65 then
            v68 = v67.launched;
        else
            v68 = false;
        end;
    else
        v68 = v67;
    end;

    if v67 then
        v67.release();
    end;

    return {
        PreservePose = true,
        LinearVelocity = v68 and (killLaunchVelocity(p64, v67.origin, v67.motion) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0),
        AngularVelocity = v68 and v67.origin:VectorToWorldSpace(Vector3.new(-16, 4, 2)) or Vector3.new(0, 0, 0)
    };
end;

local function u72(p69, p70, p71) -- Line: 303
    for _, v in pairs(p69) do
        if shared.p(v) then
            game.ReplicatedStorage.Replication:FireClient(shared.p(v), {
                Effect = "Camshake",
                Intensity = p70,
                Last = p71 or nil
            });
        end;
    end;
end;

local function u75(p73) -- Line: 315
    local u74 = {
        [2] = p73.Torso.Neck
    };
    local C0 = u74[2].C0;
    task.spawn(function() -- Line: 318
        -- upvalues: u74 (copy), C0 (copy)
        for i = 1, 10 do
            u74[2].C0 = C0 * CFrame.new(1e-8, 0, 0);
            wait();
            u74[2].C0 = C0;
            task.wait(0.05);
            local _ = i;
        end;
    end);
end;

local CollectionService = game:GetService("CollectionService");
local u76 = {
    117668400585979,
    127030849199489,
    119556863750481,
    89079939483340,
    85139809834753,
    105425873561357,
    71495177075825,
    85583458229900,
    1846923259,
    107798255083407,
    108835929816544,
    70389431936056,
    132096411882261,
    101076606015634,
    123495220362808,
    117888513564455,
    124802032959563,
    140567265373635,
    118396873898983,
    123905388504739,
    135485573084800,
    140413995266443,
    120987205824015,
    119422029266465,
    107235614642450,
    138473894696129,
    1836516704,
    94111019811702,
    86534796182153,
    89602445023226,
    138053801157608,
    89336760165611,
    85014831722660,
    121415300327083,
    104462985877801,
    120670260583671,
    1836261338,
    80255365354899,
    1839850227,
    1837571829,
    1845742329,
    9038380332,
    1839444520,
    140238630247057,
    9045031823,
    1839312938,
    1838577168,
    83119347007476,
    9045590571,
    9112871516,
    124934820850788,
    1841681029,
    83958053624885,
    1837934932,
    1840161104,
    129084829698643,
    9048376021,
    1843650812,
    120837088679745,
    1845480621,
    1839850337,
    9047358509,
    9048185180,
    1836681160,
    1846637439,
    1842122622,
    1842179370,
    1838846993,
    9047820458,
    1838611838,
    1846329169,
    1839850227,
    9048435290,
    9040183974,
    1839850402,
    1840511111,
    1842247841,
    1845593645,
    1842922954,
    9038895603,
    1839850699,
    1845843249,
    9045588592,
    1845194026,
    1841361703,
    1846564205,
    1837871067,
    1843071445,
    1841610903,
    1835969978,
    1837768352,
    1847692872,
    9038367768,
    1837768517,
    1841726277,
    1842792928,
    1845508064,
    1847530262,
    9042542555,
    1844765268,
    1842104602,
    9046712764,
    1842188443,
    1836112668,
    35930009,
    9114013375,
    1837226630,
    9042800221,
    1835904215,
    1836308391,
    1836019934,
    1847180622,
    9043379206,
    9046189833,
    1838868548,
    1837365487,
    14145625078,
    1840374054,
    1836256328,
    9042798921,
    1847479242,
    1841061037,
    9043916958,
    1835906503,
    9043851073,
    1837682925,
    17086479927,
    9043114637,
    1842190005,
    9045473815,
    1842247132,
    1846971107,
    1847362131,
    9044565954,
    1846628364,
    1836270048,
    1837711983,
    1837664271,
    17096893930,
    1845732793,
    1835443210,
    1840135136,
    17097078338,
    1848254940,
    1842892976,
    1840019043,
    17086664493,
    1839643165,
    14145620056,
    9125652432,
    9048378262,
    1845023041,
    1841647421,
    9042785151,
    1837322223,
    1842772099,
    1839181441,
    9039548001,
    1845910020,
    1835831314,
    1836402463,
    9046455305,
    1846943603,
    1846187476,
    128350847155039,
    1846012134,
    1839918500,
    1837904676,
    1839918500,
    1836253240,
    9120974708,
    9045623796,
    9047324264,
    1841573938,
    9120973886,
    1836640331,
    1839209784,
    1847174988,
    1842188426,
    1843699308,
    1842188393,
    1840489462,
    13772555886,
    1847840594,
    9044612350,
    1841609664,
    9046628228,
    1837528258,
    9044565954,
    1842190166,
    1836736766,
    1848269635,
    9046379730,
    1846079994,
    1839021706,
    9042719219,
    1844612112,
    1837911163,
    1836440339,
    1836860450,
    1844765268,
    1839270703,
    1842976958,
    1837644729,
    1841319934,
    1835606556,
    79813014158048,
    108268388574452,
    139544862276913,
    123965451318755,
    115280107968027,
    99295350859531,
    130768197175219,
    135768204851321,
    93655305990112,
    9042544497,
    9045395415,
    1842612601,
    13935204860,
    9040601928,
    1846808425,
    1840434670,
    114200164920522,
    95877830629893,
    127463927508722,
    97095442646541,
    117482027233092,
    126965784729989,
    137290440382140,
    1842418969,
    1846142716,
    1843676441,
    1847412527,
    1839120667,
    1843271056,
    1840463359,
    1846628770,
    15438805005,
    79955327616795,
    93007253979557,
    122096230761760,
    119121888829208,
    93450278324566,
    103085153272599,
    139575635072487,
    114806220109865,
    129682508375958,
    128651189486812,
    90852420700562,
    130703142976519,
    85346361575494,
    90371604773567,
    98112038866410,
    76747695215356,
    87409905255049,
    122123156310442,
    87210882182997,
    80723452180580,
    93375624149397,
    73131405937867,
    83043479303821,
    114830865610101,
    126372884897007,
    117054976795587,
    73760246801573,
    125713401851477,
    79759219532413,
    94916988013217,
    117713345401205,
    116215960240265,
    128759081806049,
    88676090167992,
    99035665915574,
    126591092485893,
    97347644296473,
    83912172227303,
    78898077539751,
    82237356619414,
    126025672850505,
    111096548640231,
    84795780629855,
    77791690624447,
    113385034816408,
    96705047326337,
    101458069909807,
    140297441659064,
    101041465602153,
    118729435940431,
    81480596887046,
    75680316712578
};

local function u82(p77) -- Line: 740
    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(p77);
    local v78 = {};

    for _, child in pairs(workspace.Live:GetChildren()) do
        if tostring(child) ~= tostring(p77) and (child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart")) then
            local Humanoid = child:FindFirstChild("Humanoid");
            local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

            if not (child:FindFirstChild("nozombieawakening") or (Humanoid.Health > 0 or ((HumanoidRootPart.Position - p77.PrimaryPart.Position).Magnitude > 10 or (child:FindFirstChild("KillEmoteFinished") or not (child:FindFirstChild("Torso") and (child:FindFirstChild("Torso").Transparency ~= 1 and not (child:GetAttribute("KillEmoteBegan") or child:GetAttribute("BreakJointed")))))))) then
                local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(child);

                if not PlayerFromCharacter2 or (PlayerFromCharacter2:GetAttribute("DiedTime") or 0) < 2 then
                    if PlayerFromCharacter2 and PlayerFromCharacter then
                        local v79 = PlayerFromCharacter2:GetAttribute("Teammate") or PlayerFromCharacter2:GetAttribute("Teammate2");

                        if v79 and v79 == PlayerFromCharacter.UserId then
                            warn("same emote");
                        else
                            table.insert(v78, child);
                        end;
                    else
                        table.insert(v78, child);
                    end;
                end;
            end;
        end;
    end;

    local v80 = 20;
    local v81 = nil;

    for _, v in pairs(v78) do
        local Magnitude = (v:FindFirstChild("HumanoidRootPart").Position - p77.PrimaryPart.Position).Magnitude;

        if Magnitude < v80 then
            v81 = v;
            v80 = Magnitude;
        end;
    end;

    if workspace:GetAttribute("RoyaleCustom") then
        return nil;
    end;

    if v81 then
        return v81;
    end;
end;

local CollectionService2 = game:GetService("CollectionService");
local TweenService = game:GetService("TweenService");

local function u86(p83) -- Line: 793
    -- upvalues: u3 (ref), u76 (copy), CollectionService2 (copy)
    p83.Name = "EmoteSFX";
    p83.RollOffMaxDistance = u3;
    local shared_sfx_ret, v84, v85 = shared.sfx(p83);
    local string_gsub_ret = string.gsub(shared_sfx_ret.SoundId, "rbxassetid://", "");

    if string_gsub_ret and table.find(u76, (tonumber(string_gsub_ret))) then
        CollectionService2:AddTag(shared_sfx_ret, "EmoteMusic");
    end;

    shared_sfx_ret:SetAttribute("EmoteProperty", true);

    return shared_sfx_ret, v84, v85;
end;

local function u90(p87) -- Line: 807
    local orig = p87.orig;
    local dir = p87.dir;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = p87.Whitelist or (p87.Ignore or { workspace.Thrown, workspace.Live });

    if p87.Whitelist then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    if p87.Blockcast then
        local v88 = workspace:Blockcast(orig, p87.Blockcast, dir, RaycastParams_new_ret);

        if v88 then
            return v88.Instance, v88.Position, v88.Material, v88.Normal;
        end;

        return;
    end;

    local v89 = workspace:Raycast(orig, dir, RaycastParams_new_ret);

    if v89 then
        return v89.Instance, v89.Position, v89.Material, v89.Normal;
    end;
end;

local Random_new_ret = Random.new();
local u91 = {};
local u92 = setmetatable({}, {
    __mode = "k"
});

local function loopsByAsset(u93) -- Line: 890
    -- upvalues: u91 (copy)
    if u91[u93] == nil then
        u91[u93] = 0;
        local success, result = pcall(function() -- Line: 893
            -- upvalues: u93 (copy)
            return game:GetService("AnimationClipProvider"):GetAnimationClipAsync(u93);
        end);

        if not (success and result) then
            success, result = pcall(function() -- Line: 897
                -- upvalues: u93 (copy)
                return game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(u93);
            end);
        end;

        if success and result then
            u91[u93] = result.Loop == true;
        else
            u91[u93] = nil;
        end;
    end;

    return u91[u93];
end;

local function endPlayOnce(p94, u95) -- Line: 910
    -- upvalues: u92 (copy), loopsByAsset (copy), u91 (copy)
    local u96 = p94:FindFirstChildOfClass("Humanoid");

    if u96 then
        u96 = u96:FindFirstChildOfClass("Animator");
    end;

    if not u96 then
        return;
    end;

    table.insert(u95, u96.AnimationPlayed:Connect(function(u97) -- Line: 916
        -- upvalues: u95 (copy), u92 (ref), loopsByAsset (ref), u96 (copy), u91 (ref)
        local u98 = u97.Animation and u97.Animation.AnimationId;

        if not (u98 and (u98 ~= "" and table.find(u95, u97))) then
            return;
        end;

        local u99 = (u92[u97] or 0) + 1;
        u92[u97] = u99;
        task.spawn(loopsByAsset, u98);
        local u100 = nil;
        u100 = game:GetService("RunService").PreAnimation:Connect(function(p101) -- Line: 925
            -- upvalues: u92 (ref), u97 (copy), u99 (copy), u96 (ref), u100 (ref), u91 (ref), u98 (copy)
            if u92[u97] ~= u99 or not (u97.IsPlaying and u96:IsDescendantOf(workspace)) then
                u100:Disconnect();

                return;
            end;

            local Length = u97.Length;
            local Speed = u97.Speed;

            if not (u97.Looped or (Length <= 0 or (Speed <= 0 or u91[u98] ~= true and u91[u98] ~= 0))) and Length <= u97.TimePosition + Speed * p101 * 1.5 then
                u100:Disconnect();
                u97:AdjustSpeed(0);
                u97.TimePosition = math.max(0, Length - 0.001);
                u97:Stop(0.1);
            end;
        end);
    end));
end;

local function stopAtEnd(u102, u103) -- Line: 941
    -- upvalues: loopsByAsset (copy), u91 (copy)
    local u104 = u102 and u102.Animation and u102.Animation.AnimationId;

    if not u104 or u104 == "" then
        return;
    end;

    task.spawn(loopsByAsset, u104);
    local u105 = nil;
    u105 = game:GetService("RunService").PreAnimation:Connect(function(p106) -- Line: 948
        -- upvalues: u102 (copy), u103 (copy), u105 (ref), u91 (ref), u104 (copy)
        if not u102.IsPlaying or u103 and u103.interrupted then
            u105:Disconnect();

            return;
        end;

        local Length = u102.Length;
        local Speed = u102.Speed;

        if not (u102.Looped or (Length <= 0 or (Speed <= 0 or (u91[u104] ~= true or Length > u102.TimePosition + Speed * p106 * 1.5)))) then
            u105:Disconnect();
            u102:AdjustSpeed(0);
            u102.TimePosition = math.max(0, Length - 0.001);
            u102:Stop(0.1);
        end;
    end);
end;

local u132 = {
    maxDist = 12.5,
    props = u2,
    maxdist = u3,
    actioncheck = ActionCheck,
    vfx = script_VFX,
    friendslistCache = u4,
    isserver = v5,
    gameinfo = Info,
    getFriends = v7,
    hairIndex = u9,
    clean = u23,
    emitAll = u28,
    completelyHide = u30,
    cmshk = u72,
    fixm = u75,

    disableParticles = function(p107, p108) -- Line: 328
        for _, descendant in pairs(p107:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                descendant.Enabled = p108 or false;
            end;
        end;
    end,

    cs = CollectionService2,

    mainFunction = function(p109) -- Line: 338
        -- upvalues: u2 (copy), CollectionService (copy)
        local v110 = u2.NewAssets:FindFirstChild(p109.name);
        local char = p109.char;
        local cleanup = p109.cleanup;

        if v110 then
            local Welds = v110.Welds;
            local v111 = {};
            local v112 = {};

            for _, child in pairs(v110.Parts:GetChildren()) do
                local v113 = nil;

                if child:IsA("Model") then
                    v113 = child:Clone();
                    v113.Parent = char;
                elseif child:IsA("Part") or (child:IsA("MeshPart") or child:IsA("UnionOperation")) then
                    v113 = child:Clone();
                    v113.Parent = char;
                    v113.Anchored = false;
                    v113.Massless = true;
                end;

                table.insert(v111, v113);
                table.insert(v112, v113);
                v113:SetAttribute("EmoteProperty", true);
                table.insert(cleanup, v113);
                CollectionService:AddTag(v113, "emoteendstuff" .. char.Name);
            end;

            for _, child in pairs(Welds:GetChildren()) do
                local u114 = child:Clone();
                u114:SetAttribute("EmoteProperty", true);
                table.insert(cleanup, u114);
                CollectionService:AddTag(u114, "emoteendstuff" .. char.Name);
                spawn(function() -- Line: 382
                    -- upvalues: char (copy), u114 (copy)
                    for _, descendant in pairs(char:GetDescendants()) do
                        if tostring(descendant) == u114:GetAttribute("Parent") then
                            u114.Parent = descendant;
                        end;

                        if tostring(descendant) == u114:GetAttribute("Part0") and (not descendant:IsA("Model") and (descendant:IsA("Part") or (descendant:IsA("MeshPart") or descendant:IsA("UnionOperation")))) then
                            u114.Part0 = descendant;
                        end;

                        if tostring(descendant) == u114:GetAttribute("Part1") and (not descendant:IsA("Model") and (descendant:IsA("Part") or (descendant:IsA("MeshPart") or descendant:IsA("UnionOperation")))) then
                            u114.Part1 = descendant;
                        end;
                    end;
                end);
                table.insert(v111, u114);
            end;

            return v111;
        end;
    end,

    alwayscall = function(p115) -- Line: 410
        local cleanup = p115.cleanup;
        local v116 = p115.object:Clone();
        local char = p115.char;
        local mind = p115.mind;
        local part1 = p115.part1;
        v116:SetAttribute("EmoteProperty", true);
        table.insert(cleanup, v116);
        mind.Handle = v116;
        local v117 = v116:FindFirstChildOfClass("Motor6D");
        v117:SetAttribute("EmoteProperty", true);
        table.insert(cleanup, v117);
        mind.md = v117;

        if tostring(v116) == part1 then
            part1 = v116;
        else
            for _, child in pairs(v116:GetChildren()) do
                if (child:IsA("Part") or child:IsA("MeshPart")) and tostring(child) == part1 then
                    part1 = child;
                    break;
                end;
            end;
        end;

        v117.Part0 = p115.part0;
        v117.Part1 = part1;
        v117.Parent = p115.Parent or char.PrimaryPart;
        v116.Parent = char;
    end,

    music = u76,

    motorCheck = function(p118) -- Line: 726
        local v119 = 0;

        for _, child in pairs(p118.Torso:GetChildren()) do
            if child:IsA("Motor6D") then
                v119 = v119 + 1;
            end;
        end;

        return v119 == 5;
    end,

    eligible = u82,
    ts = TweenService,
    ogsfx = u86,
    ray = u90,

    getangle = function(p120, p121) -- Line: 834
        local unit = (Vector3.new(p121.X, p120.p.Y, p121.Z) - p120.p).unit;
        local v122 = p120.LookVector:Dot(unit);
        local math_acos_ret = math.acos(v122);

        return math.deg(math_acos_ret);
    end,

    rng = Random_new_ret,

    rnum = function(p123, p124, p125) -- Line: 843
        -- upvalues: Random_new_ret (copy)
        local v126;

        if p124 or not p123 then
            v126 = p123;
            p123 = p124;
        else
            v126 = 1;
        end;

        if not (p123 or v126) then
            v126 = 0;
            p123 = 1;
        end;

        if p125 then
            return Random_new_ret:NextInteger(v126, p123);
        end;

        return Random_new_ret:NextNumber(v126, p123);
    end,

    createHand = function(p127, p128, p129) -- Line: 860
        -- upvalues: u2 (copy)
        local v130 = u2[p127 .. "Handle"]:Clone();
        v130:SetAttribute("EmoteProperty", true);
        table.insert(p128, v130);
        local m6d = v130.m6d;
        m6d:SetAttribute("EmoteProperty", true);
        table.insert(p128, m6d);
        m6d.Part1 = v130[p127 .. "HandleMain"];
        m6d.Part0 = p129[p127 .. " Arm"];
        m6d.Parent = m6d.Part1;
        local v131 = require(script.EmoteHelpers).armFinish(m6d.Part0);

        for _, descendant in pairs(v130:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Color = m6d.Part0.Color;

                if v131 then
                    descendant.Color = v131.Color;
                    descendant.Material = v131.Material;
                    descendant.MaterialVariant = v131.MaterialVariant;
                    descendant.Reflectance = v131.Reflectance;
                elseif p129:FindFirstChild("Left ArmL") then
                    descendant.Color = Color3.fromRGB(49, 48, 51);
                    descendant.Reflectance = 0.1;
                elseif p129:FindFirstChild("Red Gloves") then
                    descendant.Color = Color3.fromRGB(145, 65, 65);
                end;
            end;
        end;

        v130.Parent = p129;

        return v130;
    end,

    emotes = u1,
    script = script
};
local u133 = require(script.Index)(u132);
local Defs = script:WaitForChild("Defs");
local u134 = {};

local function getindex(p135) -- Line: 972
    -- upvalues: u134 (copy), u133 (copy)
    local v136 = p135 and true or false;

    if not u134[v136] then
        local v137 = {};

        for i, v in pairs(u133.main) do
            if v.Tag ~= "fnfblammed" or (i == "Blammed" or (i == "M.O.M" or i == "South")) then
                v137[i] = v;
            end;
        end;

        if p135 then
            for i, v in pairs(u133.special) do
                v137[i] = v;
            end;
        end;

        u134[v136] = v137;
    end;

    return u134[v136];
end;

local function loaddef(p138, p139, p140, p141, p142, p143, p144) -- Line: 991
    -- upvalues: u133 (copy), Defs (copy), u132 (copy)
    local v145 = u133.names[p138] or p138;
    local v146 = Defs:FindFirstChild(v145) or Defs:WaitForChild(v145, 5);
    local v147 = require(v146)(u132, p140, p141, p142, p143, p138, p144);

    if p139 and (string.split(p138, " ")[2] == "Key" or p138 == "The Hunt") then
        v147.HideWeapon = true;
        v147.Stun = "Freeze";
        v147.Ease = 0;
        v147.CantCancel = true;
        v147.Key = true;
        v147.NoRotate = true;
        v147.Keyframes = {
            ["end"] = function() -- Line: 1003
            end
        };
    end;

    return v147;
end;

function u1.CircusApart(p148, p149) -- Line: 1010
    local function role(p150) -- Line: 1011
        local v151;

        if typeof(p150) == "Instance" then
            v151 = game.Players:GetPlayerFromCharacter(p150);
        else
            v151 = false;
        end;

        if v151 and v151:GetAttribute("InCircus") then
            return "in";
        end;

        if typeof(p150) == "Instance" and p150:GetAttribute("CircusSpectator") then
            return "watch";
        end;
    end;

    local v152 = role(p148);
    local v153 = role(p149);
    local v154;

    if v152 == "in" and v153 == "watch" then
        v154 = true;
    elseif v152 == "watch" then
        v154 = v153 == "in";
    else
        v154 = false;
    end;

    return v154;
end;

function u1.Play(p155, u156, p157, p158, u159, p160) -- Line: 1024
    -- upvalues: getindex (copy), CollectionService2 (copy), u1 (copy), loaddef (copy), u82 (copy), endPlayOnce (copy), u2 (copy), u86 (copy), killRelease (copy), killWatchFlight (copy), u30 (copy), killRagdollOptions (copy), u31 (copy), TweenService (copy), Random_new_ret (copy), u72 (copy), u90 (copy), u28 (copy), script_VFX (copy), stopAtEnd (copy), u75 (copy), Info (copy), ActionCheck (copy), u3 (ref), u76 (copy)
    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(u156);
    local v161 = u159 and true or p160;
    local u162 = p157 == "2v1" and "Wombo Combo" or p157;
    local v163 = setmetatable({}, {
        __tostring = u162
    });
    local u164 = nil;
    local u165 = nil;

    function v163.GetColor(p166) -- Line: 1049
        -- upvalues: PlayerFromCharacter (copy), u162 (ref)
        if not PlayerFromCharacter then
            return Color3.new(1, 1, 1);
        end;

        local v167 = game.ServerStorage.Data[PlayerFromCharacter.UserId];
        local v168 = game:GetService("HttpService"):JSONDecode(v167.EmoteColors.Value)[u162];

        if v168 then
            return Color3.fromRGB(unpack(v168));
        end;
    end;

    function v163.GetExtraOption(p169, p170) -- Line: 1059
        -- upvalues: u165 (ref), PlayerFromCharacter (copy), u162 (ref)
        local v171 = not (u165 and (u165.extraoptions and (u165.extraoptions[p170] and u165.extraoptions[p170].defaultenabled == false)));

        if not PlayerFromCharacter then
            return v171;
        end;

        local v172 = game.ServerStorage.Data[PlayerFromCharacter.UserId];

        if not (v172 and v172:FindFirstChild("EmoteExtraOptions")) then
            return v171;
        end;

        local v173 = game:GetService("HttpService"):JSONDecode(v172.EmoteExtraOptions.Value);

        if v173[u162] and v173[u162][p170] ~= nil then
            return v173[u162][p170];
        end;

        return v171;
    end;

    if not (p158 or tick() - (u156:GetAttribute("EmoteCD") or 0) >= 0 and (not u156:FindFirstChild("KillEmoteInProgress") and shared.intcheck)) then
        return;
    end;

    u165 = getindex(v161);

    if p158 then
        local v174 = {};

        for i, v in pairs(u165) do
            v174[i] = v;
        end;

        return v174;
    end;

    if tick() - (u156:GetAttribute("EmoteCD") or 0) < 0 then
        return;
    end;

    if not u165[u162] then
        return;
    end;

    if require(game.ServerScriptService.FNFSession).find(u156) then
        return;
    end;

    if (u156:GetAttribute("CircusSpectator") or PlayerFromCharacter and PlayerFromCharacter:GetAttribute("InCircus")) and (workspace:FindFirstChild("Map") and (workspace.Map:FindFirstChild("CircusLobby") and (workspace.Map.CircusLobby:GetAttribute("Mode") == "Blammed" and (u162 ~= "Blammed" and (u162 ~= "Pico" and (u162 ~= "Philly Nice" and (u162 ~= "South" and (u162 ~= "Pillow" and (u162 ~= "Low" and u162 ~= "M.O.M"))))))))) then
        return;
    end;

    if not u159 and (u165[u162].Tag and (u165[u162].Dual and (u165[u162].Dual.IntroToLoop or u165[u162].Dual.SeparateAnimations))) and u156.PrimaryPart then
        for _, v in ipairs(CollectionService2:GetTagged(u165[u162].Tag)) do
            local Parent = v.Parent;
            local v175;

            if Parent then
                v175 = Parent:FindFirstChildOfClass("Humanoid");
            else
                v175 = Parent;
            end;

            if Parent and (Parent ~= u156 and (Parent.PrimaryPart and (v175 and (v175.Health > 0 and (Parent.PrimaryPart.Position - u156.PrimaryPart.Position).Magnitude <= 8)))) then
                local CFrame2 = u156.PrimaryPart.CFrame;
                local Position = Parent.PrimaryPart.Position;
                local unit = (Vector3.new(Position.X, CFrame2.p.Y, Position.Z) - CFrame2.p).unit;
                local v176 = CFrame2.LookVector:Dot(unit);
                local math_acos_ret = math.acos(v176);

                if math.deg(math_acos_ret) <= 90 then
                    u159 = Parent;
                    break;
                end;
            end;
        end;
    end;

    if u159 and u1.CircusApart(u156, u159) then
        return;
    end;

    if u162 == "Hot Tub" and u159 then
        local OctoberPairVisuals = u159:FindFirstChild("OctoberPairVisuals");

        if not OctoberPairVisuals or OctoberPairVisuals:GetAttribute("Phase") ~= "Waiting" then
            return;
        end;
    end;

    if (u162 == "Blammed" or (u162 == "Pico" or (u162 == "Philly Nice" or (u162 == "South" or (u162 == "Pillow" or (u162 == "Low" or u162 == "M.O.M")))))) and (u156:GetAttribute("CircusSpectator") or u156:GetAttribute("CircusDuel")) then
        return;
    end;

    if not (u162 ~= "Blammed" and (u162 ~= "Pico" and (u162 ~= "Philly Nice" and (u162 ~= "South" and (u162 ~= "Pillow" and (u162 ~= "Low" and u162 ~= "M.O.M"))))) or require(game.ServerScriptService.FNFSession).canPair(u156, u159)) then
        return;
    end;

    u165 = loaddef(u162, v161, u156, PlayerFromCharacter, u159, v163, function(...) -- Line: 1127
        -- upvalues: u164 (ref)
        return u164(...);
    end);

    if u165.Dual and (u165.Dual.IntroToLoop or u165.Dual.SeparateAnimations) then
        u165.PairReaderAnimation = u165.Animation;

        if u159 then
            u165.Animation = u165.AnimationTwo;
            u165.Idle = u165.IdleTwo;
        end;
    end;

    if not shared.intcheck then
        return;
    end;

    if u165.KillEmote then
        local v177 = u156:FindFirstChildOfClass("ForceField");

        if v177 and v177:GetAttribute("Emote") then
            return;
        end;
    end;

    local v178 = getindex(true)[u162];

    if u162 == "KJ Walk" or (u165.Limited or v178 and v178.Limited) then
        for _, child in ipairs(u156:GetChildren()) do
            if child:IsA("ForceField") and child:GetAttribute("Emote") then
                return;
            end;
        end;
    end;

    if u156:FindFirstChild("KillEmoteInProgress") then
        return;
    end;

    if u165.KillEmote and not u82(u156) then
        return;
    end;

    if u165.KillEmote and workspace:GetAttribute("RoyaleCustom1") then
        return;
    end;

    if u165.Limited and workspace:GetAttribute("RoyaleCustom1") then
        return;
    end;

    if (u165.KillEmote or u165.Limited) and u156:GetAttribute("CircusSpectator") then
        return;
    end;

    if (u165.Dual or (u165.Multi or u165.Limited)) and u156:GetAttribute("CircusDuel") then
        return;
    end;

    if (u165.Dual or u165.Multi) and (not u156:FindFirstChild("NoCancel") and (u156:GetAttribute("CircusSpectator") or PlayerFromCharacter and PlayerFromCharacter:GetAttribute("InCircus"))) then
        return;
    end;

    if u165.Multi and not require(script.Multi).Prepare(u165, u156, u159, u162) then
        return;
    end;

    local u179 = require(u156.CharacterHandler:FindFirstChild("AnimationPlayer") or u156.CharacterHandler:WaitForChild("AnimationPlayer"));

    u164 = function(p180) -- Line: 1190
        -- upvalues: u179 (copy), u156 (copy)
        return u179.playAnimation(u156:FindFirstChild("Humanoid"), p180);
    end;

    local v181 = 0;

    if u162 == "OK" or u162 == "And One" then
        v181 = v181 + 2;
    end;

    if u162 == "Cart Ride" then
        v181 = v181 + 1.5;
    end;

    if u162 == "Untouchable" or (u162 == "Hologram" or u162 == "Party") then
        v181 = v181 + 2;
    end;

    u156:SetAttribute("EmoteCD", tick() + v181);
    local u182 = u164(u165.Animation);
    local u183 = { u182 };
    u182.Looped = u165.Looped;
    u165.RealAnimation = u182;
    shared.cfolder({
        Name = "CancelEmote2",
        Parent = u156
    }, 0.1);
    local shared_cfolder_ret = shared.cfolder({
        Name = "DoingEmote"
    });
    shared_cfolder_ret:SetAttribute("Name", u162);
    shared_cfolder_ret:SetAttribute("FixRotation", u165.FixRotation);
    CollectionService2:AddTag(shared_cfolder_ret, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
    shared_cfolder_ret.Parent = u156;

    if u165.Tag and u162 ~= "Hot Tub" then
        CollectionService2:AddTag(shared_cfolder_ret, u165.Tag);
        CollectionService2:AddTag(shared_cfolder_ret, "interactableEmote");
    end;

    table.insert(u183, shared_cfolder_ret);
    local u184;

    if u165.Stun then
        u184 = shared.cfolder({
            Name = u165.Stun
        });

        if u165.StunAttribute then
            u184:SetAttribute("Div", u165.StunAttribute);
        end;

        u184:SetAttribute("EmoteStun", true);
        CollectionService2:AddTag(u184, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
        u184.Parent = u156;
        table.insert(u183, u184);
    else
        u184 = nil;
    end;

    if u165.CanWalk then
        local shared_cfolder_ret2 = shared.cfolder({
            Name = "CanWalk"
        });
        shared_cfolder_ret2:SetAttribute("EmoteStun", true);
        CollectionService2:AddTag(shared_cfolder_ret2, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
        shared_cfolder_ret2.Parent = u156;
        table.insert(u183, shared_cfolder_ret2);
    end;

    if u165.NoRotate then
        local shared_cfolder_ret2 = shared.cfolder({
            Name = "NoRotate"
        });
        CollectionService2:AddTag(shared_cfolder_ret2, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
        shared_cfolder_ret2.Parent = u156;
        table.insert(u183, shared_cfolder_ret2);
    end;

    if u165.HideWeapon and u156:GetAttribute("WeaponHolding") then
        local shared_cfolder_ret2 = shared.cfolder({
            Name = "GrabWeapon"
        });
        shared_cfolder_ret2:SetAttribute("inf", true);
        shared_cfolder_ret2.Parent = u156;
        local shared_cfolder_ret3 = shared.cfolder({
            Name = "HideWeapon",
            Parent = u156
        });
        CollectionService2:AddTag(shared_cfolder_ret3, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
        CollectionService2:AddTag(shared_cfolder_ret2, "emotestun" .. (u159 or (PlayerFromCharacter or u156)).Name);
        table.insert(u183, shared_cfolder_ret3);
        table.insert(u183, shared_cfolder_ret2);
    end;

    if u165.Heavy then
        table.insert(u183, shared.cfolder({
            Name = "HeavyBody",
            Parent = u156
        }));
    end;

    if u156:FindFirstChild("NoCancel") then
        u165.CantCancel = true;
    end;

    local shared_intcheck_ret = shared.intcheck(u156, u183, function(p185) -- Line: 1300
        -- upvalues: u165 (ref), u156 (copy), u162 (ref), u183 (copy)
        if p185 then
            for _, v in pairs(u183) do
                if typeof(v) == "Instance" and (v:IsA("AnimationTrack") and (v.IsPlaying and (v.Looped or v.Speed == 0))) then
                    v:Stop(v.Length > 0 and 0.1 or 0);
                end;
            end;

            return;
        end;

        if u165.EndState then
            task.defer(function() -- Line: 1304
                -- upvalues: u156 (ref), u162 (ref), u165 (ref)
                local v186 = u156:FindFirstChildOfClass("Humanoid");
                local DoingEmote = u156:FindFirstChild("DoingEmote");

                if DoingEmote then
                    DoingEmote = DoingEmote:GetAttribute("Name") == u162;
                end;

                local EndState = u165.EndState;
                local v187;

                if v186 == nil or v186.Health <= 0 then
                    v187 = false;
                else
                    v187 = u156:IsDescendantOf(workspace) and not DoingEmote;
                end;

                EndState(v187);
            end);
        end;
    end, u165.CantCancel);

    if shared_intcheck_ret.interrupted then
        return;
    end;

    endPlayOnce(u156, u183);
    table.insert(u183, shared_cfolder_ret.Destroying:Once(function() -- Line: 1323
        -- upvalues: u159 (ref), shared_intcheck_ret (copy), u156 (copy), u165 (ref)
        if u159 and not (shared_intcheck_ret.interrupted or (not u156.Parent or u159.Parent)) then
            if u165.CantCancel then
                shared_intcheck_ret();

                return;
            end;

            shared.cfolder({
                Name = "CancelEmote",
                Parent = u156
            }, 0.1);
        end;
    end));

    if u165.CantCancel then
        for i = 1, 5 do
            local AbsoluteImmortal = u156:FindFirstChild("AbsoluteImmortal");

            if not AbsoluteImmortal then
                break;
            end;

            AbsoluteImmortal:Destroy();
            local _ = i;
        end;

        local ForceField = Instance.new("ForceField");
        ForceField.Visible = false;
        ForceField.Name = "AbsoluteImmortal";
        ForceField:SetAttribute("Emote", true);
        ForceField:SetAttribute("EmoteProperty", true);
        table.insert(u183, ForceField);
        ForceField.Parent = u156;
    end;

    table.insert(u183, u156.DescendantAdded:Connect(function(u188) -- Line: 1351
        -- upvalues: u183 (copy)
        task.wait();

        if u188.Name == "EmoteSFX" and u188:IsA("Sound") then
            table.insert(u183, u188);
            local u189 = nil;
            u189 = u188:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1355
                -- upvalues: u188 (copy), u183 (ref), u189 (ref)
                if not u188.Parent then
                    table.remove(u183, table.find(u183, u188));

                    return u189:Disconnect();
                end;
            end);
            table.insert(u183, u189);
        end;
    end));

    if u162 == "Boppin" then
        local v190 = {
            smear2 = CFrame.new(
                -0.791710854,
                1.84644032,
                -0.135307789,
                0.9807778,
                -0.0889977589,
                0.173650175,
                0.0903706253,
                0.995908499,
                4.47683476e-7,
                -0.172939673,
                0.0156924464,
                0.984807432
            ),
            smear22 = CFrame.new(
                -0.745628357,
                1.85068655,
                -0.143433571,
                0.9807778,
                -0.0889977589,
                0.173650175,
                0.0903706253,
                0.995908499,
                4.47683476e-7,
                -0.172939673,
                0.0156924464,
                0.984807432
            ),
            smear23 = CFrame.new(
                -0.481506348,
                1.87502241,
                -0.190005302,
                0.98077774,
                -0.0889983475,
                0.173649952,
                0.0903712064,
                0.995908439,
                3.92749484e-7,
                -0.172939405,
                0.0156925842,
                0.984807491
            ),
            smear3 = CFrame.new(
                -1.09635735,
                2.04136896,
                -0.893452168,
                0.975248516,
                -0.220937833,
                0.00918622315,
                0.218309477,
                0.968592405,
                0.119048409,
                -0.035201937,
                -0.114095852,
                0.992848933
            ),
            smear24 = CFrame.new(
                -0.481506348,
                1.87502241,
                -0.190005302,
                0.98077774,
                -0.0889983475,
                0.173649952,
                0.0903712064,
                0.995908439,
                3.92749484e-7,
                -0.172939405,
                0.0156925842,
                0.984807491
            ),
            smear25 = CFrame.new(
                -0.481506348,
                1.87502241,
                -0.190005302,
                0.98077774,
                -0.0889983475,
                0.173649952,
                0.0903712064,
                0.995908439,
                3.92749484e-7,
                -0.172939405,
                0.0156925842,
                0.984807491
            ),
            smear32 = CFrame.new(
                -1.09635735,
                2.04136896,
                -0.893452168,
                0.975248516,
                -0.220937833,
                0.00918622315,
                0.218309477,
                0.968592405,
                0.119048409,
                -0.035201937,
                -0.114095852,
                0.992848933
            ),
            smear26 = CFrame.new(
                1.28601265,
                -10.2580585,
                -0.501669407,
                0.969846249,
                -0.171009481,
                0.173649028,
                0.173647553,
                0.984808147,
                1.73008459e-7,
                -0.171010911,
                0.030153567,
                0.984807611
            ),
            smear33 = CFrame.new(
                -1.09635735,
                2.04136896,
                -0.893452168,
                0.975248516,
                -0.220937833,
                0.00918622315,
                0.218309477,
                0.968592405,
                0.119048409,
                -0.035201937,
                -0.114095852,
                0.992848933
            ),
            smear1 = CFrame.new(
                -0.528757095,
                1.55774784,
                -1.00612593,
                0.981060326,
                -0.0858316347,
                0.173648164,
                0.087155737,
                0.99619472,
                -2.22650054e-9,
                -0.172987401,
                0.0151344342,
                0.984807789
            )
        };
        u165.Keyframes = {};

        for i, v in pairs(v190) do
            u165.Keyframes[i] = function(p191) -- Line: 1381
                -- upvalues: u2 (ref), i (copy), u183 (copy), u156 (copy), v (copy)
                local v192 = u2.Smear[string.sub(i, 1, 6)]:Clone();
                v192:SetAttribute("EmoteProperty", true);
                table.insert(u183, v192);
                local Weld = Instance.new("Weld");
                Weld.Parent = v192;
                Weld.Part0 = u156.PrimaryPart;
                Weld.Part1 = v192;
                Weld.C0 = v;
                p191[i] = v192;
                v192.Parent = u156;
            end;

            u165.Keyframes[i .. "end"] = function(p193) -- Line: 1396
                -- upvalues: i (copy)
                local v194 = p193[i];

                if v194 then
                    v194:Destroy();
                end;
            end;
        end;
    end;

    local u195 = {};
    local u196;

    if u165.IdleSoundFadeIn and u165.IdleSound then
        u196 = u86(u165.IdleSound);
        u196.Volume = 0;
        u196.Parent = u156.Torso;
        table.insert(u183, u196);
    else
        u196 = nil;
    end;

    if u165.Animation ~= 0 then
        u156:SetAttribute("SideDashDisable", true);
        u182:Play(u165.Ease);
    end;

    local u197 = false;

    if u165.KillEmote then
        if typeof(u182) ~= "Instance" then
            shared_intcheck_ret(true);

            return;
        end;

        table.insert(u183, u182.Stopped:Once(function() -- Line: 1424
            -- upvalues: u197 (ref), shared_intcheck_ret (copy)
            if not (u197 or shared_intcheck_ret.interrupted) then
                shared_intcheck_ret(true);
            end;
        end));
        task.delay(40, function() -- Line: 1429
            -- upvalues: shared_intcheck_ret (copy), u197 (ref), u182 (copy)
            if not (shared_intcheck_ret.interrupted or u197 and u182.IsPlaying) then
                shared_intcheck_ret(true);
            end;
        end);
    end;

    if u165.KillEmote then
        local v198 = u82(u156);
        local PrimaryPart = u156.PrimaryPart;
        local u199 = nil;
        local u200 = nil;
        local u201 = {};
        local u202 = nil;
        local u203 = false;
        local u204 = nil;

        local function v206(p205) -- Line: 1452
            -- upvalues: u156 (copy)
            game.ReplicatedStorage.Replication:FireAllClients({
                Effect = "Smooth Grab",
                CanBypass = true,
                NoLook = true,
                Hit = p205.hit,
                From = u156.PrimaryPart,
                Offset = p205.offset,
                Anchor = p205.anchor
            });
        end;

        local function u208(p207) -- Line: 1464
            -- upvalues: u201 (copy)
            for _, v in pairs(u201) do
                if v:IsA("Animation") then
                    v:Stop(p207.speed or 0);
                end;

                v:Destroy();
            end;
        end;

        local function u210(p209) -- Line: 1474
            -- upvalues: u199 (ref)
            if not workspace.Live:FindFirstChild((tostring(u199))) then
                return;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
            BodyVelocity.Velocity = p209.Velocity;
            BodyVelocity.Parent = u199.PrimaryPart;
            game.Debris:AddItem(BodyVelocity, p209.DeletionTime);
        end;

        local u211 = {};

        local function u213(p212) -- Line: 1486
            -- upvalues: u211 (copy), u183 (copy), u156 (copy)
            for _, v in pairs(u211) do
                v:Destroy();
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            table.insert(u183, BodyVelocity);
            table.insert(u211, BodyVelocity);
            BodyVelocity.Name = "moveme";
            BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
            BodyVelocity:SetAttribute("Speed", p212.speed or 100);
            BodyVelocity:SetAttribute("Fallout", p212.fallout or 0.95);
            BodyVelocity:SetAttribute("End", p212.endd or 5);
            BodyVelocity.Parent = u156.PrimaryPart;
            game.Debris:AddItem(BodyVelocity, p212.deletiontime or 5);
        end;

        local function u216(p214) -- Line: 1502
            local v215 = {
                Effect = "Ground Crater",
                Seed = math.random(1, 2000000000),
                start = p214.startpos,
                ["end"] = Vector3.new(0, -14, 0),
                amount = p214.amount,
                size = p214.size,
                nosound = p214.nosound
            };
            game.ReplicatedStorage.Replication:FireAllClients(v215);
        end;

        local u217 = 0;

        local function u219(p218) -- Line: 1518
            -- upvalues: u199 (ref)
            for _, child in pairs(u199:GetChildren()) do
                if child.Name == "RootAnchor" then
                    child:Destroy("");
                end;
            end;
        end;

        local u220 = nil;
        local v499 = {
            Jackpot = {
                VictimAnim = 113194941282288,
                DontCFrame = true,
                SingleTimeline = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                Startup = function(u221) -- Line: 1536, Name: Startup
                    -- upvalues: u156 (copy), u183 (copy), shared_intcheck_ret (copy), u182 (copy), u202 (ref), killRelease (ref), killWatchFlight (ref)
                    local HumanoidRootPart = u221:FindFirstChild("HumanoidRootPart");
                    local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");

                    if not (HumanoidRootPart and HumanoidRootPart2) then
                        return;
                    end;

                    HumanoidRootPart.Anchored = true;
                    u221:PivotTo(HumanoidRootPart2.CFrame);
                    local u222 = nil;
                    u222 = u221.ChildAdded:Connect(function(p223) -- Line: 1546
                        -- upvalues: u222 (ref), u221 (copy), HumanoidRootPart (copy)
                        if p223.Name == "RootAnchor" then
                            u222:Disconnect();
                            p223.Destroying:Once(function() -- Line: 1549
                                -- upvalues: u221 (ref), HumanoidRootPart (ref)
                                local Torso = u221:FindFirstChild("Torso");

                                if HumanoidRootPart.Parent then
                                    if Torso and HumanoidRootPart.Anchored then
                                        HumanoidRootPart.CFrame = Torso.CFrame;
                                    end;

                                    HumanoidRootPart.Anchored = false;
                                end;
                            end);
                        end;
                    end);
                    table.insert(u183, u222);
                    local u224 = false;
                    local u225 = nil;
                    u225 = game:GetService("RunService").PostSimulation:Connect(function() -- Line: 1563
                        -- upvalues: shared_intcheck_ret (ref), u182 (ref), u221 (copy), HumanoidRootPart (copy), u225 (ref), u202 (ref), u224 (ref), HumanoidRootPart2 (copy), killRelease (ref), u156 (ref), killWatchFlight (ref)
                        if shared_intcheck_ret.interrupted or not (u182.IsPlaying and (u221.Parent and HumanoidRootPart.Parent)) then
                            u225:Disconnect();

                            return;
                        end;

                        local TimePosition = u182.TimePosition;
                        local v226 = u202;

                        if v226 and (v226.Length > 0 and not u224) then
                            v226.Looped = false;
                            v226.Priority = Enum.AnimationPriority.Action4;

                            if TimePosition >= 3.8666666666666667 then
                                u224 = true;
                                v226:AdjustSpeed(0);
                                v226.TimePosition = 3.8666666666666667;
                                HumanoidRootPart.CFrame = HumanoidRootPart2.CFrame;
                            elseif math.abs(v226.TimePosition - TimePosition) > 0.05 then
                                v226.TimePosition = TimePosition;
                            end;
                        end;

                        if TimePosition < 4 then
                            return;
                        end;

                        local RootAnchor = u221:FindFirstChild("RootAnchor");

                        if not RootAnchor then
                            return;
                        end;

                        u225:Disconnect();
                        local CFrame2 = HumanoidRootPart2.CFrame;
                        local Unit = (CFrame2.LookVector * Vector3.new(1, 0, 1)).Unit;
                        local u227 = killRelease(u221, RootAnchor);
                        local u228 = u221;
                        local u229 = Unit * 138 + Vector3.new(0, 50, 0);
                        local u230 = CFrame2:VectorToWorldSpace(Vector3.new(-12, -5, 4));
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                        local u231 = os.clock() + 0.2;
                        local u232 = nil;
                        local u233 = "Jackpot";
                        u232 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                            -- upvalues: u228 (copy), u232 (ref), u231 (copy), u227 (copy), u229 (copy), u230 (copy), PlayerFromCharacter2 (copy), killWatchFlight (ref), u233 (copy)
                            if not u228.Parent then
                                u232:Disconnect();

                                return;
                            end;

                            if not u228:FindFirstChild("Ragdoll") and os.clock() < u231 then
                                return;
                            end;

                            u232:Disconnect();
                            local HumanoidRootPart3 = u228:FindFirstChild("HumanoidRootPart");
                            local Torso = u228:FindFirstChild("Torso");
                            local v234;

                            if HumanoidRootPart3 then
                                v234 = HumanoidRootPart3:FindFirstChild("RagdollRootWeld");
                            else
                                v234 = HumanoidRootPart3;
                            end;

                            if u227 and (v234 and (v234.Part1 == Torso and not HumanoidRootPart3.Anchored)) then
                                HumanoidRootPart3.CFrame = u227 * v234.C1 * v234.C0:Inverse();
                            end;

                            local v235 = {};

                            for _, descendant in ipairs(u228:GetDescendants()) do
                                local v236 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v236 and not v235[v236] then
                                    v235[v236] = true;
                                    v236.AssemblyLinearVelocity = u229;
                                    v236.AssemblyAngularVelocity = u230;

                                    if v236:CanSetNetworkOwnership() then
                                        v236:SetNetworkOwner(PlayerFromCharacter2 and (PlayerFromCharacter2.Parent and PlayerFromCharacter2) or nil);
                                    end;
                                end;
                            end;

                            killWatchFlight(u233, u228);
                        end);
                    end);
                    table.insert(u183, u225);
                end
            },
            Scales = {
                VictimAnim = 89416035080589,
                DontCFrame = true,
                SingleTimeline = true,
                DontRagdoll = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                Startup = function(p237) -- Line: 1605, Name: Startup
                    -- upvalues: u156 (copy), u183 (copy)
                    local HumanoidRootPart = p237:FindFirstChild("HumanoidRootPart");
                    local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");

                    if not (HumanoidRootPart and HumanoidRootPart2) then
                        return;
                    end;

                    HumanoidRootPart.Anchored = true;
                    p237:PivotTo(HumanoidRootPart2.CFrame);

                    for i, v in {
                        Arm1 = CFrame.new(-0.435, -2.1825, -1.17),
                        arm2 = CFrame.new(-1.695, -2.1825, -1.17),
                        arm3 = CFrame.new(1.995, -2.1825, -1.16),
                        arm4 = CFrame.new(0.73, -2.1825, -1.16)
                    } do
                        local Part = Instance.new("Part");
                        Part.Name = i;
                        Part.Size = Vector3.new(1, 2, 1);
                        Part.Color = Color3.new(0.592, 0, 0);
                        Part.Material = Enum.Material.Plastic;
                        Part.Anchored = false;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.Massless = true;
                        Part.CFrame = HumanoidRootPart.CFrame * v;
                        Part:SetAttribute("EmoteProperty", true);
                        local Motor6D = Instance.new("Motor6D");
                        Motor6D.Name = i;
                        Motor6D.Part0 = HumanoidRootPart;
                        Motor6D.Part1 = Part;
                        Motor6D.C0 = v;
                        Motor6D:SetAttribute("EmoteProperty", true);
                        table.insert(u183, Part);
                        table.insert(u183, Motor6D);
                        Part.Parent = p237;
                        Motor6D.Parent = HumanoidRootPart;
                    end;
                end,

                Tasks = {
                    [0] = function() -- Line: 1645
                        -- upvalues: u202 (ref)
                        if u202 then
                            u202.Looped = false;
                            u202.Priority = Enum.AnimationPriority.Action4;
                        end;
                    end,

                    [5.5] = function() -- Line: 1651
                        -- upvalues: u199 (ref)
                        for _, descendant in u199:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1;
                                descendant.CanCollide = false;
                            elseif descendant:IsA("Decal") then
                                descendant.Transparency = 1;
                            end;
                        end;

                        local HumanoidRootPart = u199:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart then
                            HumanoidRootPart.Anchored = true;
                        end;
                    end
                }
            },
            Brandish = {
                VictimAnim = 129055118758560,
                GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
                EndOffset = CFrame.new(0.286, -1.147, -1.651) * CFrame.fromEulerAnglesXYZ(-2.1664, 0.2946, -3.1148)
            },
            Diagnosis = {
                VictimAnim = 71554918780560,
                DontCFrame = true,
                SingleTimeline = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                RagdollOptions = function() -- Line: 1678, Name: RagdollOptions
                    return {
                        PreservePose = true,
                        LinearVelocity = Vector3.new(0, 0, 0),
                        AngularVelocity = Vector3.new(0, 0, 0)
                    };
                end,

                Startup = function(p238) -- Line: 1679, Name: Startup
                    -- upvalues: u182 (copy), u183 (copy), u156 (copy), shared_intcheck_ret (copy), u202 (ref)
                    local RunService = game:GetService("RunService");
                    local CinemaIronDiagnosis = script.VFX.RealAssets.CinemaIronDiagnosis;

                    local function own(p239, p240) -- Line: 1682
                        if typeof(p240) == "Instance" then
                            p240:SetAttribute("EmoteProperty", true);
                        end;

                        table.insert(p239, p240);

                        return p240;
                    end;

                    local function attach(p241, p242, p243) -- Line: 1687
                        -- upvalues: CinemaIronDiagnosis (copy)
                        local v244 = CinemaIronDiagnosis[p241];
                        local v245 = v244.Prop:Clone();

                        if typeof(v245) == "Instance" then
                            v245:SetAttribute("EmoteProperty", true);
                        end;

                        table.insert(p243, v245);
                        v245.Name = p241 .. "Props";
                        local v246 = v244.Joints:GetChildren()[1];
                        local v247 = p242[v246:GetAttribute("LimbName")].CFrame * v246:GetAttribute("SourceLimb"):Inverse();

                        for _, descendant in ipairs(v245:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CFrame = v247 * descendant.CFrame;
                                descendant.Anchored = false;
                                descendant.Massless = true;
                                descendant.CanCollide = false;
                                descendant.CanTouch = false;
                                descendant.CanQuery = false;
                            end;
                        end;

                        for _, child in ipairs(v244.Joints:GetChildren()) do
                            local v248 = child:Clone();

                            if typeof(v248) == "Instance" then
                                v248:SetAttribute("EmoteProperty", true);
                            end;

                            table.insert(p243, v248);
                            v248.Part0 = p242[v248:GetAttribute("LimbName")];
                            local Attribute = v248:GetAttribute("PartName");
                            v248.Part1 = assert(v245:FindFirstChild(Attribute, true));
                            v248.Parent = v248.Part0;
                        end;

                        v245.Parent = p242;

                        return v245;
                    end;

                    local Action4 = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    u182.Priority = Action4;
                    local Folder = Instance.new("Folder");

                    if typeof(Folder) == "Instance" then
                        Folder:SetAttribute("EmoteProperty", true);
                    end;

                    table.insert(u183, Folder);
                    Folder.Name = "ImportedComboScene";
                    Folder:SetAttribute("SceneStarted", workspace:GetServerTimeNow() - u182.TimePosition);
                    Folder:SetAttribute("EmoteName", "Diagnosis");
                    Folder.Parent = u156;
                    attach("Diagnosis", u156, u183);
                    local u249 = {};
                    local u250 = {};
                    local u251 = {};

                    for _, v in ipairs({ u156, p238 }) do
                        local Humanoid = v.Humanoid;
                        local HumanoidRootPart = v.HumanoidRootPart;
                        u249[Humanoid] = Humanoid.EvaluateStateMachine;
                        Humanoid.EvaluateStateMachine = false;
                        u250[HumanoidRootPart] = HumanoidRootPart.Anchored;
                        HumanoidRootPart.Anchored = true;

                        local function disable(p252) -- Line: 1719
                            -- upvalues: u251 (copy), v (copy), u156 (ref)
                            if not p252:IsA("BasePart") then
                                return;
                            end;

                            if not u251[p252] then
                                u251[p252] = {
                                    collide = p252.CanCollide,
                                    touch = p252.CanTouch,
                                    group = p252.CollisionGroup,
                                    actor = v == u156
                                };
                            end;

                            p252.CanCollide = false;
                            p252.CanTouch = false;
                            p252.CollisionGroup = "nocol";
                            p252.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            p252.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        end;

                        for _, descendant in ipairs(v:GetDescendants()) do
                            disable(descendant);
                        end;

                        local v253 = v.DescendantAdded:Connect(disable);

                        if typeof(v253) == "Instance" then
                            v253:SetAttribute("EmoteProperty", true);
                        end;

                        table.insert(u183, v253);
                    end;

                    local shared_cfolder_ret2 = shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u156
                    });

                    if typeof(shared_cfolder_ret2) == "Instance" then
                        shared_cfolder_ret2:SetAttribute("EmoteProperty", true);
                    end;

                    table.insert(u183, shared_cfolder_ret2);
                    local v255 = RunService.PreSimulation:Connect(function() -- Line: 1729
                        -- upvalues: shared_intcheck_ret (ref), u251 (copy), u202 (ref), u182 (ref)
                        if shared_intcheck_ret.interrupted then
                            return;
                        end;

                        for i in pairs(u251) do
                            if i.Parent then
                                i.CanCollide = false;
                            end;
                        end;

                        local v254 = u202;

                        if v254 and v254.Length > 0 then
                            local Action42 = Enum.AnimationPriority.Action4;
                            v254.Looped = false;
                            v254.Priority = Action42;
                            local math_min_ret = math.min(u182.TimePosition, v254.Length - 0.001);
                            v254:AdjustSpeed(u182.TimePosition >= v254.Length - 0.06 and 0 or u182.Speed);

                            if math.abs(v254.TimePosition - math_min_ret) > 0.04 or u182.TimePosition >= v254.Length - 0.06 then
                                v254.TimePosition = math_min_ret;
                            end;
                        end;
                    end);

                    if typeof(v255) == "Instance" then
                        v255:SetAttribute("EmoteProperty", true);
                    end;

                    table.insert(u183, v255);
                    local HumanoidRootPart = p238:FindFirstChild("HumanoidRootPart");
                    local Torso = p238:FindFirstChild("Torso");
                    local Humanoid = p238:FindFirstChild("Humanoid");
                    local u256 = false;

                    local function settleVictim() -- Line: 1745
                        -- upvalues: u256 (ref), Humanoid (copy), u249 (copy), u251 (copy), HumanoidRootPart (copy), Torso (copy)
                        if u256 then
                            return;
                        end;

                        u256 = true;

                        if Humanoid and (Humanoid.Parent and u249[Humanoid] ~= nil) then
                            Humanoid.EvaluateStateMachine = u249[Humanoid];
                        end;

                        for i, v in pairs(u251) do
                            if i.Parent and not v.actor then
                                local touch = v.touch;
                                i.CanCollide = v.collide;
                                i.CanTouch = touch;
                            end;
                        end;

                        local v257 = HumanoidRootPart and HumanoidRootPart:FindFirstChild("RootJoint");

                        if Torso and (v257 and (v257:IsA("Motor6D") and v257.Part0 == HumanoidRootPart)) then
                            local v258 = {};

                            for _, v in ipairs({ HumanoidRootPart, Torso }) do
                                for _, child in ipairs(v:GetChildren()) do
                                    if (child:IsA("JointInstance") or child:IsA("WeldConstraint")) and (child.Enabled and (child.Part0 == HumanoidRootPart or child.Part1 == HumanoidRootPart) and (child.Part0 == Torso or child.Part1 == Torso)) then
                                        child.Enabled = false;
                                        table.insert(v258, child);
                                    end;
                                end;
                            end;

                            HumanoidRootPart.CFrame = Torso.CFrame * v257.C1 * v257.C0:Inverse();
                            v257.Transform = CFrame.identity;

                            for _, v in ipairs(v258) do
                                v.Enabled = true;
                            end;
                        end;
                    end;

                    local u259 = nil;
                    u259 = p238.ChildAdded:Connect(function(p260) -- Line: 1769
                        -- upvalues: u259 (ref), settleVictim (copy)
                        if p260.Name == "RootAnchor" then
                            u259:Disconnect();
                            p260.Destroying:Once(settleVictim);
                        end;
                    end);
                    table.insert(u183, u259);
                    Folder.Destroying:Once(function() -- Line: 1776
                        -- upvalues: u249 (copy), u156 (ref), u250 (copy), u251 (copy), settleVictim (copy), HumanoidRootPart (copy)
                        for i, v in pairs(u249) do
                            if i.Parent then
                                i.EvaluateStateMachine = v;
                            end;
                        end;

                        local HumanoidRootPart2 = u156.HumanoidRootPart;

                        if HumanoidRootPart2.Parent then
                            HumanoidRootPart2.Anchored = u250[HumanoidRootPart2];
                            HumanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            HumanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        end;

                        for i, v in pairs(u251) do
                            if i.Parent and v.actor then
                                local touch = v.touch;
                                i.CanCollide = v.collide;
                                i.CanTouch = touch;
                                i.CollisionGroup = v.group;
                            end;
                        end;

                        settleVictim();
                        task.defer(function() -- Line: 1787
                            -- upvalues: HumanoidRootPart (ref), u250 (ref)
                            if HumanoidRootPart then
                                HumanoidRootPart.Anchored = u250[HumanoidRootPart];
                            end;
                        end);
                    end);
                end
            },
            Discipline = {
                VictimAnim = 79334194504405,
                VictimSfx = "rbxassetid://134415548367618",
                VictimSfxVolume = 1,
                VictimAnimStopped = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                DontCFrame = true,
                GrabOffset = CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0),
                EndOffset = CFrame.new(0.322, -0.473, -7.388) * CFrame.fromEulerAnglesXYZ(2.524, -0.1514, -3.1093),
                Tasks = {
                    [9.785] = function() -- Line: 1805
                        -- upvalues: u219 (copy), u199 (ref), u156 (copy), u208 (copy), PrimaryPart (copy)
                        u219();
                        local ForceField = Instance.new("ForceField");
                        ForceField.Visible = false;
                        ForceField.Name = "AbsoluteImmortal";
                        ForceField.Parent = u199;
                        local v261 = u156.Torso.CFrame * CFrame.new(0.322, -0.473, -7.388) * CFrame.fromEulerAnglesXYZ(2.524, -0.1514, -3.1093);
                        u208();
                        u199:SetPrimaryPartCFrame(v261);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 60 + Vector3.new(0, 15, 0);
                        BodyVelocity.MaxForce = Vector3.new(1200000, 1200000, 1200000);
                        BodyVelocity.Parent = u199.Torso;
                        game.Debris:AddItem(BodyVelocity, 0.12);
                    end
                }
            },
            Headbutt = {
                VictimAnim = 78714855766821,
                DontCFrame = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                RagdollOptions = function() -- Line: 1829, Name: RagdollOptions
                    return {
                        PreservePose = true,
                        LinearVelocity = Vector3.new(0, 0, 0),
                        AngularVelocity = Vector3.new(0, 0, 0)
                    };
                end,

                Startup = function(u262) -- Line: 1830, Name: Startup
                    -- upvalues: u182 (copy), u183 (copy), shared_intcheck_ret (copy), u156 (copy), u202 (ref)
                    u182.Priority = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    local HumanoidRootPart = u262:FindFirstChild("HumanoidRootPart");

                    if not HumanoidRootPart then
                        return;
                    end;

                    local Anchored = HumanoidRootPart.Anchored;
                    local u263 = true;
                    HumanoidRootPart.Anchored = true;
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                    local function unhold() -- Line: 1838
                        -- upvalues: u263 (ref), HumanoidRootPart (copy), Anchored (copy)
                        if not u263 then
                            return;
                        end;

                        u263 = false;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                        end;
                    end;

                    local u264 = nil;
                    u264 = u262.ChildAdded:Connect(function(p265) -- Line: 1844
                        -- upvalues: u264 (ref), unhold (copy)
                        if p265.Name == "RootAnchor" then
                            u264:Disconnect();
                            p265.Destroying:Once(unhold);
                        end;
                    end);
                    table.insert(u183, u264);
                    local u266 = nil;
                    u266 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 1852
                        -- upvalues: shared_intcheck_ret (ref), u156 (ref), u262 (copy), u182 (ref), u263 (ref), HumanoidRootPart (copy), Anchored (copy), u266 (ref), u202 (ref)
                        if shared_intcheck_ret.interrupted or not (u156.Parent and (u262.Parent and u182.IsPlaying)) then
                            if u263 then
                                u263 = false;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                end;
                            end;

                            u266:Disconnect();

                            return;
                        end;

                        local TimePosition = u182.TimePosition;
                        local v267 = u202;

                        if v267 then
                            v267.Looped = false;
                            v267.Priority = Enum.AnimationPriority.Action4;

                            if v267.Length > 0 then
                                local math_min_ret = math.min(TimePosition, v267.Length - 0.001);

                                if v267.Length - 0.05 <= TimePosition then
                                    v267:AdjustSpeed(0);
                                    v267.TimePosition = math_min_ret;

                                    return;
                                end;

                                if math.abs(v267.TimePosition - math_min_ret) > 0.06 then
                                    v267.TimePosition = math_min_ret;
                                end;
                            end;
                        end;
                    end);
                    table.insert(u183, u266);
                end
            },
            ["Heart breaker"] = {
                VictimAnim = 97313969438542,
                GrabOffset = CFrame.identity,

                Startup = function(u268) -- Line: 1877, Name: Startup
                    -- upvalues: shared_intcheck_ret (copy), u30 (ref), u182 (copy), u183 (copy), u156 (copy), u202 (ref)
                    local RunService = game:GetService("RunService");
                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "HeartBreakerSession";
                    Accessory:SetAttribute("EmoteProperty", true);
                    local u269 = {};
                    local u270 = false;
                    local u271 = false;
                    local u272 = false;
                    local u273 = nil;

                    local function connect(p274, p275) -- Line: 1885
                        -- upvalues: u269 (copy)
                        local v276 = p274:Connect(p275);
                        table.insert(u269, v276);

                        return v276;
                    end;

                    local function close() -- Line: 1890
                        -- upvalues: u270 (ref), u269 (copy), u273 (ref)
                        if u270 then
                            return;
                        end;

                        u270 = true;

                        for _, v in ipairs(u269) do
                            v:Disconnect();
                        end;

                        if u273 then
                            u273:Stop(0);
                        end;
                    end;

                    local function disappear() -- Line: 1896
                        -- upvalues: u270 (ref), u271 (ref), shared_intcheck_ret (ref), u30 (ref), u268 (copy), u182 (ref)
                        if u270 or (u271 or shared_intcheck_ret.interrupted) then
                            return;
                        end;

                        u271 = true;
                        u30(u268);

                        for _, descendant in ipairs(u268:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                            end;
                        end;

                        u268:SetAttribute("HeartBreakerDisappeared", true);
                        u268:SetAttribute("HeartBreakerDisappearTime", u182.TimePosition);
                    end;

                    Accessory.Destroying:Once(close);
                    table.insert(u183, Accessory);
                    Accessory.Parent = u156;
                    local v277 = script.VFX.RealAssets.HeartBreaker.VictimSFX:Clone();
                    v277:SetAttribute("EmoteProperty", true);
                    v277.Parent = u268:FindFirstChild("Torso") or u268.HumanoidRootPart;
                    table.insert(u183, v277);
                    v277:Play();
                    local v278 = u182.Stopped:Connect(close);
                    table.insert(u269, v278);
                    local v279 = u156.Humanoid.Died:Connect(function() -- Line: 1915
                        -- upvalues: shared_intcheck_ret (ref), close (copy)
                        shared_intcheck_ret();
                        close();
                    end);
                    table.insert(u269, v279);
                    local v285 = RunService.Heartbeat:Connect(function() -- Line: 1916
                        -- upvalues: u270 (ref), shared_intcheck_ret (ref), u156 (ref), u268 (copy), close (copy), u273 (ref), u202 (ref), disappear (copy), u269 (copy), u272 (ref), u182 (ref)
                        if u270 then
                            return;
                        end;

                        if shared_intcheck_ret.interrupted or not (u156.Parent and u268.Parent) then
                            close();

                            return;
                        end;

                        u273 = not u273 and u202;

                        if u273 then
                            u273.Looped = false;
                            u273.Priority = Enum.AnimationPriority.Action4;
                            local v280 = u273:GetMarkerReachedSignal("Disappear"):Connect(disappear);
                            table.insert(u269, v280);
                            local v282 = u273.KeyframeReached:Connect(function(p281) -- Line: 1925
                                -- upvalues: disappear (ref)
                                if p281 == "Disappear" then
                                    disappear();
                                end;
                            end);
                            table.insert(u269, v282);
                        end;

                        if not (u272 or (u182.TimePosition < 3.5 or u156.Humanoid.Health <= 0)) then
                            u272 = true;
                            local v283 = game.Players:FindFirstChild((tostring(u268:GetAttribute("Person"))));
                            local v284 = v283 and v283.Character or game.Players:GetPlayerFromCharacter(u268) and u268;

                            if v284 then
                                u156:SetAttribute("Transformed", false);
                                local ObjectValue = Instance.new("ObjectValue");
                                ObjectValue.Name = "swapavatar";
                                ObjectValue.Value = v284;
                                ObjectValue.Parent = u156;
                                game.Debris:AddItem(ObjectValue, 1);
                                u156:SetAttribute("HeartBreakerAvatarStolen", true);
                            end;
                        end;
                    end);
                    table.insert(u269, v285);
                end
            },
            ["King Kong"] = {
                VictimAnim = 131638912776492,
                DontCFrame = true,
                SingleTimeline = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                RagdollOptions = function(p286) -- Line: 1951, Name: RagdollOptions
                    -- upvalues: killRagdollOptions (ref), u156 (copy)
                    return killRagdollOptions("King Kong", u156, p286);
                end,

                Startup = function(u287) -- Line: 1952, Name: Startup
                    -- upvalues: u182 (copy), u156 (copy), u183 (copy), u31 (ref), shared_intcheck_ret (copy), killRagdollOptions (ref), killWatchFlight (ref), u202 (ref)
                    local RunService = game:GetService("RunService");
                    local Action4 = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    u182.Priority = Action4;
                    local v288 = script.VFX.RealAssets["King Kong"];
                    u182:AdjustSpeed(1);
                    local u289 = nil;

                    for _, child in ipairs(u156:GetChildren()) do
                        if child.Name:sub(1, 13) == "#EmoteHolder_" then
                            u289 = child;
                        end;
                    end;

                    local HumanoidRootPart = u287.HumanoidRootPart;
                    local Anchored = HumanoidRootPart.Anchored;
                    HumanoidRootPart.Anchored = true;
                    local u290 = false;

                    local function release() -- Line: 1966
                        -- upvalues: u290 (ref), HumanoidRootPart (copy), Anchored (copy)
                        if u290 then
                            return;
                        end;

                        u290 = true;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                        end;
                    end;

                    local u291 = nil;
                    u291 = u287.ChildAdded:Connect(function(p292) -- Line: 1972
                        -- upvalues: u291 (ref), release (copy)
                        if p292.Name == "RootAnchor" then
                            u291:Disconnect();
                            p292.Destroying:Once(release);
                        end;
                    end);
                    table.insert(u183, u291);
                    local CFrame2 = u156.HumanoidRootPart.CFrame;
                    local TimePosition = u182.TimePosition;
                    local u293 = {
                        name = "King Kong",
                        character = u156,
                        time = TimePosition,
                        origin = CFrame2,
                        release = release
                    };
                    u31[u287] = u293;
                    local Attribute = v288:GetAttribute("VictimReleaseTime");
                    local u294 = nil;
                    local u295 = nil;
                    local u296 = nil;
                    u296 = RunService.PostSimulation:Connect(function() -- Line: 1986
                        -- upvalues: u293 (copy), shared_intcheck_ret (ref), u182 (ref), u287 (copy), u296 (ref), u294 (ref), u295 (ref), Attribute (copy), HumanoidRootPart (copy), u289 (ref), killRagdollOptions (ref), u156 (ref), killWatchFlight (ref)
                        if u293.launched or (shared_intcheck_ret.interrupted or not (u182.IsPlaying and u287.Parent)) then
                            u296:Disconnect();

                            return;
                        end;

                        local Position = u287.Torso.Position;

                        if u294 and u295 < u182.TimePosition then
                            u293.motion = (Position - u294) / (u182.TimePosition - u295);
                        end;

                        u294 = Position;
                        u295 = u182.TimePosition;

                        if u182.TimePosition < Attribute then
                            return;
                        end;

                        local RootAnchor = u287:FindFirstChild("RootAnchor");

                        if not RootAnchor then
                            return;
                        end;

                        u293.launched = true;
                        local CFrame3 = u287.Torso.CFrame;
                        local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint");

                        if RootJoint and RootJoint:IsA("Motor6D") then
                            RootJoint.Enabled = false;
                        end;

                        if HumanoidRootPart.Anchored then
                            HumanoidRootPart.CFrame = CFrame3;
                        end;

                        if u289 and u289.Parent then
                            u289:SetAttribute("VictimReleaseTime", u182.TimePosition);
                        end;

                        RootAnchor:SetAttribute("ImportedEarlyRelease", true);
                        RootAnchor:Destroy();
                        local v297 = killRagdollOptions("King Kong", u156, u287);
                        v297.hit = u287;
                        v297.time = 15;
                        shared.ragdoll(v297);

                        for _, descendant in ipairs(u287:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
                            end;
                        end;

                        local u298 = u287;
                        local LinearVelocity = v297.LinearVelocity;
                        local AngularVelocity = v297.AngularVelocity;
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                        local u299 = os.clock() + 0.2;
                        local u300 = nil;
                        local u301 = "King Kong";
                        u300 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                            -- upvalues: u298 (copy), u300 (ref), u299 (copy), CFrame3 (copy), LinearVelocity (copy), AngularVelocity (copy), PlayerFromCharacter2 (copy), killWatchFlight (ref), u301 (copy)
                            if not u298.Parent then
                                u300:Disconnect();

                                return;
                            end;

                            if not u298:FindFirstChild("Ragdoll") and os.clock() < u299 then
                                return;
                            end;

                            u300:Disconnect();
                            local HumanoidRootPart2 = u298:FindFirstChild("HumanoidRootPart");
                            local Torso = u298:FindFirstChild("Torso");
                            local v302;

                            if HumanoidRootPart2 then
                                v302 = HumanoidRootPart2:FindFirstChild("RagdollRootWeld");
                            else
                                v302 = HumanoidRootPart2;
                            end;

                            if CFrame3 and (v302 and (v302.Part1 == Torso and not HumanoidRootPart2.Anchored)) then
                                HumanoidRootPart2.CFrame = CFrame3 * v302.C1 * v302.C0:Inverse();
                            end;

                            local v303 = {};

                            for _, descendant in ipairs(u298:GetDescendants()) do
                                local v304 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v304 and not v303[v304] then
                                    v303[v304] = true;
                                    v304.AssemblyLinearVelocity = LinearVelocity;
                                    v304.AssemblyAngularVelocity = AngularVelocity;

                                    if v304:CanSetNetworkOwnership() then
                                        v304:SetNetworkOwner(PlayerFromCharacter2 and (PlayerFromCharacter2.Parent and PlayerFromCharacter2) or nil);
                                    end;
                                end;
                            end;

                            killWatchFlight(u301, u298);
                        end);
                        u296:Disconnect();
                    end);
                    table.insert(u183, u296);
                    local u305 = nil;
                    u305 = RunService.PreSimulation:Connect(function() -- Line: 2017
                        -- upvalues: shared_intcheck_ret (ref), u182 (ref), u156 (ref), u287 (copy), u290 (ref), HumanoidRootPart (copy), Anchored (copy), u305 (ref), TimePosition (ref), u293 (copy), u202 (ref)
                        if shared_intcheck_ret.interrupted or not (u182.IsPlaying and (u156.Parent and u287.Parent)) then
                            if not u290 then
                                u290 = true;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                end;
                            end;

                            u305:Disconnect();

                            return;
                        end;

                        TimePosition = math.max(TimePosition, u182.TimePosition);
                        u293.time = TimePosition;
                        local v306 = u202;

                        if not (u293.launched or (not v306 or v306.Length <= 0)) then
                            local Action42 = Enum.AnimationPriority.Action4;
                            v306.Looped = false;
                            v306.Priority = Action42;
                            local math_min_ret = math.min(u182.TimePosition, v306.Length - 0.001);
                            v306:AdjustSpeed(u182.TimePosition >= v306.Length - 0.04 and 0 or u182.Speed);

                            if math.abs(v306.TimePosition - math_min_ret) > 0.03 or u182.TimePosition >= v306.Length - 0.04 then
                                v306.TimePosition = math_min_ret;
                            end;
                        end;
                    end);
                    table.insert(u183, u305);

                    if u289 then
                        u289.Destroying:Once(function() -- Line: 2034
                            -- upvalues: shared_intcheck_ret (ref), u156 (ref), u289 (ref)
                            if shared_intcheck_ret.interrupted == true and u156.Humanoid.Health > 0 then
                                u156:SetAttribute("ImportedKillCutsceneCompleted", u289.Name);
                            end;
                        end);
                    end;

                    if u289 then
                        u289.Destroying:Once(function() -- Line: 2037
                            -- upvalues: TimePosition (ref), u182 (ref), CFrame2 (copy), u156 (ref)
                            if math.max(TimePosition, u182.TimePosition) < script.VFX.RealAssets["King Kong"]:GetAttribute("PlayerLength") - 0.1 then
                                return;
                            end;

                            local Attribute2 = script.VFX.RealAssets["King Kong"]:GetAttribute("ActorEndOffset");
                            local u307 = CFrame2 * CFrame.new(Attribute2.X, 0, Attribute2.Z);
                            task.defer(function() -- Line: 2041
                                -- upvalues: u156 (ref), u307 (copy)
                                local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");

                                if HumanoidRootPart2 and (u156.Parent and u156.Humanoid.Health > 0) then
                                    HumanoidRootPart2.CFrame = u307;
                                    HumanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    HumanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                end;
                            end);
                        end);
                    end;
                end
            },
            ["Frame Shatter"] = {
                VictimAnim = 137824304281659,
                DontCFrame = true,
                CanRotate = true,
                SingleTimeline = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                RagdollOptions = function(p308) -- Line: 2058, Name: RagdollOptions
                    -- upvalues: killRagdollOptions (ref), u156 (copy)
                    return killRagdollOptions("Frame Shatter", u156, p308);
                end,

                Startup = function(u309) -- Line: 2059, Name: Startup
                    -- upvalues: u182 (copy), u156 (copy), u183 (copy), u31 (ref), shared_intcheck_ret (copy), killRagdollOptions (ref), killWatchFlight (ref), u202 (ref)
                    local RunService = game:GetService("RunService");
                    local Action4 = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    u182.Priority = Action4;
                    local v310 = script.VFX.RealAssets["Frame Shatter"];
                    u182:AdjustSpeed(1);
                    local u311 = nil;

                    for _, child in ipairs(u156:GetChildren()) do
                        if child.Name:sub(1, 13) == "#EmoteHolder_" then
                            u311 = child;
                        end;
                    end;

                    local HumanoidRootPart = u309.HumanoidRootPart;
                    local Anchored = HumanoidRootPart.Anchored;
                    HumanoidRootPart.Anchored = true;
                    local u312 = false;
                    local u313 = nil;

                    local function u317() -- Line: 2074
                        -- upvalues: u312 (ref), u156 (ref), HumanoidRootPart (copy), u313 (ref), Anchored (copy)
                        if u312 then
                            return;
                        end;

                        u312 = true;
                        local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart.Parent and (HumanoidRootPart2 and not (u313 and u313.launched)) then
                            local v314 = HumanoidRootPart2.CFrame.LookVector * Vector3.new(1, 0, 1);
                            local v315 = v314.Magnitude > 0.001 and v314.Unit or Vector3.new(0, 0, -1);
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace:FindFirstChild("Thrown") };
                            local v316 = workspace:Raycast(HumanoidRootPart2.Position, v315 * 5, RaycastParams_new_ret);
                            HumanoidRootPart.CFrame = CFrame.lookAlong(HumanoidRootPart2.Position + v315 * (v316 and math.max(v316.Distance - 1.5, 0) or 4), -v315);
                        end;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                        end;
                    end;

                    local u318 = nil;
                    u318 = u309.ChildAdded:Connect(function(p319) -- Line: 2090
                        -- upvalues: u318 (ref), u317 (copy)
                        if p319.Name == "RootAnchor" then
                            u318:Disconnect();
                            p319.Destroying:Once(u317);
                        end;
                    end);
                    table.insert(u183, u318);
                    local TimePosition = u182.TimePosition;
                    u313 = {
                        name = "Frame Shatter",
                        character = u156,
                        time = TimePosition,
                        origin = u156.HumanoidRootPart.CFrame,
                        release = u317
                    };
                    u31[u309] = u313;
                    local Attribute = v310:GetAttribute("VictimReleaseTime");
                    local u320 = nil;
                    local u321 = nil;
                    local u322 = nil;
                    u322 = RunService.PostSimulation:Connect(function() -- Line: 2104
                        -- upvalues: u313 (ref), shared_intcheck_ret (ref), u182 (ref), u309 (copy), u322 (ref), u320 (ref), u321 (ref), Attribute (copy), u156 (ref), HumanoidRootPart (copy), u311 (ref), killRagdollOptions (ref), killWatchFlight (ref)
                        if u313.launched or (shared_intcheck_ret.interrupted or not (u182.IsPlaying and u309.Parent)) then
                            u322:Disconnect();

                            return;
                        end;

                        local Position = u309.Torso.Position;

                        if u320 and u321 < u182.TimePosition then
                            u313.motion = (Position - u320) / (u182.TimePosition - u321);
                        end;

                        u320 = Position;
                        u321 = u182.TimePosition;

                        if u182.TimePosition < Attribute then
                            return;
                        end;

                        local RootAnchor = u309:FindFirstChild("RootAnchor");

                        if not RootAnchor then
                            return;
                        end;

                        u313.launched = true;
                        u313.origin = u156.HumanoidRootPart.CFrame;
                        local CFrame2 = u309.Torso.CFrame;
                        local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint");

                        if RootJoint and RootJoint:IsA("Motor6D") then
                            RootJoint.Enabled = false;
                        end;

                        if HumanoidRootPart.Anchored then
                            HumanoidRootPart.CFrame = CFrame2;
                        end;

                        if u311 and u311.Parent then
                            u311:SetAttribute("VictimReleaseTime", u182.TimePosition);
                        end;

                        RootAnchor:SetAttribute("ImportedEarlyRelease", true);
                        RootAnchor:Destroy();
                        local v323 = killRagdollOptions("Frame Shatter", u156, u309);
                        v323.hit = u309;
                        v323.time = 15;
                        shared.ragdoll(v323);

                        for _, descendant in ipairs(u309:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
                            end;
                        end;

                        local u324 = u309;
                        local LinearVelocity = v323.LinearVelocity;
                        local AngularVelocity = v323.AngularVelocity;
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                        local u325 = os.clock() + 0.2;
                        local u326 = nil;
                        local u327 = "Frame Shatter";
                        u326 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                            -- upvalues: u324 (copy), u326 (ref), u325 (copy), CFrame2 (copy), LinearVelocity (copy), AngularVelocity (copy), PlayerFromCharacter2 (copy), killWatchFlight (ref), u327 (copy)
                            if not u324.Parent then
                                u326:Disconnect();

                                return;
                            end;

                            if not u324:FindFirstChild("Ragdoll") and os.clock() < u325 then
                                return;
                            end;

                            u326:Disconnect();
                            local HumanoidRootPart2 = u324:FindFirstChild("HumanoidRootPart");
                            local Torso = u324:FindFirstChild("Torso");
                            local v328;

                            if HumanoidRootPart2 then
                                v328 = HumanoidRootPart2:FindFirstChild("RagdollRootWeld");
                            else
                                v328 = HumanoidRootPart2;
                            end;

                            if CFrame2 and (v328 and (v328.Part1 == Torso and not HumanoidRootPart2.Anchored)) then
                                HumanoidRootPart2.CFrame = CFrame2 * v328.C1 * v328.C0:Inverse();
                            end;

                            local v329 = {};

                            for _, descendant in ipairs(u324:GetDescendants()) do
                                local v330 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v330 and not v329[v330] then
                                    v329[v330] = true;
                                    v330.AssemblyLinearVelocity = LinearVelocity;
                                    v330.AssemblyAngularVelocity = AngularVelocity;

                                    if v330:CanSetNetworkOwnership() then
                                        v330:SetNetworkOwner(PlayerFromCharacter2 and (PlayerFromCharacter2.Parent and PlayerFromCharacter2) or nil);
                                    end;
                                end;
                            end;

                            killWatchFlight(u327, u324);
                        end);
                        u322:Disconnect();
                    end);
                    table.insert(u183, u322);
                    local u331 = nil;
                    u331 = RunService.PreSimulation:Connect(function() -- Line: 2136
                        -- upvalues: shared_intcheck_ret (ref), u182 (ref), u156 (ref), u309 (copy), u317 (copy), u331 (ref), TimePosition (ref), u313 (ref), HumanoidRootPart (copy), u202 (ref)
                        if shared_intcheck_ret.interrupted or not (u182.IsPlaying and (u156.Parent and u309.Parent)) then
                            u317();
                            u331:Disconnect();

                            return;
                        end;

                        TimePosition = math.max(TimePosition, u182.TimePosition);
                        u313.time = TimePosition;

                        if not u313.launched and (HumanoidRootPart.Anchored and (u309:FindFirstChild("RootAnchor") and u156:FindFirstChild("HumanoidRootPart"))) then
                            HumanoidRootPart.CFrame = u156.HumanoidRootPart.CFrame;
                        end;

                        local v332 = u202;

                        if not (u313.launched or (not v332 or v332.Length <= 0)) then
                            local Action42 = Enum.AnimationPriority.Action4;
                            v332.Looped = false;
                            v332.Priority = Action42;
                            local math_min_ret = math.min(u182.TimePosition, v332.Length - 0.001);
                            v332:AdjustSpeed(u182.TimePosition >= v332.Length - 0.04 and 0 or u182.Speed);

                            if math.abs(v332.TimePosition - math_min_ret) > 0.03 or u182.TimePosition >= v332.Length - 0.04 then
                                v332.TimePosition = math_min_ret;
                            end;
                        end;
                    end);
                    table.insert(u183, u331);

                    if u311 then
                        u311.Destroying:Once(function() -- Line: 2154
                            -- upvalues: shared_intcheck_ret (ref), u156 (ref), u311 (ref)
                            if shared_intcheck_ret.interrupted == true and u156.Humanoid.Health > 0 then
                                u156:SetAttribute("ImportedKillCutsceneCompleted", u311.Name);
                            end;
                        end);
                    end;
                end
            },
            ["Mighty Throw"] = {
                VictimAnim = 134649417893722,
                GrabOffset = CFrame.new(0, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                EndOffset = CFrame.new(
                    -1.1918764114379883,
                    17.26436424255371,
                    47.772605895996094,
                    0.8663430213928223,
                    0.3752165734767914,
                    0.329639732837677,
                    0.40832898020744324,
                    -0.15204496681690216,
                    -0.9000833034515381,
                    -0.2876060903072357,
                    0.9143822193145752,
                    -0.2849349081516266
                ),

                Startup = function(u333) -- Line: 2163, Name: Startup
                    -- upvalues: u86 (ref), u183 (copy), shared_intcheck_ret (copy), u202 (ref), u182 (copy), u156 (copy)
                    local v334 = u86({
                        SoundId = "rbxassetid://72042761000496",
                        Volume = 1,
                        Parent = u333:FindFirstChild("Torso") or u333.HumanoidRootPart
                    });
                    table.insert(u183, v334);
                    v334:Play();
                    local u335 = nil;
                    u335 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2168
                        -- upvalues: shared_intcheck_ret (ref), u333 (copy), u335 (ref), u202 (ref), u182 (ref)
                        if shared_intcheck_ret.interrupted or not u333.Parent then
                            return u335:Disconnect();
                        end;

                        if u202 and (u202.Length > 0 and u182.TimePosition >= u202.Length - 0.1) then
                            u202:AdjustSpeed(0);
                            u202.TimePosition = math.min(u182.TimePosition, u202.Length - 0.00001);
                        end;
                    end);
                    table.insert(u183, u335);
                    local RunService = game:GetService("RunService");
                    local CollectionService3 = game:GetService("CollectionService");
                    local Debris = game:GetService("Debris");
                    local Players = game:GetService("Players");
                    local u336 = {
                        ["rbxassetid://125752326711327"] = true,
                        ["rbxassetid://88800392262852"] = true,
                        ["rbxassetid://72042761000496"] = true
                    };

                    local function keepSounds(u337, p338, u339, u340, u341) -- Line: 2197
                        -- upvalues: u336 (copy), RunService (copy), Debris (copy)
                        local v342 = u337:FindFirstChild("Torso") or u337:FindFirstChild("HumanoidRootPart");
                        local u343 = {};

                        for _, v in ipairs({ u337, p338 }) do
                            for _, descendant in ipairs(v:GetDescendants()) do
                                if descendant:IsA("Sound") and u336[descendant.SoundId] then
                                    table.insert(u343, descendant);

                                    if v342 and descendant.Parent ~= v342 then
                                        descendant.Parent = v342;
                                    end;
                                end;
                            end;
                        end;

                        local u344 = nil;
                        u344 = RunService.PostSimulation:Connect(function() -- Line: 2209
                            -- upvalues: u341 (copy), u337 (copy), u344 (ref), u339 (copy), u343 (copy), u340 (copy), Debris (ref)
                            if u341.interrupted or not u337.Parent then
                                u344:Disconnect();

                                return;
                            end;

                            if u339.IsPlaying and u339.TimePosition < u339.Length - 0.15 then
                                return;
                            end;

                            u344:Disconnect();

                            for _, v in ipairs(u343) do
                                local v345 = v;

                                while table.find(u340, v345) do
                                    table.remove(u340, table.find(u340, v345));
                                end;

                                if v345.Parent then
                                    Debris:AddItem(v345, math.max(v345.TimeLength - v345.TimePosition, 0) + 0.25);
                                end;
                            end;
                        end);
                        table.insert(u340, u344);
                    end;

                    local function shake(p346) -- Line: 2221
                        -- upvalues: Players (copy)
                        for _, v in ipairs(p346) do
                            local PlayerFromCharacter2 = Players:GetPlayerFromCharacter(v);

                            if PlayerFromCharacter2 then
                                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                    Effect = "Camshake",
                                    Intensity = 10,
                                    Last = 0.35
                                });
                            end;
                        end;
                    end;

                    local function stickSword(p347, p348) -- Line: 2230
                        -- upvalues: CollectionService3 (copy), Debris (copy)
                        local Torso = p347:FindFirstChild("Torso");
                        local v349;

                        if p348 then
                            v349 = p348:FindFirstChild("Handle");
                        else
                            v349 = p348;
                        end;

                        if Torso and v349 then
                            local v350 = p348:Clone();
                            v350.Name = "MightyThrowSword";
                            v350:SetAttribute("EmoteProperty", nil);

                            for _, v in ipairs({ v350, unpack(v350:GetDescendants()) }) do
                                local v351 = v;

                                for _, v2 in ipairs(CollectionService3:GetTags(v)) do
                                    CollectionService3:RemoveTag(v351, v2);
                                end;

                                if v351:IsA("ParticleEmitter") or (v351:IsA("Trail") or (v351:IsA("Beam") or v351:IsA("Light"))) then
                                    v351.Enabled = false;
                                elseif v351:IsA("BasePart") then
                                    v351.Anchored = false;
                                    v351.CanCollide = false;
                                    v351.CanQuery = false;
                                    v351.CanTouch = false;
                                    v351.Massless = true;
                                end;
                            end;

                            local Weld = Instance.new("Weld");
                            Weld.Name = "MightyThrowPierce";
                            Weld.Part0 = Torso;
                            Weld.Part1 = v350.Handle;
                            Weld.C0 = Torso.CFrame:ToObjectSpace(v349.CFrame);
                            Weld.Parent = v350.Handle;
                            v350.Parent = p347;
                            Debris:AddItem(v350, 15);

                            return v350;
                        end;
                    end;

                    local function pin(u352, p353, p354, p355) -- Line: 2258
                        local Handle = p353.Handle;
                        local v356 = p355.Unit - p354.Normal;
                        local v357 = v356.Magnitude > 0.01 and v356.Unit or -p354.Normal;
                        local UpVector = Handle.CFrame.UpVector;
                        local v358 = UpVector:Dot(v357);

                        if math.abs(v358) > 0.95 then
                            UpVector = Handle.CFrame.RightVector;
                        end;

                        local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v357, UpVector);
                        local v359 = p354.Position + v357 * 2;
                        Handle.Anchored = true;
                        Handle.CFrame = CFrame.new(v359 - CFrame_lookAt_ret:VectorToWorldSpace(Vector3.new(-0.03, 0.02, -7.79))) * CFrame_lookAt_ret;

                        for _, descendant in ipairs(u352:GetDescendants()) do
                            if descendant:IsA("BasePart") and not descendant.Anchored then
                                descendant.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                descendant.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            end;
                        end;

                        task.delay(0.5, function() -- Line: 2274
                            -- upvalues: u352 (copy)
                            for _, descendant in ipairs(u352:GetDescendants()) do
                                if descendant:IsA("BasePart") and not descendant.Anchored then
                                    descendant.Anchored = true;
                                end;
                            end;
                        end);
                    end;

                    local function treeOf(p360, p361) -- Line: 2281
                        local Parent = p360.Parent;
                        local v362 = nil;

                        while Parent and Parent ~= p361 do
                            if Parent.Name == "Tree" then
                                if Parent:IsA("Model") then
                                    v362 = Parent;
                                end;
                            end;

                            Parent = Parent.Parent;
                        end;

                        return v362;
                    end;

                    local function crater(u363) -- Line: 2290
                        task.delay(0.15, function() -- Line: 2291
                            -- upvalues: u363 (copy)
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = u363.Position + u363.Normal * 0.1,
                                ["end"] = -u363.Normal * 14,
                                amount = 8,
                                sizemult = 1.35,
                                size = 2
                            });
                        end);
                    end;

                    local function watch(u364, u365, p366, u367) -- Line: 2297
                        -- upvalues: CollectionService3 (copy), RunService (copy), treeOf (copy), pin (copy)
                        local Torso = u364:FindFirstChild("Torso");
                        local u368;

                        if u365 then
                            u368 = u365:FindFirstChild("Handle");
                        else
                            u368 = u365;
                        end;

                        if not (Torso and u368) then
                            return;
                        end;

                        local Map = workspace:FindFirstChild("Map");
                        local u369 = { workspace:FindFirstChild("Live"), workspace:FindFirstChild("Thrown"), u364 };

                        for _, v in ipairs(CollectionService3:GetTagged("InvisibleWalls")) do
                            table.insert(u369, v);
                        end;

                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = u369;
                        RaycastParams_new_ret.RespectCanCollide = true;
                        local OverlapParams_new_ret = OverlapParams.new();
                        OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        OverlapParams_new_ret.FilterDescendantsInstances = { Map };
                        local u370 = {};

                        local function smash(p371) -- Line: 2314
                            -- upvalues: u370 (copy), u369 (copy), RaycastParams_new_ret (copy)
                            if u370[p371] then
                                return;
                            end;

                            u370[p371] = true;
                            table.insert(u369, p371);
                            RaycastParams_new_ret.FilterDescendantsInstances = u369;

                            if not p371:GetAttribute("Broken") and shared.BreakModel then
                                shared.BreakModel({
                                    Effect = "Break Model",
                                    Original = p371,
                                    Velocity = math.random(75, 100)
                                });
                            end;
                        end;

                        local os_clock_ret = os.clock();
                        local u372 = p366;
                        local Position = Torso.Position;
                        local u373 = nil;
                        u373 = RunService.Heartbeat:Connect(function(p374) -- Line: 2324
                            -- upvalues: u364 (copy), u368 (copy), os_clock_ret (copy), u373 (ref), Torso (copy), u372 (ref), RaycastParams_new_ret (copy), Position (ref), Map (copy), treeOf (ref), pin (ref), u365 (copy), u367 (copy), OverlapParams_new_ret (copy), smash (copy)
                            if not (u364.Parent and (u368.Parent and (not u368.Anchored and os.clock() - os_clock_ret <= 6))) then
                                u373:Disconnect();

                                return;
                            end;

                            local AssemblyLinearVelocity = Torso.AssemblyLinearVelocity;
                            local v375 = u372 - Vector3.new(0, 1, 0) * workspace.Gravity * p374;

                            if (AssemblyLinearVelocity - v375).Magnitude > 40 then
                                u373:Disconnect();
                                local v376 = u372.Magnitude > 1 and u372.Unit or (v375 - AssemblyLinearVelocity).Unit;
                                local u377 = workspace:Raycast(Torso.Position, (v375 - AssemblyLinearVelocity).Unit * 12, RaycastParams_new_ret) or workspace:Raycast(Position - v376 * 10, v376 * (u372.Magnitude * p374 * 2 + 20), RaycastParams_new_ret);

                                if u377 and not (Map and treeOf(u377.Instance, Map)) then
                                    pin(u364, u365, u377, u372);
                                    task.delay(0.15, function() -- Line: 2291
                                        -- upvalues: u377 (copy)
                                        game.ReplicatedStorage.Replication:FireAllClients({
                                            Effect = "Ground Crater",
                                            Seed = math.random(1, 2000000000),
                                            start = u377.Position + u377.Normal * 0.1,
                                            ["end"] = -u377.Normal * 14,
                                            amount = 8,
                                            sizemult = 1.35,
                                            size = 2
                                        });
                                    end);
                                else
                                    Torso.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                end;

                                u367();

                                return;
                            end;

                            u372 = AssemblyLinearVelocity;
                            Position = Torso.Position;

                            if AssemblyLinearVelocity.Magnitude < 2 then
                                return;
                            end;

                            Torso.AssemblyAngularVelocity = u368.CFrame.LookVector:Cross(AssemblyLinearVelocity.Unit) * 6;

                            if Map and AssemblyLinearVelocity.Magnitude > 20 then
                                local v378 = AssemblyLinearVelocity * 0.08;
                                local CFrame_lookAt_ret = CFrame.lookAt(Torso.Position + v378 / 2, Torso.Position + v378);

                                for _, v in ipairs(workspace:GetPartBoundsInBox(CFrame_lookAt_ret, Vector3.new(9, 9, v378.Magnitude + 9), OverlapParams_new_ret)) do
                                    local v379 = treeOf(v, Map);

                                    if v379 then
                                        smash(v379);
                                    end;
                                end;
                            end;

                            local v380 = AssemblyLinearVelocity * p374 * 2 + AssemblyLinearVelocity.Unit * 2;
                            local u381 = workspace:Raycast(u368.CFrame * Vector3.new(-0.03, 0.02, -7.79), v380, RaycastParams_new_ret) or workspace:Raycast(Torso.Position, v380, RaycastParams_new_ret);

                            if not u381 then
                                return;
                            end;

                            local v382 = Map and treeOf(u381.Instance, Map);

                            if v382 then
                                smash(v382);

                                return;
                            end;

                            u373:Disconnect();
                            pin(u364, u365, u381, AssemblyLinearVelocity);
                            task.delay(0.15, function() -- Line: 2291
                                -- upvalues: u381 (copy)
                                game.ReplicatedStorage.Replication:FireAllClients({
                                    Effect = "Ground Crater",
                                    Seed = math.random(1, 2000000000),
                                    start = u381.Position + u381.Normal * 0.1,
                                    ["end"] = -u381.Normal * 14,
                                    amount = 8,
                                    sizemult = 1.35,
                                    size = 2
                                });
                            end);
                            u367();
                        end);
                    end;

                    local function fly(u383, u384, u385, u386, u387) -- Line: 2367
                        -- upvalues: RunService (copy), watch (copy)
                        local u388 = os.clock() + 0.2;
                        local u389 = nil;
                        u389 = RunService.PreSimulation:Connect(function() -- Line: 2369
                            -- upvalues: u383 (copy), u389 (ref), u388 (copy), u385 (copy), u386 (copy), watch (ref), u384 (copy), u387 (copy)
                            if not u383.Parent then
                                u389:Disconnect();

                                return;
                            end;

                            if not u383:FindFirstChild("Ragdoll") and os.clock() < u388 then
                                return;
                            end;

                            u389:Disconnect();
                            local HumanoidRootPart = u383:FindFirstChild("HumanoidRootPart");
                            local Torso = u383:FindFirstChild("Torso");
                            local v390;

                            if HumanoidRootPart then
                                v390 = HumanoidRootPart:FindFirstChild("RagdollRootWeld");
                            else
                                v390 = HumanoidRootPart;
                            end;

                            if v390 and (v390.Part1 == Torso and not HumanoidRootPart.Anchored) then
                                HumanoidRootPart.CFrame = u385 * v390.C1 * v390.C0:Inverse();
                            end;

                            local v391 = {};

                            for _, descendant in ipairs(u383:GetDescendants()) do
                                local v392 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v392 and not v391[v392] then
                                    v391[v392] = true;
                                    v392.AssemblyLinearVelocity = u386;
                                    v392.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                                    if v392:CanSetNetworkOwnership() then
                                        v392:SetNetworkOwner(nil);
                                    end;
                                end;
                            end;

                            watch(u383, u384, u386, u387);
                        end);
                    end;

                    if not RunService:IsServer() then
                        return;
                    end;

                    local u393 = nil;
                    u393 = RunService.PostSimulation:Connect(function() -- Line: 2393
                        -- upvalues: shared_intcheck_ret (ref), u156 (ref), u333 (copy), u182 (ref), u393 (ref), keepSounds (copy), u183 (ref), stickSword (copy), shake (copy), RunService (copy), watch (copy)
                        if shared_intcheck_ret.interrupted or not (u156.Parent and (u333.Parent and u182.IsPlaying)) then
                            u393:Disconnect();

                            return;
                        end;

                        if u182.TimePosition < 9.4 then
                            return;
                        end;

                        local RootAnchor = u333:FindFirstChild("RootAnchor");
                        local HumanoidRootPart = u333:FindFirstChild("HumanoidRootPart");
                        local Torso = u333:FindFirstChild("Torso");

                        if not (RootAnchor and (HumanoidRootPart and Torso)) then
                            return;
                        end;

                        u393:Disconnect();
                        keepSounds(u156, u333, u182, u183, shared_intcheck_ret);
                        local v394 = u156:FindFirstChild("greatsword flamme");
                        local u395 = stickSword(u333, v394);

                        if v394 then
                            v394:Destroy();
                        end;

                        local CFrame2 = Torso.CFrame;
                        local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");
                        local v396;

                        if HumanoidRootPart2 then
                            v396 = (Torso.Position - HumanoidRootPart2.Position) * Vector3.new(1, 0, 1);
                        else
                            v396 = HumanoidRootPart2;
                        end;

                        local v397 = v396 and (v396.Magnitude > 0.1 and v396.Unit) or (HumanoidRootPart2 and -HumanoidRootPart2.CFrame.LookVector or Vector3.new(0, 0, 1));
                        local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint");

                        if RootJoint and RootJoint:IsA("Motor6D") then
                            RootJoint.Enabled = false;
                        end;

                        HumanoidRootPart.CFrame = CFrame2;
                        RootAnchor:SetAttribute("ImportedEarlyRelease", true);
                        RootAnchor:Destroy();

                        for _, descendant in ipairs(u333:GetDescendants()) do
                            if descendant:IsA("BasePart") and not (u395 and descendant:IsDescendantOf(u395)) then
                                descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
                            end;
                        end;

                        local u398 = u333;
                        local u399 = v397 * 450 + Vector3.new(0, 120, 0);

                        local function u400() -- Line: 2420
                            -- upvalues: shake (ref), u156 (ref), u333 (ref)
                            shake({ u156, u333 });
                        end;

                        local u401 = os.clock() + 0.2;
                        local u402 = nil;
                        u402 = RunService.PreSimulation:Connect(function() -- Line: 2369
                            -- upvalues: u398 (copy), u402 (ref), u401 (copy), CFrame2 (copy), u399 (copy), watch (ref), u395 (copy), u400 (copy)
                            if not u398.Parent then
                                u402:Disconnect();

                                return;
                            end;

                            if not u398:FindFirstChild("Ragdoll") and os.clock() < u401 then
                                return;
                            end;

                            u402:Disconnect();
                            local HumanoidRootPart3 = u398:FindFirstChild("HumanoidRootPart");
                            local Torso2 = u398:FindFirstChild("Torso");
                            local v403;

                            if HumanoidRootPart3 then
                                v403 = HumanoidRootPart3:FindFirstChild("RagdollRootWeld");
                            else
                                v403 = HumanoidRootPart3;
                            end;

                            if v403 and (v403.Part1 == Torso2 and not HumanoidRootPart3.Anchored) then
                                HumanoidRootPart3.CFrame = CFrame2 * v403.C1 * v403.C0:Inverse();
                            end;

                            local v404 = {};

                            for _, descendant in ipairs(u398:GetDescendants()) do
                                local v405 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v405 and not v404[v405] then
                                    v404[v405] = true;
                                    v405.AssemblyLinearVelocity = u399;
                                    v405.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                                    if v405:CanSetNetworkOwnership() then
                                        v405:SetNetworkOwner(nil);
                                    end;
                                end;
                            end;

                            watch(u398, u395, u399, u400);
                        end);
                    end);
                    table.insert(u183, u393);
                end
            },
            ["Mirage Clone"] = {
                VictimAnim = 79052559735620,
                DontCFrame = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.new(0, 0, -3.4481430053710938, -1, 0, 0, 0, 1, 0, 0, 0, -1),

                RagdollOptions = function() -- Line: 2430, Name: RagdollOptions
                    return {
                        PreservePose = true,
                        LinearVelocity = Vector3.new(0, 0, 0),
                        AngularVelocity = Vector3.new(0, 0, 0)
                    };
                end,

                Startup = function(u406) -- Line: 2431, Name: Startup
                    -- upvalues: u182 (copy), u183 (copy), u156 (copy), shared_intcheck_ret (copy), u202 (ref)
                    u182.Priority = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    local HumanoidRootPart = u406:FindFirstChild("HumanoidRootPart");

                    if not HumanoidRootPart then
                        return;
                    end;

                    local Anchored = HumanoidRootPart.Anchored;
                    local u407 = true;
                    HumanoidRootPart.Anchored = true;
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                    local function u408() -- Line: 2439
                        -- upvalues: u407 (ref), HumanoidRootPart (copy), Anchored (copy)
                        if not u407 then
                            return;
                        end;

                        u407 = false;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                        end;
                    end;

                    local u409 = nil;
                    u409 = u406.ChildAdded:Connect(function(p410) -- Line: 2445
                        -- upvalues: u409 (ref), u408 (copy)
                        if p410.Name == "RootAnchor" then
                            u409:Disconnect();
                            p410.Destroying:Once(u408);
                        end;
                    end);
                    table.insert(u183, u409);

                    local function prepareParts(p411) -- Line: 2452
                        local Descendants = p411:GetDescendants();

                        if p411:IsA("BasePart") then
                            table.insert(Descendants, p411);
                        end;

                        for _, v in ipairs(Descendants) do
                            if v:IsA("BasePart") then
                                v.Anchored = false;
                                v.CanCollide = false;
                                v.CanTouch = false;
                                v.CanQuery = false;
                                v.Massless = true;
                                v.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                v.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            elseif v:IsA("BaseScript") or v:IsA("ModuleScript") then
                                v:Destroy();
                            end;
                        end;
                    end;

                    local u422, u423 = (function() -- Line: 2466, Name: makeDecoy
                        -- upvalues: u156 (ref), prepareParts (copy), u183 (ref), u182 (ref)
                        local v412 = script.VFX.RealAssets["Mirage Clone"];
                        local v413 = {};

                        for _, descendant in ipairs(u156:GetDescendants()) do
                            if not descendant.Archivable then
                                v413[descendant] = false;
                                descendant.Archivable = true;
                            end;
                        end;

                        local Archivable = u156.Archivable;
                        u156.Archivable = true;
                        local success, result = pcall(u156.Clone, u156);
                        u156.Archivable = Archivable;

                        for i, v in pairs(v413) do
                            if i.Parent then
                                i.Archivable = v;
                            end;
                        end;

                        if not success then
                            warn("[Mirage Clone] Avatar clone: " .. tostring(result));

                            return;
                        end;

                        result.Name = "MirageDecoy";

                        for i in pairs(result:GetAttributes()) do
                            result:SetAttribute(i, nil);
                        end;

                        for _, descendant in ipairs(result:GetDescendants()) do
                            if descendant:GetAttribute("EmoteProperty") or (descendant:GetAttribute("EmoteEffect") or (descendant:IsA("BaseScript") or (descendant:IsA("ModuleScript") or (descendant:IsA("ValueBase") or (descendant:IsA("BodyMover") or (descendant:IsA("ForceField") or (descendant:IsA("Animation") or (descendant:IsA("Animator") or (descendant:IsA("Sound") or (descendant.Name == "CharacterHandler" or (descendant.Name == "RagdollRootWeld" or descendant.Name == "CharacterExtensions"))))))))))) then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in ipairs(result:GetChildren()) do
                            if (child:IsA("Folder") or child:IsA("Accessory")) and not child:FindFirstChildWhichIsA("BasePart", true) then
                                child:Destroy();
                            end;
                        end;

                        prepareParts(result);
                        local HumanoidRootPart2 = result:FindFirstChild("HumanoidRootPart");
                        local v414 = result:FindFirstChildOfClass("Humanoid");

                        if HumanoidRootPart2 and v414 then
                            result.PrimaryPart = HumanoidRootPart2;
                            HumanoidRootPart2.Anchored = true;
                            v414.BreakJointsOnDeath = false;
                            v414.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                            v414.AutoRotate = false;
                            v414.MaxHealth = 100;
                            v414.Health = 100;

                            for _, v in ipairs({ "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                                local v415 = result:FindFirstChild(v);

                                if v415 then
                                    v415.LocalTransparencyModifier = 0;
                                end;
                            end;

                            result:SetAttribute("MirageDecoy", true);
                            result:PivotTo(u156.HumanoidRootPart.CFrame * v412:GetAttribute("DecoyRootOffset"));
                            local v416 = v412.DecoyHandle:Clone();
                            v416.Name = "Handle";
                            prepareParts(v416);
                            local v417 = v412.HandleMotor:Clone();
                            v417.Name = "Handle";
                            v417.Part0 = result["Right Arm"];
                            v417.Part1 = v416;
                            v416.CFrame = v417.Part0.CFrame * v417.C0 * v417.C1:Inverse();
                            local CFrame2 = v412.DecoyHandle.CFrame;

                            for _, descendant in ipairs(v416:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CFrame = v416.CFrame * CFrame2:ToObjectSpace(descendant.CFrame);
                                end;
                            end;

                            local v418 = result["Right Arm"];
                            v416.Parent = result;
                            v417.Parent = v418;

                            for _, child in ipairs(v412.DecoyEffects:GetChildren()) do
                                local v419 = result:FindFirstChild(child.Name);

                                if v419 then
                                    for _, child2 in ipairs(child:GetChildren()) do
                                        if child2:IsA("ParticleEmitter") then
                                            local v420 = child2:Clone();
                                            v420.Enabled = false;
                                            v420:SetAttribute("MirageDecoyEffect", true);
                                            v420.Parent = v419;
                                        end;
                                    end;
                                end;
                            end;

                            for _, descendant in ipairs(result:GetDescendants()) do
                                if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                                    descendant:SetAttribute("MirageRevealTransparency", descendant.Transparency);
                                    descendant.Transparency = 1;
                                end;
                            end;

                            result:SetAttribute("EmoteProperty", true);
                            table.insert(u183, result);
                            result.Parent = workspace:FindFirstChild("Thrown") or workspace;
                            game.Debris:AddItem(result, 15);
                            local Animator = Instance.new("Animator");
                            Animator.Parent = v414;
                            local v421 = Animator:LoadAnimation(v412.DecoyAnimation);
                            v421.Priority = Enum.AnimationPriority.Action4;
                            v421.Looped = false;
                            v421:Play(0);
                            v421.TimePosition = math.min(u182.TimePosition, 5.2);
                            table.insert(u183, v421);

                            return result, v421;
                        end;

                        result:Destroy();
                    end)();
                    local v424 = nil;

                    for _, child in ipairs(u156:GetChildren()) do
                        if child.Name:sub(1, 13) == "#EmoteHolder_" then
                            v424 = child;
                        end;
                    end;

                    if v424 and u422 then
                        local ObjectValue = Instance.new("ObjectValue");
                        ObjectValue.Name = "MirageDecoy";
                        ObjectValue.Value = u422;
                        ObjectValue.Parent = v424;
                    end;

                    local u425 = nil;
                    u425 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 2565
                        -- upvalues: shared_intcheck_ret (ref), u156 (ref), u406 (copy), u182 (ref), u407 (ref), HumanoidRootPart (copy), Anchored (copy), u425 (ref), u202 (ref), u423 (copy), u422 (copy)
                        if shared_intcheck_ret.interrupted or not (u156.Parent and (u406.Parent and u182.IsPlaying)) then
                            if u407 then
                                u407 = false;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                end;
                            end;

                            u425:Disconnect();

                            return;
                        end;

                        local TimePosition = u182.TimePosition;
                        local v426 = u202;

                        if v426 then
                            v426.Looped = false;
                            v426.Priority = Enum.AnimationPriority.Action4;

                            if v426.Length > 0 then
                                local math_min_ret = math.min(TimePosition, v426.Length - 0.001);

                                if v426.Length - 0.05 <= TimePosition then
                                    v426:AdjustSpeed(0);
                                    v426.TimePosition = math_min_ret;
                                elseif math.abs(v426.TimePosition - math_min_ret) > 0.06 then
                                    v426.TimePosition = math_min_ret;
                                end;
                            end;
                        end;

                        if u423 and (u422 and (u422.Parent and u423.IsPlaying)) then
                            local math_min_ret = math.min(TimePosition, 5.2);

                            if TimePosition >= 5.1 then
                                u423:AdjustSpeed(0);
                                u423.TimePosition = math_min_ret;

                                return;
                            end;

                            u423:AdjustSpeed(u182.Speed);

                            if math.abs(u423.TimePosition - math_min_ret) > 0.06 then
                                u423.TimePosition = math_min_ret;
                            end;
                        end;
                    end);
                    table.insert(u183, u425);
                end
            },
            ["Oof Note"] = {
                VictimAnim = 82078100406951,
                GrabOffset = CFrame.new(
                    -0.00048828125,
                    0,
                    0.000064849853515625,
                    1,
                    0,
                    4.371138828673793e-8,
                    0,
                    1,
                    0,
                    -4.371138828673793e-8,
                    0,
                    1
                ),
                EndOffset = CFrame.new(
                    2.5769598484039307,
                    -0.5150115489959717,
                    -15.639402389526367,
                    -0.4388265907764435,
                    -0.707643985748291,
                    0.553779125213623,
                    -0.6945024132728577,
                    0.6581563353538513,
                    0.2906830906867981,
                    -0.5701733827590942,
                    -0.25704166293144226,
                    -0.7802771329879761
                ),

                Startup = function(u427) -- Line: 2600, Name: Startup
                    -- upvalues: u165 (ref), u204 (ref), u156 (copy), shared_intcheck_ret (copy), u202 (ref), u182 (copy), killRelease (ref), killWatchFlight (ref), u183 (copy)
                    local v428 = u165.Sounds and u165.Sounds[0];
                    local v429 = u204 and shared.p(u204);

                    if v428 and v429 then
                        v428.exclude = v428.exclude or {};
                        table.insert(v428.exclude, v429);
                    end;

                    local CFrame2 = u156.HumanoidRootPart.CFrame;
                    local u430 = false;
                    local u431 = nil;
                    u431 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2610
                        -- upvalues: shared_intcheck_ret (ref), u427 (copy), u431 (ref), u202 (ref), u182 (ref), u430 (ref), killRelease (ref), CFrame2 (copy), killWatchFlight (ref)
                        if shared_intcheck_ret.interrupted or not u427.Parent then
                            return u431:Disconnect();
                        end;

                        if u202 and (u202.Length > 0 and u182.TimePosition >= u202.Length - 0.1) then
                            u202.Looped = false;
                            u202:AdjustSpeed(0);
                            u202.TimePosition = math.min(u182.TimePosition, u202.Length - 0.00001);
                        end;

                        if u430 or u182.TimePosition < 9.983333333333333 then
                            return;
                        end;

                        u430 = true;
                        local RootAnchor = u427:FindFirstChild("RootAnchor");

                        if not (RootAnchor and u427:FindFirstChild("Torso")) then
                            return;
                        end;

                        local u432 = killRelease(u427, RootAnchor);
                        local u433 = u427;
                        local u434 = CFrame2.RightVector * 140 + Vector3.new(0, 80, 0);
                        local u435 = CFrame2:VectorToWorldSpace(Vector3.new(2, 3, 14));
                        local u436 = os.clock() + 0.2;
                        local u437 = nil;
                        local u438 = nil;
                        local u439 = nil;
                        u437 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                            -- upvalues: u433 (copy), u437 (ref), u436 (copy), u432 (copy), u434 (copy), u435 (copy), u438 (copy), killWatchFlight (ref), u439 (copy)
                            if not u433.Parent then
                                u437:Disconnect();

                                return;
                            end;

                            if not u433:FindFirstChild("Ragdoll") and os.clock() < u436 then
                                return;
                            end;

                            u437:Disconnect();
                            local HumanoidRootPart = u433:FindFirstChild("HumanoidRootPart");
                            local Torso = u433:FindFirstChild("Torso");
                            local v440;

                            if HumanoidRootPart then
                                v440 = HumanoidRootPart:FindFirstChild("RagdollRootWeld");
                            else
                                v440 = HumanoidRootPart;
                            end;

                            if u432 and (v440 and (v440.Part1 == Torso and not HumanoidRootPart.Anchored)) then
                                HumanoidRootPart.CFrame = u432 * v440.C1 * v440.C0:Inverse();
                            end;

                            local v441 = {};

                            for _, descendant in ipairs(u433:GetDescendants()) do
                                local v442 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v442 and not v441[v442] then
                                    v441[v442] = true;
                                    v442.AssemblyLinearVelocity = u434;
                                    v442.AssemblyAngularVelocity = u435;

                                    if v442:CanSetNetworkOwnership() then
                                        v442:SetNetworkOwner(u438 and (u438.Parent and u438) or nil);
                                    end;
                                end;
                            end;

                            killWatchFlight(u439, u433);
                        end);
                    end);
                    table.insert(u183, u431);
                end
            },
            Paw = {
                VictimAnim = 131173444457893,
                GrabOffset = CFrame.new(-0.01544189453125, 0, -4.524658203125) * CFrame.Angles(0, 3.141592653589793, 0),
                EndOffset = CFrame.new(-0.01544189453125, -6.463199615478516, -4.524658203125) * CFrame.Angles(0, 3.141592653589793, 0),

                Startup = function(u443) -- Line: 2631, Name: Startup
                    -- upvalues: shared_intcheck_ret (copy), u202 (ref), u182 (copy), u30 (ref), u156 (copy), u183 (copy)
                    local u444 = false;
                    local u445 = nil;
                    u445 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2634
                        -- upvalues: shared_intcheck_ret (ref), u443 (copy), u445 (ref), u202 (ref), u182 (ref), u444 (ref), u30 (ref), u156 (ref)
                        if shared_intcheck_ret.interrupted or not u443.Parent then
                            return u445:Disconnect();
                        end;

                        if u202 and (u202.Length > 0 and u182.TimePosition >= u202.Length - 0.1) then
                            local TimePosition = u182.TimePosition;
                            local math_max_ret = math.max(u202.Length - 0.016666666666666666, u182.TimePosition - 0.15);
                            local math_min_ret = math.min(TimePosition, math_max_ret);
                            u202:AdjustSpeed(0);
                            u202.TimePosition = math.min(math_min_ret, u202.Length - 0.00001);
                        end;

                        if not u444 and u182.TimePosition >= 6.9 then
                            u444 = true;
                            u30(u443);
                            local RootAnchor = u443:FindFirstChild("RootAnchor");

                            if RootAnchor then
                                RootAnchor:SetAttribute("UltimateBypass", u156.PrimaryPart.CFrame * CFrame.new(-0.01544189453125, -1.1882829666137695, -4.524658203125) * CFrame.Angles(0, 3.141592653589793, 0));
                            end;
                        end;
                    end);
                    table.insert(u183, u445);
                end
            },
            Portal = {
                VictimAnim = 128167825677945,
                DontRagdoll = false,
                DontCFrame = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.new(0, 0, -5.391402721405029, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                EndOffset = CFrame.new(
                    -0.6493709087371826,
                    0.9254202842712402,
                    9.604412078857422,
                    -0.6140705943107605,
                    0.3138156831264496,
                    0.7241802215576172,
                    0.5048983097076416,
                    -0.5490460991859436,
                    0.6660528182983398,
                    0.606626033782959,
                    0.7746407389640808,
                    0.1787080019712448
                ),

                RagdollOptions = function(p446) -- Line: 2660, Name: RagdollOptions
                    -- upvalues: shared_intcheck_ret (copy), u156 (copy)
                    local v447 = not shared_intcheck_ret.interrupted;
                    local v448 = u156:FindFirstChild("Torso") or u156.PrimaryPart;
                    local Torso = p446:FindFirstChild("Torso");
                    local PrimaryPart2 = u156.PrimaryPart;

                    if Torso then
                        if v448 then
                            v448 = (Torso.Position - v448.Position) * Vector3.new(1, 0, 1);
                        end;
                    else
                        v448 = Torso;
                    end;

                    return {
                        PreservePose = true,
                        LinearVelocity = v447 and (v448 and (v448.Magnitude > 0.1 and v448.Unit) or -PrimaryPart2.CFrame.LookVector) * 140 + Vector3.new(0, 80, 0) or Vector3.new(0, 0, 0),
                        AngularVelocity = v447 and PrimaryPart2.CFrame:VectorToWorldSpace(Vector3.new(-12, 3, 2)) or Vector3.new(0, 0, 0)
                    };
                end,

                Startup = function(u449) -- Line: 2673, Name: Startup
                    -- upvalues: u183 (copy), shared_intcheck_ret (copy), u156 (copy), u182 (copy), u202 (ref), killWatchFlight (ref)
                    local RunService = game:GetService("RunService");
                    local u450 = {
                        Player = {
                            {
                                Time = 2.7333333492279053,
                                Poses = {
                                    ["Left Leg"] = CFrame.new(
                                        -0.33433854579925537,
                                        1.3845224380493164,
                                        0.21039101481437683,
                                        0.8835437297821045,
                                        -0.05153755098581314,
                                        0.46550413966178894,
                                        -0.13999564945697784,
                                        0.9194225072860718,
                                        0.36750882863998413,
                                        -0.4469356834888458,
                                        -0.38987886905670166,
                                        0.8051355481147766
                                    ),
                                    ["Right Arm"] = CFrame.new(
                                        -0.36487245559692383,
                                        -0.49721938371658325,
                                        0.4543758034706116,
                                        0.6270952224731445,
                                        0.6596859097480774,
                                        -0.4142051935195923,
                                        0.3108249306678772,
                                        0.27566152811050415,
                                        0.9096142053604126,
                                        0.7142402529716492,
                                        -0.6991601586341858,
                                        -0.03218081593513489
                                    ),
                                    ["Left Arm"] = CFrame.new(
                                        -0.010773837566375732,
                                        0.09973099827766418,
                                        -0.10891592502593994,
                                        0.5436345338821411,
                                        -0.29191458225250244,
                                        0.786922812461853,
                                        -0.8365991115570068,
                                        -0.2639213800430298,
                                        0.4800494313240051,
                                        0.06755253672599792,
                                        -0.9193105697631836,
                                        -0.38769179582595825
                                    ),
                                    Torso = CFrame.new(
                                        0.03958725929260254,
                                        3.407604694366455,
                                        -1.0587918758392334,
                                        -0.5105658769607544,
                                        0.18363544344902039,
                                        -0.8400002717971802,
                                        -0.2895078659057617,
                                        -0.9566006660461426,
                                        -0.033158570528030396,
                                        -0.8096340298652649,
                                        0.22625714540481567,
                                        0.5415717363357544
                                    ),
                                    Head = CFrame.new(
                                        -2.9802322387695312e-8,
                                        1.1920928955078125e-7,
                                        -2.9802322387695312e-8,
                                        0.7740305066108704,
                                        0.15354889631271362,
                                        -0.6142468452453613,
                                        -0.3781944215297699,
                                        0.8901846408843994,
                                        -0.2540462911128998,
                                        0.507784903049469,
                                        0.42894452810287476,
                                        0.7471016049385071
                                    ),
                                    ["Right Leg"] = CFrame.new(
                                        0.5401941537857056,
                                        1.30923330783844,
                                        0.14334750175476074,
                                        0.7662394642829895,
                                        -0.6414564847946167,
                                        0.03755901753902435,
                                        -0.21292957663536072,
                                        -0.19833225011825562,
                                        0.9567258954048157,
                                        -0.6062490940093994,
                                        -0.741078794002533,
                                        -0.28855520486831665
                                    )
                                }
                            },
                            {
                                Time = 2.7666666507720947,
                                Poses = {
                                    Torso = CFrame.new(
                                        0.35760629177093506,
                                        1.7509678602218628,
                                        -0.6669608354568481,
                                        -0.5105658769607544,
                                        0.18363544344902039,
                                        -0.8400002717971802,
                                        -0.2895078659057617,
                                        -0.9566006660461426,
                                        -0.033158570528030396,
                                        -0.8096340298652649,
                                        0.22625714540481567,
                                        0.5415717363357544
                                    )
                                }
                            },
                            {
                                Time = 2.799999952316284,
                                Poses = {
                                    Torso = CFrame.new(
                                        0.223771870136261,
                                        2.448143243789673,
                                        -0.8318581581115723,
                                        -0.5105658769607544,
                                        0.18363544344902039,
                                        -0.8400002717971802,
                                        -0.2895078659057617,
                                        -0.9566006660461426,
                                        -0.033158570528030396,
                                        -0.8096340298652649,
                                        0.22625714540481567,
                                        0.5415717363357544
                                    )
                                }
                            },
                            {
                                Time = 2.8499999046325684,
                                Poses = {
                                    Torso = CFrame.new(
                                        0.27132564783096313,
                                        2.2004241943359375,
                                        -0.7732671499252319,
                                        -0.5105658769607544,
                                        0.18363544344902039,
                                        -0.8400002717971802,
                                        -0.2895078659057617,
                                        -0.9566006660461426,
                                        -0.033158570528030396,
                                        -0.8096340298652649,
                                        0.22625714540481567,
                                        0.5415717363357544
                                    )
                                }
                            },
                            {
                                Time = 2.9166667461395264,
                                Poses = {
                                    Torso = CFrame.new(
                                        0.2554156184196472,
                                        2.2833032608032227,
                                        -0.7928699254989624,
                                        -0.5105658769607544,
                                        0.18363544344902039,
                                        -0.8400002717971802,
                                        -0.2895078659057617,
                                        -0.9566006660461426,
                                        -0.033158570528030396,
                                        -0.8096340298652649,
                                        0.22625714540481567,
                                        0.5415717363357544
                                    )
                                }
                            }
                        },
                        Victim = {
                            {
                                Time = 2.7333333492279053,
                                Poses = {
                                    ["Left Leg"] = CFrame.new(
                                        0.22166886925697327,
                                        0.6664618849754333,
                                        0.07425296306610107,
                                        0.883142352104187,
                                        -0.4681740701198578,
                                        0.02953338623046875,
                                        0.19301211833953857,
                                        0.4200270473957062,
                                        0.8867487907409668,
                                        -0.42755746841430664,
                                        -0.7774251699447632,
                                        0.46130695939064026
                                    ),
                                    ["Right Arm"] = CFrame.new(
                                        1.1738371849060059,
                                        0.10084259510040283,
                                        0.6309839487075806,
                                        -0.3255023956298828,
                                        -0.6238712072372437,
                                        -0.710516095161438,
                                        -0.8323066234588623,
                                        -0.16752657294273376,
                                        0.5283945202827454,
                                        -0.44868022203445435,
                                        0.7633607387542725,
                                        -0.4647219181060791
                                    ),
                                    Head = CFrame.new(
                                        4.470348358154297e-8,
                                        5.21540641784668e-8,
                                        -5.960464477539063e-8,
                                        0.6477466821670532,
                                        -0.6234341263771057,
                                        0.4378974139690399,
                                        0.6351354718208313,
                                        0.7593216896057129,
                                        0.14154040813446045,
                                        -0.4207460582256317,
                                        0.1864418387413025,
                                        0.887813150882721
                                    ),
                                    Torso = CFrame.new(
                                        -0.497006893157959,
                                        -10.95849609375,
                                        1.73685622215271,
                                        -0.2755475640296936,
                                        0.950188398361206,
                                        -0.14565560221672058,
                                        0.8671504855155945,
                                        0.18029937148094177,
                                        -0.46426519751548767,
                                        -0.4148777723312378,
                                        -0.2542327046394348,
                                        -0.8736375570297241
                                    ),
                                    ["Left Arm"] = CFrame.new(
                                        -1.1573389768600464,
                                        -0.5534561276435852,
                                        0.22191260755062103,
                                        0.28114157915115356,
                                        0.7548065185546875,
                                        0.5926440358161926,
                                        0.33194470405578613,
                                        -0.655919075012207,
                                        0.6779252290725708,
                                        0.9004290699958801,
                                        0.006132304668426514,
                                        -0.4349600374698639
                                    ),
                                    ["Right Leg"] = CFrame.new(
                                        0.8734674453735352,
                                        -0.08936995267868042,
                                        -0.1850305199623108,
                                        0.4207879900932312,
                                        -0.13071227073669434,
                                        0.8976927995681763,
                                        0.5045128464698792,
                                        0.8561321496963501,
                                        -0.11182665824890137,
                                        -0.7539259195327759,
                                        0.4999527633190155,
                                        0.42619580030441284
                                    )
                                }
                            },
                            {
                                Time = 2.7666666507720947,
                                Poses = {
                                    Torso = CFrame.new(
                                        -0.8192863464355469,
                                        -9.398406028747559,
                                        2.229731559753418,
                                        -0.2755475640296936,
                                        0.950188398361206,
                                        -0.14565560221672058,
                                        0.8671504855155945,
                                        0.18029937148094177,
                                        -0.46426519751548767,
                                        -0.4148777723312378,
                                        -0.2542327046394348,
                                        -0.8736375570297241
                                    )
                                }
                            },
                            {
                                Time = 2.799999952316284,
                                Poses = {
                                    Torso = CFrame.new(
                                        -0.7095053195953369,
                                        -10.084633827209473,
                                        2.153369188308716,
                                        -0.2755475640296936,
                                        0.950188398361206,
                                        -0.14565560221672058,
                                        0.8671504855155945,
                                        0.18029937148094177,
                                        -0.46426519751548767,
                                        -0.4148777723312378,
                                        -0.2542327046394348,
                                        -0.8736375570297241
                                    )
                                }
                            },
                            {
                                Time = 2.8499999046325684,
                                Poses = {
                                    Torso = CFrame.new(
                                        -0.7385773658752441,
                                        -9.90278434753418,
                                        2.1736791133880615,
                                        -0.2755475640296936,
                                        0.950188398361206,
                                        -0.14565560221672058,
                                        0.8671504855155945,
                                        0.18029937148094177,
                                        -0.46426519751548767,
                                        -0.4148777723312378,
                                        -0.2542327046394348,
                                        -0.8736375570297241
                                    )
                                }
                            },
                            {
                                Time = 2.9166667461395264,
                                Poses = {
                                    Torso = CFrame.new(
                                        -0.7284104824066162,
                                        -9.959641456604004,
                                        2.1713552474975586,
                                        -0.2755475640296936,
                                        0.950188398361206,
                                        -0.14565560221672058,
                                        0.8671504855155945,
                                        0.18029937148094177,
                                        -0.46426519751548767,
                                        -0.4148777723312378,
                                        -0.2542327046394348,
                                        -0.8736375570297241
                                    )
                                }
                            }
                        }
                    };

                    local function applyKickHold(p451, p452, p453) -- Line: 2722
                        -- upvalues: u450 (copy)
                        if p453 < 2.7333333333333334 or (p453 >= 3.3333333333333335 or (not p451.Parent or p451:FindFirstChild("Ragdoll"))) then
                            return;
                        end;

                        local v454 = {};

                        for _, v in ipairs(u450[p452]) do
                            if v.Time > p453 + 1e-6 then
                                break;
                            end;

                            for i, v2 in pairs(v.Poses) do
                                v454[i] = v2;
                            end;
                        end;

                        for _, descendant in ipairs(p451:GetDescendants()) do
                            if descendant:IsA("Motor6D") and (descendant.Enabled and descendant.Part1) then
                                local v455 = v454[descendant.Part1.Name];

                                if v455 then
                                    descendant.Transform = v455;
                                end;
                            end;
                        end;
                    end;

                    local HumanoidRootPart = u449:FindFirstChild("HumanoidRootPart");

                    if not HumanoidRootPart then
                        return;
                    end;

                    if not u449:FindFirstChild("Ragdoll") then
                        local RagdollRootWeld = HumanoidRootPart:FindFirstChild("RagdollRootWeld");

                        if RagdollRootWeld then
                            RagdollRootWeld:Destroy();
                        end;

                        local Head = u449:FindFirstChild("Head");

                        for _, v in ipairs(Head and Head:GetChildren() or {}) do
                            if v:IsA("Weld") and v:GetAttribute("RagWeld") then
                                v:Destroy();
                            end;
                        end;
                    end;

                    local Anchored = HumanoidRootPart.Anchored;
                    local u456 = true;
                    HumanoidRootPart.Anchored = true;
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                    local function u457() -- Line: 2751
                        -- upvalues: u456 (ref), HumanoidRootPart (copy), Anchored (copy)
                        if not u456 then
                            return;
                        end;

                        u456 = false;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        end;
                    end;

                    local u458 = nil;
                    u458 = u449.ChildAdded:Connect(function(p459) -- Line: 2760
                        -- upvalues: u458 (ref), u457 (copy)
                        if p459.Name ~= "RootAnchor" then
                            return;
                        end;

                        u458:Disconnect();
                        p459.Destroying:Once(u457);
                    end);
                    table.insert(u183, u458);
                    local u460 = nil;
                    local u461 = nil;
                    local u462 = nil;
                    u460 = RunService.PreSimulation:Connect(function() -- Line: 2767
                        -- upvalues: u462 (ref), shared_intcheck_ret (ref), u156 (ref), u449 (copy), u182 (ref), u456 (ref), HumanoidRootPart (copy), Anchored (copy), u460 (ref), u202 (ref), u461 (ref), applyKickHold (copy), killWatchFlight (ref)
                        if u462 or (shared_intcheck_ret.interrupted or not (u156.Parent and (u449.Parent and u182.IsPlaying))) then
                            if u456 then
                                u456 = false;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                end;
                            end;

                            u460:Disconnect();

                            return;
                        end;

                        local v463 = u202;

                        if not v463 then
                            return;
                        end;

                        if not u461 then
                            u461 = true;
                            v463.Looped = false;
                            v463.Priority = Enum.AnimationPriority.Action4;
                        end;

                        if v463.IsPlaying and (v463.Length > 0 and v463.TimePosition >= v463.Length - 0.05) then
                            v463:AdjustSpeed(0);
                            v463.TimePosition = math.max(0, v463.Length - 0.001);
                        end;

                        applyKickHold(u156, "Player", u182.TimePosition);
                        applyKickHold(u449, "Victim", u182.TimePosition);

                        if u182.TimePosition >= 3.3333333333333335 then
                            local RootAnchor = u449:FindFirstChild("RootAnchor");

                            if not RootAnchor then
                                return;
                            end;

                            u462 = true;
                            u460:Disconnect();

                            if u456 then
                                u456 = false;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                end;
                            end;

                            local v464 = u156:FindFirstChild("Torso") or u156.PrimaryPart;
                            local Torso = u449:FindFirstChild("Torso");

                            if Torso then
                                if v464 then
                                    v464 = (Torso.Position - v464.Position) * Vector3.new(1, 0, 1);
                                end;
                            else
                                v464 = Torso;
                            end;

                            local v465 = {
                                LinearVelocity = (v464 and (v464.Magnitude > 0.1 and v464.Unit) or -u156.PrimaryPart.CFrame.LookVector) * 140 + Vector3.new(0, 80, 0),
                                AngularVelocity = u156.PrimaryPart.CFrame:VectorToWorldSpace(Vector3.new(-12, 3, 2))
                            };
                            local u466 = u449:FindFirstChild("Torso") and u449.Torso.CFrame;
                            RootAnchor:Destroy();
                            local u467 = u449;
                            local LinearVelocity = v465.LinearVelocity;
                            local AngularVelocity = v465.AngularVelocity;
                            local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                            local u468 = os.clock() + 0.2;
                            local u469 = nil;
                            local u470 = nil;
                            u469 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                                -- upvalues: u467 (copy), u469 (ref), u468 (copy), u466 (copy), LinearVelocity (copy), AngularVelocity (copy), PlayerFromCharacter2 (copy), killWatchFlight (ref), u470 (copy)
                                if not u467.Parent then
                                    u469:Disconnect();

                                    return;
                                end;

                                if not u467:FindFirstChild("Ragdoll") and os.clock() < u468 then
                                    return;
                                end;

                                u469:Disconnect();
                                local HumanoidRootPart2 = u467:FindFirstChild("HumanoidRootPart");
                                local Torso2 = u467:FindFirstChild("Torso");
                                local v471;

                                if HumanoidRootPart2 then
                                    v471 = HumanoidRootPart2:FindFirstChild("RagdollRootWeld");
                                else
                                    v471 = HumanoidRootPart2;
                                end;

                                if u466 and (v471 and (v471.Part1 == Torso2 and not HumanoidRootPart2.Anchored)) then
                                    HumanoidRootPart2.CFrame = u466 * v471.C1 * v471.C0:Inverse();
                                end;

                                local v472 = {};

                                for _, descendant in ipairs(u467:GetDescendants()) do
                                    local v473 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                    if v473 and not v472[v473] then
                                        v472[v473] = true;
                                        v473.AssemblyLinearVelocity = LinearVelocity;
                                        v473.AssemblyAngularVelocity = AngularVelocity;

                                        if v473:CanSetNetworkOwnership() then
                                            v473:SetNetworkOwner(PlayerFromCharacter2 and (PlayerFromCharacter2.Parent and PlayerFromCharacter2) or nil);
                                        end;
                                    end;
                                end;

                                killWatchFlight(u470, u467);
                            end);
                        end;
                    end);
                    table.insert(u183, u460);
                end
            },
            ["Power Surge"] = {
                VictimAnim = 110485232555378,
                GrabOffset = CFrame.identity,
                Tasks = { function() -- Line: 2808
                        -- upvalues: u202 (ref), shared_intcheck_ret (copy), u183 (copy)
                        local u474 = u202;

                        if not u474 or shared_intcheck_ret.interrupted then
                            return;
                        end;

                        u474.Looped = false;
                        u474.Priority = Enum.AnimationPriority.Action4;
                        local u475 = nil;
                        u475 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2816
                            -- upvalues: shared_intcheck_ret (ref), u474 (copy), u475 (ref)
                            if shared_intcheck_ret.interrupted or not u474.IsPlaying then
                                u475:Disconnect();

                                return;
                            end;

                            if u474.Length > 0 and u474.TimePosition >= u474.Length - 0.1 then
                                u474:AdjustSpeed(0);
                                u474.TimePosition = math.max(0, u474.Length - 0.001);
                                u475:Disconnect();
                            end;
                        end);
                        table.insert(u183, u475);
                    end },
                EndOffset = CFrame.new(
                    0.8499854,
                    -2.0498867,
                    -1.089889,
                    0.871459,
                    0.4229697,
                    -0.2483054,
                    -0.4564871,
                    0.8846204,
                    -0.095214,
                    0.1793834,
                    0.1963234,
                    0.9639907
                )
            },
            ["Sky High Kick"] = {
                VictimAnim = 87707022370230,
                DontCFrame = true,
                SingleTimeline = true,
                DontStopVicAnimationOnAnchorDeletion = true,
                GrabOffset = CFrame.identity,

                RagdollOptions = function(p476) -- Line: 2841, Name: RagdollOptions
                    -- upvalues: killRagdollOptions (ref), u156 (copy)
                    return killRagdollOptions("Sky High Kick", u156, p476);
                end,

                Startup = function(u477) -- Line: 2842, Name: Startup
                    -- upvalues: u182 (copy), u156 (copy), u183 (copy), u31 (ref), shared_intcheck_ret (copy), killRagdollOptions (ref), killWatchFlight (ref), u202 (ref)
                    local RunService = game:GetService("RunService");
                    local Action4 = Enum.AnimationPriority.Action4;
                    u182.Looped = false;
                    u182.Priority = Action4;
                    local v478 = script.VFX.RealAssets["Sky High Kick"];
                    u182:AdjustSpeed(1);
                    local u479 = nil;

                    for _, child in ipairs(u156:GetChildren()) do
                        if child.Name:sub(1, 13) == "#EmoteHolder_" then
                            u479 = child;
                        end;
                    end;

                    local HumanoidRootPart = u477.HumanoidRootPart;
                    local Anchored = HumanoidRootPart.Anchored;
                    HumanoidRootPart.Anchored = true;
                    local u480 = false;

                    local function u481() -- Line: 2856
                        -- upvalues: u480 (ref), HumanoidRootPart (copy), Anchored (copy)
                        if u480 then
                            return;
                        end;

                        u480 = true;

                        if HumanoidRootPart.Parent then
                            HumanoidRootPart.Anchored = Anchored;
                        end;
                    end;

                    local u482 = nil;
                    u482 = u477.ChildAdded:Connect(function(p483) -- Line: 2862
                        -- upvalues: u482 (ref), u481 (copy)
                        if p483.Name == "RootAnchor" then
                            u482:Disconnect();
                            p483.Destroying:Once(u481);
                        end;
                    end);
                    table.insert(u183, u482);
                    local CFrame2 = u156.HumanoidRootPart.CFrame;
                    local TimePosition = u182.TimePosition;
                    local u484 = {
                        name = "Sky High Kick",
                        character = u156,
                        time = TimePosition,
                        origin = CFrame2,
                        release = u481
                    };
                    u31[u477] = u484;
                    local Attribute = v478:GetAttribute("VictimReleaseTime");
                    local u485 = nil;
                    local u486 = nil;
                    local u487 = nil;
                    u487 = RunService.PostSimulation:Connect(function() -- Line: 2876
                        -- upvalues: u484 (copy), shared_intcheck_ret (ref), u182 (ref), u477 (copy), u487 (ref), u485 (ref), u486 (ref), Attribute (copy), HumanoidRootPart (copy), u479 (ref), killRagdollOptions (ref), u156 (ref), killWatchFlight (ref)
                        if u484.launched or (shared_intcheck_ret.interrupted or not (u182.IsPlaying and u477.Parent)) then
                            u487:Disconnect();

                            return;
                        end;

                        local Position = u477.Torso.Position;

                        if u485 and u486 < u182.TimePosition then
                            u484.motion = (Position - u485) / (u182.TimePosition - u486);
                        end;

                        u485 = Position;
                        u486 = u182.TimePosition;

                        if u182.TimePosition < Attribute then
                            return;
                        end;

                        local RootAnchor = u477:FindFirstChild("RootAnchor");

                        if not RootAnchor then
                            return;
                        end;

                        u484.launched = true;
                        local CFrame3 = u477.Torso.CFrame;
                        local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint");

                        if RootJoint and RootJoint:IsA("Motor6D") then
                            RootJoint.Enabled = false;
                        end;

                        if HumanoidRootPart.Anchored then
                            HumanoidRootPart.CFrame = CFrame3;
                        end;

                        if u479 and u479.Parent then
                            u479:SetAttribute("VictimReleaseTime", u182.TimePosition);
                        end;

                        RootAnchor:SetAttribute("ImportedEarlyRelease", true);
                        RootAnchor:Destroy();
                        local v488 = killRagdollOptions("Sky High Kick", u156, u477);
                        v488.hit = u477;
                        v488.time = 15;
                        shared.ragdoll(v488);

                        for _, descendant in ipairs(u477:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
                            end;
                        end;

                        local u489 = u477;
                        local LinearVelocity = v488.LinearVelocity;
                        local AngularVelocity = v488.AngularVelocity;
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                        local u490 = os.clock() + 0.2;
                        local u491 = nil;
                        local u492 = "Sky High Kick";
                        u491 = game:GetService("RunService").PreSimulation:Connect(function() -- Line: 253
                            -- upvalues: u489 (copy), u491 (ref), u490 (copy), CFrame3 (copy), LinearVelocity (copy), AngularVelocity (copy), PlayerFromCharacter2 (copy), killWatchFlight (ref), u492 (copy)
                            if not u489.Parent then
                                u491:Disconnect();

                                return;
                            end;

                            if not u489:FindFirstChild("Ragdoll") and os.clock() < u490 then
                                return;
                            end;

                            u491:Disconnect();
                            local HumanoidRootPart2 = u489:FindFirstChild("HumanoidRootPart");
                            local Torso = u489:FindFirstChild("Torso");
                            local v493;

                            if HumanoidRootPart2 then
                                v493 = HumanoidRootPart2:FindFirstChild("RagdollRootWeld");
                            else
                                v493 = HumanoidRootPart2;
                            end;

                            if CFrame3 and (v493 and (v493.Part1 == Torso and not HumanoidRootPart2.Anchored)) then
                                HumanoidRootPart2.CFrame = CFrame3 * v493.C1 * v493.C0:Inverse();
                            end;

                            local v494 = {};

                            for _, descendant in ipairs(u489:GetDescendants()) do
                                local v495 = descendant:IsA("BasePart") and not descendant.Anchored and descendant.AssemblyRootPart;

                                if v495 and not v494[v495] then
                                    v494[v495] = true;
                                    v495.AssemblyLinearVelocity = LinearVelocity;
                                    v495.AssemblyAngularVelocity = AngularVelocity;

                                    if v495:CanSetNetworkOwnership() then
                                        v495:SetNetworkOwner(PlayerFromCharacter2 and (PlayerFromCharacter2.Parent and PlayerFromCharacter2) or nil);
                                    end;
                                end;
                            end;

                            killWatchFlight(u492, u489);
                        end);
                        u487:Disconnect();
                    end);
                    table.insert(u183, u487);
                    local u496 = nil;
                    u496 = RunService.PreSimulation:Connect(function() -- Line: 2907
                        -- upvalues: shared_intcheck_ret (ref), u182 (ref), u156 (ref), u477 (copy), u480 (ref), HumanoidRootPart (copy), Anchored (copy), u496 (ref), TimePosition (ref), u484 (copy), u202 (ref)
                        if shared_intcheck_ret.interrupted or not (u182.IsPlaying and (u156.Parent and u477.Parent)) then
                            if not u480 then
                                u480 = true;

                                if HumanoidRootPart.Parent then
                                    HumanoidRootPart.Anchored = Anchored;
                                end;
                            end;

                            u496:Disconnect();

                            return;
                        end;

                        TimePosition = math.max(TimePosition, u182.TimePosition);
                        u484.time = TimePosition;
                        local v497 = u202;

                        if not (u484.launched or (not v497 or v497.Length <= 0)) then
                            local Action42 = Enum.AnimationPriority.Action4;
                            v497.Looped = false;
                            v497.Priority = Action42;
                            local math_min_ret = math.min(u182.TimePosition, v497.Length - 0.001);
                            v497:AdjustSpeed(u182.TimePosition >= v497.Length - 0.04 and 0 or u182.Speed);

                            if math.abs(v497.TimePosition - math_min_ret) > 0.03 or u182.TimePosition >= v497.Length - 0.04 then
                                v497.TimePosition = math_min_ret;
                            end;
                        end;
                    end);
                    table.insert(u183, u496);

                    if u479 then
                        u479.Destroying:Once(function() -- Line: 2924
                            -- upvalues: shared_intcheck_ret (ref), u156 (ref), u479 (ref)
                            if shared_intcheck_ret.interrupted == true and u156.Humanoid.Health > 0 then
                                u156:SetAttribute("ImportedKillCutsceneCompleted", u479.Name);
                            end;
                        end);
                    end;

                    if u479 then
                        u479.Destroying:Once(function() -- Line: 2927
                            -- upvalues: TimePosition (ref), u182 (ref), CFrame2 (copy), u156 (ref)
                            if math.max(TimePosition, u182.TimePosition) < script.VFX.RealAssets["Sky High Kick"]:GetAttribute("PlayerLength") - 0.1 then
                                return;
                            end;

                            local Attribute2 = script.VFX.RealAssets["Sky High Kick"]:GetAttribute("ActorEndOffset");
                            local u498 = CFrame2 * CFrame.new(Attribute2.X, 0, Attribute2.Z);
                            task.defer(function() -- Line: 2931
                                -- upvalues: u156 (ref), u498 (copy)
                                local HumanoidRootPart2 = u156:FindFirstChild("HumanoidRootPart");

                                if HumanoidRootPart2 and (u156.Parent and u156.Humanoid.Health > 0) then
                                    HumanoidRootPart2.CFrame = u498;
                                    HumanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    HumanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                end;
                            end);
                        end);
                    end;
                end
            }
        };
        local v500 = {
            VictimAnim = 109756152908215,
            DontCFrame = true,
            SingleTimeline = true,
            DontStopVicAnimationOnAnchorDeletion = true
        };
        local v501;

        if u162 == "Virtual clones" then
            v501 = script.VFX.RealAssets.OctoberEmotes["Virtual clones"]:GetAttribute("VictimOffset") or nil;
        else
            v501 = nil;
        end;

        v500.GrabOffset = v501;

        function v500.RagdollOptions() -- Line: 2947
            return {
                PreservePose = true,
                LinearVelocity = Vector3.new(0, 0, 0),
                AngularVelocity = Vector3.new(0, 0, 0)
            };
        end;

        function v500.Startup(u502) -- Line: 2948
            -- upvalues: u182 (copy), u156 (copy), u183 (copy), shared_intcheck_ret (copy), u202 (ref)
            local RunService = game:GetService("RunService");
            local v503 = script.VFX.RealAssets.OctoberEmotes["Virtual clones"];
            local u504 = workspace:GetServerTimeNow() - u182.TimePosition;
            u156:SetAttribute("VirtualClonesStarted", u504);
            local Folder = Instance.new("Folder");
            Folder.Name = "VirtualClonesScene";
            Folder:SetAttribute("EmoteProperty", true);
            Folder.Parent = u156;
            table.insert(u183, Folder);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "VirtualClonesProps";
            Accessory:SetAttribute("EmoteProperty", true);
            local Model = Instance.new("Model");
            Model.Name = "Gun";
            Model.Parent = Accessory;
            local v505 = v503.Handle:Clone();
            v505.Anchored = false;
            v505.Parent = Model;
            local v506 = v503.GunJoint:Clone();
            v506.Name = "Handle";
            v506.Part0 = u156["Right Arm"];
            v506.Part1 = v505;
            v506:SetAttribute("EmoteProperty", true);
            v505.CFrame = v506.Part0.CFrame * v506.C0 * v506.C1:Inverse();
            v506.Parent = v506.Part0;
            Accessory.Parent = u156;
            table.insert(u183, v506);
            table.insert(u183, Accessory);
            local u507 = {};
            local u508 = {};

            for _, v in ipairs({ u156, u502 }) do
                u507[v.Humanoid] = v.Humanoid.EvaluateStateMachine;
                v.Humanoid.EvaluateStateMachine = false;
            end;

            for _, v in ipairs({ u156, u502 }) do
                local function v510(p509) -- Line: 2973
                    -- upvalues: u508 (copy), v (copy), u156 (ref)
                    if not p509:IsA("BasePart") then
                        return;
                    end;

                    if u508[p509] == nil then
                        u508[p509] = {
                            collide = p509.CanCollide,
                            touch = p509.CanTouch,
                            group = p509.CollisionGroup,
                            actor = v == u156
                        };
                    end;

                    p509.CanCollide = false;
                    p509.CanTouch = false;
                    p509.CollisionGroup = "nocol";
                    p509.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    p509.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                end;

                for _, descendant in ipairs(v:GetDescendants()) do
                    v510(descendant);
                end;

                table.insert(u183, v.DescendantAdded:Connect(v510));
            end;

            local HumanoidRootPart = u156.HumanoidRootPart;
            local Anchored = HumanoidRootPart.Anchored;
            local HumanoidRootPart2 = u502.HumanoidRootPart;
            local Anchored2 = HumanoidRootPart2.Anchored;
            HumanoidRootPart.Anchored = true;
            HumanoidRootPart2.Anchored = true;
            local Folder2 = Instance.new("Folder");
            Folder2.Name = "RootAnchor";
            Folder2:SetAttribute("EmoteProperty", true);
            Folder2.Parent = u156;
            table.insert(u183, Folder2);
            table.insert(u183, RunService.Stepped:Connect(function() -- Line: 2990
                -- upvalues: u508 (copy)
                for i in pairs(u508) do
                    if i.Parent then
                        i.CanCollide = false;
                    end;
                end;
            end));
            local Humanoid = u502.Humanoid;
            local u511 = false;

            local function u513() -- Line: 2995
                -- upvalues: u511 (ref), Humanoid (copy), u507 (copy), u508 (copy), u502 (copy), HumanoidRootPart2 (copy)
                if u511 then
                    return;
                end;

                u511 = true;

                if Humanoid.Parent and u507[Humanoid] ~= nil then
                    Humanoid.EvaluateStateMachine = u507[Humanoid];
                end;

                for i, v in pairs(u508) do
                    if i.Parent and not v.actor then
                        i.CanCollide = v.collide;
                        i.CanTouch = v.touch;
                    end;
                end;

                local Torso = u502:FindFirstChild("Torso");
                local RootJoint = HumanoidRootPart2:FindFirstChild("RootJoint");

                if HumanoidRootPart2.Parent and (Torso and (RootJoint and (RootJoint:IsA("Motor6D") and RootJoint.Part0 == HumanoidRootPart2))) then
                    local v512 = {};

                    for _, v in ipairs({ HumanoidRootPart2, Torso }) do
                        for _, child in ipairs(v:GetChildren()) do
                            if (child:IsA("JointInstance") or child:IsA("WeldConstraint")) and (child.Enabled and (child.Part0 == HumanoidRootPart2 or child.Part1 == HumanoidRootPart2) and (child.Part0 == Torso or child.Part1 == Torso)) then
                                child.Enabled = false;
                                table.insert(v512, child);
                            end;
                        end;
                    end;

                    HumanoidRootPart2.CFrame = Torso.CFrame * RootJoint.C1 * RootJoint.C0:Inverse();
                    RootJoint.Transform = CFrame.identity;

                    for _, v in ipairs(v512) do
                        v.Enabled = true;
                    end;

                    if u502.Parent and not u502:FindFirstChild("Ragdoll") then
                        shared.ragdoll({
                            time = 15,
                            hit = u502
                        });
                    end;
                end;
            end;

            local u514 = nil;
            u514 = u502.ChildAdded:Connect(function(p515) -- Line: 3019
                -- upvalues: u514 (ref), u513 (copy)
                if p515.Name == "RootAnchor" then
                    u514:Disconnect();
                    p515.Destroying:Once(u513);
                end;
            end);
            table.insert(u183, u514);
            Folder.Destroying:Once(function() -- Line: 3026
                -- upvalues: u507 (copy), HumanoidRootPart (copy), Anchored (copy), u508 (copy), u513 (copy), HumanoidRootPart2 (copy), Anchored2 (copy), u156 (ref), u504 (copy)
                for i, v in pairs(u507) do
                    if i.Parent then
                        i.EvaluateStateMachine = v;
                    end;
                end;

                if HumanoidRootPart.Parent then
                    HumanoidRootPart.Anchored = Anchored;
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                end;

                for i, v in pairs(u508) do
                    if i.Parent and v.actor then
                        i.CanCollide = v.collide;
                        i.CanTouch = v.touch;
                        i.CollisionGroup = v.group;
                    end;
                end;

                u513();
                task.defer(function() -- Line: 3031
                    -- upvalues: HumanoidRootPart2 (ref), Anchored2 (ref)
                    if HumanoidRootPart2.Parent then
                        HumanoidRootPart2.Anchored = Anchored2;
                        HumanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        HumanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;
                end);

                if u156:GetAttribute("VirtualClonesStarted") == u504 then
                    u156:SetAttribute("VirtualClonesStarted", nil);
                end;
            end);
            table.insert(u183, u156.Humanoid.Died:Once(function() -- Line: 3039
                -- upvalues: shared_intcheck_ret (ref)
                shared_intcheck_ret();
            end));
            local v516 = v503.VictimSound:Clone();
            v516.Name = "VirtualClonesVictimSound";
            v516.SoundGroup = game.SoundService:FindFirstChild("Sounds");
            v516:SetAttribute("EmoteProperty", true);
            v516.Parent = u502:FindFirstChild("Torso") or u502.HumanoidRootPart;
            table.insert(u183, v516);
            v516:Play();
            local u517 = false;
            table.insert(u183, RunService.Heartbeat:Connect(function() -- Line: 3045
                -- upvalues: shared_intcheck_ret (ref), u504 (copy), u202 (ref), u517 (ref), u182 (ref)
                if shared_intcheck_ret.interrupted then
                    return;
                end;

                local v518 = workspace:GetServerTimeNow() - u504;
                local v519 = u202;

                if v519 then
                    v519.Looped = false;
                    v519.Priority = Enum.AnimationPriority.Action4;

                    if v519.IsPlaying and (v519.Length > 0 and math.abs(v519.TimePosition - v518) > 0.05) then
                        v519.TimePosition = math.clamp(v518, 0, v519.Length - 0.001);
                    end;

                    if v519.Length > 0 and v519.Length - 0.06 <= v518 then
                        v519:AdjustSpeed(0);
                        v519.TimePosition = v519.Length - 0.001;
                    end;
                end;

                if not (u517 or (u182.Length <= 0 or u182.TimePosition < u182.Length - 0.08)) then
                    u517 = true;
                    u182:AdjustSpeed(0);
                    u182.TimePosition = u182.Length - 0.001;
                end;

                if v518 >= 3.8833334446 then
                    u182:Stop(0);
                end;
            end));
        end;

        v499["Virtual clones"] = v500;
        v499["Final Spark"] = {
            VictimAnim = 105725109678703,
            ForceStopAnim = true,
            DontCFrame = true,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                hit = function() -- Line: 3072
                    -- upvalues: u199 (ref), u202 (ref), u156 (copy), u208 (copy), u219 (copy)
                    local u520 = u199;
                    u202:Stop(0);
                    u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(0, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                    u208();
                    u219();
                    u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(3.5, 20, -40));
                    u520.PrimaryPart.Velocity = Vector3.new();
                    require(game.ServerStorage.Force):CreateForce({
                        up = Vector3.new(0, 30, 0),
                        pushback = 350,
                        char = u156,
                        hit = u520
                    });
                    task.delay(0.1, function() -- Line: 3092
                        -- upvalues: u520 (copy), u156 (ref)
                        require(game.ServerStorage.Hitbox):CheckCollision({
                            dmg = 0,
                            time = 2,
                            breaktrees = true,
                            stronger = true,
                            AccurateCheck = true,
                            hit = u520,
                            camshake = { u156.Name, u520.Name },
                            GlobalSound = { u156, u520 },
                            caller = u156
                        });
                    end);
                end
            }
        };
        v499["Lifetime Barrage"] = {
            DontRagdoll = true,
            VictimAnim = 136997220068848,
            ForceStopAnim = true,
            DontCFrame = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 0, -11, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Tasks = {
                [16.975] = function() -- Line: 3122
                    -- upvalues: u199 (ref), u202 (ref), u219 (copy), PrimaryPart (copy), u156 (copy)
                    local u521 = u199;
                    u202:AdjustSpeed(0);
                    local u522 = {};

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                            local Handle = descendant:FindFirstChild("Handle");

                            if Handle then
                                u522[Handle] = u199.Head.CFrame:toObjectSpace(Handle.CFrame);
                            end;
                        end;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://5868574236",
                        TimePosition = 0.35,
                        Volume = 4,
                        Parent = u521.PrimaryPart
                    }):Resume();
                    task.delay(0, function() -- Line: 3144
                        -- upvalues: u521 (copy), u219 (ref), PrimaryPart (ref), u522 (copy), u199 (ref)
                        if shared.checkjointbreaker(u521) then
                            return;
                        end;

                        for _, descendant in pairs(u521:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u521:SetAttribute("BreakJointed", true);
                        u521:BreakJoints();
                        u219();
                        task.wait();

                        for _, descendant in pairs(u521:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u521:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 90 + Vector3.new(25, 155, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;
                        end;

                        for i, v in pairs(u522) do
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u199.Head;
                            Weld.Part1 = i;
                            Weld.C0 = v;
                            Weld.Parent = i;
                        end;

                        u521.Humanoid.Health = 0;
                    end);
                    task.delay(0.16, function() -- Line: 3182
                        -- upvalues: u521 (copy), u156 (ref)
                        for _, v in pairs({ u521, u156 }) do
                            local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                            if PlayerFromCharacter2 then
                                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                    Effect = "Camshake",
                                    Intensity = 15,
                                    Last = 0.5
                                });
                            end;
                        end;
                    end);
                    u521:SetAttribute("Finisherd", true);
                    task.delay(0.25, function() -- Line: 3197
                        -- upvalues: u521 (copy), u156 (ref)
                        require(game.ServerStorage.Hitbox):CheckCollision({
                            dmg = 0,
                            breaktrees = true,
                            time = 4.4,
                            AccurateCheck = true,
                            hit = u521,
                            stronger = {
                                sound = "rbxassetid://14900616018"
                            },
                            camshake = { u156.Name, u521.Name },
                            caller = u156
                        });
                    end);
                end
            }
        };
        v499["Final Bomb"] = {
            VictimAnim = 104844166908417,
            DontRagdoll = true,
            ForceStopAnim = true,
            DontCFrame = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 0, -11, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Tasks = {
                [9] = function() -- Line: 3225
                    -- upvalues: u199 (ref), u202 (ref), u219 (copy), PrimaryPart (copy)
                    local u523 = u199;
                    u202:AdjustSpeed(0);
                    local u524 = {};

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                            local Handle = descendant:FindFirstChild("Handle");

                            if Handle then
                                u524[Handle] = u199.Head.CFrame:toObjectSpace(Handle.CFrame);
                            end;
                        end;
                    end;

                    task.delay(0, function() -- Line: 3246
                        -- upvalues: u523 (copy), u219 (ref), PrimaryPart (ref), u524 (copy), u199 (ref)
                        if shared.checkjointbreaker(u523) then
                            return;
                        end;

                        shared.burn({
                            hit = u523
                        });

                        for _, descendant in pairs(u523:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u523:SetAttribute("BreakJointed", true);
                        u523:BreakJoints();
                        u219();
                        task.wait();

                        for _, descendant in pairs(u523:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u523:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 180 + Vector3.new(25, 33, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.125);
                            end;
                        end;

                        for i, v in pairs(u524) do
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u199.Head;
                            Weld.Part1 = i;
                            Weld.C0 = v;
                            Weld.Parent = i;
                        end;

                        u523.Humanoid.Health = 0;
                    end);
                    u523:SetAttribute("Finisherd", true);
                end
            }
        };
        v499["Lightning Blitz"] = {
            VictimAnim = 140174099052607,
            ForceStopAnim = true,
            DontCFrame = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Tasks = {
                [10.6] = function() -- Line: 3315
                    -- upvalues: u199 (ref), u208 (copy), u219 (copy), TweenService (ref), Random_new_ret (ref)
                    local _ = u199.Torso.CFrame;
                    local CFrame2 = u199.Torso.CFrame;
                    u208();
                    u199:SetPrimaryPartCFrame(CFrame2);
                    u219();
                    local u525 = u199;
                    local v526 = u525:FindFirstChildOfClass("BodyColors");

                    if v526 then
                        v526:Destroy();
                    end;

                    for _, descendant in pairs(u525:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            local v527 = 0.2;
                            local v528 = 0.3;
                            local v529;

                            if v528 or not v527 then
                                v529 = v527;
                                v527 = v528;
                            else
                                v529 = 1;
                            end;

                            if not (v527 or v529) then
                                v529 = 0;
                                v527 = 1;
                            end;

                            TweenService:Create(descendant, TweenInfo.new(Random_new_ret:NextNumber(v529, v527), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color = Color3.new(0, 0, 0)
                            }):Play();
                        elseif descendant:IsA("SpecialMesh") then
                            descendant.TextureId = "";
                        elseif descendant:IsA("Decal") or (descendant:IsA("Pants") or descendant:IsA("Shirt")) then
                            local v530 = 0.2;
                            local v531 = 0.3;
                            local v532;

                            if v531 or not v530 then
                                v532 = v530;
                                v530 = v531;
                            else
                                v532 = 1;
                            end;

                            if not (v530 or v532) then
                                v532 = 0;
                                v530 = 1;
                            end;

                            TweenService:Create(descendant, TweenInfo.new(Random_new_ret:NextNumber(v532, v530), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color3 = Color3.new(0, 0, 0)
                            }):Play();
                        end;
                    end;

                    task.delay(0.75, function() -- Line: 3356
                        -- upvalues: u525 (copy)
                        script.BurnSmoke:Clone().Parent = u525:FindFirstChild("Torso") or u525.PrimaryPart;
                    end);
                    shared.sfx({
                        SoundId = "rbxassetid://5868574236",
                        TimePosition = 0.35,
                        Volume = 4,
                        Parent = u525.PrimaryPart
                    }):Resume();
                    shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u525
                    }, 1.4);
                    u199:SetPrimaryPartCFrame(CFrame2);
                    u199:SetPrimaryPartCFrame(CFrame2);
                    u199:SetPrimaryPartCFrame(CFrame2);
                    u199:SetPrimaryPartCFrame(CFrame2);
                    u199:SetPrimaryPartCFrame(CFrame2);
                end
            }
        };
        v499["Pocket Dimension"] = {
            VictimAnim = 77525576385535,
            ForceStopAnim = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.identity,
            Tasks = {
                [9.35] = function() -- Line: 3387
                    -- upvalues: u199 (ref), u208 (copy), PrimaryPart (copy), u219 (copy), TweenService (ref), Random_new_ret (ref)
                    local u533 = u199;
                    u208();
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                    u219();
                    local v534 = u533:FindFirstChildOfClass("BodyColors");

                    if v534 then
                        v534:Destroy();
                    end;

                    for _, descendant in pairs(u533:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            local v535 = 0.2;
                            local v536 = 0.3;
                            local v537;

                            if v536 or not v535 then
                                v537 = v535;
                                v535 = v536;
                            else
                                v537 = 1;
                            end;

                            if not (v535 or v537) then
                                v537 = 0;
                                v535 = 1;
                            end;

                            TweenService:Create(descendant, TweenInfo.new(Random_new_ret:NextNumber(v537, v535), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color = Color3.new(0, 0, 0)
                            }):Play();
                        elseif descendant:IsA("SpecialMesh") then
                            descendant.TextureId = "";
                        elseif descendant:IsA("Decal") or (descendant:IsA("Pants") or descendant:IsA("Shirt")) then
                            local v538 = 0.2;
                            local v539 = 0.3;
                            local v540;

                            if v539 or not v538 then
                                v540 = v538;
                                v538 = v539;
                            else
                                v540 = 1;
                            end;

                            if not (v538 or v540) then
                                v540 = 0;
                                v538 = 1;
                            end;

                            TweenService:Create(descendant, TweenInfo.new(Random_new_ret:NextNumber(v540, v538), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color3 = Color3.new(0, 0, 0)
                            }):Play();
                        end;
                    end;

                    task.delay(0.15, function() -- Line: 3412
                        -- upvalues: u533 (copy)
                        script.BurnSmoke:Clone().Parent = u533:FindFirstChild("Torso") or u533.PrimaryPart;
                    end);
                    shared.sfx({
                        SoundId = "rbxassetid://5868574236",
                        TimePosition = 0.35,
                        Volume = 4,
                        Parent = u533.PrimaryPart
                    }):Resume();
                end
            }
        };
        v499["Last Will"] = {
            VictimAnim = 109860472243834,
            ForceStopAnim = true,
            DontCFrame = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                send = function() -- Line: 3434
                    -- upvalues: u208 (copy), u199 (ref), PrimaryPart (copy), u219 (copy), u156 (copy)
                    u208();
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -0.35, -10) * CFrame.Angles(0, 3.141592653589793, 0));
                    u219();
                    wait(0.1);
                    game.ReplicatedStorage.Replication:FireAllClients({
                        Effect = "Debris Line",
                        Times = 25,
                        NoParticles = true,
                        Part = PrimaryPart
                    });
                    local u541 = u199;
                    task.delay(0, function() -- Line: 3452
                        -- upvalues: u541 (copy), PrimaryPart (ref)
                        if shared.checkjointbreaker(u541) then
                            return;
                        end;

                        for _, descendant in pairs(u541:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u541:SetAttribute("BreakJointed", true);
                        u541:BreakJoints();
                        task.wait();

                        for _, descendant in pairs(u541:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u541:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 300 + Vector3.new(0, 75, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;
                        end;

                        u541.Humanoid.Health = 0;
                    end);

                    for _, v in pairs({ u541, u156 }) do
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                        if PlayerFromCharacter2 then
                            game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                Effect = "Camshake",
                                Intensity = 10
                            });
                        end;
                    end;

                    u541:SetAttribute("Finisherd", true);
                    task.delay(0.25, function() -- Line: 3496
                        -- upvalues: u541 (copy), u156 (ref)
                        require(game.ServerStorage.Hitbox):CheckCollision({
                            dmg = 0,
                            breaktrees = true,
                            time = 4.4,
                            AccurateCheck = true,
                            hit = u541,
                            stronger = {
                                sound = "rbxassetid://14900616018"
                            },
                            camshake = { u156.Name, u541.Name },
                            caller = u156
                        });
                    end);
                end
            }
        };
        v499["Wombo Combo"] = {
            VictimAnim = 138962769294666,
            ForceStopAnim = true,
            DontCFrame = true,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                kick = function() -- Line: 3520
                    -- upvalues: u199 (ref), u208 (copy), PrimaryPart (copy), u219 (copy), u156 (copy)
                    local u542 = u199;
                    u208();
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                    u219();
                    task.delay(0, function() -- Line: 3526
                        -- upvalues: u542 (copy), PrimaryPart (ref)
                        if shared.checkjointbreaker(u542) then
                            return;
                        end;

                        for _, descendant in pairs(u542:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u542:SetAttribute("BreakJointed", true);
                        u542:BreakJoints();
                        task.wait();

                        for _, descendant in pairs(u542:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u542:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 300 + Vector3.new(0, 75, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;
                        end;

                        u542.Humanoid.Health = 0;
                    end);

                    for _, v in pairs({ u542, u156 }) do
                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                        if PlayerFromCharacter2 then
                            game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                Effect = "Camshake",
                                Intensity = 10
                            });
                        end;
                    end;

                    u542:SetAttribute("Finisherd", true);
                    require(game.ServerStorage.Hitbox):CheckCollision({
                        dmg = 0,
                        breaktrees = true,
                        time = 4.4,
                        AccurateCheck = true,
                        hit = u542,
                        stronger = {
                            sound = "rbxassetid://14900616018"
                        },
                        camshake = { u156.Name, u542.Name },
                        caller = u156
                    });
                end
            }
        };
        v499["slice combo"] = {
            CanRotate = true,
            VictimAnim = 84382675318505,
            DontDisconnectMarkers = true,
            VictimSfx = "rbxassetid://87401852788032",
            GrabOffset = CFrame.new(0, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Markers = {
                slice = function() -- Line: 3594
                    -- upvalues: u217 (ref), u213 (copy)
                    u217 = u217 + 1;
                    local v543, v544;

                    if u217 == 5 then
                        v543 = 0.93;
                        v544 = 1.2115;
                    else
                        v543 = 0.875;
                        v544 = 0.725;
                    end;

                    u213({
                        endd = 1,
                        speed = u217 == 5 and 60 or 50,
                        fallout = v543,
                        deletiontime = v544
                    });
                end,

                chop = function() -- Line: 3612
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), PrimaryPart (copy), u208 (copy), u219 (copy), Random_new_ret (ref)
                    u72({ u156, u199 }, 8, 0.35);
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                    u208();
                    u219();
                    local v545 = {};

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                            local Handle = descendant:FindFirstChild("Handle");

                            if Handle then
                                v545[Handle] = u199.Head.CFrame:toObjectSpace(Handle.CFrame);
                            end;
                        end;
                    end;

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if (descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld")) and descendant.Parent.Name == "Head" then
                            descendant:Destroy();
                        end;
                    end;

                    task.wait();

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if tostring(descendant) == "Head" and descendant:IsA("Part") then
                            local CFrame2 = u199.HumanoidRootPart.CFrame;
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                            local v546 = 50;
                            local v547 = 75;
                            local v548;

                            if v547 or not v546 then
                                v548 = v546;
                                v546 = v547;
                            else
                                v548 = 1;
                            end;

                            if not (v546 or v548) then
                                v548 = 0;
                                v546 = 1;
                            end;

                            BodyVelocity.Velocity = -CFrame2.RightVector * Random_new_ret:NextNumber(v548, v546);
                            BodyVelocity.Velocity = BodyVelocity.Velocity * Vector3.new(1, 0, 1);
                            BodyVelocity.Velocity = BodyVelocity.Velocity + Vector3.new(0, 25, 0);
                            BodyVelocity.Parent = descendant;
                            game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        end;
                    end;

                    for i, v in pairs(v545) do
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = u199.Head;
                        Weld.Part1 = i;
                        Weld.C0 = v;
                        Weld.Parent = i;
                    end;
                end
            }
        };
        v499["Time Shift"] = {
            VictimAnim = 113625501003066,
            ForceStopAnim = true,
            DontCFrame = true,
            DontRagdoll = true,
            GrabOffset = CFrame.new(-4.76837158e-7, 0, -6.61999893, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Markers = {
                DelayedBarrage = function() -- Line: 3680
                    -- upvalues: u199 (ref), u156 (copy), u208 (copy), u202 (ref), u219 (copy)
                    task.delay(0.3, function() -- Line: 3681
                        -- upvalues: u199 (ref), u156 (ref), u208 (ref), u202 (ref), u219 (ref)
                        if not (u199 and workspace.Live:FindFirstChild((tostring(u199)))) then
                            return;
                        end;

                        u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(0, 1, -15) * CFrame.Angles(0, 3.141592653589793, 0));
                        u208();
                        u202:Stop(0);
                        shared.ragdoll({
                            time = 10,
                            hit = u199
                        });
                        u219(u199);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000);
                        BodyVelocity.Velocity = u156.PrimaryPart.CFrame.lookVector * math.random(110, 130) + Vector3.new(0, 10, 0);
                        BodyVelocity.Parent = u199.PrimaryPart;
                        game.Debris:AddItem(BodyVelocity, 0.15);
                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.Name = "BAV";
                        local math_random_ret = math.random(5, 10);
                        local math_random_ret2 = math.random(1, 5);
                        BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(2, 6));
                        BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                        BodyAngularVelocity.Parent = u199.PrimaryPart;
                        game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                    end);
                end
            }
        };
        v499["Iron Combo"] = {
            VictimAnim = 78859491728288,
            ForceStopAnim = true,
            VictimSfx = "rbxassetid://72067766402768",
            DontCFrame = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                Hit5 = function() -- Line: 3732
                    -- upvalues: u202 (ref), u199 (ref), u156 (copy), u208 (copy), u219 (copy)
                    u202:Stop(0);
                    u199:SetPrimaryPartCFrame(u156.Torso.CFrame * CFrame.new(0, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                    u208();
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                    BodyVelocity.Velocity = u156.PrimaryPart.CFrame.lookVector * 100 + Vector3.new(0, 5, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    game.Debris:AddItem(BodyVelocity, 0.2);
                    local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                    BodyAngularVelocity.Name = "BAV";
                    local math_random_ret = math.random(5, 10);
                    local math_random_ret2 = math.random(1, 5);
                    BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(2, 6));
                    BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                    BodyAngularVelocity.Parent = u199.PrimaryPart;
                    game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                end
            }
        };
        v499["STILL FUNNY?"] = {
            VictimAnim = 85778791969923,
            ForceStopAnim = true,
            DontDisconnectMarkers = true,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                headbutt = function() -- Line: 3766
                    -- upvalues: u217 (ref), u203 (ref), u199 (ref), u202 (ref), u216 (copy)
                    u217 = u217 + 1;

                    if u217 == 6 then
                        u203 = true;
                        shared.cfolder({
                            Name = "RootAnchor",
                            Parent = u199
                        });
                        local ForceField = Instance.new("ForceField");
                        ForceField.Visible = false;
                        ForceField.Name = "AbsoluteImmortal";
                        ForceField.Parent = u199;
                        u202:AdjustSpeed(0);
                        u216({
                            startpos = u199.Head.Position,
                            ["end"] = Vector3.new(0, -24, 0),
                            amount = 6,
                            nosound = true,
                            size = 0.45
                        });
                        u216({
                            ["end"] = Vector3.new(0, -24, 0),
                            amount = 8,
                            nosound = true,
                            nosmoke = true,
                            size = 1.5,
                            startpos = u199.Head.Position,
                            sizemult = 2.35
                        });
                    end;
                end
            }
        };
        v499["Beneath Me"] = {
            VictimAnim = 74811458332755,
            ForceStopAnim = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                stomp = function() -- Line: 3812
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref)
                    u72({ u156, u199 }, 3);
                end,

                stomp2 = function() -- Line: 3816
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u208 (copy), u219 (copy), u210 (copy), u216 (copy)
                    u72({ u156, u199 }, 8);
                    u208();
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    u219();
                    local v549 = {};
                    local math_random_ret = math.random(100, 125);
                    v549.Velocity = Vector3.new(0, math_random_ret, 0);
                    v549.DeletionTime = Random.new():NextNumber(0.1, 0.125);
                    u210(v549);
                    u216({
                        startpos = u199.PrimaryPart.Position,
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 6,
                        nosound = true,
                        size = 0.3
                    });
                    u216({
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 9,
                        nosound = true,
                        nosmoke = true,
                        size = 1.34,
                        startpos = u199.PrimaryPart.Position,
                        sizemult = 2
                    });
                end
            }
        };
        v499.Sword = {
            GrabOffset = CFrame.new(0, 0, -8) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                hit = function() -- Line: 3858
                end
            }
        };
        v499.Embers = {
            VictimAnim = 92638342824234,
            DontDisconnectMarkers = true,
            GrabOffset = CFrame.new(
                -0.0000305175781,
                0,
                -3.00003052,
                -0.999999881,
                0,
                -2.98023224e-8,
                0,
                1,
                0,
                -2.98023224e-8,
                0,
                -1.00000024
            ),
            Markers = {
                hit = function() -- Line: 3870
                end,

                heavy = function() -- Line: 3879
                    -- upvalues: u199 (ref), u156 (copy), u208 (copy), u202 (ref), u219 (copy), u72 (ref), u90 (ref)
                    u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(
                        -0.0000305175781,
                        0,
                        -3.00003052,
                        -0.999999881,
                        0,
                        -2.98023224e-8,
                        0,
                        1,
                        0,
                        -2.98023224e-8,
                        0,
                        -1.00000024
                    ));
                    u208();
                    u202:Stop(0);
                    shared.ragdoll({
                        time = 10,
                        hit = u199
                    });
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000);
                    BodyVelocity.Velocity = u156.PrimaryPart.CFrame.lookVector * (math.random(170, 200) * Random.new():NextNumber(1.75, 2)) + Vector3.new(0, 80, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    game.Debris:AddItem(BodyVelocity, 0.15);
                    u72({ u156, u199 }, 9, 0.35);
                    local u550 = u199;
                    require(game.ServerStorage.Hitbox):CheckCollision({
                        dmg = 0,
                        time = 3,
                        NoCrater = true,
                        nosound = true,
                        AccurateCheck = true,
                        IgnoreRankedWalls = true,
                        CraterTime = 3,
                        hit = u550,

                        callback = function(p551, p552) -- Line: 3911, Name: callback
                            -- upvalues: u90 (ref), u550 (copy), u156 (ref)
                            local v553, v554 = u90({
                                dir = Vector3.new(0, -37.5, 0),
                                orig = u550.PrimaryPart.Position
                            });

                            if not (v553 and (not p552 and (u550.Parent and (u550.PrimaryPart and u550.PrimaryPart.Parent)))) then
                                return;
                            end;

                            for _, v in pairs({ u550, u156 }) do
                                local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                                if PlayerFromCharacter2 then
                                    game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                        Effect = "Camshake",
                                        Intensity = 8,
                                        Last = 0.75
                                    });
                                end;
                            end;

                            task.spawn(function() -- Line: 3932
                                -- upvalues: u550 (ref)
                                u550.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u550:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;

                                game:GetService("RunService").Heartbeat:Wait();
                                u550.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u550:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;
                            end);
                            shared.sfx({
                                SoundId = "rbxassetid://14700241589",
                                Volume = 3,
                                CFrame = CFrame.new(v554)
                            }):Play();
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v554 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -24, 0),
                                amount = 6,
                                size = 0.3
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v554 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 6,
                                sizemult = 1.35,
                                size = 2
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v554 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 9,
                                nosound = true,
                                sizemult = 1.75,
                                size = 3
                            });
                        end,

                        caller = u156
                    });
                end
            }
        };
        v499.Emerge = {
            VictimAnim = 80959191469176,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Tasks = {
                [5] = function() -- Line: 3992
                    -- upvalues: u183 (copy), u217 (ref), PrimaryPart (copy), u72 (ref), u156 (copy), u199 (ref), u30 (ref), u220 (ref)
                    if table.find(u183, u217) then
                        table.remove(u183, table.find(u183, u217));
                    end;

                    u217:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                    u72({ u156, u199 }, 2, 0.35);
                    u30(u199);
                    shared.cfolder({
                        Name = "ConfirmedEmerge",
                        Parent = u156
                    }, 2);
                    task.wait();
                    local u555 = nil;

                    for _, v in pairs(u217:FindFirstChildOfClass("Humanoid"):GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://79286058656616" then
                            u555 = v;
                            break;
                        end;
                    end;

                    local u556 = false;

                    if u220 then
                        u220.Stopped:Once(function() -- Line: 4020
                            -- upvalues: u217 (ref), u555 (ref), u156 (ref), u556 (ref), PrimaryPart (ref)
                            u217.PrimaryPart.Anchored = false;
                            u217:SetAttribute("Moved", true);
                            u555:Stop(0);
                            u156:SetAttribute("BestBrother", true);
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Best Brother",
                                custom = "Emerge",
                                char = u156,
                                Known = u217,
                                ExtraData = {
                                    TimePosition = u556 and u555.TimePosition or nil,
                                    Distance = PrimaryPart.CFrame:ToObjectSpace(u217.Torso.CFrame).Z
                                }
                            });
                            task.wait();
                            game.Debris:AddItem(u217, 0);
                        end);
                    end;

                    task.delay(6.5, function() -- Line: 4045
                        -- upvalues: u556 (ref), u555 (ref), u220 (ref)
                        u556 = true;

                        if u555 then
                            u555:AdjustSpeed(0);
                        end;

                        task.delay(0.5, function() -- Line: 4052
                            -- upvalues: u220 (ref)
                            u220:AdjustSpeed(0);
                        end);
                    end);
                end
            },

            Startup = function() -- Line: 4060, Name: Startup
                -- upvalues: u156 (copy), u220 (ref), u217 (ref), PrimaryPart (copy), u183 (copy), u204 (ref), u199 (ref)
                local u557 = nil;

                for _, v in pairs(u156:FindFirstChildOfClass("Humanoid"):GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://76857454472003" then
                        u557 = v;
                        break;
                    end;
                end;

                if u557 then
                    u557:AdjustSpeed(1.0725);
                    task.delay(6, function() -- Line: 4076
                        -- upvalues: u557 (ref)
                        u557:AdjustSpeed(0.6);
                    end);
                    u220 = u557;
                end;

                local u558 = script.VFX.RealAssets.Emerge.VictimCLone:Clone();
                local ForceField = Instance.new("ForceField");
                ForceField.Visible = false;
                ForceField.Name = "AbsoluteImmortal";
                ForceField.Parent = u558;
                game.Debris:AddItem(u558, 100);
                u558:SetAttribute("DeletionTime", 100);
                u217 = u558;
                u558.PrimaryPart.Anchored = true;
                u558.Parent = workspace.Thrown;
                u558:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                table.insert(u183, u558);
                spawn(function() -- Line: 4103
                    -- upvalues: u204 (ref), u558 (copy)
                    local v559 = game.Players:FindFirstChild((tostring(u204)));
                    local v560 = v559 and game.Players:GetHumanoidDescriptionFromUserId(v559.UserId);

                    if v560 then
                        for _, descendant in pairs(u558:GetDescendants()) do
                            if descendant:IsA("Accessory") or (descendant:IsA("Shirt") or descendant:IsA("Pants")) then
                                descendant:Destroy("");
                            end;

                            if descendant:IsA("Decal") and string.lower(descendant.Name):find("face") then
                                descendant:Destroy("");
                            end;
                        end;

                        u558.Humanoid:ApplyDescription(v560);
                    end;
                end);
                u558:SetAttribute("EmoteProperty", true);
                u558.Name = "EmergeClone_" .. tostring(u199);
                local Animation = Instance.new("Animation");
                game.Debris:AddItem(Animation, 15);
                Animation.AnimationId = "rbxassetid://79286058656616";
                u558.Humanoid:LoadAnimation(Animation):Play();
            end
        };
        v499["Celestial Banisher"] = {
            VictimAnim = 100470788107007,
            GrabOffset = CFrame.new(0, 0, -5, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Markers = {
                strike = function() -- Line: 4144
                    -- upvalues: u156 (copy), PrimaryPart (copy), u28 (ref), u72 (ref), u199 (ref), u216 (copy), u208 (copy), u219 (copy), u210 (copy)
                    local StrikeAttachment = u156["Right Arm"]:FindFirstChild("StrikeAttachment");

                    if StrikeAttachment then
                        for _, child in pairs(StrikeAttachment:GetChildren()) do
                            child.Enabled = false;
                        end;

                        game.Debris:AddItem(StrikeAttachment, 1);
                    end;

                    local v561 = script.StrikeThing:Clone();
                    v561.Parent = workspace.Thrown;
                    v561.StrikeAttachment:Destroy("");
                    game.Debris:AddItem(v561, 5);
                    v561.CFrame = PrimaryPart.CFrame * CFrame.new(-0.0829162598, 0.475000024, -6.14273071, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                    u28(v561);
                    u72({ u156, u199 }, 10, 0.35);
                    local v562 = u156.PrimaryPart.Position + u156.PrimaryPart.CFrame.lookVector * 5;
                    u216({
                        startpos = v562,
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 6,
                        size = 0.5
                    });
                    u216({
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 9,
                        nosmoke = true,
                        size = 1.34,
                        startpos = v562,
                        sizemult = 1.65,
                        nosound = true
                    });
                    u208();
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    u219();
                    local v563 = {};
                    local math_random_ret = math.random(100, 125);
                    v563.Velocity = Vector3.new(0, math_random_ret, 0);
                    v563.DeletionTime = Random.new():NextNumber(0.1, 0.125);
                    u210(v563);
                end
            }
        };
        v499["Lethal Beam"] = {
            VictimAnim = 115156884318391,
            DontCFrame = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                start = function() -- Line: 4216
                    -- upvalues: u199 (ref), u203 (ref), u208 (copy), u202 (ref)
                    task.delay(Random.new():NextNumber(0.054, 0.1), function() -- Line: 4217
                        -- upvalues: u199 (ref)
                        local Head = u199.Head;
                        local v564 = Head:FindFirstChildOfClass("Decal");

                        if v564 then
                            v564:Destroy();
                        end;

                        Head.Transparency = 1;
                        local v565 = {};

                        for _, descendant in pairs(u199:GetDescendants()) do
                            if descendant:IsA("Weld") and descendant.Part0 == Head then
                                table.insert(v565, descendant.Parent);
                            end;
                        end;

                        for _, v in pairs(v565) do
                            if v:IsA("Accessory") then
                                v:Destroy();
                            elseif v.Parent:IsA("Accessory") then
                                v.Parent:Destroy();
                            end;
                        end;
                    end);
                    task.delay(2, function() -- Line: 4242
                        -- upvalues: u203 (ref), u199 (ref), u208 (ref), u202 (ref)
                        u203 = true;
                        local ForceField = Instance.new("ForceField");
                        ForceField.Visible = false;
                        ForceField.Name = "AbsoluteImmortal";
                        ForceField.Parent = u199;
                        shared.cfolder({
                            Name = "RootAnchor",
                            Parent = u199
                        });
                        u208();
                        u202:AdjustSpeed(0);
                    end);
                end
            }
        };
        v499["Flower Bomb"] = {
            VictimAnim = 102465732893336,
            DontRestoreVictimCollisions = true,
            VictimSfx = "rbxassetid://93992210449674",
            VictimSfxVolume = 4.5,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                f = function() -- Line: 4270
                    -- upvalues: u199 (ref), u208 (copy)
                    u199.Head.Transparency = 1;
                    local v566 = u199.Head:FindFirstChildOfClass("Decal");

                    if v566 then
                        v566.Transparency = 1;
                    end;

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") then
                            local v567 = descendant:FindFirstChildOfClass("WeldConstraint");

                            if v567 and v567.Part0 == u199.Head then
                                descendant:Destroy("");
                            end;
                        end;
                    end;

                    if tostring(u199) == "Weakest Dummy" then
                        u199.Hair.Handle.Transparency = 1;
                    end;

                    task.delay(0.8, function() -- Line: 4291
                        -- upvalues: u208 (ref), u199 (ref)
                        u208();
                        shared.ragdoll({
                            time = 15,
                            hit = u199
                        });
                    end);
                end
            }
        };
        v499["Sure Hit"] = {
            VictimAnim = 85149748400452,
            DontStopVicAnimationOnAnchorDeletion = true,
            StartTime = 0.7,
            GrabOffset = CFrame.new(0, 0, -2),
            Markers = {
                rip = function() -- Line: 4310
                    -- upvalues: u199 (ref), u183 (copy), u156 (copy), u208 (copy), u202 (ref)
                    u199:SetAttribute("NoHeadLerp", true);
                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u199;
                    shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u199
                    });
                    local ForceField2 = Instance.new("ForceField");
                    ForceField2.Parent = u199;
                    ForceField2.Visible = false;
                    u199.Torso.Neck:Destroy();
                    local Head = u199.Head;
                    Head.Anchored = false;
                    Head.CanCollide = false;
                    Head.Massless = true;
                    Head.Parent = workspace.Thrown;

                    for _, descendant in pairs(Head:GetDescendants()) do
                        if descendant:IsA("BillboardGui") then
                            descendant:Destroy();
                        end;
                    end;

                    local Weld = Instance.new("Weld");

                    for _, v in pairs({ Head, Weld }) do
                        table.insert(u183, v);
                        game.Debris:AddItem(v, 15);
                    end;

                    Head.CanQuery = false;
                    Head.CanTouch = false;
                    Head.Anchored = false;
                    Head.Massless = true;
                    Weld.Parent = u156;
                    Weld.Part0 = u156["Right Arm"];
                    Weld.Part1 = Head;
                    Weld.C1 = CFrame.new(0, 1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                    task.delay(1.85, function() -- Line: 4359
                        -- upvalues: u208 (ref), u202 (ref)
                        u208();
                        u202:AdjustSpeed(0);
                    end);
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    task.delay(1.5, function() -- Line: 4369
                        -- upvalues: Head (copy), u199 (ref)
                        if Head and Head.Parent then
                            local function fadeOut(p568) -- Line: 4371
                                game:GetService("TweenService"):Create(p568, TweenInfo.new(0.65), {
                                    Transparency = 1
                                }):Play();
                            end;

                            local function fadeOutDescendants(p569) -- Line: 4375
                                -- upvalues: fadeOut (copy)
                                for _, descendant in pairs(p569:GetDescendants()) do
                                    if descendant:IsA("Part") or (descendant:IsA("MeshPart") or descendant:IsA("Decal")) then
                                        fadeOut(descendant);
                                    end;
                                end;
                            end;

                            for _, descendant in pairs(u199:GetDescendants()) do
                                if descendant:IsA("Accessory") then
                                    fadeOutDescendants(descendant);
                                end;
                            end;

                            fadeOut(Head);
                            fadeOutDescendants(Head);
                        end;
                    end);
                end
            }
        };
        v499["Eternal Seal"] = {
            VictimAnim = 74819612786417,
            DontStopVicAnimationOnAnchorDeletion = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(
                -1.01794529,
                -0.614216805,
                -26.8296661,
                -0.993651807,
                0.0824780315,
                0.0765090287,
                0.105090812,
                0.923230588,
                0.369596004,
                -0.0401519351,
                0.375290096,
                -0.926037431
            ),
            Markers = {
                two = function() -- Line: 4404
                    -- upvalues: u199 (ref), u30 (ref), u202 (ref), u208 (copy), u204 (ref)
                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u199;
                    shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u199
                    });
                    u30(u199);
                    u202:AdjustSpeed(0);
                    u208();
                    local Name = u204.Name;
                    local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u204);

                    if PlayerFromCharacter2 then
                        Name = PlayerFromCharacter2.DisplayName;
                    end;

                    game.ReplicatedStorage.Replication:FireAllClients({
                        Effect = "System Message",
                        Info = {
                            Text = string.format("• %s has been sealed.", Name),
                            Color = Color3.fromRGB(205, 84, 75),
                            Font = Enum.Font.SourceSansBold,
                            FontSize = Enum.FontSize.Size24
                        }
                    });
                end
            }
        };
        v499["Ban Hammer"] = {
            VictimAnim = 88611791573910,
            DontStopVicAnimationOnAnchorDeletion = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, -2, -8) * CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0),
            Markers = {
                slam = function() -- Line: 4446
                    -- upvalues: u199 (ref), u72 (ref), u156 (copy), u202 (ref), u208 (copy), u204 (ref), u216 (copy)
                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u199;
                    shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u199
                    });
                    game.ReplicatedStorage.Replication:FireAllClients({
                        Effect = "Death FX",
                        Character = u199
                    });
                    u72({ u156, u199 }, 8);
                    u202:Stop(0);
                    u208();
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    local v570;

                    if u204 then
                        v570 = u204.Name;
                    else
                        v570 = u199.Name;
                    end;

                    if v570 then
                        game.ReplicatedStorage.Replication:FireAllClients({
                            Effect = "System Message",
                            Info = {
                                Text = string.format("• %s has been banned from the game <font size=\"10\" color=\"rgb(255, 255, 255)\">just kidding!!!</font>", v570),
                                Color = Color3.fromRGB(205, 84, 75),
                                Font = Enum.Font.SourceSansBold,
                                FontSize = Enum.FontSize.Size24
                            }
                        });
                    end;

                    u216({
                        startpos = u199.PrimaryPart.Position,
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 6,
                        nosound = true,
                        size = 0.45
                    });
                    u216({
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 8,
                        nosound = true,
                        nosmoke = true,
                        size = 1.5,
                        startpos = u199.PrimaryPart.Position,
                        sizemult = 2.35
                    });
                end
            }
        };
        v499["Heart Strike"] = {
            VictimAnim = 98112252644080,
            VictimAnimStopped = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            DontCFrame = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 0, 10) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                die = function() -- Line: 4521
                    -- upvalues: u199 (ref), u156 (copy), u208 (copy)
                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u199;
                    local v571 = u156.Torso.CFrame * CFrame.new(4, 0, -4) * CFrame.Angles(0, -0.6981317007977318, 0);
                    u208();
                    u199:SetPrimaryPartCFrame(v571);
                end
            }
        };
        v499["Boxed Up"] = {
            DontRestoreVictimCollisions = true,
            VictimAnim = 109129404577713,
            GrabOffset = CFrame.new(0, 0, -3.5) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                down = function() -- Line: 4543
                    -- upvalues: u199 (ref), u30 (ref), u156 (copy), u183 (copy)
                    shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u199
                    });
                    u30(u199);
                    wait(0.2);

                    if u156.PrimaryPart:FindFirstChild("Present") then
                        table.remove(u183, table.find(u183, u156.PrimaryPart:FindFirstChild("Present")));

                        for _, descendant in pairs(u156.PrimaryPart:FindFirstChild("Present"):GetDescendants()) do
                            if descendant:IsA("Part") or descendant:IsA("MeshPart") then
                                game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.25), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;
                end,

                up = function() -- Line: 4565
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref)
                    u72({ u156, u199 }, 3);
                end,

                axekick = function() -- Line: 4569
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref)
                    u72({ u156, u199 }, 6, 0.15);
                end
            }
        };
        v499["Dragon Combo"] = {
            CanRotate = true,
            VictimAnim = 105042527798191,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            EndOffset = CFrame.new(-5, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                kick = function() -- Line: 4583
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u213 (copy)
                    u72({ u156, u199 }, 4, 0.1);
                    u213({
                        speed = 80,
                        fallout = 0.9,
                        endd = 5,
                        deletiontime = 0.25
                    });
                end,

                move2 = function() -- Line: 4594
                    -- upvalues: u213 (copy)
                    u213({
                        speed = 30,
                        fallout = 0.935,
                        endd = 5,
                        deletiontime = 0.5
                    });
                end,

                move = function() -- Line: 4603
                    -- upvalues: u213 (copy)
                    u213({
                        speed = 25,
                        fallout = 0.935,
                        endd = 5,
                        deletiontime = 0.5
                    });
                end,

                move3 = function() -- Line: 4612
                    -- upvalues: u213 (copy)
                    u213({
                        speed = 25,
                        fallout = 0.935,
                        endd = 5,
                        deletiontime = 0.5
                    });
                end,

                before = function() -- Line: 4621
                    -- upvalues: u213 (copy)
                    u213({
                        speed = 60,
                        fallout = 0.95,
                        endd = 5,
                        deletiontime = 0.5
                    });
                end,

                knee = function() -- Line: 4630
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u213 (copy)
                    u72({ u156, u199 }, 4, 0.1);
                    u213({
                        speed = 80,
                        fallout = 0.9,
                        endd = 5,
                        deletiontime = 0.25
                    });
                end,

                elbow = function() -- Line: 4641
                    -- upvalues: u213 (copy), u182 (copy), u72 (ref), u156 (copy), u199 (ref)
                    u213({
                        speed = 80,
                        fallout = 0.95,
                        endd = 5,
                        deletiontime = 1
                    });

                    for i = 1, 2 do
                        if not u182.IsPlaying then
                            return;
                        end;

                        u72({ u156, u199 }, 2, i == 2 and 0.5 or 0.1);
                        task.wait(0.25);
                        local _ = i;
                    end;
                end,

                here = function() -- Line: 4660
                    -- upvalues: u199 (ref), u156 (copy)
                    u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(-5, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                end,

                connect = function() -- Line: 4664
                end,

                finished = function() -- Line: 4668
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u208 (copy), u219 (copy), u86 (ref), u216 (copy)
                    u72({ u156, u199 }, 8, 0.5);
                    u208();
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000);
                    BodyVelocity.Velocity = -u156.PrimaryPart.CFrame.RightVector * 10 + Vector3.new(0, -50, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    task.delay(0.1, function() -- Line: 4678
                        -- upvalues: BodyVelocity (copy)
                        BodyVelocity.Velocity = Vector3.new(0, 150, 0);
                    end);
                    game.Debris:AddItem(BodyVelocity, 0.15);
                    local Position = u199.PrimaryPart.Position;
                    u86({
                        SoundId = "rbxassetid://126972610957117",
                        TimePosition = 1,
                        Volume = 4,
                        CFrame = CFrame.new(Position)
                    }):Resume();
                    u216({
                        startpos = Position,
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 6,
                        size = 0.3
                    });
                    u216({
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 9,
                        nosmoke = true,
                        size = 1.34,
                        startpos = Position,
                        sizemult = 2,
                        nosound = true
                    });
                end
            }
        };
        v499.Ruthless = {
            VictimAnim = 90695671597431,
            VictimSfx = "rbxassetid://75797337808333",
            DontCFrame = true,
            DontRagdoll = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            GrabOffset = CFrame.new(0, 0, 0),
            Markers = {
                heavypunch = function() -- Line: 4725
                    -- upvalues: u86 (ref), u156 (copy), u199 (ref), u208 (copy), u202 (ref), u219 (copy), u72 (ref)
                    u86({
                        SoundId = "rbxassetid://81685116276323",
                        Volume = 2,
                        CFrame = u156.Torso.CFrame
                    }):Play();
                    u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                    u208();
                    u202:Stop(0);
                    shared.ragdoll({
                        time = 10,
                        hit = u199
                    });
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000);
                    BodyVelocity.Velocity = u156.PrimaryPart.CFrame.lookVector * math.random(110, 130) + Vector3.new(0, 10, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    game.Debris:AddItem(BodyVelocity, 0.15);
                    u72({ u156, u199 }, 8, 0.35);
                end
            }
        };
        v499["Explosive Stomps"] = {
            VictimAnim = 106851865870767,
            CanRotate = true,
            VictimSfx = "rbxassetid://76659395557193",
            GrabOffset = CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                laststomp = function() -- Line: 4767
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), PrimaryPart (copy), u208 (copy), u219 (copy), u210 (copy), u216 (copy)
                    u72({ u156, u199 }, 8);
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0));
                    u208();
                    u219();
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    local v572 = {};
                    local math_random_ret = math.random(100, 125);
                    v572.Velocity = Vector3.new(0, math_random_ret, 0);
                    v572.DeletionTime = Random.new():NextNumber(0.1, 0.125);
                    u210(v572);
                    u216({
                        startpos = u199.PrimaryPart.Position,
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 4,
                        nosound = true,
                        size = 0.3
                    });
                    u216({
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 12,
                        nosound = true,
                        nosmoke = true,
                        size = 1.5,
                        startpos = u199.PrimaryPart.Position,
                        sizemult = 2.15
                    });
                end
            }
        };
        v499.Weak = {
            VictimAnim = 119807482462660,
            CanRotate = true,
            VictimSfx = "rbxassetid://115534752820424",
            GrabOffset = CFrame.new(0, -0.1, -2.9) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                crack = function() -- Line: 4814
                    -- upvalues: u199 (ref), PrimaryPart (copy), u208 (copy), u202 (ref), u72 (ref), u156 (copy)
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -0.1, -2.9) * CFrame.Angles(0, 3.141592653589793, 0));
                    task.delay(0.91, function() -- Line: 4817
                        -- upvalues: u208 (ref), u202 (ref)
                        u208();
                        u202:Stop(0);
                    end);
                    u72({ u156, u199 }, 6, 0.065);
                end
            }
        };
        v499["Energy Barrage"] = {
            VictimAnim = 96013088878070,
            DontCFrame = true,
            DontRagdoll = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, -3.15) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                start = function() -- Line: 4837
                    -- upvalues: u199 (ref), PrimaryPart (copy), u208 (copy), u202 (ref)
                    tick();
                    u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -3.15) * CFrame.Angles(0, 3.141592653589793, 0));
                    task.delay(1.2, function() -- Line: 4841
                        -- upvalues: u199 (ref), u208 (ref), u202 (ref), PrimaryPart (ref)
                        shared.cfolder({
                            Name = "RootAnchor",
                            Parent = u199
                        }, 0.35);
                        u208();
                        u202:Stop(0);
                        shared.ragdoll({
                            time = 25,
                            hit = u199
                        });
                        u199:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -2, -3.75) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        u199.PrimaryPart.Velocity = Vector3.new(0, 0, 0);
                    end);
                end
            }
        };
        v499["Stone Slayer"] = {
            VictimAnim = 136858325228865,
            DontRagdoll = true,
            ForceStopAnim = true,
            DontCFrame = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 3, -8, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Tasks = {
                [8.55] = function() -- Line: 4875
                    -- upvalues: u199 (ref), u182 (copy), shared_intcheck_ret (copy), u202 (ref), u219 (copy), PrimaryPart (copy), u156 (copy)
                    local u573 = u199;
                    local v574 = 0;

                    while u182.IsPlaying and u182.TimePosition < 9.866666666666667 do
                        v574 = u182.TimePosition;

                        if shared_intcheck_ret.interrupted and v574 < 9.5 then
                            return;
                        end;

                        task.wait();
                    end;

                    if v574 < 9.5 and (shared_intcheck_ret.interrupted or not u182.IsPlaying) then
                        return;
                    end;

                    if not u573.Parent then
                        return;
                    end;

                    u202:AdjustSpeed(0);
                    local u575 = {};

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                            local Handle = descendant:FindFirstChild("Handle");

                            if Handle then
                                u575[Handle] = u199.Head.CFrame:toObjectSpace(Handle.CFrame);
                            end;
                        end;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://5868574236",
                        TimePosition = 0.35,
                        Volume = 4,
                        Parent = u573.PrimaryPart
                    }):Resume();
                    task.delay(0, function() -- Line: 4912
                        -- upvalues: u573 (copy), u219 (ref), PrimaryPart (ref), u575 (copy), u199 (ref)
                        if shared.checkjointbreaker(u573) then
                            return;
                        end;

                        for _, descendant in pairs(u573:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u573:SetAttribute("BreakJointed", true);
                        u573:BreakJoints();
                        u219();
                        task.wait();

                        for _, descendant in pairs(u573:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u573:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 110 + Vector3.new(25, 90, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;
                        end;

                        for i, v in pairs(u575) do
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u199.Head;
                            Weld.Part1 = i;
                            Weld.C0 = v;
                            Weld.Parent = i;
                        end;

                        u573.Humanoid.Health = 0;
                    end);
                    task.delay(0.065, function() -- Line: 4950
                        -- upvalues: u573 (copy), u156 (ref)
                        for _, v in pairs({ u573, u156 }) do
                            local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                            if PlayerFromCharacter2 then
                                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                    Effect = "Camshake",
                                    Intensity = 15,
                                    Last = 0.5
                                });
                            end;
                        end;
                    end);
                    u573:SetAttribute("Finisherd", true);
                    task.delay(0.25, function() -- Line: 4965
                        -- upvalues: u573 (copy), u156 (ref)
                        require(game.ServerStorage.Hitbox):CheckCollision({
                            dmg = 0,
                            breaktrees = true,
                            time = 4.4,
                            AccurateCheck = true,
                            hit = u573,
                            caller = u156
                        });
                    end);
                end
            }
        };
        v499["Nuclear Impact"] = {
            VictimAnim = 73060038714979,
            DontRagdoll = true,
            ForceStopAnim = true,
            DontCFrame = true,
            DontStopVicAnimationOnAnchorDeletion = true,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 0, -11, -1, 0, 0, 0, 1, 0, 0, 0, -1),
            Tasks = {
                [21.42] = function() -- Line: 4997
                    -- upvalues: u199 (ref), u202 (ref), u219 (copy), PrimaryPart (copy), u156 (copy)
                    local u576 = u199;
                    u202:AdjustSpeed(0);
                    local u577 = {};

                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                            local Handle = descendant:FindFirstChild("Handle");

                            if Handle then
                                u577[Handle] = u199.Head.CFrame:toObjectSpace(Handle.CFrame);
                            end;
                        end;
                    end;

                    task.delay(0, function() -- Line: 5019
                        -- upvalues: u576 (copy), u219 (ref), PrimaryPart (ref), u577 (copy), u199 (ref)
                        if shared.checkjointbreaker(u576) then
                            return;
                        end;

                        for _, descendant in pairs(u576:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u576:SetAttribute("BreakJointed", true);
                        u576:BreakJoints();
                        u219();
                        task.wait();

                        for _, descendant in pairs(u576:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(u576:GetChildren()) do
                            if child:IsA("Part") then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = PrimaryPart.CFrame.lookVector * 110 + Vector3.new(25, 90, 0);
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;
                        end;

                        for i, v in pairs(u577) do
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u199.Head;
                            Weld.Part1 = i;
                            Weld.C0 = v;
                            Weld.Parent = i;
                        end;

                        u576.Humanoid.Health = 0;
                    end);
                    task.delay(0.065, function() -- Line: 5057
                        -- upvalues: u576 (copy), u156 (ref)
                        for _, v in pairs({ u576, u156 }) do
                            local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                            if PlayerFromCharacter2 then
                                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                    Effect = "Camshake",
                                    Intensity = 15,
                                    Last = 0.5
                                });
                            end;
                        end;
                    end);
                    u576:SetAttribute("Finisherd", true);
                    task.delay(0.25, function() -- Line: 5072
                        -- upvalues: u576 (copy), u156 (ref)
                        require(game.ServerStorage.Hitbox):CheckCollision({
                            dmg = 0,
                            breaktrees = true,
                            time = 4.4,
                            AccurateCheck = true,
                            hit = u576,
                            caller = u156
                        });
                    end);
                end
            }
        };
        v499.Insect = {
            VictimAnim = 70500126966316,
            GrabOffset = CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0),
            Markers = {
                flick = function() -- Line: 5095
                    -- upvalues: u208 (copy), u72 (ref), u156 (copy), u199 (ref), u219 (copy), u90 (ref)
                    u208();
                    u72({ u156, u199 }, 6, 0.15);
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                    BodyVelocity.Velocity = u156.PrimaryPart.CFrame.lookVector * 500 + Vector3.new(0, 50, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    game.Debris:AddItem(BodyVelocity, 0.2);
                    local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                    BodyAngularVelocity.Name = "BAV";
                    local math_random_ret = math.random(5, 10);
                    local math_random_ret2 = math.random(1, 5);
                    BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(2, 6));
                    BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                    BodyAngularVelocity.Parent = u199.PrimaryPart;
                    game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                    local u578 = u199;
                    shared.sfx({
                        SoundId = "rbxassetid://74450756836645",
                        Volume = 3,
                        Parent = u578.Torso
                    }):Play();
                    require(game.ServerStorage.Hitbox):CheckCollision({
                        dmg = 0,
                        time = 3,
                        NoCrater = true,
                        nosound = true,
                        AccurateCheck = true,
                        IgnoreRankedWalls = true,
                        CraterTime = 3,
                        hit = u578,

                        callback = function(p579, p580) -- Line: 5132, Name: callback
                            -- upvalues: u90 (ref), u578 (copy), u156 (ref)
                            local v581, v582 = u90({
                                dir = Vector3.new(0, -37.5, 0),
                                orig = u578.PrimaryPart.Position
                            });

                            if not (v581 and (not p580 and (u578.Parent and (u578.PrimaryPart and u578.PrimaryPart.Parent)))) then
                                return;
                            end;

                            for _, v in pairs({ u578, u156 }) do
                                local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                                if PlayerFromCharacter2 then
                                    game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                        Effect = "Camshake",
                                        Intensity = 8,
                                        Last = 0.75
                                    });
                                end;
                            end;

                            task.spawn(function() -- Line: 5153
                                -- upvalues: u578 (ref)
                                u578.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u578:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;

                                game:GetService("RunService").Heartbeat:Wait();
                                u578.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u578:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;
                            end);
                            shared.sfx({
                                SoundId = "rbxassetid://14700241589",
                                Volume = 5,
                                CFrame = CFrame.new(v582)
                            }):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://14392660963",
                                Volume = 7,
                                CFrame = CFrame.new(v582)
                            }):Play();
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v582 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -24, 0),
                                amount = 6,
                                nosound = true,
                                size = 0.3
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v582 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 6,
                                nosound = true,
                                sizemult = 1.35,
                                size = 2
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v582 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 9,
                                nosound = true,
                                sizemult = 1.75,
                                size = 3
                            });
                        end,

                        caller = u156
                    });
                end
            }
        };
        v499["Fly High"] = {
            VictimAnim = 136857536023148,
            DontRestoreVictimCollisions = true,
            GrabOffset = CFrame.new(0, 0, 0),
            EndOffset = CFrame.new(0, 0, 0),

            Startup = function(p583) -- Line: 5222, Name: Startup
                -- upvalues: u86 (ref)
                u86({
                    SoundId = "rbxassetid://93273930314761",
                    Volume = 2,
                    Parent = p583.Torso
                }):Play();
            end,

            Markers = {
                throw = function() -- Line: 5231
                    -- upvalues: u199 (ref)
                    for _, descendant in pairs(u199:GetDescendants()) do
                        if descendant:IsA("Decal") or descendant:IsA("BillboardGui") then
                            descendant:Destroy();
                        end;

                        if descendant:IsA("Part") or (descendant:IsA("MeshPart") or descendant:IsA("UnionOperation")) then
                            descendant.Transparency = 1;
                            descendant.CollisionGroup = "untouchable";
                        end;
                    end;

                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u199;
                    shared.ragdoll({
                        time = 30,
                        hit = u199
                    });
                end
            }
        };
        v499.Telekinesis = {
            VictimAnim = 132014753376350,
            DontCFrame = true,
            DontRagdoll = true,
            GrabOffset = CFrame.new(0, 0, -3),
            Markers = {
                crack = function() -- Line: 5263
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref)
                    u72({ u156, u199 }, 3);
                end,

                send = function() -- Line: 5267
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u202 (ref), u208 (copy), u219 (copy), u90 (ref)
                    u72({ u156, u199 }, 6);
                    local v584 = u156.PrimaryPart.CFrame * CFrame.new(0, 3, -11) * CFrame.Angles(0, 3.141592653589793, 0);
                    u202:Stop(0);
                    u208();
                    u199:PivotTo(v584);
                    task.delay(0.065, function() -- Line: 5276
                        -- upvalues: u199 (ref)
                        shared.ragdoll({
                            time = 20,
                            hit = u199
                        });
                    end);
                    u219();
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                    BodyVelocity.Velocity = -u156.PrimaryPart.CFrame.RightVector * 150 + Vector3.new(0, 60, 0);
                    BodyVelocity.Parent = u199.PrimaryPart;
                    game.Debris:AddItem(BodyVelocity, 0.15);
                    local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                    BodyAngularVelocity.Name = "BAV";
                    local math_random_ret = math.random(5, 10);
                    local math_random_ret2 = math.random(1, 5);
                    BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(2, 6));
                    BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                    BodyAngularVelocity.Parent = u199.PrimaryPart;
                    game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                    local u585 = u199;
                    require(game.ServerStorage.Hitbox):CheckCollision({
                        dmg = 0,
                        time = 3,
                        NoCrater = true,
                        nosound = true,
                        AccurateCheck = true,
                        IgnoreRankedWalls = true,
                        CraterTime = 3,
                        hit = u585,

                        callback = function(p586, p587) -- Line: 5310, Name: callback
                            -- upvalues: u90 (ref), u585 (copy), u156 (ref)
                            local v588, v589 = u90({
                                dir = Vector3.new(0, -37.5, 0),
                                orig = u585.PrimaryPart.Position
                            });

                            if not (v588 and (not p587 and (u585.Parent and (u585.PrimaryPart and u585.PrimaryPart.Parent)))) then
                                return;
                            end;

                            for _, v in pairs({ u585, u156 }) do
                                local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(v);

                                if PlayerFromCharacter2 then
                                    game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter2, {
                                        Effect = "Camshake",
                                        Intensity = 8,
                                        Last = 0.75
                                    });
                                end;
                            end;

                            task.spawn(function() -- Line: 5331
                                -- upvalues: u585 (ref)
                                u585.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u585:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;

                                game:GetService("RunService").Heartbeat:Wait();
                                u585.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -250, 0);

                                for _, child in pairs(u585:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.AssemblyLinearVelocity = Vector3.new(0, -250, 0);
                                    end;
                                end;
                            end);
                            shared.sfx({
                                SoundId = "rbxassetid://14700241589",
                                Volume = 5,
                                CFrame = CFrame.new(v589)
                            }):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://14392660963",
                                Volume = 7,
                                CFrame = CFrame.new(v589)
                            }):Play();
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v589 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -24, 0),
                                amount = 6,
                                nosound = true,
                                size = 0.3
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v589 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 6,
                                nosound = true,
                                sizemult = 1.35,
                                size = 2
                            });
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v589 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 9,
                                nosound = true,
                                sizemult = 1.75,
                                size = 3
                            });
                        end,

                        caller = u156
                    });
                end
            }
        };
        v499.Wipe = {
            VictimAnim = 77697087877839,
            GrabOffset = CFrame.new(0, 0, -6) * CFrame.Angles(0, 3.141592653589793, 0),
            EndOffset = CFrame.new(0, -1.5, -6) * CFrame.Angles(1.5707963267948966, 3.141592653589793, 0),
            Markers = {
                laser = function() -- Line: 5473
                    -- upvalues: u204 (ref), u202 (ref), u208 (copy), u199 (ref)
                    if u204 and shared.p(u204) then
                        game.ReplicatedStorage.Replication:FireClient(shared.p(u204), {
                            Type = "FlashTemp"
                        });
                    end;

                    u202:AdjustSpeed(0.5);
                    task.delay(1.35, function() -- Line: 5488
                        -- upvalues: u208 (ref), u199 (ref)
                        u208();
                        shared.cfolder({
                            Name = "RootAnchor",
                            Parent = u199
                        }, 0.1);

                        for _, child in pairs(u199:GetChildren()) do
                            if child:IsA("BasePart") then
                                spawn(function() -- Line: 5498
                                    -- upvalues: child (copy)
                                    local v590 = tick();

                                    while tick() - v590 <= 0.15 and task.wait() do
                                        child.Velocity = Vector3.new(0, 0, 0);
                                    end;
                                end);
                            end;
                        end;
                    end);
                end
            }
        };
        v499["Sumo Slap"] = {
            VictimAnim = 139896484333492,
            ForceStopAnim = true,
            GrabOffset = CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0),
            Tasks = {
                [5.65] = function() -- Line: 5520
                    -- upvalues: u72 (ref), u156 (copy), u199 (ref), u208 (copy), u219 (copy), u210 (copy)
                    u72({ u156, u199 }, 8);
                    u208();
                    shared.ragdoll({
                        time = 20,
                        hit = u199
                    });
                    u219();
                    local v591 = {};
                    local math_random_ret = math.random(50, 80);
                    v591.Velocity = Vector3.new(0, math_random_ret, 0);
                    v591.DeletionTime = Random.new():NextNumber(0.1, 0.125);
                    u210(v591);
                end
            }
        };

        if v198 then
            local v592 = v198;

            if not (v592:GetAttribute("KillEmoteBegan") or (not v592 or v592:FindFirstChild("KillEmoteFinished"))) then
                v592:FindFirstChild("Humanoid");
                v592:FindFirstChild("HumanoidRootPart");
                local u593 = v499[u162];

                if not u593 then
                    return warn("no data");
                end;

                for _, child in pairs(v592:GetChildren()) do
                    if tostring(child) == "RootAnchor" then
                        child:Destroy("");
                    end;
                end;

                shared.cfolder({
                    Name = "KillEmoteFinished",
                    Parent = v592
                });
                v592:SetAttribute("KillEmoteBegan", true);
                local _ = PrimaryPart.CFrame;
                warn("d");
                local u594 = v592;
                local v595 = u594;
                local v596 = u594;
                u594 = v595;
                v596 = v595;
                local u597 = {};
                local u598 = {};
                local u599 = {};

                for _, v in pairs({ v592 }) do
                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            local PropertyChangedSignal = descendant:GetPropertyChangedSignal("CollisionGroup");
                            table.insert(u597, PropertyChangedSignal:Once(function() -- Line: 5574
                                -- upvalues: descendant (copy)
                                descendant.CollisionGroup = "nocol";
                            end));
                            table.insert(u598, descendant);
                        end;
                    end;
                end;

                local math_random_ret = math.random(1, 100000);
                local ObjectValue = Instance.new("ObjectValue");
                ObjectValue.Value = u156;
                ObjectValue.Name = "#PLAYERBIND";
                ObjectValue:SetAttribute("Person", (tostring(v592)));
                ObjectValue:SetAttribute("Random", math_random_ret);
                ObjectValue.Parent = game.ServerStorage.Replication;
                table.insert(u183, ObjectValue);
                v592.Archivable = true;
                shared.unragdoll({
                    deadbypass = true,
                    hit = v592
                });
                shared.cfolder({
                    Name = "Freeze",
                    Parent = v595
                }, 30);
                local u600 = nil;
                local u601 = nil;
                local u602 = false;
                local u603 = { "Wombo Combo" };

                if v592:GetAttribute("NPC") then
                    v592:SetAttribute("Respawn", (tostring(u156)));
                end;

                u204 = v592;
                local ForceField = Instance.new("ForceField");
                ForceField.Visible = false;
                ForceField.Name = "AbsoluteImmortal";
                ForceField.Parent = v592;
                local shared_cfolder_ret2 = shared.cfolder({
                    Name = "KillEmoteInProgress",
                    Parent = u156
                }, 30);
                table.insert(u183, shared_cfolder_ret2);

                if not (v592:GetAttribute("NPC") or (table.find(u603, u162) or (u162 == "Wombo Combo" or (workspace:GetAttribute("RankedOnes") or workspace:GetAttribute("RankedTwos"))))) then
                    wait();

                    if shared_intcheck_ret.interrupted then
                        return;
                    end;

                    if not (v592.Parent and (v592.PrimaryPart and shared.p(v592))) then
                        shared.cfolder({
                            Name = "CancelEmote",
                            Parent = u156
                        }, 0.1);

                        return;
                    end;

                    for _, child in pairs(workspace.Live:GetChildren()) do
                        if child:GetAttribute("NPC") and (child.Name ~= "Weakest Dummy" and child:GetAttribute("Person") == tostring(v592)) then
                            child:Destroy();
                        end;
                    end;

                    v592:SetAttribute("ClonedChar", true);

                    if shared.p(v592) then
                        shared.p(v592):SetAttribute("ClonedChar", true);
                        shared.p(v592):SetAttribute("Random", (tostring(math_random_ret)));
                    end;

                    u600 = v592:Clone();
                    local v604 = u600:FindFirstChildOfClass("ForceField");

                    if v604 then
                        table.insert(u183, v604);
                    end;

                    task.delay(30, function() -- Line: 5668
                        -- upvalues: u600 (ref)
                        if u600 and u600.Parent then
                            u600:Destroy();
                        end;
                    end);
                    local u605 = false;

                    local function u606() -- Line: 5674
                        -- upvalues: u605 (ref), u602 (ref), u203 (ref), u600 (ref)
                        if not u605 then
                            u605 = true;

                            if u602 or u203 then
                                return;
                            end;

                            for _, child in pairs(u600:GetChildren()) do
                                if tostring(child) == "RootAnchor" then
                                    child:Destroy("");
                                end;
                            end;

                            wait();
                            shared.ragdoll({
                                time = 10,
                                hit = u600
                            });
                            task.delay(5, function() -- Line: 5692
                                -- upvalues: u600 (ref)
                                if u600 then
                                    u600:Destroy();
                                end;
                            end);
                        end;
                    end;

                    if not (shared_cfolder_ret2 and shared_cfolder_ret2.Parent) then
                        u606();

                        return;
                    end;

                    shared_cfolder_ret2.Destroying:Once(function() -- Line: 5702
                        -- upvalues: u606 (copy)
                        u606();
                    end);

                    if shared.p(v592) then
                        local shared_p_ret = shared.p(v592);
                        local u607 = u600.Destroying:Once(function() -- Line: 5740
                            -- upvalues: PlayerFromCharacter (copy), shared_p_ret (copy), math_random_ret (copy)
                            if (PlayerFromCharacter:GetAttribute("DiedTime") or 0) < 2 and (shared_p_ret:GetAttribute("ClonedChar") and shared_p_ret:GetAttribute("Random") == tostring(math_random_ret)) then
                                shared_p_ret:LoadCharacter("");
                            end;
                        end);
                        task.delay(30, function() -- Line: 5746
                            -- upvalues: u607 (ref)
                            if u607 then
                                u607:Disconnect();
                            end;
                        end);
                    end;

                    u600:SetAttribute("NPC", true);
                    u600:SetAttribute("EmoteThing", true);
                    u600:SetAttribute("Person", (tostring(v592)));
                    u600.Parent = workspace.Live;
                    game.ReplicatedStorage.Replication:FireClient(shared.p(v592), {
                        Type = "HideHumanoidProperties",
                        Humanoid = u600:FindFirstChildOfClass("Humanoid")
                    });
                    u600:PivotTo(v592.PrimaryPart.CFrame);
                    u600.Name = tostring(u600) .. "_Clone";
                    v592:SetAttribute("CloneOwner", (tostring(u600)));
                    local ObjectValue2 = Instance.new("ObjectValue");
                    ObjectValue2.Name = "NewCam";
                    ObjectValue2.Value = u600;
                    ObjectValue2.Parent = v592;
                    (function() -- Line: 5794
                        -- upvalues: u600 (ref)
                        for _, descendant in pairs(u600:GetDescendants()) do
                            if descendant:IsA("Script") or descendant:IsA("LocalScript") then
                                descendant.Enabled = false;
                            end;

                            if descendant:IsA("Accessory") and descendant:GetAttribute("Cfoldered") then
                                descendant:Destroy();
                            end;

                            if descendant:IsA("BodyMover") then
                                descendant:Destroy("");
                            end;

                            if tostring(descendant) == "RagdollRootWeld" and descendant:IsA("Weld") then
                                descendant:Destroy("");
                            end;
                        end;
                    end)();
                    u204 = v592;
                    tostring(v592);
                    local ForceField2 = Instance.new("ForceField");
                    ForceField2.Name = "AbsoluteImmortal";
                    ForceField2.Visible = false;
                    ForceField2.Parent = u204;
                    u30(u204);
                    task.delay(0.5, function() -- Line: 5825
                        -- upvalues: u204 (ref)
                        if u204 and u204.Parent then
                            u204:SetPrimaryPartCFrame(CFrame.new(40000, 40000, 40000));
                        end;
                    end);
                    v592.PrimaryPart.Anchored = true;
                    u594 = u600;
                    u594:FindFirstChild("Humanoid");
                    u594:FindFirstChild("HumanoidRootPart");
                    v592 = u600;
                end;

                local u608 = {};

                if not u593.CanRotate then
                    local shared_cfolder_ret3 = shared.cfolder({
                        Name = "NoRotate",
                        Parent = u156
                    }, 30);
                    table.insert(u608, shared_cfolder_ret3);
                    table.insert(u183, shared_cfolder_ret3);
                end;

                table.insert(u608, shared_cfolder_ret2);

                if u593.VictimSfx then
                    local v609 = u86({
                        SoundId = u593.VictimSfx,
                        Parent = u594.Torso,
                        Volume = u593.VictimSfxVolume or 2
                    });
                    v609:Play();
                    table.insert(u183, v609);
                end;

                if table.find(u603, u162) then
                    local ForceField2 = Instance.new("ForceField");
                    ForceField2.Name = "AbsoluteImmortal";
                    ForceField2.Visible = false;
                    ForceField2.Parent = u204;
                end;

                task.delay(0.1, function() -- Line: 5871
                    -- upvalues: u204 (ref), u603 (copy), u162 (ref), shared_cfolder_ret2 (copy), u601 (ref), u602 (ref)
                    if u204 and (u204.Parent and (not table.find(u603, u162) and (shared_cfolder_ret2 and shared_cfolder_ret2.Parent))) then
                        u204:SetAttribute("DiedEmote", tick());
                        local v610 = ({
                            ["Final Spark"] = 12
                        })[u162] or 6;

                        if not workspace:GetAttribute("SkipTime") then
                            workspace:SetAttribute("SkipTime", v610 - 1);
                        end;

                        local shared_p_ret = shared.p(u204);

                        if shared_p_ret then
                            u601 = task.delay(v610, function() -- Line: 5893
                                -- upvalues: u602 (ref), shared_p_ret (copy)
                                if u602 then
                                    return;
                                end;

                                game.ReplicatedStorage.Replication:FireClient(shared_p_ret, {
                                    Type = "CanSkip"
                                });
                            end);
                        end;
                    end;
                end);
                local shared_cfolder_ret3 = shared.cfolder({
                    Name = "DelayRespawn",
                    Parent = u204 or v592
                }, 30);
                table.insert(u183, shared_cfolder_ret3);
                shared_cfolder_ret3:SetAttribute("Owner", (tostring(u156)));
                shared_cfolder_ret3:SetAttribute("Custom", true);
                table.insert(u201, shared_cfolder_ret3);
                local ForceField2 = Instance.new("ForceField");
                ForceField2.Visible = false;
                game.Debris:AddItem(ForceField2, 25);
                table.insert(u183, ForceField2);
                u199 = u594;
                local u611 = u199;
                local AnimationPlayer = require(u594.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v613(p612) -- Line: 5931
                    -- upvalues: AnimationPlayer (copy), u594 (copy)
                    return AnimationPlayer.playAnimation(u594:FindFirstChild("Humanoid"), p612);
                end;

                if script_VFX[u162] then
                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
                    Accessory.Parent = u156;
                    Accessory:SetAttribute("EmoteProperty", true);
                    table.insert(u183, Accessory);
                    game.ReplicatedStorage.Replication:FireAllClients({
                        Type = "ReplicateEmoteVfx",
                        SpecificModule = nil,
                        Character = u156,
                        Victim = u594,
                        CutsceneBind = u204,
                        RealBind = Accessory,
                        vfxName = u162,
                        AnimSent = typeof(u165.Animation) == "Instance" and u182.Animation.AnimationId or u165.Animation
                    });
                end;

                if u593.StartTime then
                    u182:AdjustSpeed(0);
                    task.delay(u593.StartTime, function() -- Line: 5964
                        -- upvalues: u182 (copy)
                        u182:AdjustSpeed(1);
                    end);
                end;

                if u593.Startup then
                    u593.Startup(u594);
                end;

                if u593.Markers then
                    for i, v in pairs(u593.Markers) do
                        local u614 = nil;
                        u614 = u182:GetMarkerReachedSignal(i):Connect(function() -- Line: 5974
                            -- upvalues: shared_intcheck_ret (copy), u611 (ref), u614 (ref), u593 (copy), v (copy)
                            if not shared_intcheck_ret.interrupted and workspace.Live:FindFirstChild((tostring(u611))) then
                                if u614 and not u593.DontDisconnectMarkers then
                                    u614:Disconnect();
                                end;

                                return v();
                            end;
                        end);
                        table.insert(u183, u614);
                        task.delay(22, function() -- Line: 5986
                            -- upvalues: u614 (ref)
                            if u614 then
                                return u614:Disconnect();
                            end;
                        end);
                    end;
                end;

                if u593.Tasks then
                    for i, v in pairs(u593.Tasks) do
                        local u615 = nil;
                        u615 = task.delay(i, function() -- Line: 5996
                            -- upvalues: shared_intcheck_ret (copy), u611 (ref), u183 (copy), u615 (ref), v (copy)
                            if shared_intcheck_ret.interrupted or not workspace.Live:FindFirstChild((tostring(u611))) then
                                return;
                            end;

                            if table.find(u183, u615) then
                                table.remove(u183, table.find(u183, u615));
                            end;

                            v();
                        end);
                        table.insert(u183, u615);
                    end;
                end;

                local u616;

                if u593.VictimAnim then
                    u616 = v613(u593.VictimAnim);
                    u616:Play();
                    u202 = u616;
                    stopAtEnd(u616, shared_intcheck_ret);
                    task.delay(0.15, function() -- Line: 6021
                        -- upvalues: u593 (copy), u616 (ref), u182 (copy)
                        if not u593.StartTime then
                            u616.TimePosition = 0.15;
                            u182.TimePosition = 0.15;
                            wait(0.1);
                            u616.TimePosition = 0.25;
                            u182.TimePosition = 0.25;
                        end;
                    end);

                    if u593.ForceStopAnim then
                        table.insert(u201, u616);
                    end;
                else
                    u616 = nil;
                end;

                local shared_cfolder_ret4 = shared.cfolder({
                    Name = "RootAnchor",
                    Parent = u594
                });
                game.Debris:AddItem(shared_cfolder_ret4, 30);
                table.insert(u201, shared_cfolder_ret4);
                table.insert(u183, shared_cfolder_ret4);

                if u593.GrabOffset then
                    v206({
                        offset = u593.GrabOffset,
                        hit = u594,
                        anchor = shared_cfolder_ret4
                    });
                    u200 = u593.GrabOffset;
                    u611:SetPrimaryPartCFrame(PrimaryPart.CFrame * u200);
                end;

                task.delay(1, function() -- Line: 6060
                    -- upvalues: u156 (copy), shared_intcheck_ret (copy)
                    if not u156:FindFirstChild("KillEmoteInProgress") then
                        return shared_intcheck_ret(true);
                    end;
                end);
                spawn(function() -- Line: 6066
                    -- upvalues: u594 (ref), u598 (copy), u599 (copy), u183 (copy), u204 (ref), u602 (ref), u597 (copy), shared_cfolder_ret3 (copy), shared_cfolder_ret4 (copy), u608 (copy), u601 (ref), u156 (copy), u75 (ref), u600 (ref), u203 (ref), u199 (ref), u593 (copy), u200 (ref), u616 (ref), shared_intcheck_ret (copy)
                    for _, v in pairs({ u594 }) do
                        local u618 = v.DescendantAdded:connect(function(p617) -- Line: 6069
                            -- upvalues: u598 (ref)
                            if p617:IsA("BasePart") then
                                p617.CollisionGroup = "nocol";
                                table.insert(u598, p617);
                            end;
                        end);
                        task.delay(30, function() -- Line: 6076
                            -- upvalues: u618 (ref)
                            if u618 then
                                return u618:Disconnect();
                            end;
                        end);
                        table.insert(u599, u618);
                        table.insert(u183, u618);

                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CollisionGroup = "nocol";
                                table.insert(u598, descendant);
                            end;
                        end;
                    end;

                    local math_random_ret2 = math.random(1, 1000);

                    if u204 then
                        u204:SetAttribute("NumeroRandomGen", math_random_ret2);
                    end;

                    local function u624() -- Line: 6096
                        -- upvalues: u602 (ref), u597 (ref), shared_cfolder_ret3 (ref), shared_cfolder_ret4 (ref), u608 (ref), u601 (ref), u156 (ref), u75 (ref), u600 (ref), u204 (ref), math_random_ret2 (copy), u203 (ref), u199 (ref), u593 (ref), u200 (ref), u616 (ref), shared_intcheck_ret (ref), u598 (ref), u599 (ref)
                        if u602 then
                            return warn("double fire");
                        end;

                        for _, v in pairs(u597) do
                            v:Disconnect();
                        end;

                        u602 = true;

                        if shared_cfolder_ret3 then
                            shared_cfolder_ret3:Destroy("");
                        end;

                        if not shared_cfolder_ret4:GetAttribute("ImportedEarlyRelease") then
                            for _, v in pairs(u608) do
                                v:Destroy("");
                            end;
                        end;

                        if u601 then
                            task.cancel(u601);
                        end;

                        if workspace.Live:FindFirstChild((tostring(u156))) then
                            u75(u156);
                        end;

                        local v619 = u600;
                        local v620 = v619 and v619:FindFirstChild("AbsoluteImmortal");

                        if v620 then
                            v620:Destroy("");
                        end;

                        if u600 and u204 then
                            local v621 = 5.5;

                            for _, child in pairs(workspace.Live:GetChildren()) do
                                if tostring(child) == tostring(u204) then
                                    if child:GetAttribute("NumeroRandomGen") == math_random_ret2 then
                                        local u622 = child:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6140
                                            -- upvalues: u600 (ref)
                                            game.Debris:AddItem(u600, 3.5);
                                        end);
                                        task.delay(v621 - 0.5, function() -- Line: 6144
                                            -- upvalues: u622 (ref)
                                            if u622 then
                                                return u622:Disconnect();
                                            end;
                                        end);
                                    else
                                        v621 = 2;
                                    end;
                                end;
                            end;

                            game.Debris:AddItem(u600, v621);
                        end;

                        if u203 then
                            return;
                        end;

                        if not workspace.Live:FindFirstChild((tostring(u199))) then
                            return;
                        end;

                        if u593.EndOffset then
                            u200 = u593.EndOffset;
                        end;

                        if not (u593.DontCFrame or (shared_cfolder_ret4:GetAttribute("ImportedEarlyRelease") or not u199.PrimaryPart)) then
                            u199:SetPrimaryPartCFrame(u156.PrimaryPart.CFrame * u200);
                        end;

                        if u616 then
                            if u616 and not (u593.DontStopVicAnimationOnAnchorDeletion or shared_cfolder_ret4:GetAttribute("ImportedEarlyRelease")) then
                                u616:Stop(0);
                            end;

                            if shared_intcheck_ret.interrupted then
                                u616:Stop(0);
                            end;
                        end;

                        if not u593.DontRagdoll or u593.DontRagdoll and shared_intcheck_ret.interrupted then
                            shared.ragdoll({
                                time = 15,
                                hit = u199
                            });
                        end;

                        if not u593.DontRestoreVictimCollisions then
                            u199.DescendantAdded:Connect(function(p623) -- Line: 6191
                                if p623:IsA("BasePart") then
                                    p623.CollisionGroup = p623.Name:find("Hitbox_") and "limbs" or "Invisible";
                                end;
                            end);

                            for _, descendant in pairs(u199:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CollisionGroup = descendant.Name:find("Hitbox_") and "limbs" or "Invisible";
                                end;
                            end;
                        end;

                        table.clear(u598);

                        for _, v in pairs(u599) do
                            v:Disconnect();
                        end;
                    end;

                    task.delay(0.1, function() -- Line: 6209
                        -- upvalues: shared_cfolder_ret4 (ref), u624 (copy)
                        if not shared_cfolder_ret4.Parent then
                            u624();
                        end;
                    end);
                    shared_cfolder_ret4:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 6215
                        -- upvalues: shared_cfolder_ret4 (ref), u624 (copy)
                        if not shared_cfolder_ret4.Parent then
                            u624();
                        end;
                    end);
                end);
            end;
        end;
    end;

    if u165.Startup and not shared_intcheck_ret.interrupted then
        u165.Startup(u183, u182, u195, u165, shared_intcheck_ret, u184);

        if u165.Key and u162 ~= "The Hunt" then
            local table_find_ret = table.find({ "First", "Second", "Third", "Fourth", "Fifth", "Sixth", "Seventh", "Eighth", "Ninth", "Tenth" }, string.gsub(u162, " Key", ""));
            local v625 = Info.KeyOffsets[table_find_ret];
            local Attachment = Instance.new("Attachment");
            Attachment:SetAttribute("EmoteProperty", true);
            table.insert(u183, Attachment);
            Attachment.Parent = u156.PrimaryPart;
            Attachment.CFrame = v625;
            local v626 = script.ImpactGlow2:Clone();
            v626.Parent = Attachment;
            v626:Emit(5);
            shared.sfx({
                SoundId = "rbxassetid://16748459318",
                Volume = 0.85,
                Parent = Attachment
            }):Play();
        end;

        if u165.Dual then
            if u165.Dual.Freeze == nil then
                u182:AdjustSpeed(0);
                u182.TimePosition = 0;
            end;

            local v627 = false;
            local Tagged = CollectionService2:GetTagged(u165.Tag);

            if u159 and not (u165.Dual.SyncWhenTagged and table.find(Tagged, u159:FindFirstChild("DoingEmote"))) then
                table.insert(Tagged, u159:FindFirstChild("DoingEmote"));
            end;

            local v628 = false;

            if u165.Dual.Dead or u165.Dual.AllowDead ~= false then
                for _, child in pairs(workspace.Live:GetChildren()) do
                    local v629 = child:FindFirstChildOfClass("Humanoid");
                    local PrimaryPart = child.PrimaryPart;

                    if v629 and (child ~= u156 and (v629.Health == 0 and (child:FindFirstChild("Ragdoll") and (PrimaryPart and ((PrimaryPart.Position - u156.PrimaryPart.Position).magnitude <= 16 and not table.find(Tagged, child.PrimaryPart)))))) then
                        local _ = { child.PrimaryPart };
                        shared.unragdoll({
                            deadbypass = true,
                            hit = child
                        });
                        u1:Play(child, u162, nil, u156);

                        return;
                    end;
                end;
            end;

            if not (u159 or (u162 == "Blammed" or (u162 == "Blammed GF" or (u162 == "Pico" or (u162 == "Philly Nice" or (u162 == "South" or (u162 == "Pillow" or (u162 == "Low" or u162 == "M.O.M")))))))) then
                for _, child in pairs(workspace.Live:GetChildren()) do
                    local v630 = child:FindFirstChildOfClass("Humanoid");
                    local PrimaryPart = child.PrimaryPart;

                    if v630 and (child ~= u156 and (v630.Health > 0 and (child:GetAttribute("StayPutDaze") and not (child:FindFirstChild("DoingEmote") or (not PrimaryPart or (PrimaryPart.Position - u156.PrimaryPart.Position).magnitude > 16))))) then
                        u1:Play(child, u162, nil, u156);

                        return;
                    end;
                end;
            end;

            for _, v in pairs(Tagged) do
                local Parent = v.Parent;

                if Parent ~= u156 and Parent then
                    local CFrame2 = u156.PrimaryPart.CFrame;
                    local Position = Parent.PrimaryPart.Position;
                    local unit = (Vector3.new(Position.X, CFrame2.p.Y, Position.Z) - CFrame2.p).unit;
                    local v631 = CFrame2.LookVector:Dot(unit);
                    local math_acos_ret = math.acos(v631);

                    if (math.deg(math_acos_ret) <= 90 and (Parent.PrimaryPart.Position - u156.PrimaryPart.Position).magnitude <= 8 or (Parent == u159 or v628)) and not (u156:FindFirstChild("Ragdoll") and not u165.Dual.Dead or (Parent ~= u159 and u159 or u1.CircusApart(u156, Parent))) then
                        local _ = u165.Dual.Dead;

                        for _, v2 in pairs(CollectionService2:GetTagged(u165.Tag)) do
                            local Parent2 = v2.Parent;

                            if Parent2 == u156 or Parent2 == Parent then
                                CollectionService2:RemoveTag(v2, u165.Tag);
                            end;
                        end;

                        local u632 = {};
                        local v633 = nil;

                        for _, v2 in pairs({ Parent, u156 }) do
                            local u634 = v2;

                            for _, v3 in pairs(CollectionService2:GetTagged(v2.Name .. "syncui")) do
                                game:GetService("Debris"):AddItem(v3, 0);
                            end;

                            local shared_cfolder_ret2 = shared.cfolder({
                                Name = "NoRotate",
                                Parent = u634
                            });
                            CollectionService2:AddTag(shared_cfolder_ret2, "RemoveOnLeave" .. Parent.Name);
                            CollectionService2:AddTag(shared_cfolder_ret2, "RemoveOnLeave" .. u156.Name);

                            if u165.Dual.CanRotate == true then
                                shared_cfolder_ret2.Name = "a";
                                shared.cfolder({
                                    Name = "",
                                    Parent = u634
                                }, 0.1);
                            elseif not (u165.Looped and (u162 ~= "Cart Ride" and not u165.Dual.CanRotate)) and u165.Dual.NoRotate ~= (1 / 0) then
                                game:GetService("Debris"):AddItem(shared_cfolder_ret2, u165.Dual.CanRotate or (u165.Dual.NoRotate or 3));
                            end;

                            shared_cfolder_ret2:SetAttribute("EmoteProperty", true);
                            table.insert(u183, shared_cfolder_ret2);

                            if u634 == u156 and not u165.Dual.RotateCheck then
                                local u635 = nil;
                                u635 = shared_cfolder_ret2:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6351
                                    -- upvalues: shared_cfolder_ret2 (copy), u632 (copy), u183 (copy), u635 (ref)
                                    if not shared_cfolder_ret2.Parent then
                                        for _, v3 in pairs(u632) do
                                            v3:Disconnect();
                                        end;

                                        for _, v3 in pairs(u183) do
                                            if typeof(v3) == "Instance" and (v3.Name == "NoRotate" and v3.Parent) then
                                                v3:Destroy();
                                            end;
                                        end;

                                        return u635:Disconnect();
                                    end;
                                end);
                                table.insert(u183, u635);
                            end;

                            local u636 = nil;
                            u636 = u634:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6367
                                -- upvalues: u634 (copy), Parent (copy), u156 (copy), u636 (ref)
                                if not u634.Parent then
                                    for _, v3 in pairs({ Parent, u156 }) do
                                        shared.cfolder({
                                            Name = "CancelEmote",
                                            Parent = v3
                                        }, 0.1);
                                    end;

                                    return u636:Disconnect();
                                end;
                            end);
                            table.insert(u183, u636);
                            v633 = shared_cfolder_ret2;
                            local v637 = nil;

                            for _, v3 in pairs(u634.Humanoid:GetPlayingAnimationTracks()) do
                                local v638 = u165.PairReaderAnimation or u165.Animation;
                                local v639;

                                if typeof(v638) == "Instance" then
                                    v639 = game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v638);
                                else
                                    v639 = "rbxassetid://" .. v638;
                                end;

                                local AnimationTwo = u165.AnimationTwo;

                                if AnimationTwo then
                                    if typeof(AnimationTwo) == "Instance" then
                                        game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v639);
                                        AnimationTwo = v639;
                                    else
                                        AnimationTwo = "rbxassetid://" .. AnimationTwo;
                                    end;
                                end;

                                if v3.Animation.AnimationId == v639 or AnimationTwo and v3.Animation.AnimationId == AnimationTwo then
                                    v637 = v3;
                                end;
                            end;

                            if not v637 then
                                for _, v3 in pairs({ Parent, u156 }) do
                                    shared.cfolder({
                                        Name = "CancelEmote",
                                        Parent = v3
                                    }, 0.1);
                                end;

                                break;
                            end;

                            if shared_cfolder_ret2.Parent and not u165.Dual.IntroToLoop then
                                local u640 = nil;
                                u640 = v637.Stopped:Once(function() -- Line: 6418
                                    -- upvalues: Parent (copy), u156 (copy), u640 (ref)
                                    for _, v3 in pairs({ Parent, u156 }) do
                                        shared.cfolder({
                                            Name = "CancelEmote",
                                            Parent = v3
                                        }, 0.1);
                                    end;

                                    return u640:Disconnect();
                                end);
                                table.insert(u632, u640);
                                table.insert(u183, u640);
                            end;

                            v637:AdjustSpeed(1);

                            if not u165.Dual.CallOnAccept then
                                v637.TimePosition = 0;
                            end;

                            if (u634 == u156 or u165.Dual.DoBoth) and u165.Dual.Callback then
                                if u165.Dual.CallOnAccept then
                                    task.spawn(function() -- Line: 6439
                                        -- upvalues: u156 (copy), Parent (copy), u183 (copy), u2 (ref), CollectionService2 (ref), shared_cfolder_ret2 (copy), u159 (ref), u165 (ref), u195 (copy), shared_intcheck_ret (copy)
                                        for _, v3 in pairs({ u156, Parent }) do
                                            local Animation = Instance.new("Animation");
                                            Animation.AnimationId = "rbxassetid://17465544429";
                                            local v641 = v3.Humanoid:LoadAnimation(Animation);
                                            v641:Play();
                                            table.insert(u183, v641);
                                        end;

                                        if game.PlaceId == 12360882630 or workspace:GetAttribute("RankedOnes") and game.PlaceId ~= 13635175275 then
                                            return;
                                        end;

                                        local v642 = u2.inv:Clone();
                                        v642:SetAttribute("EmoteProperty", true);
                                        table.insert(u183, v642);
                                        local PlayerFromCharacter2 = game.Players:GetPlayerFromCharacter(u156);
                                        local PlayerFromCharacter3 = game.Players:GetPlayerFromCharacter(Parent);
                                        local inv = PlayerFromCharacter2.PlayerGui:FindFirstChild("inv");

                                        if inv then
                                            inv:Destroy();
                                        end;

                                        local v643 = PlayerFromCharacter3 and (PlayerFromCharacter3.DisplayName or "?") or "?";
                                        CollectionService2:AddTag(v642, "RemoveOnLeave" .. (PlayerFromCharacter2 and (PlayerFromCharacter2.Name or "?") or "?"));
                                        local shared_cfolder_ret3 = shared.cfolder({
                                            Name = "RootAnchor"
                                        });
                                        shared.bindDeletion(shared_cfolder_ret3, shared_cfolder_ret2);
                                        shared_cfolder_ret3.Parent = u156;
                                        table.insert(u183, shared_cfolder_ret3);
                                        CollectionService2:AddTag(shared_cfolder_ret3, "RemoveOnLeave" .. (u159 or (PlayerFromCharacter3 or u156)).Name);
                                        local u644 = {};
                                        local u645 = {};

                                        for _, v3 in pairs({ u156, Parent }) do
                                            table.insert(u644, v3.DescendantAdded:connect(function(p646) -- Line: 6473
                                                -- upvalues: u645 (copy)
                                                if p646:IsA("BasePart") then
                                                    p646.CollisionGroup = "nocol";
                                                    table.insert(u645, p646);
                                                end;
                                            end));

                                            for _, descendant in pairs(v3:GetDescendants()) do
                                                if descendant:IsA("BasePart") then
                                                    descendant.CollisionGroup = "nocol";
                                                    table.insert(u645, descendant);
                                                end;
                                            end;
                                        end;

                                        shared_cfolder_ret3:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 6488
                                            -- upvalues: shared_cfolder_ret3 (copy), u644 (copy), u645 (copy)
                                            if not shared_cfolder_ret3.Parent then
                                                for _, v3 in pairs(u644) do
                                                    v3:Disconnect();
                                                end;

                                                for _, v3 in pairs(u645) do
                                                    v3.CollisionGroup = "playercol";
                                                end;
                                            end;
                                        end);
                                        CollectionService2:AddTag(shared_cfolder_ret3, Parent.Name .. "carry");
                                        game.ReplicatedStorage.Replication:FireAllClients({
                                            Effect = "Smooth Grab",
                                            CanBypass = true,
                                            Flat = true,
                                            Hit = u156,
                                            StartOffset = u156.PrimaryPart.CFrame,
                                            From = Parent.PrimaryPart,
                                            Offset = CFrame.new(0, 0, -4.5),
                                            Anchor = shared_cfolder_ret3
                                        });
                                        v642.Parent = PlayerFromCharacter2.PlayerGui;
                                        local Frame = v642.Frame.Frame;
                                        Frame.Name = "Invitation" .. v643;
                                        Frame.TextLabel.TextLabel.Text = v643;
                                        Frame.LayoutOrder = 1;
                                        local TextLabel = Frame.TextLabel;
                                        TextLabel.Deny.MouseButton1Click:Connect(function() -- Line: 6520
                                            -- upvalues: PlayerFromCharacter2 (copy), Frame (copy), u156 (ref)
                                            shared.sfx({
                                                SoundId = "rbxassetid://6895079853",
                                                Volume = 1.5,
                                                Parent = PlayerFromCharacter2.PlayerGui
                                            }):Resume();
                                            Frame:Destroy();
                                            shared.cfolder({
                                                Name = "Freeze",
                                                Parent = u156
                                            }, 0);
                                        end);
                                        TextLabel.Accept.MouseButton1Click:Connect(function() -- Line: 6533
                                            -- upvalues: PlayerFromCharacter2 (copy), PlayerFromCharacter3 (copy), Frame (copy)
                                            shared.sfx({
                                                SoundId = "rbxassetid://6895079853",
                                                Volume = 1.5,
                                                Parent = PlayerFromCharacter2.PlayerGui
                                            }):Resume();

                                            if not (PlayerFromCharacter2.Character and PlayerFromCharacter3.Character) then
                                                Frame:Destroy();

                                                return;
                                            end;

                                            if PlayerFromCharacter2.Character:GetAttribute("donealr") or PlayerFromCharacter3.Character:GetAttribute("donealr") then
                                                Frame:Destroy();

                                                return;
                                            end;

                                            local _ = {
                                                {
                                                    PlayerFromCharacter2.UserId,
                                                    PlayerFromCharacter3.UserId,
                                                    false,
                                                    false
                                                }
                                            };

                                            for _, v3 in pairs({ PlayerFromCharacter2, PlayerFromCharacter3 }) do
                                                if v3.Character then
                                                    v3.Character:SetAttribute("donealr", true);
                                                end;
                                            end;

                                            local v647 = PlayerFromCharacter2;
                                            local v648 = PlayerFromCharacter3;
                                            local u649 = {
                                                "Ones",
                                                PlayerFromCharacter2.UserId,
                                                v648.UserId,
                                                0,
                                                false,
                                                0,
                                                true
                                            };

                                            for _, v3 in pairs({ v647, v648 }) do
                                                local Sound = Instance.new("Sound");
                                                Sound.SoundId = "rbxassetid://5153734236";
                                                Sound.Volume = 2;
                                                Sound.Parent = v3.PlayerGui;
                                                Sound:Play();
                                                v3:SetAttribute("Enemy", v3 == v647 and v648.Name or v647.Name);

                                                if v3.Character then
                                                    v3.Character:SetAttribute("donealr", true);
                                                end;
                                            end;

                                            task.spawn(function() -- Line: 6580
                                                -- upvalues: PlayerFromCharacter2 (ref), PlayerFromCharacter3 (ref), u649 (copy)
                                                local v650 = game:GetService("TeleportService"):ReserveServer(game.PlaceId);
                                                local v651 = { PlayerFromCharacter2, PlayerFromCharacter3 };
                                                task.wait(1.75);
                                                game:GetService("TeleportService"):TeleportToPrivateServer(game.PlaceId, v650, v651, nil, u649);
                                            end);
                                            Frame:Destroy();
                                        end);
                                        shared.sfx({
                                            SoundId = "rbxassetid://7116606826",
                                            Volume = 0.75,
                                            Parent = PlayerFromCharacter2.PlayerGui
                                        }):Play();

                                        repeat
                                            task.wait();
                                        until u156:GetAttribute("donealr") or not v642.Parent;

                                        if not (v642.Parent or u156:GetAttribute("donealr")) then
                                            return;
                                        end;

                                        u165.Dual.Callback(u156, Parent, u183, u165.Dual.Dist, u195, shared_intcheck_ret);
                                    end);
                                else
                                    u165.Dual.Callback(u156, Parent, u183, u165.Dual.Dist, u195, shared_intcheck_ret);
                                end;
                            end;
                        end;

                        if u165.Dual.Dist then
                            local shared_cfolder_ret2 = shared.cfolder({
                                Name = "RootAnchor"
                            });

                            if v633 then
                                shared.bindDeletion(shared_cfolder_ret2, v633);
                            end;

                            shared_cfolder_ret2.Parent = u156;
                            table.insert(u183, shared_cfolder_ret2);
                            CollectionService2:AddTag(shared_cfolder_ret2, "RemoveOnLeave" .. Parent.Name);
                            CollectionService2:AddTag(shared_cfolder_ret2, "RemoveOnLeave" .. u156.Name);
                            local u652 = {};
                            local u653 = {};

                            for _, v2 in pairs({ u156 }) do
                                table.insert(u652, v2.DescendantAdded:connect(function(p654) -- Line: 6631
                                    -- upvalues: u653 (copy)
                                    if p654:IsA("BasePart") then
                                        p654.CollisionGroup = "nocol";
                                        table.insert(u653, p654);
                                    end;
                                end));

                                for _, descendant in pairs(v2:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "nocol";
                                        table.insert(u653, descendant);
                                    end;
                                end;
                            end;

                            shared_cfolder_ret2:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 6646
                                -- upvalues: shared_cfolder_ret2 (copy), u652 (copy), u653 (copy)
                                if not shared_cfolder_ret2.Parent then
                                    for _, v2 in pairs(u652) do
                                        v2:Disconnect();
                                    end;

                                    for _, v2 in pairs(u653) do
                                        v2.CollisionGroup = "playercol";
                                    end;
                                end;
                            end);
                            game.ReplicatedStorage.Replication:FireAllClients({
                                Effect = "Smooth Grab",
                                CanBypass = true,
                                Flat = true,
                                Hit = u156,
                                StartOffset = u156.PrimaryPart.CFrame,
                                From = Parent.PrimaryPart,
                                NoLook = u165.Dual.NoLook,
                                Offset = typeof(u165.Dual.Dist) == "CFrame" and u165.Dual.Dist or CFrame.new(0, 0, -u165.Dual.Dist),
                                Anchor = shared_cfolder_ret2
                            });
                        end;

                        v627 = true;
                    end;
                end;
            end;

            if not v627 then
                task.spawn(function() -- Line: 6678
                    -- upvalues: u165 (ref), u182 (copy), shared_intcheck_ret (copy), u162 (ref), shared_cfolder_ret (copy), CollectionService2 (ref), u2 (ref), PlayerFromCharacter (copy), u156 (copy), u183 (copy), ActionCheck (ref), u1 (ref)
                    local v655 = tick();
                    local v656 = u165.Dual.Freeze == false and 2 or 0.1;

                    if v656 < u182.Speed or (not u182.IsPlaying or shared_intcheck_ret.interrupted) then
                        return;
                    end;

                    repeat
                        task.wait();
                    until tick() - v655 > 1 or not (u182.IsPlaying and (v656 >= u182.Speed and not shared_intcheck_ret.interrupted));

                    if v656 < u182.Speed or (not u182.IsPlaying or shared_intcheck_ret.interrupted) then
                        return;
                    end;

                    if u162 == "Hot Tub" then
                        repeat
                            task.wait();
                        until shared_intcheck_ret.interrupted or (not shared_cfolder_ret.Parent or CollectionService2:HasTag(shared_cfolder_ret, "HotTubPair"));

                        if shared_intcheck_ret.interrupted or not shared_cfolder_ret.Parent then
                            return;
                        end;
                    end;

                    if u165.Dual.SyncWhenTagged then
                        repeat
                            task.wait();
                        until shared_intcheck_ret.interrupted or (not shared_cfolder_ret.Parent or CollectionService2:HasTag(shared_cfolder_ret, u165.Tag));

                        if shared_intcheck_ret.interrupted or not shared_cfolder_ret.Parent then
                            return;
                        end;
                    end;

                    if not (u162 ~= "Blammed" and (u162 ~= "Pico" and (u162 ~= "Philly Nice" and (u162 ~= "South" and (u162 ~= "Pillow" and (u162 ~= "Low" and u162 ~= "M.O.M"))))) or CollectionService2:HasTag(shared_cfolder_ret, u165.Tag)) then
                        return;
                    end;

                    local u657 = false;
                    local u658 = {};

                    for _, v in pairs(game.Players:GetPlayers()) do
                        if v.Character then
                            local v659 = u2.Sync:Clone();
                            CollectionService2:AddTag(v659, (PlayerFromCharacter or u156).Name .. "syncui");
                            table.insert(u183, v659);

                            if u162 == "Duel Request" then
                                v659.Frame.TextButton.Text = "FRIENDLY DUEL";
                            end;

                            v659.PlayerToHideFrom = PlayerFromCharacter;
                            CollectionService2:AddTag(v659, "EmoteSync");
                            v659:SetAttribute("EmoteProperty", true);
                            v659.Adornee = u156["Left Arm"];
                            v659.Parent = v.PlayerGui;
                            local u660 = nil;
                            u660 = v659.Frame.Button.MouseButton1Click:Connect(function() -- Line: 6720
                                -- upvalues: v (copy), u657 (ref), u660 (ref), ActionCheck (ref), u156 (ref), u162 (ref), u658 (copy), u1 (ref)
                                local Character = v.Character;

                                if Character:GetAttribute("InMech") then
                                    return;
                                end;

                                if u657 then
                                    return u660:Disconnect();
                                end;

                                local v661 = tick() - (Character:GetAttribute("LastDamage") or 0);

                                if not (Character:FindFirstChild("DoingEmote") or ActionCheck:Check(Character, { "Emote" })) then
                                    return;
                                end;

                                if v661 < 1 then
                                    return;
                                end;

                                if (Character.PrimaryPart.Position - u156.PrimaryPart.Position).magnitude > 25 then
                                    return;
                                end;

                                if not (u162 ~= "Blammed" and (u162 ~= "Pico" and (u162 ~= "Philly Nice" and (u162 ~= "South" and (u162 ~= "Pillow" and (u162 ~= "Low" and u162 ~= "M.O.M"))))) or require(game.ServerScriptService.FNFSession).canPair(Character, u156)) then
                                    return;
                                end;

                                u660:Disconnect();
                                u657 = true;

                                for _, v2 in pairs(u658) do
                                    v2:Destroy();
                                end;

                                u1:Play(Character, u162, nil, u156);
                            end);
                            table.insert(u658, v659);
                        end;
                    end;
                end);
            end;
        end;
    end;

    if u165.Multi and not shared_intcheck_ret.interrupted then
        require(script.Multi).Start({
            char = u156,
            user = u159,
            plr = PlayerFromCharacter,
            emotename = u162,
            ems = u165,
            cleanup = u183,
            sfx = u86,
            emotes = u1
        });
    end;

    if typeof(u182) == "table" then
        return warn("f");
    end;

    u197 = true;
    local u662 = nil;
    local u663 = nil;
    u663 = u182.Stopped:Connect(function() -- Line: 6781
        -- upvalues: shared_intcheck_ret (copy), u165 (ref), u164 (ref), u183 (copy), u662 (ref), u196 (ref), u156 (copy), TweenService (ref), u184 (ref), u86 (ref), CollectionService2 (ref), u159 (ref), PlayerFromCharacter (copy), u162 (ref), u663 (ref)
        if shared_intcheck_ret.interrupted then
            for _, v in pairs(CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name)) do
                v:Destroy();
            end;
        elseif u165.Idle then
            local v664 = u164(u165.Idle);
            table.insert(u183, v664);

            if u165.IdleLooped ~= nil then
                v664.Looped = u165.IdleLooped;
            end;

            if u165.IdleEase then
                v664:Play(u165.IdleEase);
            else
                v664:Play();
            end;

            if u165.IdleStarted then
                u165.IdleStarted(v664);
            end;

            if u165.IdleKeyframes and u662 then
                u662(v664);
            end;

            if u196 then
                local v665 = u165.IdleSound.Volume or 0.5;
                u196.Volume = 0;
                u196.Parent = u156.Torso;
                u196:Play();
                local u666 = TweenService:Create(u196, TweenInfo.new(u165.IdleSoundFadeIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = v665
                });

                if u184 then
                    table.insert(u183, u184.Destroying:Once(function() -- Line: 6800
                        -- upvalues: u666 (copy)
                        u666:Cancel();
                    end));
                end;

                u666:Play();
            elseif u165.IdleSound then
                local v667 = u86(u165.IdleSound);
                v667.Parent = u156.Torso;
                v667:Play();
                table.insert(u183, v667);
            end;

            local u668 = nil;
            u668 = v664.Stopped:Once(function() -- Line: 6809
                -- upvalues: shared_intcheck_ret (ref), u165 (ref), u156 (ref), u164 (ref), CollectionService2 (ref), u159 (ref), PlayerFromCharacter (ref), TweenService (ref), u86 (ref), u162 (ref), u668 (ref)
                if (not shared_intcheck_ret.interrupted or shared_intcheck_ret.interrupted == "CancelEmote") and u165.End then
                    local shared_cfolder_ret2 = shared.cfolder({
                        Name = "Freeze",
                        Parent = u156
                    }, u165.End[2] or 3.7);
                    local u669 = nil;
                    task.delay(0.25, function() -- Line: 6818
                        -- upvalues: shared_cfolder_ret2 (copy), u156 (ref)
                        if shared_cfolder_ret2.Parent then
                            local shared_cfolder_ret3 = shared.cfolder({
                                Name = "DoingEmote",
                                Parent = u156
                            });
                            shared.bindDeletion(shared_cfolder_ret3, shared_cfolder_ret2);
                            local shared_cfolder_ret4 = shared.cfolder({
                                Name = "DoingEmote1",
                                Parent = u156
                            });
                            shared_cfolder_ret4:GetPropertyChangedSignal("Name"):Once(function() -- Line: 6831
                                -- upvalues: shared_cfolder_ret4 (copy), shared_cfolder_ret2 (ref)
                                if shared_cfolder_ret4.Name == "Done" then
                                    shared_cfolder_ret2:Destroy();
                                end;
                            end);
                            shared.bindDeletion(shared_cfolder_ret4, shared_cfolder_ret2);
                            shared.bindDeletion(shared_cfolder_ret3, shared_cfolder_ret4);
                        end;
                    end);
                    shared_cfolder_ret2:GetPropertyChangedSignal("Name"):Once(function() -- Line: 6841
                        -- upvalues: shared_cfolder_ret2 (copy), u164 (ref), u165 (ref)
                        if shared_cfolder_ret2.Name == "Done" then
                            u164(u165.End[1]):Stop();
                        end;
                    end);
                    shared_cfolder_ret2:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6847
                        -- upvalues: CollectionService2 (ref), u159 (ref), PlayerFromCharacter (ref), u156 (ref), u669 (ref), TweenService (ref)
                        for _, v in pairs(CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name)) do
                            v:Destroy();
                        end;

                        if u669 then
                            TweenService:Create(u669, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Volume = 0
                            }):Play();
                        end;
                    end);

                    if u165.End[3] then
                        u669 = u86(u165.End[3]);
                        u669.Parent = u156.Torso;
                        u669:Play();
                    end;

                    shared_cfolder_ret2:SetAttribute("EmoteEnding", true);
                    u164(u165.End[1]):Play();

                    if u162 == "Am Dead" then
                        local Tagged = CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name);
                        task.delay(1.55, function() -- Line: 6869
                            -- upvalues: Tagged (copy)
                            for _, v in pairs(Tagged) do
                                v:Destroy();
                            end;
                        end);
                    elseif u162 == "Paddleball" then
                        local Tagged = CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name);
                        task.delay(1.183, function() -- Line: 6876
                            -- upvalues: Tagged (copy)
                            for _, v in pairs(Tagged) do
                                v:Destroy();
                            end;
                        end);
                    elseif u162 == "Chosen" then
                        local Tagged = CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name);

                        for _, v in pairs(Tagged) do
                            if typeof(v) == "Instance" and v.Name == "chosenparticles" then
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        TweenService:Create(descendant, TweenInfo.new(1 + math.random(), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                            Width1 = 0,
                                            Width0 = 0
                                        }):Play();
                                    end;
                                end;
                            end;
                        end;
                    end;
                else
                    for _, v in pairs(CollectionService2:GetTagged("emoteendstuff" .. (u159 or (PlayerFromCharacter or u156)).Name)) do
                        v:Destroy();
                    end;
                end;

                u668:Disconnect();
                shared_intcheck_ret(true);
            end);
            table.insert(u183, u668);

            return;
        end;

        u663:Disconnect();
        shared_intcheck_ret(true);
    end);
    table.insert(u183, u663);

    if u165.Keyframes then
        u662 = function(u670) -- Line: 6934
            -- upvalues: u165 (ref), u162 (ref), u195 (copy), u183 (copy), shared_intcheck_ret (copy)
            for i, v in pairs(u165.Keyframes) do
                local u671 = tick();
                local u672 = u165.Infinite and (1 / 0) or 15;
                local u673 = nil;
                u673 = u670:GetMarkerReachedSignal(i):Connect(function() -- Line: 6942
                    -- upvalues: u671 (copy), u672 (ref), u673 (ref), i (copy), u162 (ref), u165 (ref), v (copy), u195 (ref), u183 (ref), u670 (copy), shared_intcheck_ret (ref)
                    if u672 < tick() - u671 then
                        return u673:Disconnect();
                    end;

                    if i ~= "snap" and (i ~= "clap" and (i ~= "claploop" and (u162 ~= "Boppin" and not u165.DontDisconnectMarkers))) then
                        u673:Disconnect();
                    end;

                    v(u195, u183, u670, shared_intcheck_ret);
                end);
                table.insert(u183, u673);
            end;
        end;

        u662(u182);
    end;

    if u165.Sounds and not shared_intcheck_ret.interrupted then
        for i, v in pairs(u165.Sounds) do
            if shared_intcheck_ret.interrupted then
                break;
            end;

            task.delay(i, function() -- Line: 6963
                -- upvalues: u156 (copy), u3 (ref), v (copy), u76 (ref), shared_intcheck_ret (copy), u86 (ref), u183 (copy), TweenService (ref)
                local v674 = {
                    Name = "EmoteSFX",
                    Parent = u156.PrimaryPart,
                    RollOffMaxDistance = u3
                };
                local v675 = nil;

                if v.ParentTorso then
                    v674.Parent = u156.Torso;
                    v.ParentTorso = nil;
                end;

                if v.IsMusic and not table.find(u76, v.SoundId) then
                    table.insert(u76, v.SoundId);
                end;

                if v.Smooth then
                    v675 = v.Volume or 0.5;
                    v.Volume = 0;
                    v.Smooth = nil;
                end;

                for i2, v2 in pairs(v) do
                    v674[i2] = v2;
                end;

                if shared_intcheck_ret.interrupted then
                    return;
                end;

                local v676 = u86(v674);
                v676:SetAttribute("EmoteProperty", true);
                table.insert(u183, v676);

                if v675 then
                    v676.Volume = 0;
                    v676:SetAttribute("EmoteMusicFade", true);
                end;

                if shared_intcheck_ret.interrupted then
                    return v676;
                end;

                v676:Resume();

                if v675 then
                    TweenService:Create(v676, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Volume = v675
                    }):Play();
                end;
            end);
        end;
    end;
end;

function u1.Get(p677) -- Line: 7018
    return require(script:FindFirstChild("EmoteData") or script:WaitForChild("EmoteData", 15));
end;

function u1.GetTable(p678, p679) -- Line: 7022
    -- upvalues: u1 (copy)
    return u1:Play(nil, nil, true, nil, p679);
end;

function u1.IsLimited(p680, p681) -- Line: 7026
    -- upvalues: u1 (copy)
    return u1:GetTable(true)[p681].Limited;
end;

u1.AuraLimit = 3;

function u1.IsAura(p682, p683) -- Line: 7034
    -- upvalues: getindex (copy)
    local v684 = getindex(true)[p683];
    local v685;

    if v684 == nil then
        v685 = false;
    else
        v685 = v684.AuraEffect == true;
    end;

    return v685;
end;

function u1.ActiveAuras(p686, p687) -- Line: 7039
    local v688 = {};

    if not p687 then
        return v688;
    end;

    for _, descendant in ipairs(p687:GetDescendants()) do
        local Attribute = descendant:GetAttribute("EmoteAura");

        if Attribute and not table.find(v688, Attribute) then
            table.insert(v688, Attribute);
        end;
    end;

    return v688;
end;

function u1.AuraPress(p689, p690, p691) -- Line: 7053
    -- upvalues: u1 (copy), u23 (copy)
    if not u1:IsAura(p691) then
        return;
    end;

    local DoingEmote = p690:FindFirstChild("DoingEmote");

    if DoingEmote then
        DoingEmote = DoingEmote:GetAttribute("Name");
    end;

    if DoingEmote ~= p691 and u23(p690, p691, true) then
        return "removed";
    end;

    local v692 = u1:ActiveAuras(p690);

    if DoingEmote and (DoingEmote ~= p691 and (u1:IsAura(DoingEmote) and not table.find(v692, DoingEmote))) then
        table.insert(v692, DoingEmote);
    end;

    if not table.find(v692, p691) and #v692 >= u1.AuraLimit then
        return "full";
    end;
end;

return u1;