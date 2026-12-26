-- ModuleScript: E08_E11
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E08_E11

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local Debris = Shared.Debris;
        local incam = Shared.incam;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local PlayFlipBook = Shared.PlayFlipBook;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            LastBreathNew = function(u2, p3, p4, p5) -- Line: 28, Name: LastBreathNew
                -- upvalues: plr (copy), emulateEnvironment (copy), Shared (copy), ts (copy), incam (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), Lib (copy), PlayMesh (copy), smartEmit (copy), RaiseZIndex (copy), PlayTween (copy), Debris (copy), PlayFlipBook (copy), CONTINUE (copy)
                local u6 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local char = u2.char;
                local id = u2.id;
                local PrimaryPart = char.PrimaryPart;
                local u7 = {};
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local LastBreath = game.ReplicatedStorage.Resources.LastBreath;
                local u8, u9 = emulateEnvironment(LastBreath, u7, 25);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local IDs = LastBreath.IDs;
                Shared.RideCapture(PrimaryPart, 16);
                local u10 = {
                    { "rbxassetid://126345619062862", "rbxassetid://99303886332474", "rbxassetid://121637092604416", "rbxassetid://113029456950748", "rbxassetid://138572874693768", "rbxassetid://92607920533530", "rbxassetid://138142224621278", "rbxassetid://120065192728444", "rbxassetid://70411827948913", "rbxassetid://71491448109970", "rbxassetid://85524876848679", "rbxassetid://84060367679631", "rbxassetid://98004646393019", "rbxassetid://139881862115187", "rbxassetid://75646293133592", "rbxassetid://82260360973815", "rbxassetid://80749449158947", "rbxassetid://75562819739007", "rbxassetid://78560402198235", "rbxassetid://134122785594190", "rbxassetid://122238912891286", "rbxassetid://83757815885857" },
                    { "rbxassetid://79659437605905", "rbxassetid://118290359008121", "rbxassetid://93612183410156", "rbxassetid://79503345167950", "rbxassetid://75259404133000", "rbxassetid://123404852590285", "rbxassetid://89121436722950", "rbxassetid://122757847245395", "rbxassetid://110337433498526", "rbxassetid://82000074938026", "rbxassetid://96669627548575", "rbxassetid://113917452449518", "rbxassetid://133381373610534", "rbxassetid://138651759212140", "rbxassetid://120620024709807", "rbxassetid://95006064285568", "rbxassetid://135806306899349", "rbxassetid://134049946195990", "rbxassetid://77590421805120", "rbxassetid://71393365951006", "rbxassetid://94079431186519" }
                };
                local u11 = { "rbxassetid://140601110529995", "rbxassetid://128950661243692", "rbxassetid://86031602130843", "rbxassetid://133632657886797", "rbxassetid://79600287279170", "rbxassetid://83398565884657", "rbxassetid://85476779127610", "rbxassetid://106557904321348", "rbxassetid://73314997368401", "rbxassetid://136617238760755", "rbxassetid://138553658244738", "rbxassetid://107320391250081", "rbxassetid://128480144277728", "rbxassetid://129288217715329", "rbxassetid://94314687234427", "rbxassetid://76244259107160", "rbxassetid://116648104194659", "rbxassetid://120061982086838", "rbxassetid://127854653825186", "rbxassetid://117033695973321", "rbxassetid://132361061749715", "rbxassetid://111589160167564", "rbxassetid://119529439934188", "rbxassetid://108166488545265", "rbxassetid://81389753853817" };
                local u12 = 4;
                local u13 = { "rbxassetid://124442681342835", "rbxassetid://113158373470512", "rbxassetid://82139065611087", "rbxassetid://139222368327812", "rbxassetid://139289084508904", "rbxassetid://109458003089853", "rbxassetid://73283906326161", "rbxassetid://92305907449078", "rbxassetid://101718516876502", "rbxassetid://122165089596150", "rbxassetid://112530459419992", "rbxassetid://98792828606875", "rbxassetid://80534326100017", "rbxassetid://18799643112" };
                local u14 = {
                    Dash = { "rbxassetid://17832942931", "rbxassetid://17832951215", "rbxassetid://17832958272", "rbxassetid://17832970162", "rbxassetid://17832975503", "rbxassetid://17832979515", "rbxassetid://17832984539", "rbxassetid://17832988245", "rbxassetid://17832993160", "rbxassetid://17832997682", "rbxassetid://17833003979", "rbxassetid://17833007948", "rbxassetid://17833011261", "rbxassetid://17833013866", "rbxassetid://17833017399", "rbxassetid://17833020479", "rbxassetid://140322785840145" },
                    RunWind = { "rbxassetid://80715070561044", "rbxassetid://86413958219693", "rbxassetid://87511479094596", "rbxassetid://100175789922973", "rbxassetid://138814790858650", "rbxassetid://128708934211892", "rbxassetid://134455851016041", "rbxassetid://89265930309230", "rbxassetid://119816638740586", "rbxassetid://93843424969472", "rbxassetid://75847205115591", "rbxassetid://86585503946580", "rbxassetid://135117132926514", "rbxassetid://81097940937769", "rbxassetid://80524231392226", "rbxassetid://132298577561623" },
                    Wind = { "rbxassetid://94350061671584", "rbxassetid://99288342496275", "rbxassetid://113443746637817", "rbxassetid://88191546545486", "rbxassetid://91500255169303", "rbxassetid://94063697201181", "rbxassetid://98797609297769", "rbxassetid://90130831849603", "rbxassetid://122441670784352", "rbxassetid://123735871701026", "rbxassetid://133669475761822", "rbxassetid://95651369904424", "rbxassetid://73166444392658", "rbxassetid://105632004044193", "rbxassetid://100217961188472", "rbxassetid://74459261126285" },
                    Ember1 = { "rbxassetid://99108538838697", "rbxassetid://80297925665371", "rbxassetid://70489071590295", "rbxassetid://71646336805895", "rbxassetid://119966461341306", "rbxassetid://110060674460396", "rbxassetid://135180452945012", "rbxassetid://91485112370521", "rbxassetid://113128275280587", "rbxassetid://73255822954602", "rbxassetid://91714702299821", "rbxassetid://91267742619360", "rbxassetid://138024090646986", "rbxassetid://77455092251910", "rbxassetid://121784411356513", "rbxassetid://134369258682665", "rbxassetid://122867951919434", "rbxassetid://86620130669727", "rbxassetid://132365446438090", "rbxassetid://109619508535474", "rbxassetid://18799643112" },
                    Ember2 = { "rbxassetid://17832942931", "rbxassetid://17832951215", "rbxassetid://17832958272", "rbxassetid://17832970162", "rbxassetid://17832975503", "rbxassetid://17832979515", "rbxassetid://17832984539", "rbxassetid://17832988245", "rbxassetid://17832993160", "rbxassetid://17832997682", "rbxassetid://17833003979", "rbxassetid://17833007948", "rbxassetid://17833011261", "rbxassetid://17833013866", "rbxassetid://17833017399", "rbxassetid://17833020479" }
                };
                local u15 = { "rbxassetid://86757610778006", "rbxassetid://77160927852658", "rbxassetid://73035588796758", "rbxassetid://93213184749376", "rbxassetid://119077567496605", "rbxassetid://127754313111885", "rbxassetid://85133298359199", "rbxassetid://103783554881287", "rbxassetid://87576482923298", "rbxassetid://72250651672458", "rbxassetid://124275728806912", "rbxassetid://97358188358302", "rbxassetid://78447328872572", "rbxassetid://89339567151645", "rbxassetid://115094041228004", "rbxassetid://83506218648581", "rbxassetid://117792342648454", "rbxassetid://18799643112" };
                local u16 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                        u16 = v;
                        break;
                    end;
                end;

                if not (u16 and u16.IsPlaying) then
                    return;
                end;

                local _ = u2.victim;

                if plr.Character == char then
                    shared.SetCore(false, nil, true);
                end;

                local function createinfo(p17) -- Line: 314
                    local Attributes = p17:GetAttributes();

                    return TweenInfo.new(Attributes.time, Enum.EasingStyle[Attributes.style], Enum.EasingDirection[Attributes.direction], tonumber(Attributes.Repeat), Attributes.reverse, (tonumber(Attributes.delay)));
                end;

                local function FixMesh(p18) -- Line: 319
                    local Highlight = Instance.new("Highlight");
                    Highlight.Parent = p18;
                    Highlight.OutlineTransparency = 1;
                    Highlight.FillTransparency = 1;

                    return Highlight;
                end;

                local function TweenMeshFlipbook(u19: userdata, u20: any, p21: any, u22: any) -- Line: 327
                    -- upvalues: u7 (copy)
                    local v23 = p21 or TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                    u19:IsA("ImageLabel");

                    local function updateTexture(p24) -- Line: 333
                        -- upvalues: u19 (copy), u20 (copy)
                        local v25;

                        if u19:IsA("ImageLabel") then
                            v25 = u19;
                        else
                            v25 = u19:FindFirstChildOfClass("Decal");
                        end;

                        local v26 = v25 and u20[p24];

                        if v26 then
                            if not u19:IsA("ImageLabel") then
                                v25.Texture = v26;

                                return;
                            end;

                            v25.Image = v26;
                        end;
                    end;

                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 1;
                    local v27 = game.TweenService:Create(NumberValue, v23, {
                        Value = #u20
                    });
                    v27:Play();
                    local u31 = NumberValue.Changed:Connect(function(p28) -- Line: 358
                        -- upvalues: u19 (copy), u20 (copy)
                        local math_floor_ret = math.floor(p28);
                        local v29;

                        if u19:IsA("ImageLabel") then
                            v29 = u19;
                        else
                            v29 = u19:FindFirstChildOfClass("Decal");
                        end;

                        local v30 = v29 and u20[math_floor_ret];

                        if v30 then
                            if not u19:IsA("ImageLabel") then
                                v29.Texture = v30;

                                return;
                            end;

                            v29.Image = v30;
                        end;
                    end);
                    table.insert(u7, u31);
                    local u32 = nil;
                    u32 = v27.Completed:Once(function() -- Line: 361
                        -- upvalues: NumberValue (copy), u22 (copy), u31 (copy), u32 (ref)
                        NumberValue:Destroy();

                        if u22 then
                            task.spawn(u22);
                        end;

                        u31:Disconnect();
                        u32:Disconnect();
                    end);
                    table.insert(u7, u32);

                    return v27;
                end;

                local function MovieeTweenMethod(p33, p34) -- Line: 372
                    local info = p33:FindFirstChild("info");
                    local goal = p33:FindFirstChild("goal");
                    local u35 = {};

                    if not info then
                        return;
                    end;

                    if goal then
                        local function v38(p36) -- Line: 385
                            -- upvalues: info (copy)
                            local v37 = p36:FindFirstChild("info") and p36:FindFirstChild("info"):GetAttributes() or info:GetAttributes();

                            return TweenInfo.new(v37.time, Enum.EasingStyle[v37.style], Enum.EasingDirection[v37.direction], tonumber(v37.Repeat), v37.reverse, (tonumber(v37.delay)));
                        end;

                        for _, child in goal:GetChildren() do
                            if not child:IsA("Folder") then
                                return;
                            end;

                            local v39 = v38(child);
                            local v40;

                            if child.Name == "Part" or child.Name == "MeshPart" then
                                v40 = child:GetAttributes();
                            else
                                v40 = false;
                            end;

                            if v40 then
                                v40.CFrame = p33.CFrame * v40.CFrame;
                            end;

                            local game_TweenService = game.TweenService;
                            local v41 = p33:FindFirstChildOfClass(child.Name) or p33;

                            if p33:FindFirstChildOfClass(child.Name) or not v40 then
                                v40 = child:GetAttributes();
                            end;

                            local v42 = game_TweenService:Create(v41, v39, v40);
                            u35[child.Name .. "Tween"] = v42;
                        end;

                        return {
                            tweens = u35,

                            play = function() -- Line: 410, Name: play
                                -- upvalues: u35 (copy)
                                for _, v in u35 do
                                    v:Play();
                                end;
                            end
                        };
                    end;
                end;

                local function PlayMeshes(p43, p44, u45) -- Line: 418
                    -- upvalues: MovieeTweenMethod (copy), u14 (copy), TweenMeshFlipbook (copy)
                    p43:IsA("Model");

                    local function handle(u46) -- Line: 423
                        -- upvalues: MovieeTweenMethod (ref), u45 (copy), u14 (ref), TweenMeshFlipbook (ref)
                        if u46:FindFirstChild("info") then
                            MovieeTweenMethod(u46).play();

                            if u46:GetAttribute("Destroy") or u45 then
                                task.delay(u46.info:GetAttribute("time"), u46.Destroy, u46);
                            end;
                        end;

                        local Attribute = u46:GetAttribute("Flipbook");

                        if Attribute and (u46:FindFirstChild("tweeninfo") and u14[Attribute]) then
                            local v47 = u14[Attribute];
                            local Attributes = u46:FindFirstChild("tweeninfo"):GetAttributes();
                            TweenMeshFlipbook(u46, v47, TweenInfo.new(Attributes.time, Enum.EasingStyle[Attributes.style], Enum.EasingDirection[Attributes.direction], tonumber(Attributes.Repeat), Attributes.reverse, (tonumber(Attributes.delay))) or TweenInfo.new(0.5), function() -- Line: 436
                                -- upvalues: u46 (copy)
                                u46:Destroy();
                            end);
                        end;
                    end;

                    for _, child in p43:GetChildren() do
                        handle(child);
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.Parent = p43;
                    Highlight.OutlineTransparency = 1;
                    Highlight.FillTransparency = 1;
                end;

                local function PlayBeams(p48) -- Line: 449
                    -- upvalues: MovieeTweenMethod (copy), ts (ref)
                    for _, descendant in p48:GetDescendants() do
                        local v49, v50, v51;

                        if descendant:IsA("Beam") then
                            if descendant:FindFirstChild("info") then
                                MovieeTweenMethod(descendant).play();

                                if descendant:GetAttribute("Destroy") then
                                    task.delay(descendant.info:GetAttribute("time"), descendant.Destroy, descendant);
                                end;

                                if descendant:IsA("CFrameValue") then
                                    v49 = descendant.Parent;
                                    v50 = ts;
                                    v51 = descendant:FindFirstChild("info"):GetAttributes();
                                    v50:Create(v49, TweenInfo.new(v51.time, Enum.EasingStyle[v51.style], Enum.EasingDirection[v51.direction], tonumber(v51.Repeat), v51.reverse, (tonumber(v51.delay))) or TweenInfo.new(0.5), {
                                        CFrame = v49:FindFirstChildOfClass("CFrameValue").Value
                                    }):Play();
                                end;
                            end;
                        elseif descendant:IsA("CFrameValue") then
                            v49 = descendant.Parent;
                            v50 = ts;
                            v51 = descendant:FindFirstChild("info"):GetAttributes();
                            v50:Create(v49, TweenInfo.new(v51.time, Enum.EasingStyle[v51.style], Enum.EasingDirection[v51.direction], tonumber(v51.Repeat), v51.reverse, (tonumber(v51.delay))) or TweenInfo.new(0.5), {
                                CFrame = v49:FindFirstChildOfClass("CFrameValue").Value
                            }):Play();
                        end;
                    end;
                end;

                local g_QuickWeldNew = Shared.g_QuickWeldNew;

                if not u2.hit then
                    if not u2.run then
                        local bind = u2.bind;

                        if bind then
                            local u52 = {};
                            local Attachment = Instance.new("Attachment");
                            local u53 = 0;
                            Attachment.Parent = char.Torso;
                            Attachment.Name = "Heart";
                            Attachment.Position = Vector3.new(-0.567, 0.463, -0.528);
                            table.insert(u7, Attachment);
                            local u54 = false;

                            local function reset() -- Line: 2441
                                -- upvalues: u54 (ref), u52 (copy), Attachment (copy), plr (ref), char (copy), u7 (copy)
                                if not u54 then
                                    u54 = true;

                                    for _, v in pairs(u52) do
                                        v:Pause();
                                        v:Destroy();
                                    end;

                                    if Attachment and Attachment.Parent then
                                        Attachment:Destroy("");
                                    end;

                                    if plr.Character == char then
                                        shared.SetCore(true, 3);
                                        local workspace_CurrentCamera2 = workspace.CurrentCamera;
                                        spawn(function() -- Line: 2459
                                            -- upvalues: workspace_CurrentCamera2 (copy)
                                            local v55 = tick();

                                            while task.wait() do
                                                if tick() - v55 >= 0.25 then
                                                    return;
                                                end;

                                                workspace_CurrentCamera2.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                                            end;
                                        end);
                                        workspace_CurrentCamera2.CameraType = Enum.CameraType.Custom;
                                    end;

                                    for _, v in pairs(u7) do
                                        if typeof(v) == "Instance" then
                                            v:Destroy("");
                                        end;
                                    end;
                                end;
                            end;

                            local function ye() -- Line: 2484
                                -- upvalues: bind (copy), reset (copy)
                                if not (bind and bind.Parent) then
                                    reset();

                                    return true;
                                end;
                            end;

                            local u56 = LastBreath.BB.BillboardGui:Clone();
                            table.insert(u7, u56);
                            u56.Parent = Attachment;
                            local NumberValue = Instance.new("NumberValue");
                            table.insert(u7, NumberValue);
                            NumberValue.Value = 1;
                            table.insert(u7, NumberValue.Changed:Connect(function() -- Line: 2506
                                -- upvalues: u16 (ref), NumberValue (copy)
                                u16:AdjustSpeed(NumberValue.Value);
                            end));
                            local MarkerReachedSignal = u16:GetMarkerReachedSignal("slow");
                            table.insert(u7, MarkerReachedSignal:Connect(function() -- Line: 2513
                                -- upvalues: ts (ref), NumberValue (copy), u52 (copy)
                                local v57 = ts:Create(NumberValue, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    Value = 0.1
                                });
                                v57:Play();
                                table.insert(u52, v57);
                            end));
                            task.delay(0.6, function() -- Line: 2522
                                -- upvalues: ts (ref), NumberValue (copy), u52 (copy)
                                local v58 = ts:Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    Value = 0.01
                                });
                                v58:Play();
                                table.insert(u52, v58);
                            end);
                            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                            table.insert(u7, ColorCorrectionEffect);
                            game.Debris:AddItem(ColorCorrectionEffect, 6);

                            if plr.Character == char then
                                ColorCorrectionEffect.Name = "LastBreathGray";
                                ColorCorrectionEffect.Parent = game.Lighting;
                            end;

                            u56.Enabled = true;
                            u56.CanvasGroup.ImageLabel.Size = UDim2.new(0, 0, 0, 0);

                            for _, child in pairs(IDs:GetChildren()) do
                                local v59 = u56.CanvasGroup.ImageLabel:Clone();
                                table.insert(u7, v59);
                                v59.Name = child.Name;
                                v59.Image = child.Texture;
                                v59.Size = UDim2.new(0.001, 0, 0.001, 0);
                                v59.Parent = u56.CanvasGroup;
                                game.Debris:AddItem(v59, 10);
                            end;

                            task.delay(0, function() -- Line: 2550
                                -- upvalues: plr (ref), char (copy), workspace_CurrentCamera (copy), u7 (copy), PrimaryPart (copy), Attachment (copy), ColorCorrectionEffect (copy), bind (copy), reset (copy), u53 (ref), ts (ref), u56 (copy), u52 (copy), u8 (copy), NumberValue (copy), smartEmit (ref)
                                CFrame.new(
                                    3.15377903,
                                    2.39878464,
                                    -4.55020094,
                                    -0.905365765,
                                    -0.06841214,
                                    0.419085562,
                                    -0,
                                    0.986936748,
                                    0.161108986,
                                    -0.424632668,
                                    0.145862564,
                                    -0.893538713
                                );

                                if plr.Character == char then
                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                end;

                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = workspace_CurrentCamera.CFrame;
                                table.insert(u7, CFrameValue);
                                local _ = CFrameValue.Value;
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local u60, u61 = Destruction.RideOf(char);
                                local u62 = nil;
                                local v63 = { CFrameValue.Value.Position, PrimaryPart.CFrame * CFrame.new(20, 0, 0), Attachment.WorldPosition + PrimaryPart.CFrame.lookVector * 5 };
                                local u64 = nil;

                                if plr.Character == char then
                                    require(game.ReplicatedStorage.Resources.LegacyReplication.Bezier).new(unpack(v63)):CreateCFrameTween(CFrameValue, { "Value" }, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)):Play();
                                    u64 = game:GetService("RunService").RenderStepped:Connect(function(p65) -- Line: 2573
                                        -- upvalues: char (ref), workspace_CurrentCamera (ref), ColorCorrectionEffect (ref), u64 (ref), bind (ref), reset (ref), u60 (copy), u61 (copy), Destruction (copy), CFrameValue (copy), Attachment (ref), u53 (ref), u62 (ref)
                                        if not char.Parent then
                                            workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                                            ColorCorrectionEffect:Destroy();

                                            return u64:Disconnect();
                                        end;

                                        if not (bind and bind.Parent) then
                                            reset();

                                            return u64:Disconnect();
                                        end;

                                        local v66 = tick() * 3.141592653589793 / 2;
                                        local v67 = math.sin(v66) * 0.08;

                                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                        end;

                                        local v68 = u60 and u61 and Destruction.RideFrame(u60);
                                        local v69 = v68 and v68 * u61:ToObjectSpace(CFrameValue.Value) or CFrameValue.Value;
                                        local v70 = CFrame.new(v69.Position, Attachment.WorldPosition + Vector3.new(0, u53, 0)) * CFrame.new(v67, -v67 * 0.5, v67 / 2.5) * CFrame.Angles(math.rad(-v67 * 7), math.rad(v67 * 6), (math.rad(-v67 * 3)));

                                        if v68 then
                                            u62 = (u62 or v68:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v68:ToObjectSpace(v70), 1 - 1e-6 ^ p65);
                                            workspace_CurrentCamera.CFrame = v68 * u62;

                                            return;
                                        end;

                                        u62 = nil;
                                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v70, 1 - 1e-6 ^ p65);
                                    end);
                                    table.insert(u7, u64);
                                    ts:Create(ColorCorrectionEffect, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        Saturation = -1
                                    }):Play();
                                end;

                                task.delay(0.25, function() -- Line: 2606
                                    -- upvalues: bind (ref), reset (ref), ts (ref), u56 (ref), u52 (ref)
                                    local v71;

                                    if bind and bind.Parent then
                                        v71 = nil;
                                    else
                                        reset();
                                        v71 = true;
                                    end;

                                    if v71 then
                                        return;
                                    end;

                                    local v72 = ts:Create(u56.CanvasGroup, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        GroupTransparency = 0
                                    });
                                    v72:Play();
                                    table.insert(u52, v72);
                                end);
                                task.wait(1.35);
                                local v73;

                                if bind and bind.Parent then
                                    v73 = nil;
                                else
                                    reset();
                                    v73 = true;
                                end;

                                if v73 then
                                    return;
                                end;

                                if plr.Character == char then
                                    local v74;

                                    if bind and bind.Parent then
                                        v74 = nil;
                                    else
                                        reset();
                                        v74 = true;
                                    end;

                                    if v74 then
                                        return;
                                    end;

                                    local v75 = ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        FieldOfView = 25
                                    });
                                    v75:Play();
                                    table.insert(u52, v75);
                                end;

                                task.wait(1.5);
                                local v76;

                                if bind and bind.Parent then
                                    v76 = nil;
                                else
                                    reset();
                                    v76 = true;
                                end;

                                if v76 then
                                    return;
                                end;

                                if plr.Character == char then
                                    ts:Create(workspace_CurrentCamera, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                                    }):Play();
                                    ts:Create(ColorCorrectionEffect, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        Saturation = 0
                                    }):Play();
                                end;

                                local v77;

                                if bind and bind.Parent then
                                    v77 = nil;
                                else
                                    reset();
                                    v77 = true;
                                end;

                                if v77 then
                                    return;
                                end;

                                local v78 = u8.StartF:Clone();
                                v78.Parent = workspace.Thrown;
                                v78:PivotTo(PrimaryPart.CFrame);
                                game.Debris:AddItem(v78, 3);
                                local Head = v78:FindFirstChild("Head");
                                task.spawn(function() -- Line: 2656
                                    -- upvalues: char (ref), Head (copy), Attachment (ref)
                                    while task.wait() and (char.Parent and Head.Parent) do
                                        Head.Position = Attachment.WorldPosition;
                                    end;
                                end);
                                task.delay(0.4, function() -- Line: 2657
                                    -- upvalues: bind (ref), reset (ref), ts (ref), u56 (ref), NumberValue (ref), plr (ref), char (ref), u64 (ref), workspace_CurrentCamera (ref), PrimaryPart (ref), u7 (ref)
                                    local v79;

                                    if bind and bind.Parent then
                                        v79 = nil;
                                    else
                                        reset();
                                        v79 = true;
                                    end;

                                    if v79 then
                                        return;
                                    end;

                                    ts:Create(u56, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        Size = UDim2.new(0, 0, 0, 0)
                                    }):Play();
                                    ts:Create(NumberValue, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        Value = 1
                                    }):Play();
                                    task.delay(0.75, function() -- Line: 2667
                                        -- upvalues: bind (ref), reset (ref), plr (ref), char (ref), u64 (ref), workspace_CurrentCamera (ref), PrimaryPart (ref), u7 (ref), ts (ref), NumberValue (ref)
                                        local v80;

                                        if bind and bind.Parent then
                                            v80 = nil;
                                        else
                                            reset();
                                            v80 = true;
                                        end;

                                        if v80 then
                                            return;
                                        end;

                                        if plr.Character == char then
                                            u64:Disconnect();
                                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                            workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                                            local u81 = PrimaryPart.CFrame * CFrame.new(
                                                0.121032715,
                                                4.415802,
                                                15.8661346,
                                                0.999988973,
                                                -0.000791892409,
                                                0.00464361906,
                                                -2.88034645e-8,
                                                0.985767841,
                                                0.168112651,
                                                -0.00471064448,
                                                -0.168110803,
                                                0.985756874
                                            );
                                            workspace_CurrentCamera.CFrame = CFrame.new(u81.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0));
                                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                            local u82 = tick();
                                            local u83 = nil;
                                            u83 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2681
                                                -- upvalues: u82 (copy), u83 (ref), bind (ref), reset (ref), workspace_CurrentCamera (ref), u81 (copy), PrimaryPart (ref)
                                                if tick() - u82 > 0.15 then
                                                    return u83:Disconnect();
                                                end;

                                                local v84;

                                                if bind and bind.Parent then
                                                    v84 = nil;
                                                else
                                                    reset();
                                                    v84 = true;
                                                end;

                                                if v84 then
                                                    return;
                                                end;

                                                workspace_CurrentCamera.CFrame = CFrame.new(u81.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                                            end);
                                            table.insert(u7, u83);
                                        end;

                                        ts:Create(NumberValue, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                            Value = 1
                                        }):Play();
                                    end);
                                end);

                                for _, descendant in pairs(v78:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 2699
                                            -- upvalues: smartEmit (ref), descendant (copy)
                                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                        end);
                                    end;
                                end;
                            end);
                            task.delay(1, function() -- Line: 2702
                                -- upvalues: IDs (copy), u56 (copy), u2 (copy), Attachment (copy), u53 (ref)
                                local v85 = nil;

                                for i = 1, #IDs:GetChildren() do
                                    local v86 = u56.CanvasGroup[i];

                                    if not (u2.bind and u2.bind.Parent) then
                                        if Attachment and Attachment.Parent then
                                            Attachment:Destroy("");
                                        end;

                                        return;
                                    end;

                                    if i == 38 then
                                        local v87 = Attachment;
                                        v87.Position = v87.Position - Vector3.new(0, 0.048, 0);
                                        u53 = 0.048;
                                    end;

                                    if v85 then
                                        v85.Size = UDim2.new(0, 0, 0, 0);
                                    end;

                                    v86.Size = UDim2.new(1, 0, 1, 0);
                                    task.wait(0.04);
                                    v85 = v86;
                                    local _ = i;
                                end;
                            end);

                            return CONTINUE;
                        end;

                        return;
                    end;

                    local u88 = u8.Start:Clone();
                    u88:PivotTo(PrimaryPart.CFrame);
                    u88.Parent = workspace.Thrown;

                    for _, descendant in pairs(u88:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 2229
                                -- upvalues: smartEmit (ref), descendant (copy)
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end);
                        end;
                    end;

                    game:GetService("Debris"):AddItem(u88, 8);
                    task.delay(0.5, function() -- Line: 2231
                        -- upvalues: u88 (copy)
                        for _, descendant in u88:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    PlayBeams(u88);
                    task.spawn(PlayMeshes, u88.Meshes, true, true);
                    local u89 = 0;
                    local u90 = 0;
                    local u91 = {};
                    local u92 = g_QuickWeldNew({
                        Maid = u9._maid,
                        FX = LastBreath.Running,
                        P = char.Torso
                    });
                    local u93 = g_QuickWeldNew({
                        Maid = u9._maid,
                        FX = LastBreath.AHAH,
                        Anchor = Lib.getTorsoCF(char)
                    });
                    Able({
                        On = true,
                        FX = u93
                    });
                    LifeScale({
                        Scale = 0.3,
                        FX = u93
                    });
                    local u94 = QuickFX({
                        FX = LastBreath.Floor,
                        Maid = u9._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                    });
                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = Color3.new(1, 0.337255, 0.0745098);
                    PointLight.Range = 15;
                    PointLight.Brightness = 5;
                    PointLight.Parent = char.Torso;
                    table.insert(u7, PointLight);

                    local function sd() -- Line: 2268
                        -- upvalues: Able (ref), u92 (copy), u94 (copy), u93 (copy), ts (ref), PointLight (copy)
                        Able({
                            On = false,
                            FX = u92
                        });
                        Able({
                            On = false,
                            FX = u94
                        });
                        Able({
                            On = false,
                            FX = u93
                        });
                        ts:Create(PointLight, TweenInfo.new(1.3, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;

                    task.delay(u2.runtime, sd);
                    task.spawn(function() -- Line: 2276
                        -- upvalues: u89 (ref), u90 (ref), u2 (copy), u94 (copy), PrimaryPart (copy), u93 (copy), Lib (ref), char (copy), QuickFX (ref), u8 (copy), u9 (copy), Random_new_ret (copy), u91 (copy), ts (ref), task_wait (copy), u16 (ref), sd (copy)
                        local v95 = tick();
                        local v96 = true;

                        while tick() - v95 < 4 do
                            u89 = u89 + 10;
                            u90 = u90 + 1;

                            if tick() - v95 < u2.runtime + 0.1 and v96 then
                                u94:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                                u93:SetPrimaryPartCFrame(Lib.getTorsoCF(char) * CFrame.new(0, 0, -1));

                                if u90 % 4.5 == 0 then
                                    local v97 = {
                                        FX = u8.Tornado,
                                        Maid = u9._maid
                                    };
                                    local v98 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v97.Anchor = v98 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                                    local u99 = QuickFX(v97);
                                    u99:ScaleTo(u99:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1.3);
                                    table.insert(u91, u99);

                                    for _, descendant in pairs(u99:GetDescendants()) do
                                        if descendant:IsA("SpecialMesh") then
                                            ts:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                Scale = descendant.Scale * 2
                                            }):Play();
                                        else
                                            descendant:IsA("Decal");
                                        end;
                                    end;

                                    task.spawn(function() -- Line: 2305
                                        -- upvalues: u99 (copy), task_wait (ref)
                                        for i = 1, #u99.PrimaryPart.Textures:GetChildren(), 2 do
                                            local v100 = u99.PrimaryPart.Textures:FindFirstChild("e" .. i);
                                            local v101;

                                            if v100 then
                                                u99.PrimaryPart.Decal.Texture = v100.Texture;
                                                task_wait(0.01);
                                                v101 = i;
                                            else
                                                v101 = i;
                                            end;
                                        end;

                                        u99:Destroy();
                                    end);
                                    local v102 = {
                                        FX = u8.Spoop,
                                        Maid = u9._maid
                                    };
                                    local v103 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local math_random_ret2 = math.random(0, 360);
                                    v102.Anchor = v103 * CFrame_Angles2(math.rad(math_random_ret2), 0, 0);
                                    local v104 = QuickFX(v102);
                                    v104:ScaleTo(v104:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1.3);
                                    game.Debris:AddItem(v104, 1.5);
                                    table.insert(u91, v104);

                                    for _, descendant in pairs(v104:GetDescendants()) do
                                        if descendant:IsA("Decal") then
                                            local Transparency = descendant.Transparency;
                                            descendant.Transparency = 1;
                                            ts:Create(descendant, TweenInfo.new(0.06, Enum.EasingStyle.Sine), {
                                                Transparency = Transparency
                                            }):Play();
                                            task.delay(0.063, function() -- Line: 2329
                                                -- upvalues: ts (ref), descendant (copy)
                                                ts:Create(descendant, TweenInfo.new(0.09, Enum.EasingStyle.Sine), {
                                                    Transparency = 1
                                                }):Play();
                                            end);
                                        elseif descendant:IsA("SpecialMesh") then
                                            ts:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                                Scale = descendant.Scale * 2
                                            }):Play();
                                        end;
                                    end;

                                    local v105 = {
                                        FX = u8.Spoop2,
                                        Maid = u9._maid
                                    };
                                    local v106 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                                    local CFrame_Angles3 = CFrame.Angles;
                                    local math_random_ret3 = math.random(0, 360);
                                    v105.Anchor = v106 * CFrame_Angles3(math.rad(math_random_ret3), 0, 0);
                                    local v107 = QuickFX(v105);
                                    v107:ScaleTo(v107:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1.3);
                                    game.Debris:AddItem(v107, 1.5);
                                    table.insert(u91, v107);

                                    for _, descendant in pairs(v107:GetDescendants()) do
                                        if descendant:IsA("Decal") then
                                            local Transparency = descendant.Transparency;
                                            descendant.Transparency = 1;
                                            ts:Create(descendant, TweenInfo.new(0.06, Enum.EasingStyle.Sine), {
                                                Transparency = Transparency
                                            }):Play();
                                            task.delay(0.045, function() -- Line: 2350
                                                -- upvalues: ts (ref), descendant (copy)
                                                ts:Create(descendant, TweenInfo.new(0.18, Enum.EasingStyle.Sine), {
                                                    Transparency = 1
                                                }):Play();
                                            end);
                                        elseif descendant:IsA("SpecialMesh") then
                                            ts:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                Scale = descendant.Scale * 2
                                            }):Play();
                                        end;
                                    end;
                                end;
                            elseif not (u16 and u16.IsPlaying) and v96 then
                                sd();
                                v96 = false;
                            end;

                            for _, v in pairs(u91) do
                                if v:IsA("Model") then
                                    if v.Name == "Spoop" then
                                        v:PivotTo(v:GetPivot() * CFrame.Angles(0.20943951023931956, 0, 0));
                                    elseif v.Name == "Spoop2" then
                                        v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                    elseif v.Name == "Tornado" then
                                        v:PivotTo(v:GetPivot() * CFrame.Angles(0, 0.24434609527920614, 0));
                                    else
                                        v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                    end;
                                end;
                            end;

                            task_wait(0.01);
                        end;
                    end);

                    return;
                end;

                local u108 = u2.hit == game.Players.LocalPlayer.Character and true or plr.Character == char;
                local u109;

                if not u6 then
                    u109 = not u108 and not incam(PrimaryPart.Position);
                end;

                local u110 = nil;

                if u108 then
                    shared.SetCore(false, nil, true);
                end;

                if u2.sound and u108 then
                    u2.sound.Parent = workspace;
                end;

                local u111 = u8.RedDragon:Clone();
                u111:PivotTo(char.PrimaryPart.CFrame * CFrame.new(0.000366210938, -2.99993134, -0.000350952148, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                u111.Parent = workspace.Thrown;
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://93273199811416";
                u111.AnimationController:LoadAnimation(Animation):Play();

                if not u108 then
                    for _, descendant in pairs(u111:GetDescendants()) do
                        if descendant:IsA("MeshPart") or descendant:IsA("Part") then
                            descendant.Transparency = 1;
                        end;
                    end;
                end;

                if u108 then
                    local v112 = {
                        Force = true,
                        Anim = 84807030759844,
                        AnimSentBypass = true,
                        SlowAfter = 10.96,
                        ActualPart = "CamPart",
                        EnableShakeAfter = 10.96,
                        NoLerpAfter = true,
                        LerpTime = 0.6,
                        UseCFrameEventually = true,
                        smooth = true,
                        Char = char,
                        Offset = CFrame.new(0, -3, 0),
                        SpecificRig = game.ReplicatedStorage.Emotes.VFX.Assets.cambreath,
                        SpoofedCFrame = char.PrimaryPart.CFrame,
                        From = PrimaryPart
                    };

                    if char == game.Players.LocalPlayer.Character then
                        v112.UseCFrameEventually = nil;
                        v112.From = nil;
                    else
                        v112.From = char.PrimaryPart;
                        v112.SpoofedCFrame = nil;
                    end;

                    u110 = shared.CutsceneEvent(v112);
                end;

                local hit = u2.hit;
                local u113 = u8.TrailRig:Clone();
                u113.Parent = workspace.Thrown;
                local Humanoid = u113.Humanoid;
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://122459294904623";
                Humanoid:LoadAnimation(Animation2):Play();
                u113:PivotTo(char.PrimaryPart.CFrame * CFrame.new(0.000354766846, -2.99993873, -0.000348567963, 1, 0, 0, 0, 1, 0, 0, 0, 1));

                local function GetVictimTorsoCF() -- Line: 545
                    -- upvalues: hit (copy), char (copy)
                    local _, v114, _ = hit.HumanoidRootPart.CFrame:ToOrientation();

                    return CFrame.new(char.Torso.Position) * CFrame.Angles(0, v114, 0);
                end;

                task.delay(0.6839999999999993, function() -- Line: 551
                    -- upvalues: QuickFX (ref), u8 (copy), u9 (copy), hit (copy), char (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref), u109 (copy)
                    local v115 = {
                        FX = u8.Bounce,
                        Maid = u9._maid
                    };
                    local _, v116, _ = hit.HumanoidRootPart.CFrame:ToOrientation();
                    v115.Anchor = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v116, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 3);
                    local v117 = QuickFX(v115);
                    v117:ScaleTo(1.5);
                    LifeScale({
                        Scale = 1.5,
                        FX = v117
                    });
                    PlayAttachment(v117, nil, u109 and {
                        Decrease = 3
                    } or nil);
                end);
                local u118 = {};
                task.delay(1.4499999999999993, function() -- Line: 559
                    -- upvalues: char (copy), u118 (copy), u109 (copy), u8 (copy), u113 (copy), workspace_Thrown (copy), Random_new_ret (copy), u10 (copy), task_wait (copy)
                    for _, descendant in pairs(char:GetDescendants()) do
                        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.Transparency < 1 then
                            if not u118[descendant] then
                                u118[descendant] = descendant.Transparency;
                            end;

                            descendant.Transparency = 1;
                        end;
                    end;

                    local function Swirls() -- Line: 569
                        -- upvalues: u109 (ref), u8 (ref), u113 (ref), workspace_Thrown (ref), Random_new_ret (ref), u10 (ref), task_wait (ref)
                        for i = 1, u109 and 1 or 5 do
                            task.spawn(function() -- Line: 580
                                -- upvalues: u8 (ref), u113 (ref), workspace_Thrown (ref), Random_new_ret (ref), u10 (ref), task_wait (ref)
                                local u119 = u8.Swirlnormalfaceorigin:Clone();
                                local Mesh = u119.Mesh;
                                Mesh.Scale = Mesh.Scale * 3;
                                local v120 = u113.Part.A0.WorldCFrame * CFrame.new(0, 0, -10);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-180, 180);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-180, 180);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-180, 180);
                                u119:PivotTo(v120 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                u119.Parent = workspace_Thrown;
                                game.Debris:AddItem(u119, 10);
                                local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                local u121 = u10[math.random(1, 2)];
                                task.spawn(function() -- Line: 596
                                    -- upvalues: u121 (copy), u119 (copy), task_wait (ref)
                                    for i2 = 1, #u121, 4 do
                                        local v122 = u121[i2];

                                        if v122 then
                                            u119.Decal.Texture = v122;
                                        end;

                                        task_wait(0.01);
                                        local _ = i2;
                                    end;

                                    u119:Destroy();
                                end);
                            end);
                            task.wait(0.05);
                            local _ = i;
                        end;
                    end;

                    task.spawn(function() -- Line: 615
                        -- upvalues: Swirls (copy), task_wait (ref)
                        local v123 = tick();

                        while tick() - v123 < 1 do
                            task.spawn(Swirls);
                            task_wait(0.1);
                        end;
                    end);
                end);
                task.delay(2.284, function() -- Line: 624
                    -- upvalues: u118 (copy), g_QuickWeldNew (copy), LastBreath (copy), u9 (copy), char (copy), Able (ref), LifeScale (ref), TweenService (copy), QuickFX (ref), u8 (copy), Lib (ref), PlayAttachment (ref), PrimaryPart (copy)
                    for i, v in pairs(u118) do
                        i.Transparency = v;
                    end;

                    local u124 = g_QuickWeldNew({
                        FX = LastBreath.Arm,
                        Maid = u9._maid,
                        P = char["Right Arm"]
                    });
                    Able({
                        On = true,
                        FX = u124
                    });
                    LifeScale({
                        Scale = 0.5,
                        FX = u124
                    });
                    task.delay(0.3, function() -- Line: 632
                        -- upvalues: u124 (copy), TweenService (ref)
                        for _, descendant in pairs(u124:GetDescendants()) do
                            if descendant:IsA("PointLight") then
                                TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Brightness = 0
                                }):Play();
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    PlayAttachment((QuickFX({
                        FX = u8.AirTP,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, 0)
                    })));
                    PlayAttachment((QuickFX({
                        FX = u8.GroundTP,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                    })));
                end);
                task.delay(2.749999999999999, function() -- Line: 649
                    -- upvalues: u111 (copy), u108 (copy), LastBreath (copy), u7 (copy), PlayMesh (ref), PrimaryPart (copy), QuickFX (ref), u9 (copy), LifeScale (ref), PlayAttachment (ref), task_wait (copy), Lib (ref), char (copy), u6 (copy), u8 (copy), hit (copy)
                    for _, child in pairs(u111:GetChildren()) do
                        if child.Name ~= "RootPart" and (child:IsA("BasePart") and u108) then
                            child.Transparency = 0;
                        end;
                    end;

                    local function UpEvent() -- Line: 693
                        -- upvalues: Lib (ref), char (ref), u6 (ref), QuickFX (ref), u8 (ref), PrimaryPart (ref), u9 (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), task_wait (ref)
                        task.spawn(function() -- Line: 697
                            -- upvalues: Lib (ref), char (ref), u6 (ref), QuickFX (ref), u8 (ref), PrimaryPart (ref), u9 (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), task_wait (ref)
                            local v125 = Lib.getTorsoCF(char) * CFrame.Angles(0.4363323129985824, 0, 0);

                            if not u6 then
                                local v126 = QuickFX({
                                    FX = u8.GoodWind,
                                    Anchor = v125 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0),
                                    Maid = u9._maid
                                });
                                v126:ScaleTo(0.3);
                                LifeScale({
                                    Scale = 2,
                                    FX = v126
                                });
                                PlayAttachment(v126, nil, {
                                    Decrease = 2
                                });
                            end;

                            local v127 = u8.Hmm3:Clone();
                            v127:ScaleTo(4);
                            PlayMesh({
                                T = 0.7,
                                Rider = PrimaryPart,
                                Model = v127,
                                Anchor = v125 * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(5, Enum.EasingStyle.Exponential)
                            });

                            for i = 1, 2 do
                                local v128 = QuickFX({
                                    FX = u8.Up,
                                    Anchor = v125 * CFrame.new(0, i * 20, 0),
                                    Maid = u9._maid
                                });
                                LifeScale({
                                    Scale = 0.3,
                                    FX = v128
                                });
                                PlayAttachment(v128);
                                task_wait(0.2);
                                local _ = i;
                            end;
                        end);
                    end;

                    (function() -- Line: 656, Name: OldHitEvent
                        -- upvalues: LastBreath (ref), u7 (ref), PlayMesh (ref), PrimaryPart (ref), QuickFX (ref), u9 (ref), LifeScale (ref), PlayAttachment (ref), task_wait (ref)
                        local v129 = LastBreath.PreCam.BIGGER:Clone();
                        table.insert(u7, v129);
                        v129:ScaleTo(1.8);
                        PlayMesh({
                            EndT = 0,
                            Rider = PrimaryPart,
                            Model = v129,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -140) * CFrame.new(0, 5.7, -10) * CFrame.Angles(-1.1344640137963142, 1.5707963267948966, 0) * CFrame.new(50, 0, 0),
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                        });
                        local v130 = LastBreath.PreCam.AngleHit:Clone();
                        table.insert(u7, v130);
                        v130:ScaleTo(0.5);
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Rider = PrimaryPart,
                            Model = v130,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -160) * CFrame.new(0, 5.7, -10) * CFrame.Angles(-1.1344640137963142, 3.141592653589793, 0) * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                        local v131 = LastBreath.PreCam.AngleHit:Clone();
                        table.insert(u7, v131);
                        v131:ScaleTo(0.9);
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Rider = PrimaryPart,
                            Model = v131,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -160) * CFrame.new(0, 5.7, -10) * CFrame.Angles(-1.1344640137963142, 3.141592653589793, 0) * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(1.2, Enum.EasingStyle.Exponential)
                        });
                        local v132 = QuickFX({
                            FX = LastBreath.PreCam.ForwardBlast,
                            Maid = u9._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -150) * CFrame.Angles(2.356194490192345, 0, 0)
                        });
                        LifeScale({
                            Scale = 0.5,
                            FX = v132
                        });
                        v132:ScaleTo(1.8);
                        table.insert(u7, v132);
                        PlayAttachment(v132);
                        local v133 = QuickFX({
                            FX = LastBreath.PreCam.Floor,
                            Maid = u9._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -160) * CFrame.Angles(0, 0, 0)
                        });
                        PlayAttachment(v133);
                        table.insert(u7, v133);
                        task_wait(0.05);
                    end)();
                    local v134 = u9._maid:give(Instance.new("Highlight"));
                    v134.FillColor = Color3.fromRGB(0, 0, 0);
                    v134.OutlineTransparency = 1;
                    game.Debris:AddItem(v134, 0.08);
                    v134.Parent = char;
                    local v135 = u9._maid:give(Instance.new("Highlight"));
                    v135.FillColor = Color3.fromRGB(0, 0, 0);
                    v135.OutlineTransparency = 1;
                    game.Debris:AddItem(v135, 0.08);
                    v135.Parent = hit;
                    task.spawn(function() -- Line: 697
                        -- upvalues: Lib (ref), char (ref), u6 (ref), QuickFX (ref), u8 (ref), PrimaryPart (ref), u9 (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), task_wait (ref)
                        local v136 = Lib.getTorsoCF(char) * CFrame.Angles(0.4363323129985824, 0, 0);

                        if not u6 then
                            local v137 = QuickFX({
                                FX = u8.GoodWind,
                                Anchor = v136 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0),
                                Maid = u9._maid
                            });
                            v137:ScaleTo(0.3);
                            LifeScale({
                                Scale = 2,
                                FX = v137
                            });
                            PlayAttachment(v137, nil, {
                                Decrease = 2
                            });
                        end;

                        local v138 = u8.Hmm3:Clone();
                        v138:ScaleTo(4);
                        PlayMesh({
                            T = 0.7,
                            Rider = PrimaryPart,
                            Model = v138,
                            Anchor = v136 * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(5, Enum.EasingStyle.Exponential)
                        });

                        for i = 1, 2 do
                            local v139 = QuickFX({
                                FX = u8.Up,
                                Anchor = v136 * CFrame.new(0, i * 20, 0),
                                Maid = u9._maid
                            });
                            LifeScale({
                                Scale = 0.3,
                                FX = v139
                            });
                            PlayAttachment(v139);
                            task_wait(0.2);
                            local _ = i;
                        end;
                    end);
                end);
                task.delay(3.7169999999999996, function() -- Line: 750
                    -- upvalues: QuickFX (ref), u8 (copy), u9 (copy), Lib (ref), char (copy), task_wait (copy), Able (ref), LifeScale (ref), smartEmit (ref), u111 (copy), u108 (copy), PlayAttachment (ref), u109 (copy)
                    local u140 = QuickFX({
                        FX = u8.Star,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char)
                    });
                    local u141 = tick();
                    task.spawn(function() -- Line: 755
                        -- upvalues: u141 (copy), u140 (copy), char (ref), task_wait (ref)
                        while tick() - u141 < 0.7 do
                            u140:PivotTo(char["Right Leg"].CFrame * CFrame.new(0, -1, 0));
                            task_wait(0.01);
                        end;
                    end);
                    Able({
                        On = true,
                        FX = u140
                    });
                    task_wait(0.315);
                    LifeScale({
                        Scale = 5,
                        FX = u140
                    });
                    u140.Star.Attachment.impact:Destroy();
                    u140.Star.Attachment.waveimpact:Destroy();
                    smartEmit(u140.Star.Attachment.star, 1);
                    u140:ScaleTo(6);
                    task_wait(0.06999999999999999);
                    Able({
                        On = false,
                        FX = u140
                    });
                    shared.sfx({
                        SoundId = "rbxassetid://93713848313467",
                        RollOffMaxDistance = 1000,
                        Volume = 6,
                        Parent = u111:FindFirstChild("LowerJaw", true)
                    }):Play();
                    task.delay(0.65, function() -- Line: 781
                        -- upvalues: u108 (ref), u111 (ref)
                        if not u108 then
                            return;
                        end;

                        shared.sfx({
                            SoundId = "rbxassetid://135271837037426",
                            RollOffMaxDistance = 1000,
                            Parent = u111:FindFirstChild("LowerJaw", true),
                            Volume = u108 and 9 or 6
                        }):Play();
                    end);
                    task_wait(0.3);

                    if u108 then
                        local shared_sfx = shared.sfx;
                        local v142 = {
                            SoundId = "rbxassetid://101194743805933",
                            RollOffMaxDistance = 1000,
                            TimePosition = 1.1,
                            Volume = 3
                        };
                        local v143 = not u108 and Lib.getTorsoCF(char) * CFrame.new(-33, 75, -150);
                        v142.CFrame = v143;
                        v142.Parent = u108 and workspace;
                        shared_sfx(v142):Resume();
                        local v144 = QuickFX({
                            FX = u8.Kanji,
                            Maid = u9._maid,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(-33, 75, -150)
                        });
                        v144:ScaleTo(11.5);
                        PlayAttachment(v144, nil, u109 and {
                            Decrease = 3
                        } or nil);
                    end;

                    task_wait(0.3);
                end);

                local function Impact(p145) -- Line: 810
                end;

                local u146 = {};

                local function prepare(p147) -- Line: 820
                    -- upvalues: u108 (copy), LastBreath (copy), u146 (copy), u7 (copy), plr (ref)
                    if not u108 then
                        return;
                    end;

                    local v148 = LastBreath:FindFirstChild(p147);

                    if not v148 then
                        return;
                    end;

                    u146[p147] = {};

                    for i, child in pairs(v148.Frames:GetChildren()) do
                        local ImageLabel = Instance.new("ImageLabel");
                        table.insert(u7, ImageLabel);
                        ImageLabel.Image = child.Image;
                        ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1);
                        ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                        ImageLabel.ZIndex = i;
                        ImageLabel.Parent = plr.PlayerGui.MobileJunk;
                        u146[p147][tonumber(child.Name)] = ImageLabel;
                    end;
                end;

                local function impact(p149, p150, u151) -- Line: 836
                    -- upvalues: u146 (copy), u108 (copy), Shared (ref)
                    local u152 = u146[p149];

                    if not u108 then
                        return;
                    end;

                    if not u152 then
                        return;
                    end;

                    local u153 = nil;
                    local u154 = 1;
                    tick();
                    local u155 = nil;
                    u155 = shared.loop(function() -- Line: 844
                        -- upvalues: u152 (copy), u154 (ref), u151 (copy), Shared (ref), u155 (ref), u153 (ref)
                        local v156 = u152[u154];

                        if not v156 then
                            if u151 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 20,
                                    Last = 1.25
                                });
                            end;

                            for _, v in pairs(u152) do
                                v:Destroy();
                            end;

                            return u155();
                        end;

                        u154 = u154 + 1;
                        v156.Size = UDim2.new(1, 0, 1, 0);

                        if u153 then
                            u153:Destroy();
                        end;

                        u153 = v156;
                    end, p150 or 24);
                end;

                prepare("Impact");
                prepare("Impact22");
                prepare("Impact3");
                task.delay(5.517, function() -- Line: 872
                    -- upvalues: u146 (copy), u108 (copy), Shared (ref), g_QuickWeldNew (copy), u8 (copy), char (copy), u9 (copy), TweenService (copy), LifeScale (ref), Able (ref), PlayAttachment (ref), QuickFX (ref), workspace_CurrentCamera (copy), task_wait (copy), PlayMesh (ref), PrimaryPart (copy), Lib (ref), workspace_CurrentCamera (copy), u12 (ref), workspace_Thrown (copy), Random_new_ret (copy), u13 (copy)
                    task.delay(0.7, function() -- Line: 873
                        -- upvalues: u146 (ref), u108 (ref), Shared (ref)
                        local Impact2 = u146.Impact;

                        if not u108 then
                            return;
                        end;

                        if not Impact2 then
                            return;
                        end;

                        local u157 = nil;
                        local u158 = 1;
                        tick();
                        local u159 = nil;
                        local u160 = nil;
                        u159 = shared.loop(function() -- Line: 844
                            -- upvalues: Impact2 (copy), u158 (ref), u160 (copy), Shared (ref), u159 (ref), u157 (ref)
                            local v161 = Impact2[u158];

                            if not v161 then
                                if u160 then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 20,
                                        Last = 1.25
                                    });
                                end;

                                for _, v in pairs(Impact2) do
                                    v:Destroy();
                                end;

                                return u159();
                            end;

                            u158 = u158 + 1;
                            v161.Size = UDim2.new(1, 0, 1, 0);

                            if u157 then
                                u157:Destroy();
                            end;

                            u157 = v161;
                        end, 24);
                    end);
                    local u162 = g_QuickWeldNew({
                        FX = u8.Hit,
                        P = char["Right Leg"],
                        Maid = u9._maid,
                        C0 = CFrame.new(0, 1.5, 0)
                    });
                    local u163 = u9._maid:give(Instance.new("NumberValue"));
                    u9._maid:giveTask(u163.Changed:Connect(function() -- Line: 884
                        -- upvalues: u162 (copy), u163 (copy)
                        u162:ScaleTo(u163.Value);
                    end));
                    u162:ScaleTo(0.1);
                    u163.Value = u162:GetScale();
                    TweenService:Create(u163, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Value = 1.8
                    }):Play();
                    LifeScale({
                        Scale = 1,
                        FX = u162
                    });
                    Able({
                        On = true,
                        FX = u162
                    });
                    PlayAttachment(u162);

                    if u108 then
                        local u164 = QuickFX({
                            FX = u8.BlackIn,
                            Maid = u9._maid,
                            Anchor = CFrame.new(0, 0, 0)
                        });
                        PlayAttachment(u164);
                        task.spawn(function() -- Line: 898
                            -- upvalues: u164 (copy), workspace_CurrentCamera (ref), task_wait (ref)
                            local v165 = tick();

                            while tick() - v165 < 0.8 do
                                u164:PivotTo(workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -4));
                                task_wait(0.01);
                            end;
                        end);
                    end;

                    task.spawn(function() -- Line: 909
                        -- upvalues: task_wait (ref), u8 (ref), PlayMesh (ref), PrimaryPart (ref), Lib (ref), char (ref)
                        task_wait(0.30000000000000004);
                        local v166 = tick();

                        while tick() - v166 < 0.7 do
                            local v167 = u8.Spin:Clone();
                            v167:ScaleTo(1);
                            PlayMesh({
                                Rider = PrimaryPart,
                                Model = v167,
                                Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                                Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                            });
                            task_wait(0.15000000000000002);
                        end;
                    end);
                    task.spawn(function() -- Line: 922
                        -- upvalues: task_wait (ref), u8 (ref), PlayMesh (ref), PrimaryPart (ref), Lib (ref), char (ref)
                        task_wait(0.75);
                        local v168 = tick();

                        while tick() - v168 < 0.4 do
                            local v169 = u8.Hmm3:Clone();
                            v169:ScaleTo(1);
                            PlayMesh({
                                T = 0.2,
                                Rider = PrimaryPart,
                                Model = v169,
                                Anchor = Lib.getTorsoCF(char),
                                Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                            });
                            task_wait(0.1);
                        end;
                    end);
                    task_wait(1.0499999999999998);
                    (function() -- Line: 937, Name: New
                        -- upvalues: TweenService (ref), u163 (copy), g_QuickWeldNew (ref), u8 (ref), char (ref), u9 (ref), LifeScale (ref), Able (ref), u108 (ref), workspace_CurrentCamera (ref), u12 (ref), workspace_Thrown (ref), Random_new_ret (ref), u13 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), u162 (copy)
                        TweenService:Create(u163, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Value = 0.5
                        }):Play();
                        local u170 = g_QuickWeldNew({
                            FX = u8.Pls,
                            P = char["Right Leg"],
                            Maid = u9._maid,
                            C0 = CFrame.new(0, -4, 0)
                        });
                        u170:ScaleTo(0.05);
                        LifeScale({
                            Scale = 0.15,
                            FX = u170
                        });
                        Able({
                            On = true,
                            FX = u170
                        });
                        local u171 = u9._maid:give(u8.Beam:Clone());
                        task.spawn(function() -- Line: 951
                            -- upvalues: u108 (ref), u171 (copy), workspace_CurrentCamera (ref), u12 (ref), u8 (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u13 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), TweenService (ref), Able (ref), u162 (ref), u170 (copy)
                            local v172 = tick();

                            while tick() - v172 < 1 do
                                if u108 then
                                    u171:PivotTo(workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -30) * CFrame.Angles(3.141592653589793, 0, 0.7853981633974483) * CFrame.new(0, -40, 0));
                                end;

                                u12 = u12 + 1;

                                if u12 % 2 == 0 then
                                    task.spawn(function() -- Line: 962
                                        -- upvalues: u8 (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u13 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), TweenService (ref)
                                        local u173 = u8.Impact2:Clone();
                                        local Decal = u173:FindFirstChild("Decal");
                                        local v174 = char["Right Leg"].CFrame * CFrame.new(0, 2, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(0, 360);
                                        u173:PivotTo(v174 * CFrame_Angles(3.141592653589793, math.rad(math_random_ret), 0));
                                        u173.Parent = workspace_Thrown;
                                        game.Debris:AddItem(u173, 10);
                                        Random_new_ret:NextNumber(3, 6);
                                        Random_new_ret:NextNumber(0.0075, 0.015);
                                        local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                        local u175 = u13;
                                        task.spawn(function() -- Line: 983
                                            -- upvalues: u175 (copy), u173 (copy), task_wait (ref)
                                            for i = 1, #u175, 2 do
                                                local v176 = u175[i];

                                                if v176 then
                                                    u173.Decal.Texture = v176;
                                                end;

                                                task_wait(0.01);
                                                local _ = i;
                                            end;

                                            u173:Destroy();
                                        end);
                                        local Mesh = u173.Mesh;
                                        Mesh.Scale = Mesh.Scale * 0.1;
                                        u173.Mesh.Scale = Vector3.new(u173.Mesh.Scale.X, u173.Mesh.Scale.Y * 0.5, u173.Mesh.Scale.Z);
                                        Shared.RideTween(u173, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            CFrame = u173.CFrame * CFrame.new(0, 20, 0)
                                        }, PrimaryPart);
                                        TweenService:Create(u173.Mesh, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Scale = Vector3.new(u173.Mesh.Scale.X * 0.15, u173.Mesh.Scale.Y * 1.5, u173.Mesh.Scale.Z * 0.15)
                                        }):Play();
                                        task.wait(0.1);
                                        TweenService:Create(Decal, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Color3 = Color3.fromRGB(0, 0, 0)
                                        }):Play();
                                    end);
                                end;

                                task_wait(0.01);
                            end;

                            Able({
                                On = false,
                                FX = u162
                            });
                            Able({
                                On = false,
                                FX = u170
                            });
                            u171:Destroy();
                        end);
                        u171.Parent = workspace_Thrown;
                        game.Debris:AddItem(u171, 2);
                    end)();
                end);
                task.delay(7.483999999999999, function() -- Line: 1020
                    -- upvalues: LastBreath (copy), u9 (copy), char (copy), Able (ref), u108 (copy), PrimaryPart (copy), TweenService (copy), QuickFX (ref), u8 (copy), Lib (ref), task_wait (copy), g_QuickWeldNew (copy), LifeScale (ref), hit (copy), RaiseZIndex (ref), PlayTween (ref), u146 (copy), Shared (ref), u111 (copy), PlayMesh (ref), u109 (copy), workspace_Thrown (copy), Random_new_ret (copy), u15 (copy), PlayAttachment (ref)
                    local function Old() -- Line: 1027
                        -- upvalues: LastBreath (ref), u9 (ref), char (ref), Able (ref), u108 (ref), PrimaryPart (ref), TweenService (ref), QuickFX (ref), u8 (ref), Lib (ref), task_wait (ref), g_QuickWeldNew (ref), LifeScale (ref), hit (ref), RaiseZIndex (ref), PlayTween (ref)
                        (function() -- Line: 1029, Name: Eyes
                            -- upvalues: LastBreath (ref), u9 (ref), char (ref), Able (ref)
                            for _, child in pairs(LastBreath.Eyes:GetChildren()) do
                                local u177 = u9._maid:give(child:Clone());
                                u177.Parent = char.Head;
                                task.delay(1.5, function() -- Line: 1034
                                    -- upvalues: Able (ref), u177 (copy)
                                    Able({
                                        On = false,
                                        FX = u177
                                    });
                                end);
                            end;
                        end)();

                        local function Darkness(u178) -- Line: 1043
                            -- upvalues: u108 (ref), u9 (ref), PrimaryPart (ref), TweenService (ref)
                            task.spawn(function() -- Line: 1044
                                -- upvalues: u108 (ref), u178 (copy), u9 (ref), PrimaryPart (ref), TweenService (ref)
                                if not u108 then
                                    return;
                                end;

                                if not u178 then
                                    local v179 = shared.oglightning and shared.oglightning.props or {};
                                    TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                        Brightness = v179.Brightness or 2,
                                        Ambient = v179.Ambient or Color3.fromRGB(138, 138, 138),
                                        OutdoorAmbient = v179.OutdoorAmbient or Color3.fromRGB(70, 70, 70)
                                    }):Play();
                                    TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                        ClockTime = v179.ClockTime or 13
                                    }):Play();

                                    for _, child in pairs(PrimaryPart:GetChildren()) do
                                        if child:IsA("PointLight") then
                                            child:Destroy();
                                        end;
                                    end;

                                    return;
                                end;

                                local v180 = u9._maid:give(Instance.new("PointLight"));
                                v180.Range = 0;
                                v180.Parent = PrimaryPart;
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = 0
                                }):Play();
                                TweenService:Create(v180, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    Range = 6,
                                    Brightness = 1
                                }):Play();
                            end);
                        end;

                        local u181 = QuickFX({
                            FX = u8.GroundSmoke,
                            Maid = u9._maid,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                        });
                        u181:ScaleTo(2);
                        task.delay(0.3, function() -- Line: 1075
                            -- upvalues: u181 (copy), TweenService (ref), task_wait (ref)
                            for _, descendant in pairs(u181:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    TweenService:Create(descendant, TweenInfo.new(0.2), {
                                        TimeScale = 0
                                    }):Play();
                                end;
                            end;

                            task_wait(1);

                            for _, descendant in pairs(u181:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    TweenService:Create(descendant, TweenInfo.new(0.2), {
                                        TimeScale = 1
                                    }):Play();
                                end;
                            end;
                        end);
                        task_wait(0.1);
                        local u182 = QuickFX({
                            FX = u8.Velocity,
                            Maid = u9._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(3.5393543243408203, -4.655467987060547, -113.11857604980469) * CFrame.Angles(0.9166566729545593, -4.454574716868619e-20, -3.1415927410125732)
                        });
                        u182:ScaleTo(0.6);

                        for _, descendant in pairs(u182:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                                descendant.TextureSpeed = descendant.TextureSpeed * 2.5;
                                TweenService:Create(descendant, TweenInfo.new(16.3, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                            elseif descendant.Name == "A1" then
                                local A0 = descendant.Parent.A0;
                                local v183 = descendant.CFrame * CFrame.new(-2, 0, 0);
                                descendant.CFrame = A0.CFrame;
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    CFrame = v183
                                }):Play();
                            end;
                        end;

                        local u184 = QuickFX({
                            FX = u8.SpeedBig,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, 4) * CFrame.Angles(-0.7853981633974483, 0, 0),
                            Maid = u9._maid
                        });
                        u184:ScaleTo(2);
                        Able({
                            On = false,
                            FX = u184
                        });
                        local u185 = g_QuickWeldNew({
                            FX = u8.Pls,
                            P = char["Right Leg"],
                            Maid = u9._maid,
                            C0 = CFrame.new(0, -4, 0)
                        });
                        LifeScale({
                            Scale = 0.4,
                            FX = u185
                        });
                        Able({
                            On = false,
                            FX = u185
                        });
                        local u186 = g_QuickWeldNew({
                            FX = u8.Hit,
                            P = hit.Head,
                            Maid = u9._maid,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        u186:ScaleTo(1.5);
                        RaiseZIndex({
                            Count = -1,
                            FX = u186
                        });
                        LifeScale({
                            Scale = 1,
                            FX = u186
                        });
                        Able({
                            On = false,
                            FX = u186
                        });

                        for _, descendant in pairs(u186:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(16.3, Enum.EasingStyle.Sine), {
                                    TimeScale = 0
                                }):Play();
                            end;
                        end;

                        local u187 = QuickFX({
                            FX = u8.BeamStrike,
                            Maid = u9._maid,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, -10) * CFrame.Angles(-0, -1.5707963705062866, -0.927561342716217)
                        });

                        for _, descendant in pairs(u187:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                                descendant.TextureSpeed = 11;
                                TweenService:Create(descendant, TweenInfo.new(16.3, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                                descendant.Width1 = descendant.Width1 * 0.1;
                                descendant.ZOffset = descendant.ZOffset - 4;
                            end;
                        end;

                        task.delay(1, function() -- Line: 1149
                            -- upvalues: u182 (copy), PlayTween (ref), u187 (copy), task_wait (ref), Able (ref), u184 (copy), u185 (copy), u186 (copy)
                            for _, descendant in pairs(u182:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.35,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.35);
                                end;
                            end;

                            for _, descendant in pairs(u187:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.35,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.35);
                                end;
                            end;

                            task_wait(0.3);
                            Able({
                                On = false,
                                FX = u184
                            });
                            task_wait(0.5);
                            Able({
                                On = false,
                                FX = u185
                            });
                            Able({
                                On = false,
                                FX = u186
                            });
                            u186:Destroy();
                        end);
                        game.Debris:AddItem(u182, 3);
                    end;

                    task.spawn(function() -- Line: 1175
                        -- upvalues: u146 (ref), u108 (ref), Shared (ref), u111 (ref)
                        local Impact22 = u146.Impact22;

                        if u108 and Impact22 then
                            local u188 = nil;
                            local u189 = 1;
                            tick();
                            local u190 = nil;
                            local u191 = nil;
                            u190 = shared.loop(function() -- Line: 844
                                -- upvalues: Impact22 (copy), u189 (ref), u191 (copy), Shared (ref), u190 (ref), u188 (ref)
                                local v192 = Impact22[u189];

                                if not v192 then
                                    if u191 then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 20,
                                            Last = 1.25
                                        });
                                    end;

                                    for _, v in pairs(Impact22) do
                                        v:Destroy();
                                    end;

                                    return u190();
                                end;

                                u189 = u189 + 1;
                                v192.Size = UDim2.new(1, 0, 1, 0);

                                if u188 then
                                    u188:Destroy();
                                end;

                                u188 = v192;
                            end, 28);
                        end;

                        u111:Destroy();
                    end);
                    task_wait(0.1);
                    local v193 = g_QuickWeldNew({
                        FX = u8["Right Leg"],
                        P = char["Right Leg"],
                        Maid = u9._maid,
                        C0 = CFrame.new(0, 0, 0)
                    });
                    v193:ScaleTo(1.7);
                    Able({
                        On = true,
                        FX = v193
                    });
                    local v194 = u8.Last3:Clone();
                    v194:ScaleTo(1);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v194,
                        Anchor = Lib.getTorsoCF(char) * CFrame.Angles(-0.7853981633974483, 0, 0) * CFrame.new(0, 3, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    local v195 = QuickFX({
                        FX = u8.ContactTest,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 2, 2)
                    });
                    v195:ScaleTo(2);
                    Able({
                        On = true,
                        FX = v195
                    });
                    LifeScale({
                        Scale = 0.5,
                        FX = v195
                    });

                    for _, descendant in pairs(v195:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Rate = descendant.Rate * 2;
                        end;
                    end;

                    task.spawn(function() -- Line: 1204
                        -- upvalues: u109 (ref), u8 (ref), Lib (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u15 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), TweenService (ref), QuickFX (ref), u9 (ref), PlayAttachment (ref), LifeScale (ref), Old (copy)
                        task.spawn(function() -- Line: 1207
                            -- upvalues: u109 (ref), u8 (ref), Lib (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u15 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), TweenService (ref)
                            for i = 1, u109 and 2 or 10 do
                                task.spawn(function() -- Line: 1209
                                    -- upvalues: u8 (ref), Lib (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u15 (ref), task_wait (ref), Shared (ref), PrimaryPart (ref), TweenService (ref)
                                    local u196 = u8.cyllinder2:Clone();
                                    local v197 = Lib.getTorsoCF(char) * CFrame.new(0, 0, 1);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    u196:PivotTo(v197 * CFrame_Angles(2.443460952792061, math.rad(math_random_ret), 0) * CFrame.new(0, -20, 0));
                                    u196.Parent = workspace_Thrown;
                                    game.Debris:AddItem(u196, 10);
                                    Random_new_ret:NextNumber(3, 6);
                                    Random_new_ret:NextNumber(0.0075, 0.015);
                                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                    local u198 = u15;
                                    task.spawn(function() -- Line: 1226
                                        -- upvalues: u198 (copy), u196 (copy), task_wait (ref)
                                        for i2 = 1, #u198, 2 do
                                            local v199 = u198[i2];

                                            if v199 then
                                                u196.Decal.Texture = v199;
                                            end;

                                            task_wait(0.1);
                                            local _ = i2;
                                        end;

                                        u196:Destroy();
                                    end);
                                    local Mesh = u196.Mesh;
                                    Mesh.Scale = Mesh.Scale * 3;
                                    Shared.RideTween(u196, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        CFrame = u196.CFrame * CFrame.new(0, -10, 0)
                                    }, PrimaryPart);
                                    TweenService:Create(u196.Mesh, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        Scale = Vector3.new(u196.Mesh.Scale.X * 0.3, u196.Mesh.Scale.Y * 2, u196.Mesh.Scale.Z * 0.3)
                                    }):Play();
                                end);
                                task_wait(0.1);
                                local _ = i;
                            end;
                        end);
                        local v200 = QuickFX({
                            FX = u8.ExploTest,
                            Maid = u9._maid,
                            Anchor = Lib.getTorsoCF(char)
                        });
                        PlayAttachment(v200);
                        LifeScale({
                            Scale = 0.5,
                            FX = v200
                        });
                        task_wait(0.15);
                        Old();
                    end);
                    task_wait(1.5);
                    Able({
                        On = false,
                        FX = v195
                    });
                    Able({
                        On = false,
                        FX = v193
                    });
                end);
                task.delay(8.834, function() -- Line: 1266
                    -- upvalues: u108 (copy), u2 (copy), Shared (ref), LastBreath (copy), Lib (ref), char (copy), PrimaryPart (copy), task_wait (copy), u9 (copy), TweenService (copy), PlayAttachment (ref), RaiseZIndex (ref), Debris (ref), PlayTween (ref), QuickFX (ref), u8 (copy), LifeScale (ref), u109 (copy), Random_new_ret (copy), PlayMesh (ref), workspace_Thrown (copy), hit (copy), u146 (copy), u110 (ref), plr (ref), char (copy), PlayFlipBook (ref)
                    task.delay(2, function() -- Line: 1268
                        -- upvalues: u108 (ref), u2 (ref), Shared (ref)
                        if u108 then
                            shared.SetCore(true, nil, true);
                        end;

                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                        local v201 = workspace:Raycast(u2.char.Torso.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret);

                        if v201 then
                            for i = 1, 2 do
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = u2.Seed,
                                    start = v201.Position,
                                    ["end"] = Vector3.new(0, -14, 0),
                                    size = i * 6,
                                    sizemult = i + 4,
                                    amount = 7,
                                    nodebris = true,
                                    NoUpSmoke = true,
                                    nosound = true,
                                    nosmoke = true,
                                    stronger = i == 1 and {
                                        minus = -3
                                    } or false
                                });
                                task.wait(0.095);
                                local _ = i;
                            end;
                        end;
                    end);
                    local Utilities = require(game.ReplicatedStorage.Resources.RealDragonVfx.Utilities);
                    local Assets = LastBreath.Assets;
                    local Modules = LastBreath.Modules;
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };

                    local function RealBoom() -- Line: 1311
                        -- upvalues: Lib (ref), char (ref), PrimaryPart (ref), RaycastParams_new_ret (copy), Utilities (copy), Assets (copy), task_wait (ref), u9 (ref), TweenService (ref), Modules (copy), PlayAttachment (ref), RaiseZIndex (ref), Debris (ref), PlayTween (ref), QuickFX (ref), u8 (ref), LifeScale (ref), u109 (ref), Random_new_ret (ref), PlayMesh (ref), workspace_Thrown (ref), Shared (ref)
                        local v202 = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -6);
                        local u203 = game.Workspace:Raycast(v202.Position + Vector3.new(0, 5, 0), Vector3.new(0, -100, 0), RaycastParams_new_ret);

                        if u203 then
                            local u204 = CFrame.new(u203.Position) * CFrame.new(0, 0.1, 0);

                            local function Ball() -- Line: 1324
                                -- upvalues: Utilities (ref), u203 (copy), u204 (copy), Assets (ref), task_wait (ref), u9 (ref), TweenService (ref), Modules (ref), PlayAttachment (ref), RaiseZIndex (ref)
                                local RaySurface = Utilities.GetRaySurface(u203);
                                local CFrame_new_ret = CFrame.new(RaySurface.Position, u204 * CFrame.new(0, 0, -40000).Position);
                                local v205 = Utilities.SpawnGroup(Assets.Impact);
                                task_wait(0.08);

                                for i = 1, 5 do
                                    v205:ScaleTo(i * 5 * 2 + 5);
                                    v205:PivotTo(CFrame_new_ret);
                                    task_wait(0.01);
                                    local _ = i;
                                end;

                                v205:Destroy();
                                local u206 = Utilities.SpawnGroup(Assets.Ball);
                                local _ = u206.Welds.Sphere;
                                local u207 = u9._maid:give(Instance.new("NumberValue"));
                                u9._maid:giveTask(u207.Changed:Connect(function() -- Line: 1346
                                    -- upvalues: u206 (copy), u207 (copy)
                                    u206:ScaleTo(u207.Value);
                                end));
                                u206:ScaleTo(1);
                                u206:PivotTo(u204 * CFrame.new(0, 5, 0));
                                u207.Value = u206:GetScale();
                                TweenService:Create(u207, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Value = 4.3
                                }):Play();
                                Utilities.loopAndStopFlipbook(u206.Wind2, Modules.WindFlipbooks.WindLoop, 0.5);
                                Utilities.Emit(u206);
                                task_wait(0.1);

                                for _, descendant in pairs(u206:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        if descendant.Name == "Balls" then
                                            descendant:Destroy();
                                        else
                                            descendant.Enabled = false;
                                        end;
                                    elseif descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end;
                                end;

                                game.Debris:AddItem(u206, 3);
                                PlayAttachment(u206);
                                RaiseZIndex({
                                    Count = 30,
                                    FX = u206
                                });
                            end;

                            local u208 = Utilities.SpawnGroup(Assets.Beam);
                            u208:PivotTo(u204 * CFrame.new(0, 0, 0));
                            Debris:AddItem(u208, 4.5);
                            Utilities.Emit(u208);

                            for _, descendant in pairs(u208:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                        TextureSpeed = 0
                                    }):Play();
                                end;
                            end;

                            task.spawn(function() -- Line: 1399
                                -- upvalues: u9 (ref), u208 (copy), TweenService (ref), task_wait (ref), PlayTween (ref)
                                local u209 = u9._maid:give(Instance.new("NumberValue"));
                                u9._maid:giveTask(u209.Changed:Connect(function() -- Line: 1402
                                    -- upvalues: u208 (ref), u209 (copy)
                                    u208:ScaleTo(u209.Value);
                                end));
                                u208:ScaleTo(0.05);
                                u209.Value = u208:GetScale();
                                TweenService:Create(u209, TweenInfo.new(1.4, Enum.EasingStyle.Exponential), {
                                    Value = 1.2
                                }):Play();
                                task_wait(0.2);
                                task.spawn(function() -- Line: 1413
                                    -- upvalues: u208 (ref), PlayTween (ref)
                                    for _, descendant in pairs(u208:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            PlayTween(descendant, {
                                                Time = 0.35,
                                                EasingStyle = "Sine",
                                                Goal = {
                                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                }
                                            });
                                            game.Debris:AddItem(descendant, 0.35);
                                        end;
                                    end;
                                end);

                                for _, descendant in u208.WindPack:GetDescendants() do
                                    if descendant:IsA("SpecialMesh") then
                                        TweenService:Create(descendant.Parent.Decal, TweenInfo.new(0.25), {
                                            Transparency = 1
                                        }):Play();
                                    end;

                                    if descendant:IsA("BasePart") then
                                        u208.Welds[descendant.Name]:Destroy();
                                        descendant.Anchored = true;
                                    end;
                                end;

                                for _, descendant in u208:GetDescendants() do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                        descendant:Destroy();
                                    end;
                                end;
                            end);

                            for _, child in u208.WindPack:GetChildren() do
                                Utilities.loopAndStopFlipbook(child, Modules.WindFlipbooks.WindLoop, 1);
                            end;

                            task_wait(0.1);
                            local v210 = QuickFX({
                                FX = u8.FinalExplosion,
                                Maid = u9._maid,
                                Anchor = u204 * CFrame.Angles(1.5707963267948966, 0, 0)
                            });
                            v210:ScaleTo(4);
                            LifeScale({
                                Scale = 2,
                                FX = v210
                            });
                            PlayAttachment(v210, nil, u109 and {
                                Decrease = 3
                            } or nil);

                            for i = 1, u109 and 1 or 6 do
                                local v211 = u8.WindTime:Clone();
                                v211:ScaleTo(Random_new_ret:NextNumber(0.5, 1) * 8);
                                local v212 = {
                                    T = 0.7,
                                    Rider = PrimaryPart,
                                    Model = v211
                                };
                                local v213 = u204 * CFrame.new(0, Random_new_ret:NextNumber(0, 0.5), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v214 = Random_new_ret:NextNumber(-15, 15);
                                local math_rad_ret = math.rad(v214);
                                local v215 = Random_new_ret:NextNumber(0, 360, 0);
                                local math_rad_ret2 = math.rad(v215);
                                local v216 = Random_new_ret:NextNumber(-15, 15);
                                v212.Anchor = v213 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v216)));
                                v212.Info = TweenInfo.new(Random_new_ret:NextNumber(1.2, 2.32), Enum.EasingStyle.Sine);
                                PlayMesh(v212);
                                local _ = i;
                            end;

                            task.spawn(function() -- Line: 1475
                                -- upvalues: u109 (ref), u8 (ref), u204 (copy), workspace_Thrown (ref), task_wait (ref), Random_new_ret (ref), TweenService (ref), Shared (ref), PrimaryPart (ref)
                                for i = 1, u109 and 1 or 6 do
                                    task.spawn(function() -- Line: 1477
                                        -- upvalues: u8 (ref), u204 (ref), workspace_Thrown (ref), task_wait (ref), Random_new_ret (ref), TweenService (ref), Shared (ref), PrimaryPart (ref)
                                        for i2 = 1, 1 do
                                            local Color3_fromRGB_ret = Color3.fromRGB(186, 186, 186);
                                            math.random(-180, 180);
                                            local u217 = u8.Tornado2:Clone();
                                            local v218 = u204 * CFrame.new(0, -5, 0);
                                            local CFrame_Angles = CFrame.Angles;
                                            local math_random_ret = math.random(0, 360);
                                            u217:PivotTo(v218 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                            u217.Parent = workspace_Thrown;
                                            u217.Decal.Color3 = Color3.fromRGB(555, 555, 555);
                                            game.Debris:AddItem(u217, 33);
                                            u217.Mesh.Scale = u217.Mesh.Scale * 5;
                                            task.spawn(function() -- Line: 1493
                                                -- upvalues: u217 (copy), task_wait (ref)
                                                local Tornado = require(u217.Tornado);

                                                for i3 = 1, #Tornado, 2 do
                                                    if not u217.Parent then
                                                        break;
                                                    end;

                                                    u217.Decal.Texture = Tornado[i3];
                                                    task_wait(0.5 / #Tornado * 2);
                                                    local _ = i3;
                                                end;

                                                u217:Destroy();
                                            end);
                                            local Decal = u217.Decal;
                                            local Mesh = u217.Mesh;
                                            Mesh.Scale = Mesh.Scale / 2 + Vector3.new(0, u217.Mesh.Scale.Y * 3, 0);
                                            local u219 = Random_new_ret:NextNumber(4, 6) * 8;
                                            Decal.Transparency = 1;
                                            TweenService:Create(Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                                Transparency = 0
                                            }):Play();
                                            task.spawn(function() -- Line: 1516
                                                -- upvalues: TweenService (ref), Mesh (copy), u219 (copy), Shared (ref), u217 (copy), PrimaryPart (ref), Decal (copy), Color3_fromRGB_ret (copy)
                                                local v220 = TweenService:Create(Mesh, TweenInfo.new(2.25, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                                                    Scale = Vector3.new(Mesh.Scale.X * u219, Mesh.Scale.Y * u219, Mesh.Scale.Z * u219)
                                                });
                                                local RideTween = Shared.RideTween;
                                                local TweenInfo_new_ret = TweenInfo.new(2.25, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut);
                                                local v221 = {};
                                                local v222 = u217.CFrame * CFrame.new(0, 10, 0);
                                                local CFrame_Angles2 = CFrame.Angles;
                                                local math_random_ret2 = math.random(90, 180);
                                                v221.CFrame = v222 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
                                                local v223 = RideTween(u217, TweenInfo_new_ret, v221, PrimaryPart);
                                                task.delay(0.2, function() -- Line: 1520
                                                    -- upvalues: TweenService (ref), Decal (ref), Color3_fromRGB_ret (ref)
                                                    TweenService:Create(Decal, TweenInfo.new(0.8499999999999999, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                                                        Transparency = 1,
                                                        Color3 = Color3_fromRGB_ret
                                                    }):Play();
                                                end);
                                                v220:Play();
                                                v223:Play();
                                            end);
                                            local _ = i2;
                                        end;
                                    end);
                                    task_wait(0.1);
                                    local _ = i;
                                end;
                            end);

                            for i = 1, u109 and 4 or 22 do
                                local v224 = u8.WindTime:Clone();
                                v224:ScaleTo(Random_new_ret:NextNumber(0.5, 2) * 16);
                                local Start = v224.Start;
                                Start.Size = Start.Size * 0.1;
                                local v225 = {
                                    T = 0.5,
                                    Rider = PrimaryPart,
                                    Model = v224
                                };
                                local v226 = u204 * CFrame.new(0, Random_new_ret:NextNumber(0, 0.5), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v227 = Random_new_ret:NextNumber(-65, 65);
                                local math_rad_ret = math.rad(v227);
                                local v228 = Random_new_ret:NextNumber(0, 360, 0);
                                local math_rad_ret2 = math.rad(v228);
                                local v229 = Random_new_ret:NextNumber(-65, 65);
                                v225.Anchor = v226 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v229)));
                                v225.Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.5) * 2, Enum.EasingStyle.Sine);
                                PlayMesh(v225);
                                task_wait(0.01);
                                local _ = i;
                            end;
                        end;
                    end;

                    local v230 = QuickFX({
                        FX = u8.Pre,
                        Maid = u9._maid,
                        Anchor = CFrame.new(Lib.getTorsoCF(char).Position.X, hit.Head.Position.Y, Lib.getTorsoCF(char).Position.Z) * CFrame.new(0, -10, 0)
                    });
                    v230:ScaleTo(4);
                    local u231 = {};

                    for _, descendant in pairs(v230:GetDescendants()) do
                        local Attribute = descendant:GetAttribute("EmitDelay");

                        if Attribute then
                            descendant:SetAttribute("EmitDelay", Attribute * 2 * 1);
                        end;
                    end;

                    RaiseZIndex({
                        Count = 5,
                        FX = v230
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v230
                    });
                    PlayAttachment(v230, nil, u109 and {
                        Decrease = 3
                    } or nil);
                    local v232 = QuickFX({
                        FX = u8.BlackIn,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, 0)
                    });
                    v232:ScaleTo(23);
                    LifeScale({
                        Scale = 0.5,
                        FX = v232
                    });
                    PlayAttachment(v232);
                    task.spawn(function() -- Line: 1571
                        -- upvalues: task_wait (ref), u146 (ref), u108 (ref), Shared (ref), u110 (ref), plr (ref), char (ref)
                        task_wait(0.45);
                        local Impact3 = u146.Impact3;

                        if u108 and Impact3 then
                            local u233 = nil;
                            local u234 = 1;
                            tick();
                            local u235 = nil;
                            local u236 = true;
                            u235 = shared.loop(function() -- Line: 844
                                -- upvalues: Impact3 (copy), u234 (ref), u236 (copy), Shared (ref), u235 (ref), u233 (ref)
                                local v237 = Impact3[u234];

                                if not v237 then
                                    if u236 then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 20,
                                            Last = 1.25
                                        });
                                    end;

                                    for _, v in pairs(Impact3) do
                                        v:Destroy();
                                    end;

                                    return u235();
                                end;

                                u234 = u234 + 1;
                                v237.Size = UDim2.new(1, 0, 1, 0);

                                if u233 then
                                    u233:Destroy();
                                end;

                                u233 = v237;
                            end, 24);
                        end;

                        task.spawn(function() -- Line: 1574
                            -- upvalues: u108 (ref), u110 (ref), plr (ref), char (ref)
                            if u108 then
                                local v238 = workspace:FindFirstChildOfClass("Hint");

                                if v238 then
                                    v238:Destroy();
                                end;

                                local v239 = tick();

                                while task.wait() do
                                    if tick() - v239 > 2.12 then
                                        u110();

                                        if plr.Character ~= char then
                                            local Character = game.Players.LocalPlayer.Character;
                                            local Head = Character.Head;
                                            local workspace_CurrentCamera2 = workspace.CurrentCamera;
                                            Character:SetAttribute("NoHeadLerp", true);
                                            workspace_CurrentCamera2.CameraSubject = Head;
                                            task.delay(0.001, function() -- Line: 1605
                                                -- upvalues: Character (copy), workspace_CurrentCamera2 (copy)
                                                Character.Humanoid.CameraOffset = Vector3.new(0, -0.5, 0);
                                                workspace_CurrentCamera2.CameraSubject = Character.Humanoid;
                                                Character:SetAttribute("NoHeadLerp", false);
                                            end);

                                            return;
                                        end;

                                        break;
                                    end;
                                end;
                            end;
                        end);
                        task.delay(0.95, function() -- Line: 1617
                            -- upvalues: char (ref)
                            for i = 1, 1 do
                                shared.sfx({
                                    SoundId = "rbxassetid://105104068205219",
                                    RollOffMaxDistance = 600,
                                    Volume = 10,
                                    CFrame = char.Torso.CFrame,
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                local _ = i;
                            end;
                        end);

                        if u108 then
                            shared.sfx({
                                SoundId = "rbxassetid://87870885268139",
                                Volume = 8,
                                Parent = workspace
                            }):Play();
                        end;
                    end);
                    task_wait(1.3);
                    task_wait(0.45);

                    local function Test() -- Line: 1640
                        -- upvalues: PrimaryPart (ref), char (ref), u9 (ref), PlayTween (ref), task_wait (ref), Random_new_ret (ref), workspace_Thrown (ref), PlayFlipBook (ref), LastBreath (ref), u109 (ref), RealBoom (copy), u231 (copy)
                        (function() -- Line: 1642, Name: NewExplosion
                            -- upvalues: PrimaryPart (ref), char (ref), u9 (ref), PlayTween (ref), task_wait (ref), Random_new_ret (ref), workspace_Thrown (ref), PlayFlipBook (ref), LastBreath (ref), u109 (ref), RealBoom (ref), u231 (ref)
                            local u240 = PrimaryPart.CFrame * CFrame.new(3.539134979248047, 0.5664405822753906, -117.58331298828125);
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            local u241, u242 = Destruction.RideOf(char);
                            local u243 = u240;

                            local function lbBoomNow() -- Line: 1647
                                -- upvalues: u241 (copy), Destruction (copy), u240 (ref), u242 (copy), u243 (copy)
                                local v244 = u241 and Destruction.RideFrame(u241);

                                if v244 then
                                    u240 = v244 * u242:ToObjectSpace(u243);
                                end;

                                return u240;
                            end;

                            local u245 = u9._maid:give(Instance.new("NumberValue"));
                            u245.Name = "CurrentScale";
                            u245.Value = 0.3;
                            PlayTween(u245, {
                                Time = 0.75,
                                EasingStyle = "Sine",
                                Goal = {
                                    Value = 20
                                }
                            });
                            local u246 = {};
                            local u247 = true;
                            spawn(function() -- Line: 1666
                                -- upvalues: u247 (ref), u246 (copy), task_wait (ref)
                                local v248 = true;

                                while u247 or v248 do
                                    v248 = false;

                                    for _, v in pairs(u246) do
                                        v248 = v.Parent and true or v248;

                                        if v.Name == "Stars" then
                                            v.CFrame = v.CFrame * CFrame.Angles(0, 0.03490658503988659, 0);
                                        else
                                            v.CFrame = v.CFrame * CFrame.Angles(0, 0.3490658503988659, 0);
                                        end;
                                    end;

                                    task_wait(0.01);
                                end;
                            end);

                            local function CreateWave(p249, p250) -- Line: 1684
                                -- upvalues: u241 (copy), Destruction (copy), u240 (ref), u242 (copy), u243 (copy), Random_new_ret (ref), u245 (copy), PlayTween (ref), workspace_Thrown (ref), PlayFlipBook (ref), u246 (copy)
                                if not p249 then
                                    return;
                                end;

                                local v251 = { 4, 12 };
                                local v252 = { 1.5, 2.2 };
                                local v253 = u241 and Destruction.RideFrame(u241);

                                if v253 then
                                    u240 = v253 * u242:ToObjectSpace(u243);
                                end;

                                local v254 = p249:Clone();
                                local v255 = (p250 or u240) * CFrame.new(0, Random_new_ret:NextNumber(v251[1], v251[1]), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-5, 5);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-360, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-5, 5);
                                v254.CFrame = v255 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                local Scale = v254.Mesh.Scale;
                                v254.Mesh.Scale = v254.Mesh.Scale * 0.8 * u245.Value;
                                v254.Decal.Transparency = 1;
                                PlayTween(v254.Decal, {
                                    Time = 0.075,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = 0
                                    }
                                });
                                v254.Mesh.Scale = Scale;
                                local v256 = Scale * Random_new_ret:NextNumber(v252[1], v252[2]) * u245.Value;
                                PlayTween(v254.Mesh, {
                                    Time = 0.65,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Scale = v256
                                    }
                                });
                                v254.Parent = workspace_Thrown;
                                PlayFlipBook({
                                    Mesh = v254
                                });
                                table.insert(u246, v254);
                            end;

                            local u257 = true;
                            local u260 = u9._maid:giveTask(game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1712
                                -- upvalues: u257 (ref), CreateWave (copy), LastBreath (ref), u241 (copy), Destruction (copy), u240 (ref), u242 (copy), u243 (copy)
                                if math.random(1, 3) == 1 and u257 then
                                    local v258 = LastBreath.Resources.Main.Flips:GetChildren()[math.random(0.5, #LastBreath.Resources.Main.Flips:GetChildren())];
                                    local v259 = u241 and Destruction.RideFrame(u241);

                                    if v259 then
                                        u240 = v259 * u242:ToObjectSpace(u243);
                                    end;

                                    CreateWave(v258, u240);
                                end;
                            end));
                            task.delay(1.5, function() -- Line: 1718
                                -- upvalues: u257 (ref), u260 (copy)
                                u257 = false;
                                u260:Disconnect();
                            end);
                            local _ = LastBreath.Resources.CC2;
                            u9.Expland1 = u9._maid:give(LastBreath.Resources.Expland1:Clone());
                            local Expland1 = u9.Expland1;
                            local v261;

                            if u241 then
                                v261 = Destruction.RideFrame(u241);
                            else
                                v261 = u241;
                            end;

                            if v261 then
                                u240 = v261 * u242:ToObjectSpace(u243);
                            end;

                            Expland1:SetPrimaryPartCFrame(u240 * CFrame.new(0, 25, 0));
                            u9.Expland1.Parent = workspace_Thrown;
                            u9.Expland1Scale = u9._maid:give(Instance.new("NumberValue"));
                            u9._maid:giveTask(u9.Expland1Scale.Changed:Connect(function() -- Line: 1734
                                -- upvalues: u9 (ref)
                                u9.Expland1:ScaleTo(u9.Expland1Scale.Value);
                            end));
                            u9.Expland1Scale.Value = 0.1;
                            PlayTween(u9.Expland1Scale, {
                                Time = 0.6,
                                EasingStyle = "Sine",
                                Goal = {
                                    Value = 3
                                }
                            });
                            PlayTween(u9.Expland1.PrimaryPart, {
                                Time = 0.3,
                                EasingStyle = "Sine",
                                Goal = {
                                    CFrame = u9.Expland1.PrimaryPart.CFrame * CFrame.new(0, 25, 0)
                                }
                            });
                            task_wait(0.3);
                            local _ = LastBreath.Resources.CC3;
                            u9.Expland1Scale.Value = 4;
                            task.delay(0.05, function() -- Line: 1745
                                -- upvalues: u9 (ref), LastBreath (ref), task_wait (ref), u109 (ref)
                                u9.Expland1Scale.Value = 3;
                                local _ = LastBreath.Resources.CC3;
                                task_wait(0.08);

                                for i = 1, u109 and 2 or 5 do
                                    local _ = i;

                                    for _, child in pairs(u9.Expland1:GetChildren()) do
                                        child.Size = child.Size + Vector3.new(0, 40, 0);
                                    end;

                                    local _ = LastBreath.Resources.CCS:GetChildren()[math.random(0.5, #LastBreath.Resources.CCS:GetChildren())];
                                    task_wait(0.04);
                                end;
                            end);

                            for _, child in pairs(u9.Expland1:GetChildren()) do
                                if child:IsA("BasePart") then
                                    local v262 = LastBreath.Resources.Expland2:FindFirstChild(child.Name);

                                    if v262 then
                                        PlayTween(child, {
                                            Time = 0.125,
                                            EasingStyle = "EntranceExpressive",
                                            Goal = {
                                                Size = v262.Size
                                            }
                                        });
                                    end;
                                end;
                            end;

                            PlayTween(u9.Expland1.PrimaryPart, {
                                Time = 0.3,
                                EasingStyle = "Sine",
                                Goal = {
                                    CFrame = u9.Expland1.PrimaryPart.CFrame * CFrame.new(0, 45, 0)
                                }
                            });
                            task_wait(0.3);
                            local _ = LastBreath.Resources.CC4;
                            u9.Expland2 = u9._maid:give(LastBreath.Resources.Expland3:Clone());
                            local Expland2 = u9.Expland2;
                            local v263;

                            if u241 then
                                v263 = Destruction.RideFrame(u241);
                            else
                                v263 = u241;
                            end;

                            if v263 then
                                u240 = v263 * u242:ToObjectSpace(u243);
                            end;

                            Expland2:SetPrimaryPartCFrame(u240 * CFrame.new(0, 45, 0));
                            u9.Expland2.Parent = workspace_Thrown;
                            u9.Expland2Scale = u9._maid:give(Instance.new("NumberValue"));
                            u9._maid:giveTask(u9.Expland2Scale.Changed:Connect(function() -- Line: 1780
                                -- upvalues: u9 (ref)
                                u9.Expland2:ScaleTo(u9.Expland2Scale.Value);
                            end));
                            spawn(function() -- Line: 1784
                                -- upvalues: u109 (ref), CreateWave (copy), LastBreath (ref), u241 (copy), Destruction (copy), u240 (ref), u242 (copy), u243 (copy), task_wait (ref), u247 (ref)
                                for i = 1, u109 and 2 or 5 do
                                    local v264 = LastBreath.Resources.Main.Flips:GetChildren()[math.random(0.5, #LastBreath.Resources.Main.Flips:GetChildren())];
                                    local v265 = u241 and Destruction.RideFrame(u241);

                                    if v265 then
                                        u240 = v265 * u242:ToObjectSpace(u243);
                                    end;

                                    CreateWave(v264, u240 * CFrame.new(0, 30, 0));
                                    task_wait(0.1);
                                    local _ = i;
                                end;

                                task.delay(1.5, function() -- Line: 1789
                                    -- upvalues: u247 (ref)
                                    u247 = false;
                                end);
                            end);
                            u9.Expland2Scale.Value = 0.3;
                            PlayTween(u9.Expland2Scale, {
                                Time = 0.1,
                                EasingStyle = "Sine",
                                Goal = {
                                    Value = 1.3
                                }
                            });
                            PlayTween(u9.Expland2.PrimaryPart, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    CFrame = u9.Expland2.PrimaryPart.CFrame * CFrame.new(0, 85, 0)
                                }
                            });
                            task_wait(0.2);
                            u9.Expland2:Destroy();
                            u9.Expland1:Destroy();
                            local _ = LastBreath.Resources.CC4;
                            RealBoom();
                            task_wait(0.75);
                            table.insert(u231, u9.Big2);

                            for _, v in pairs(u231) do
                                if v:IsA("Model") or v:IsA("BasePart") then
                                    for _, descendant in pairs(v:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;
                            end;
                        end)();
                    end;

                    (function() -- Line: 1642, Name: NewExplosion
                        -- upvalues: PrimaryPart (ref), char (ref), u9 (ref), PlayTween (ref), task_wait (ref), Random_new_ret (ref), workspace_Thrown (ref), PlayFlipBook (ref), LastBreath (ref), u109 (ref), RealBoom (copy), u231 (copy)
                        local u266 = PrimaryPart.CFrame * CFrame.new(3.539134979248047, 0.5664405822753906, -117.58331298828125);
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local u267, u268 = Destruction.RideOf(char);
                        local u269 = u266;

                        local function _() -- Line: 1647
                            -- upvalues: u267 (copy), Destruction (copy), u266 (ref), u268 (copy), u269 (copy)
                            local v270 = u267 and Destruction.RideFrame(u267);

                            if v270 then
                                u266 = v270 * u268:ToObjectSpace(u269);
                            end;

                            return u266;
                        end;

                        local u271 = u9._maid:give(Instance.new("NumberValue"));
                        u271.Name = "CurrentScale";
                        u271.Value = 0.3;
                        PlayTween(u271, {
                            Time = 0.75,
                            EasingStyle = "Sine",
                            Goal = {
                                Value = 20
                            }
                        });
                        local u272 = {};
                        local u273 = true;
                        spawn(function() -- Line: 1666
                            -- upvalues: u273 (ref), u272 (copy), task_wait (ref)
                            local v274 = true;

                            while u273 or v274 do
                                v274 = false;

                                for _, v in pairs(u272) do
                                    v274 = v.Parent and true or v274;

                                    if v.Name == "Stars" then
                                        v.CFrame = v.CFrame * CFrame.Angles(0, 0.03490658503988659, 0);
                                    else
                                        v.CFrame = v.CFrame * CFrame.Angles(0, 0.3490658503988659, 0);
                                    end;
                                end;

                                task_wait(0.01);
                            end;
                        end);

                        local function u283(p275, p276) -- Line: 1684
                            -- upvalues: u267 (copy), Destruction (copy), u266 (ref), u268 (copy), u269 (copy), Random_new_ret (ref), u271 (copy), PlayTween (ref), workspace_Thrown (ref), PlayFlipBook (ref), u272 (copy)
                            if not p275 then
                                return;
                            end;

                            local v277 = { 4, 12 };
                            local v278 = { 1.5, 2.2 };
                            local v279 = u267 and Destruction.RideFrame(u267);

                            if v279 then
                                u266 = v279 * u268:ToObjectSpace(u269);
                            end;

                            local v280 = p275:Clone();
                            local v281 = (p276 or u266) * CFrame.new(0, Random_new_ret:NextNumber(v277[1], v277[1]), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-5, 5);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-360, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-5, 5);
                            v280.CFrame = v281 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            local Scale = v280.Mesh.Scale;
                            v280.Mesh.Scale = v280.Mesh.Scale * 0.8 * u271.Value;
                            v280.Decal.Transparency = 1;
                            PlayTween(v280.Decal, {
                                Time = 0.075,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = 0
                                }
                            });
                            v280.Mesh.Scale = Scale;
                            local v282 = Scale * Random_new_ret:NextNumber(v278[1], v278[2]) * u271.Value;
                            PlayTween(v280.Mesh, {
                                Time = 0.65,
                                EasingStyle = "Sine",
                                Goal = {
                                    Scale = v282
                                }
                            });
                            v280.Parent = workspace_Thrown;
                            PlayFlipBook({
                                Mesh = v280
                            });
                            table.insert(u272, v280);
                        end;

                        local u284 = true;
                        local u287 = u9._maid:giveTask(game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1712
                            -- upvalues: u284 (ref), u283 (copy), LastBreath (ref), u267 (copy), Destruction (copy), u266 (ref), u268 (copy), u269 (copy)
                            if math.random(1, 3) == 1 and u284 then
                                local v285 = LastBreath.Resources.Main.Flips:GetChildren()[math.random(0.5, #LastBreath.Resources.Main.Flips:GetChildren())];
                                local v286 = u267 and Destruction.RideFrame(u267);

                                if v286 then
                                    u266 = v286 * u268:ToObjectSpace(u269);
                                end;

                                u283(v285, u266);
                            end;
                        end));
                        task.delay(1.5, function() -- Line: 1718
                            -- upvalues: u284 (ref), u287 (copy)
                            u284 = false;
                            u287:Disconnect();
                        end);
                        local _ = LastBreath.Resources.CC2;
                        u9.Expland1 = u9._maid:give(LastBreath.Resources.Expland1:Clone());
                        local Expland1 = u9.Expland1;
                        local v288;

                        if u267 then
                            v288 = Destruction.RideFrame(u267);
                        else
                            v288 = u267;
                        end;

                        if v288 then
                            u266 = v288 * u268:ToObjectSpace(u269);
                        end;

                        Expland1:SetPrimaryPartCFrame(u266 * CFrame.new(0, 25, 0));
                        u9.Expland1.Parent = workspace_Thrown;
                        u9.Expland1Scale = u9._maid:give(Instance.new("NumberValue"));
                        u9._maid:giveTask(u9.Expland1Scale.Changed:Connect(function() -- Line: 1734
                            -- upvalues: u9 (ref)
                            u9.Expland1:ScaleTo(u9.Expland1Scale.Value);
                        end));
                        u9.Expland1Scale.Value = 0.1;
                        PlayTween(u9.Expland1Scale, {
                            Time = 0.6,
                            EasingStyle = "Sine",
                            Goal = {
                                Value = 3
                            }
                        });
                        PlayTween(u9.Expland1.PrimaryPart, {
                            Time = 0.3,
                            EasingStyle = "Sine",
                            Goal = {
                                CFrame = u9.Expland1.PrimaryPart.CFrame * CFrame.new(0, 25, 0)
                            }
                        });
                        task_wait(0.3);
                        local _ = LastBreath.Resources.CC3;
                        u9.Expland1Scale.Value = 4;
                        task.delay(0.05, function() -- Line: 1745
                            -- upvalues: u9 (ref), LastBreath (ref), task_wait (ref), u109 (ref)
                            u9.Expland1Scale.Value = 3;
                            local _ = LastBreath.Resources.CC3;
                            task_wait(0.08);

                            for i = 1, u109 and 2 or 5 do
                                local _ = i;

                                for _, child in pairs(u9.Expland1:GetChildren()) do
                                    child.Size = child.Size + Vector3.new(0, 40, 0);
                                end;

                                local _ = LastBreath.Resources.CCS:GetChildren()[math.random(0.5, #LastBreath.Resources.CCS:GetChildren())];
                                task_wait(0.04);
                            end;
                        end);

                        for _, child in pairs(u9.Expland1:GetChildren()) do
                            if child:IsA("BasePart") then
                                local v289 = LastBreath.Resources.Expland2:FindFirstChild(child.Name);

                                if v289 then
                                    PlayTween(child, {
                                        Time = 0.125,
                                        EasingStyle = "EntranceExpressive",
                                        Goal = {
                                            Size = v289.Size
                                        }
                                    });
                                end;
                            end;
                        end;

                        PlayTween(u9.Expland1.PrimaryPart, {
                            Time = 0.3,
                            EasingStyle = "Sine",
                            Goal = {
                                CFrame = u9.Expland1.PrimaryPart.CFrame * CFrame.new(0, 45, 0)
                            }
                        });
                        task_wait(0.3);
                        local _ = LastBreath.Resources.CC4;
                        u9.Expland2 = u9._maid:give(LastBreath.Resources.Expland3:Clone());
                        local Expland2 = u9.Expland2;
                        local v290;

                        if u267 then
                            v290 = Destruction.RideFrame(u267);
                        else
                            v290 = u267;
                        end;

                        if v290 then
                            u266 = v290 * u268:ToObjectSpace(u269);
                        end;

                        Expland2:SetPrimaryPartCFrame(u266 * CFrame.new(0, 45, 0));
                        u9.Expland2.Parent = workspace_Thrown;
                        u9.Expland2Scale = u9._maid:give(Instance.new("NumberValue"));
                        u9._maid:giveTask(u9.Expland2Scale.Changed:Connect(function() -- Line: 1780
                            -- upvalues: u9 (ref)
                            u9.Expland2:ScaleTo(u9.Expland2Scale.Value);
                        end));
                        spawn(function() -- Line: 1784
                            -- upvalues: u109 (ref), u283 (copy), LastBreath (ref), u267 (copy), Destruction (copy), u266 (ref), u268 (copy), u269 (copy), task_wait (ref), u273 (ref)
                            for i = 1, u109 and 2 or 5 do
                                local v291 = LastBreath.Resources.Main.Flips:GetChildren()[math.random(0.5, #LastBreath.Resources.Main.Flips:GetChildren())];
                                local v292 = u267 and Destruction.RideFrame(u267);

                                if v292 then
                                    u266 = v292 * u268:ToObjectSpace(u269);
                                end;

                                u283(v291, u266 * CFrame.new(0, 30, 0));
                                task_wait(0.1);
                                local _ = i;
                            end;

                            task.delay(1.5, function() -- Line: 1789
                                -- upvalues: u273 (ref)
                                u273 = false;
                            end);
                        end);
                        u9.Expland2Scale.Value = 0.3;
                        PlayTween(u9.Expland2Scale, {
                            Time = 0.1,
                            EasingStyle = "Sine",
                            Goal = {
                                Value = 1.3
                            }
                        });
                        PlayTween(u9.Expland2.PrimaryPart, {
                            Time = 0.2,
                            EasingStyle = "Sine",
                            Goal = {
                                CFrame = u9.Expland2.PrimaryPart.CFrame * CFrame.new(0, 85, 0)
                            }
                        });
                        task_wait(0.2);
                        u9.Expland2:Destroy();
                        u9.Expland1:Destroy();
                        local _ = LastBreath.Resources.CC4;
                        RealBoom();
                        task_wait(0.75);
                        table.insert(u231, u9.Big2);

                        for _, v in pairs(u231) do
                            if v:IsA("Model") or v:IsA("BasePart") then
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end;
                        end;
                    end)();
                end);

                local function TP(p293) -- Line: 1835
                    -- upvalues: u12 (ref), char (copy), u118 (copy), task_wait (copy)
                    local v294 = p293 or 0.9;

                    for i = 1, u12 do
                        for _, descendant in pairs(char:GetDescendants()) do
                            if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.Transparency < 1 then
                                if not u118[descendant] then
                                    u118[descendant] = descendant.Transparency;
                                end;

                                descendant.Transparency = 1;
                            end;
                        end;

                        if i < u12 then
                            task_wait(0.05);
                        else
                            task_wait(v294);
                        end;

                        for i2, v in pairs(u118) do
                            i2.Transparency = v;
                        end;

                        task_wait(0.05);
                    end;
                end;

                local function _() -- Line: 1871
                    -- upvalues: u109 (copy), u8 (copy), Lib (ref), char (copy), workspace_Thrown (copy), Random_new_ret (copy), u10 (copy), task_wait (copy), TweenService (copy)
                    for i = 1, u109 and 1 or 2 do
                        task.spawn(function() -- Line: 1873
                            -- upvalues: u8 (ref), Lib (ref), char (ref), workspace_Thrown (ref), Random_new_ret (ref), u10 (ref), task_wait (ref), TweenService (ref)
                            local u295 = u8.Swirlnormalfaceorigin:Clone();
                            local v296 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -10);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-180, 180);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-180, 180);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-180, 180);
                            u295:PivotTo(v296 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                            u295.Parent = workspace_Thrown;
                            game.Debris:AddItem(u295, 10);
                            Random_new_ret:NextNumber(3, 6);
                            Random_new_ret:NextNumber(0.0075, 0.015);
                            local _ = Random_new_ret:NextInteger(1, 2) == 1;
                            local u297 = u10[math.random(1, 2)];
                            task.spawn(function() -- Line: 1889
                                -- upvalues: u297 (copy), u295 (copy), task_wait (ref)
                                for i2 = 1, #u297, 2 do
                                    local v298 = u297[i2];

                                    if v298 then
                                        u295.Decal.Texture = v298;
                                    end;

                                    task_wait(0.01);
                                    local _ = i2;
                                end;

                                u295:Destroy();
                            end);
                            task.wait(0.1);
                            TweenService:Create(u295.Decal, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                Color3 = Color3.fromRGB(0, 0, 0)
                            }):Play();
                        end);
                        task.wait(0.05);
                        local _ = i;
                    end;
                end;

                task.spawn(function() -- Line: 1917
                    -- upvalues: u8 (copy), Lib (ref), char (copy), workspace_Thrown (copy), Random_new_ret (copy), u13 (copy), task_wait (copy), Shared (ref), PrimaryPart (copy), TweenService (copy)
                    local u299 = u8.Impact2:Clone();
                    u299:PivotTo(Lib.getTorsoCF(char) * CFrame.new(0, 0, -10) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    u299.Parent = workspace_Thrown;
                    game.Debris:AddItem(u299, 10);
                    Random_new_ret:NextNumber(3, 6);
                    Random_new_ret:NextNumber(0.0075, 0.015);
                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                    local u300 = u13;
                    task.spawn(function() -- Line: 1932
                        -- upvalues: u300 (copy), u299 (copy), task_wait (ref)
                        for i = 1, #u300, 2 do
                            local v301 = u300[i];

                            if v301 then
                                u299.Decal.Texture = v301;
                            end;

                            task_wait(0.1);
                            local _ = i;
                        end;

                        u299:Destroy();
                    end);
                    local Mesh = u299.Mesh;
                    Mesh.Scale = Mesh.Scale * 3;
                    Shared.RideTween(u299, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        CFrame = u299.CFrame * CFrame.new(0, 20, 0)
                    }, PrimaryPart);
                    TweenService:Create(u299.Mesh, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Scale = Vector3.new(u299.Mesh.Scale.X * 0.3, u299.Mesh.Scale.Y * 2, u299.Mesh.Scale.Z * 0.3)
                    }):Play();
                    task.wait(0.2);
                    TweenService:Create(u299.Decal, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        Color3 = Color3.fromRGB(0, 0, 0)
                    }):Play();
                end);
                task.spawn(function() -- Line: 1952
                    -- upvalues: u8 (copy), Lib (ref), char (copy), workspace_Thrown (copy), Random_new_ret (copy), u11 (copy), task_wait (copy), Shared (ref), PrimaryPart (copy), TweenService (copy)
                    local u302 = u8.FadeRing:Clone();
                    u302:PivotTo(Lib.getTorsoCF(char) * CFrame.new(0, 0, -10) * CFrame.Angles(0, -1.5707963267948966, 0));
                    u302.Parent = workspace_Thrown;
                    game.Debris:AddItem(u302, 10);
                    Random_new_ret:NextNumber(3, 6);
                    Random_new_ret:NextNumber(0.0075, 0.015);
                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                    local u303 = u11;
                    task.spawn(function() -- Line: 1967
                        -- upvalues: u303 (copy), u302 (copy), task_wait (ref)
                        for i = 1, #u303, 2 do
                            local v304 = u303[i];

                            if v304 then
                                u302.Decal.Texture = v304;
                            end;

                            task_wait(0.1);
                            local _ = i;
                        end;

                        u302:Destroy();
                    end);
                    local Mesh = u302.Mesh;
                    Mesh.Scale = Mesh.Scale * 1;
                    Shared.RideTween(u302, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        CFrame = u302.CFrame * CFrame.new(-170, 0, 0)
                    }, PrimaryPart);
                    TweenService:Create(u302.Mesh, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Scale = Vector3.new(u302.Mesh.Scale.X * 4, u302.Mesh.Scale.Y * 4, u302.Mesh.Scale.Z * 4)
                    }):Play();
                    task.wait(0.5);
                    TweenService:Create(u302.Decal, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        Transparency = 1
                    }):Play();
                end);
                task.spawn(function() -- Line: 1989
                    -- upvalues: u8 (copy), Lib (ref), char (copy), workspace_Thrown (copy), Random_new_ret (copy), u11 (copy), task_wait (copy), Shared (ref), PrimaryPart (copy), TweenService (copy)
                    local u305 = u8.FadeRing:Clone();
                    u305:PivotTo(Lib.getTorsoCF(char) * CFrame.new(0, 0, -10) * CFrame.Angles(0, -1.5707963267948966, 0));
                    u305.Parent = workspace_Thrown;
                    game.Debris:AddItem(u305, 10);
                    Random_new_ret:NextNumber(3, 6);
                    Random_new_ret:NextNumber(0.0075, 0.015);
                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                    local u306 = u11;
                    task.spawn(function() -- Line: 2004
                        -- upvalues: u306 (copy), u305 (copy), task_wait (ref)
                        for i = 1, #u306, 2 do
                            local v307 = u306[i];

                            if v307 then
                                u305.Decal.Texture = v307;
                            end;

                            task_wait(0.02);
                            local _ = i;
                        end;

                        u305:Destroy();
                    end);
                    local Mesh = u305.Mesh;
                    Mesh.Scale = Mesh.Scale * 0.5;
                    Shared.RideTween(u305, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        CFrame = u305.CFrame * CFrame.new(-170, 0, 0)
                    }, PrimaryPart);
                    TweenService:Create(u305.Mesh, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Scale = Vector3.new(u305.Mesh.Scale.X * 4, u305.Mesh.Scale.Y * 4, u305.Mesh.Scale.Z * 4)
                    }):Play();
                    TweenService:Create(u305.Decal, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        Transparency = 1
                    }):Play();
                end);
                (function() -- Line: 2025, Name: More
                    -- upvalues: QuickFX (ref), u8 (copy), u9 (copy), Lib (ref), char (copy), PlayAttachment (ref), u109 (copy), LifeScale (ref), g_QuickWeldNew (copy), hit (copy), task_wait (copy), TP (copy)
                    PlayAttachment(QuickFX({
                        FX = u8.Prim,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, 3.141592653589793, 0)
                    }), nil, u109 and {
                        Decrease = 3
                    } or nil);
                    local v308 = QuickFX({
                        FX = u8.ExploTest2,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, -35) * CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0)
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v308
                    });
                    PlayAttachment(v308);
                    local v309 = g_QuickWeldNew({
                        FX = u8.VictimGlint,
                        P = hit.Torso,
                        Maid = u9._maid
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v309
                    });
                    PlayAttachment(v309);
                    task.delay(0.6, function() -- Line: 2041
                        -- upvalues: task_wait (ref), TP (ref), QuickFX (ref), u8 (ref), u9 (ref), Lib (ref), char (ref), PlayAttachment (ref)
                        task.spawn(function() -- Line: 2045
                            -- upvalues: task_wait (ref), TP (ref)
                            task_wait(0.2);
                            TP();
                        end);
                        task.delay(0.5, function() -- Line: 2051
                            -- upvalues: QuickFX (ref), u8 (ref), u9 (ref), Lib (ref), char (ref), PlayAttachment (ref)
                            PlayAttachment((QuickFX({
                                FX = u8.AirTP,
                                Maid = u9._maid,
                                Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, -15)
                            })));
                        end);
                    end);
                end)();
                local u310 = QuickFX({
                    FX = u8.GroundBeam,
                    Maid = u9._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(7, -PrimaryPart.Size.Y * 1.1, -30) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)
                });
                local u311 = {};

                for _, descendant in pairs(u310:GetDescendants()) do
                    if descendant.Name == "22" then
                        Shared.RideTween(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            CFrame = descendant.CFrame * CFrame.new(-50, 0, 0)
                        }, PrimaryPart);
                    elseif descendant:IsA("Beam") then
                        descendant.TextureSpeed = 1;
                        TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            TextureSpeed = 0,
                            Width0 = descendant.Width0 * 1,
                            Width1 = descendant.Width1 * 1
                        }):Play();
                    end;
                end;

                task.delay(1.4, function() -- Line: 2079
                    -- upvalues: u310 (copy), PlayTween (ref)
                    for _, descendant in pairs(u310:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.6,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.6);
                        end;
                    end;
                end);
                game.Debris:AddItem(u310, 5);
                local TweenService2 = game:GetService("TweenService");
                task.spawn(function() -- Line: 2094
                    -- upvalues: u9 (copy), TweenService2 (copy), u8 (copy), PlayMesh (ref), PrimaryPart (copy), QuickFX (ref), Lib (ref), char (copy), LifeScale (ref), PlayAttachment (ref), Random_new_ret (copy), u311 (copy), task_wait (copy)
                    local v312 = u9._maid:give(Instance.new("NumberValue"));
                    TweenService2:Create(v312, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Value = 1
                    }):Play();
                    v312.Value = 6;
                    local v313 = u8.SLAP:Clone();
                    v313:ScaleTo(1);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v313,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -9) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                    });
                    local v314 = QuickFX({
                        FX = u8["Fire Hit"],
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(5, 0, 0)
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v314
                    });
                    PlayAttachment(v314);
                    local v315 = QuickFX({
                        FX = u8.hmmmm,
                        Maid = u9._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(5, 0, 11)
                    });
                    v315:ScaleTo(2);
                    LifeScale({
                        Scale = 1,
                        FX = v315
                    });
                    PlayAttachment(v315);
                    local v316 = u8.Shockwave:Clone();
                    v316:ScaleTo(0.7);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v316,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -9) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.7, Enum.EasingStyle.Sine)
                    });
                    local v317 = tick();
                    local v318 = 0;

                    while tick() - v317 < 4 do
                        v318 = v318 + 1;

                        if tick() - v317 < 2.3 then
                            if v318 % 5 == 0 then
                                local v319 = {
                                    FX = u8.Spoop3,
                                    Maid = u9._maid
                                };
                                local v320 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -15) * CFrame.Angles(0, -1.5707963267948966, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v319.Anchor = v320 * CFrame_Angles(math.rad(math_random_ret), 0, 0);
                                local v321 = QuickFX(v319);
                                v321:ScaleTo(v321:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1.3);
                                game.Debris:AddItem(v321, 1.5);
                                table.insert(u311, v321);

                                for _, descendant in pairs(v321:GetDescendants()) do
                                    if descendant:IsA("Decal") then
                                        local Transparency = descendant.Transparency;
                                        descendant.Transparency = 1;
                                        TweenService2:Create(descendant, TweenInfo.new(0.025, Enum.EasingStyle.Sine), {
                                            Transparency = Transparency
                                        }):Play();
                                        task.delay(0.075, function() -- Line: 2144
                                            -- upvalues: TweenService2 (ref), descendant (copy)
                                            TweenService2:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                                Transparency = 1
                                            }):Play();
                                        end);
                                    elseif descendant:IsA("SpecialMesh") then
                                        TweenService2:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                            Scale = descendant.Scale * 2
                                        }):Play();
                                        game.Debris:AddItem(v321, 0.5);
                                    end;
                                end;
                            end;

                            if tick() - v317 < 0.5 and v318 % 5 == 0 then
                                task.spawn(function() -- Line: 2181
                                end);
                            end;
                        end;

                        task_wait(0.01);

                        for _, v in pairs(u311) do
                            if v:IsA("Model") then
                                if v.Name == "Spoop" then
                                    v:PivotTo(v:GetPivot() * CFrame.Angles(0.3141592653589793, 0, 0));
                                elseif v.Name == "Spoop2" then
                                    v:PivotTo(v:GetPivot() * CFrame.Angles(0.15707963267948966, 0, 0));
                                elseif v.Name == "Tornado" then
                                    v:PivotTo(v:GetPivot() * CFrame.Angles(0, 0.3665191429188092, 0));
                                else
                                    v:PivotTo(v:GetPivot() * CFrame.Angles(-0.15707963267948966, 0, 0));
                                end;
                            end;
                        end;
                    end;
                end);
            end
        };
    end)(),
    (function(...) -- Line: 2735
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local incam = Shared.incam;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            RisingFist = function(p322, p323, p324, p325) -- Line: 2755, Name: RisingFist
                -- upvalues: emulateEnvironment (copy), PlayMesh (copy), Shared (copy), LifeScale (copy), Able (copy), QuickFX (copy), PlayAttachment (copy), CONTINUE (copy)
                local char = p322.char;
                local id = p322.id;
                local PrimaryPart = char.PrimaryPart;
                local v326 = {};
                local RisingFist = game.ReplicatedStorage.Resources.RisingFist;
                local u327, u328 = emulateEnvironment(RisingFist, v326, 5);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local u329 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                        u329 = v;
                        break;
                    end;
                end;

                if not p322.start then
                    local v330 = u327.Thing:Clone();
                    v330:ScaleTo(4.15);
                    v330.PrimaryPart.Color = Color3.fromRGB(255, 255, 255);
                    local v331 = RisingFist.SpinTyme:Clone();
                    table.insert(v326, v331);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v330,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -2.5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    Shared.g_QuickWeld(v331.PrimaryPart, char["Right Arm"], workspace.Thrown, v326, CFrame.new(0, -1, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                    local u332 = v331;
                    u332:ScaleTo(1.5);
                    LifeScale({
                        Scale = 0.8,
                        FX = u332
                    });
                    Able({
                        On = false,
                        FX = u332
                    });
                    local u333 = PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0);
                    local v334 = u327.WindFirst:Clone();
                    v334:ScaleTo(0.8800000000000001);
                    PlayMesh({
                        Model = v334,
                        Anchor = u333 * CFrame.new(0, 6, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.8, Enum.EasingStyle.Exponential)
                    });
                    v334.PrimaryPart.Decal.Color3 = Color3.fromRGB(1000, 1000, 1000);
                    local v335 = u327.SecondWind:Clone();
                    v335:ScaleTo(1.1);
                    PlayMesh({
                        Model = v335,
                        Anchor = u333 * CFrame.new(0, 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                    });
                    v335.PrimaryPart.Decal.Color3 = Color3.fromRGB(1000, 1000, 1000);
                    task.delay(0.15, function() -- Line: 2816
                        -- upvalues: Able (ref), u332 (ref), task_wait (copy)
                        Able({
                            On = true,
                            FX = u332
                        });
                        task_wait(0.45);
                        Able({
                            On = false,
                            FX = u332
                        });
                    end);
                    local v336 = QuickFX({
                        FX = u327.impale,
                        Anchor = PrimaryPart.CFrame,
                        Maid = u328._maid
                    });
                    table.insert(v326, v336);
                    PlayAttachment(v336);
                    local u337 = {};
                    task.spawn(function() -- Line: 2830
                        -- upvalues: u329 (ref), u327 (copy), Random_new_ret (copy), PlayMesh (ref), char (copy), u337 (copy), task_wait (copy), u333 (ref), PrimaryPart (copy), QuickFX (ref), u328 (copy), PlayAttachment (ref)
                        local v338 = tick();
                        local v339 = 0;

                        while tick() - v338 < 0.85 do
                            v339 = v339 + 1;

                            if not u329.IsPlaying then
                                break;
                            end;

                            if v339 % 2 == 0 then
                                local v340 = u327.Spinner:Clone();
                                v340:ScaleTo(Random_new_ret:NextNumber(0.4, 0.75) * 1);
                                v340.Start.Color = Color3.new(1, 1, 1);
                                local v341 = {
                                    T = 0.2,
                                    EndT = 1,
                                    Model = v340
                                };
                                local v342 = char["Right Arm"].CFrame * CFrame.new(0, 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v343 = Random_new_ret:NextNumber(-15, 15);
                                local math_rad_ret = math.rad(v343);
                                local v344 = Random_new_ret:NextNumber(-15, 15);
                                v341.Anchor = v342 * CFrame_Angles(math_rad_ret, math.rad(v344), 1.5707963267948966);
                                v341.Info = TweenInfo.new(Random_new_ret:NextNumber(0.08, 0.15), Enum.EasingStyle.Sine);
                                PlayMesh(v341);
                            end;

                            for _, v in pairs(u337) do
                                if v.Name == "Custom" then
                                    v.CFrame = v.CFrame * CFrame.Angles(0.2617993877991494, 0, 0);
                                elseif v.Name == "WindTime" then
                                    v.CFrame = v.CFrame * CFrame.Angles(0, -0.7853981633974483, 0);
                                else
                                    v.CFrame = v.CFrame * CFrame.Angles(0.4363323129985824, 0, 0);
                                end;
                            end;

                            task_wait(0.01);
                        end;

                        if not u329.IsPlaying then
                            return;
                        end;

                        u333 = PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0);
                        local v345 = u327.Thing:Clone();
                        v345.PrimaryPart.Color = Color3.new(1, 1, 1);
                        v345:ScaleTo(10.15);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v345,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -4.5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                        });
                        local v346 = u327.Thing3:Clone();
                        v346:ScaleTo(6.45);
                        v346.Start.Color = Color3.new(1, 1, 1);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v346,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -7.5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                        });
                        local v347 = u327.Twist:Clone();
                        v347:ScaleTo(1.15);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v347,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -4.5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                        });
                        local v348 = u327.Forward:Clone();
                        v348:ScaleTo(1);
                        PlayMesh({
                            Model = v348,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.2, -15) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                        });
                        local v349 = QuickFX({
                            FX = u327.impale,
                            Anchor = PrimaryPart.CFrame,
                            Maid = u328._maid
                        });
                        v349:ScaleTo(4);
                        PlayAttachment(v349);
                        local v350 = u327.Thing:Clone();
                        v350.PrimaryPart.Color = Color3.new(1, 1, 1);
                        v350:ScaleTo(10.15);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v350,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -15.5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                        });
                        local v351 = u327.Wind1:Clone();
                        v351:ScaleTo(1.04);
                        v351.PrimaryPart.Decal.Color3 = Color3.new(1, 1, 1);
                        local v352 = u333 * CFrame.new(0, PrimaryPart.Size.Y * 6 * 0.8, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v351:SetPrimaryPartCFrame(v352 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v351,
                            Info = TweenInfo.new(1.15, Enum.EasingStyle.Exponential)
                        });
                        local v353 = u327.Wide:Clone();
                        v353:ScaleTo(2.64);
                        v353.PrimaryPart.Decal.Color3 = Color3.new(1, 1, 1);
                        local v354 = u333 * CFrame.new(0, PrimaryPart.Size.Y * 6 * 0.8, 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        v353:SetPrimaryPartCFrame(v354 * CFrame_Angles2(0, math.rad(math_random_ret2), 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v353,
                            Info = TweenInfo.new(1.25, Enum.EasingStyle.Exponential)
                        });
                        local v355 = u327.Bigpurp:Clone();
                        v355:ScaleTo(1.3);
                        local v356 = u333 * CFrame.new(0, 6, 0);
                        local CFrame_Angles3 = CFrame.Angles;
                        local math_random_ret3 = math.random(0, 360);
                        v355:SetPrimaryPartCFrame(v356 * CFrame_Angles3(0, math.rad(math_random_ret3), 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v355,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                        });
                        local v357 = u327.Purp2:Clone();
                        v357:ScaleTo(1.3);
                        local v358 = u333 * CFrame.new(0, 6, 0);
                        local CFrame_Angles4 = CFrame.Angles;
                        local math_random_ret4 = math.random(0, 360);
                        v357:SetPrimaryPartCFrame(v358 * CFrame_Angles4(0, math.rad(math_random_ret4), 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v357,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                        });
                    end);

                    return CONTINUE;
                end;
            end,

            UnlimitedFlexWorks = function(p359, p360, p361, p362) -- Line: 2935, Name: UnlimitedFlexWorks
                -- upvalues: CONTINUE (copy)
                return CONTINUE;
            end,

            Fissure = function(p363, p364, p365, p366) -- Line: 2943, Name: Fissure
                -- upvalues: emulateEnvironment (copy), PlayMesh (copy), QuickFX (copy), PlayAttachment (copy), CONTINUE (copy)
                local char = p363.char;
                local id = p363.id;
                local PrimaryPart = char.PrimaryPart;
                local cfr = p363.cfr;
                local v367, v368 = emulateEnvironment(game.ReplicatedStorage.Resources.Fissure, {}, 10);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local _ = task.wait;
                Random.new();
                local _ = p363.Robot;
                local v369 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v369 = v;
                        break;
                    end;
                end;

                if v369 and v369.IsPlaying or p363.byp then
                    if not p363.byp then
                        PlayMesh({
                            Model = v367.WallSpawnWind2:Clone(),
                            Anchor = cfr * CFrame.new(0, 0, -20) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                        });
                    end;

                    local v370 = QuickFX({
                        FX = v367.Pls,
                        Anchor = cfr * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, p363.byp and -12 or -8) * CFrame.Angles(0, 0, 0),
                        Maid = v368._maid
                    });

                    if p363.byp then
                        v370.GoodSmoke3:Destroy();
                    end;

                    PlayAttachment(v370);

                    return CONTINUE;
                end;
            end,

            SeriousTrashcan = function(p371, p372, p373, p374) -- Line: 2992, Name: SeriousTrashcan
                -- upvalues: emulateEnvironment (copy), PlayMesh (copy), QuickFX (copy), PlayAttachment (copy), LifeScale (copy), PlayTween (copy), Able (copy), CONTINUE (copy)
                local char = p371.char;
                local _ = p371.id;
                local PrimaryPart = char.PrimaryPart;
                local v375 = {};
                local u376, u377 = emulateEnvironment(game.ReplicatedStorage.Resources.Trashcan2, v375, 15);
                game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local TweenService = game:GetService("TweenService");
                local id = p371.id;
                local u378 = false;
                local u379 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if tostring(v.Animation.AnimationId) == tostring(id) then
                        u379 = v;
                        break;
                    end;
                end;

                if not u379 then
                    return;
                end;

                local function cancontinue() -- Line: 3026
                    -- upvalues: u379 (ref), u378 (ref)
                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        return true;
                    end;

                    u378 = true;

                    return false;
                end;

                if p371.Throw then
                    local v380;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v380 = true;
                    else
                        u378 = true;
                        v380 = false;
                    end;

                    if not v380 then
                        return;
                    end;

                    local u381 = {
                        CFrame = p371.CFrame,
                        Position = p371.CFrame.Position,
                        Size = PrimaryPart.Size
                    };
                    local v382 = u376.In:Clone();
                    v382:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 0,
                        Model = v382,
                        Anchor = u381.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
                    });
                    task.delay(0.03, function() -- Line: 3049
                        -- upvalues: u379 (ref), u378 (ref), QuickFX (ref), u376 (copy), u377 (copy), u381 (copy), PlayAttachment (ref), LifeScale (ref)
                        local v383;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v383 = true;
                        else
                            u378 = true;
                            v383 = false;
                        end;

                        if not v383 then
                            return;
                        end;

                        PlayAttachment((QuickFX({
                            FX = u376.Forward,
                            Maid = u377._maid,
                            Anchor = u381.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0)
                        })));
                        local v384 = QuickFX({
                            FX = u376.Throw,
                            Maid = u377._maid,
                            Anchor = u381.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 0, 0)
                        });
                        LifeScale({
                            Scale = 1,
                            FX = v384
                        });
                        PlayAttachment(v384);
                    end);
                    local v385 = QuickFX({
                        FX = u376.Star,
                        Maid = u377._maid,
                        Anchor = u381.CFrame * CFrame.new(0, 0, -3)
                    });
                    v385:ScaleTo(6);
                    PlayAttachment(v385);
                    LifeScale({
                        Scale = 0.3,
                        FX = v385
                    });
                    task_wait(0.1);
                    local v386;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v386 = true;
                    else
                        u378 = true;
                        v386 = false;
                    end;

                    if not v386 then
                        return;
                    end;

                    local v387 = u376.Out:Clone();
                    v387:ScaleTo(1);
                    PlayMesh({
                        Model = v387,
                        Anchor = u381.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    task.spawn(function() -- Line: 3077
                        -- upvalues: QuickFX (ref), u376 (copy), u377 (copy), u381 (copy), u379 (ref), u378 (ref), TweenService (copy), task_wait (copy), PlayTween (ref)
                        local u388 = QuickFX({
                            FX = u376.Thing,
                            Maid = u377._maid,
                            Anchor = u381.CFrame * CFrame.new(0, -u381.Size.Y * 1.5, 0)
                        });

                        for _, descendant in pairs(u388:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local u389 = u377._maid:give(Instance.new("NumberValue"));
                        u377._maid:giveTask(u389.Changed:Connect(function() -- Line: 3086
                            -- upvalues: u388 (copy), u389 (copy), u379 (ref), u378 (ref)
                            u388:ScaleTo(u389.Value);
                            local v390;

                            if u379 and (not u379 or u379.IsPlaying) and not u378 then
                                v390 = true;
                            else
                                u378 = true;
                                v390 = false;
                            end;

                            if v390 then
                            end;
                        end));
                        u389.Value = u388:GetScale();
                        TweenService:Create(u388.Middle, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            CFrame = u388.Middle.CFrame * CFrame.new(0, 0, 0)
                        }):Play();
                        u388:ScaleTo(0.5);
                        local v391;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v391 = true;
                        else
                            u378 = true;
                            v391 = false;
                        end;

                        if not v391 then
                            return;
                        end;

                        task_wait(0.05);
                        u388:ScaleTo(1.5);
                        task_wait(0.05);
                        local v392;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v392 = true;
                        else
                            u378 = true;
                            v392 = false;
                        end;

                        if not v392 then
                            return;
                        end;

                        u388:ScaleTo(1);
                        TweenService:Create(u388.Middle, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                            CFrame = u388.Middle.CFrame * CFrame.new(0, 0, -300)
                        }):Play();
                        game.Debris:AddItem(u388, 5);
                        task_wait(0.2);
                        local v393;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v393 = true;
                        else
                            u378 = true;
                            v393 = false;
                        end;

                        if not v393 then
                            return;
                        end;

                        TweenService:Create(u389, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            Value = 1.3
                        }):Play();
                        TweenService:Create(u388.Middle, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            CFrame = u388.Middle.CFrame * CFrame.new(0, 0, -300)
                        }):Play();

                        for _, descendant in pairs(u388:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Exponential), {
                                    TextureSpeed = 0.3
                                }):Play();
                                PlayTween(descendant, {
                                    Time = 2,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 5);
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 3130
                        -- upvalues: u376 (copy), PlayMesh (ref), u381 (copy), u379 (ref), u378 (ref), QuickFX (ref), u377 (copy), LifeScale (ref), PlayAttachment (ref), task_wait (copy)
                        local v394 = u376.Launch:Clone();
                        v394:ScaleTo(3);
                        PlayMesh({
                            Model = v394,
                            Anchor = u381.CFrame * CFrame.new(0, -u381.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                        });
                        local v395 = u376.WindThrow:Clone();
                        v395:ScaleTo(5);
                        PlayMesh({
                            Model = v395,
                            Anchor = u381.CFrame * CFrame.new(0, -u381.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(5, Enum.EasingStyle.Exponential)
                        });
                        local v396 = u376.UpWave:Clone();
                        v396:ScaleTo(1);
                        PlayMesh({
                            EndT = 0,
                            T = 0,
                            Model = v396,
                            Anchor = u381.CFrame * CFrame.new(0, -u381.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                        });

                        for i = 1, 6 do
                            local v397;

                            if u379 and (not u379 or u379.IsPlaying) and not u378 then
                                v397 = true;
                            else
                                u378 = true;
                                v397 = false;
                            end;

                            if not v397 then
                                return;
                            end;

                            local v398 = QuickFX({
                                FX = u376.Smok,
                                Maid = u377._maid,
                                Anchor = u381.CFrame * CFrame.new(0, -u381.Size.Y * 1.5, (i - 1) * -66 + -5)
                            });
                            v398:ScaleTo(3);
                            local v399 = u376.Thingy:Clone();
                            v399:ScaleTo(1);
                            PlayMesh({
                                Model = v399,
                                Anchor = v398.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                                Info = TweenInfo.new(i / 10 * 2 + 0.3, Enum.EasingStyle.Sine)
                            });
                            LifeScale({
                                FX = v398,
                                Scale = i / 10 * 4 + 1
                            });
                            PlayAttachment(v398);
                            game.Debris:AddItem(v398, 9);
                            task_wait(0.03);
                            local _ = i;
                        end;
                    end);

                    return;
                end;

                task.wait(1.8);
                local v400;

                if u379 and (not u379 or u379.IsPlaying) and not u378 then
                    v400 = true;
                else
                    u378 = true;
                    v400 = false;
                end;

                if not v400 then
                    return;
                end;

                local u401 = {};
                local u402 = QuickFX({
                    FX = u376.BigSmoke,
                    Maid = u377._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                });
                table.insert(u401, u402);
                u402:ScaleTo(0.3);
                PlayAttachment(u402);

                for _, descendant in pairs(u402:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            TimeScale = 0
                        }):Play();
                    end;
                end;

                local u403 = QuickFX({
                    FX = u376.FloorSmoke,
                    Maid = u377._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                });
                table.insert(u401, u403);
                u403:ScaleTo(3);
                Able({
                    On = true,
                    FX = u403
                });
                table.insert(v375, u379.Stopped:Once(function() -- Line: 3194
                    -- upvalues: Able (ref), u403 (copy)
                    Able({
                        On = false,
                        FX = u403
                    });
                end));
                task.delay(1, function() -- Line: 3198
                    -- upvalues: u379 (ref), u378 (ref), u401 (copy)
                    local v404;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v404 = true;
                    else
                        u378 = true;
                        v404 = false;
                    end;

                    if not v404 then
                        for _, v in pairs(u401) do
                            v:Destroy();
                        end;
                    end;
                end);

                for _, descendant in pairs(u403:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                            TimeScale = 0.1
                        }):Play();
                    end;
                end;

                local u405 = {};
                local _ = p371.Trashcan;
                local u406 = QuickFX({
                    FX = u376.Pls,
                    Maid = u377._maid,
                    Anchor = PrimaryPart.CFrame
                });
                task.delay(0.9, function() -- Line: 3227
                    -- upvalues: u379 (ref), u378 (ref), Able (ref), u403 (copy), u406 (copy), TweenService (copy)
                    local v407;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v407 = true;
                    else
                        u378 = true;
                        v407 = false;
                    end;

                    if not v407 then
                        return;
                    end;

                    Able({
                        On = false,
                        FX = u403
                    });
                    Able({
                        On = false,
                        FX = u406
                    });

                    for _, descendant in pairs(u403:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;
                end);
                task.delay(0.2, function() -- Line: 3244
                    -- upvalues: u379 (ref), u378 (ref), u376 (copy), PlayMesh (ref), PrimaryPart (copy), u405 (copy)
                    local v408;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v408 = true;
                    else
                        u378 = true;
                        v408 = false;
                    end;

                    if not v408 then
                        return;
                    end;

                    local v409 = u376.Ring:Clone();
                    v409:ScaleTo(1.5);
                    PlayMesh({
                        Model = v409,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    table.insert(u405, v409);
                end);
                task.delay(0.4, function() -- Line: 3254
                    -- upvalues: u379 (ref), u378 (ref), u376 (copy), PlayMesh (ref), PrimaryPart (copy), u405 (copy)
                    local v410;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v410 = true;
                    else
                        u378 = true;
                        v410 = false;
                    end;

                    if not v410 then
                        return;
                    end;

                    local v411 = u376.Hmm2:Clone();
                    v411:ScaleTo(1);
                    PlayMesh({
                        Model = v411,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(6, Enum.EasingStyle.Exponential)
                    });
                    table.insert(u405, v411);
                end);
                task.delay(1, function() -- Line: 3265
                    -- upvalues: u379 (ref), u378 (ref), u402 (copy), TweenService (copy), QuickFX (ref), u376 (copy), u377 (copy), PrimaryPart (copy), PlayAttachment (ref), u405 (copy)
                    local v412;

                    if u379 and (not u379 or u379.IsPlaying) and not u378 then
                        v412 = true;
                    else
                        u378 = true;
                        v412 = false;
                    end;

                    if not v412 then
                        return;
                    end;

                    for _, descendant in pairs(u402:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;

                    local v413 = QuickFX({
                        FX = u376.Go,
                        Maid = u377._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 2, -2)
                    });
                    PlayAttachment(v413);
                    v413:ScaleTo(2);
                    PlayAttachment(u402);
                    u402:Destroy();

                    for _, v in pairs(u405) do
                        v:Destroy();
                    end;
                end);
                task.spawn(function() -- Line: 3288
                    -- upvalues: u379 (ref), u378 (ref), u376 (copy), PlayMesh (ref), PrimaryPart (copy), u405 (copy), Random_new_ret (copy), workspace_Thrown (copy), PlayTween (ref), task_wait (copy)
                    for i = 1, 18 do
                        local v414;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v414 = true;
                        else
                            u378 = true;
                            v414 = false;
                        end;

                        if not v414 then
                            return;
                        end;

                        if i % 4 == 0 then
                            local v415 = u376.Ring2:Clone();
                            v415:ScaleTo(i / 10 + 0.5);
                            PlayMesh({
                                Model = v415,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(-1.5707963267948966, 0, 0),
                                Info = TweenInfo.new(i / 10 + 0.2, Enum.EasingStyle.Quad)
                            });
                            table.insert(u405, v415);
                        end;

                        local _ = PrimaryPart.CFrame;
                        task.spawn(function() -- Line: 3303
                            -- upvalues: Random_new_ret (ref), u379 (ref), u378 (ref), u376 (ref), PrimaryPart (ref), workspace_Thrown (ref), PlayTween (ref), task_wait (ref)
                            for i2 = 1, 9 do
                                local v416 = Random_new_ret:NextNumber(0.05, 0.07);
                                local v417;

                                if u379 and (not u379 or u379.IsPlaying) and not u378 then
                                    v417 = true;
                                else
                                    u378 = true;
                                    v417 = false;
                                end;

                                if not v417 then
                                    return;
                                end;

                                local v418 = u376.ShardSphere:Clone();
                                game.Debris:AddItem(v418, v416);
                                v418.Color = Color3.new(1, 1, 1);
                                v418.Transparency = 0.8;
                                local v419 = PrimaryPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-8, 8), Random_new_ret:NextNumber(-PrimaryPart.Size.Y * 1.5, 8), Random_new_ret:NextNumber(-8, 8)) * CFrame.new(0, 0, -30) * CFrame.Angles(1.5707963267948966, 0, 0);
                                local v420 = v419 * CFrame.new(0, 50, 0);
                                v418.CFrame = v419;
                                v418.Parent = workspace_Thrown;
                                local v421 = Random_new_ret:NextNumber(1.5, 3.5);
                                local Mesh = v418.Mesh;
                                local v422 = Random_new_ret:NextNumber(30, 60);
                                Mesh.Scale = Vector3.new(v421, v422, v421) * 0.3;
                                PlayTween(v418, {
                                    EasingStyle = "EntranceExpressive",
                                    Time = v416,
                                    Goal = {
                                        Position = v420.Position
                                    }
                                });
                                local Mesh2 = v418.Mesh;
                                local v423 = {
                                    EasingStyle = "EntranceExpressive",
                                    Time = v416
                                };
                                local v424 = {};
                                local math_random_ret = math.random(70, 100);
                                v424.Scale = Vector3.new(0, math_random_ret, 0) * 0.3;
                                v423.Goal = v424;
                                PlayTween(Mesh2, v423);
                                task_wait(0.001);
                                local _ = i2;
                            end;
                        end);
                        local v425;

                        if u379 and (not u379 or u379.IsPlaying) and not u378 then
                            v425 = true;
                        else
                            u378 = true;
                            v425 = false;
                        end;

                        if not v425 then
                            return;
                        end;

                        task_wait(0.05);
                        local _ = i;
                    end;
                end);
                local v426;

                if u379 and (not u379 or u379.IsPlaying) and not u378 then
                    v426 = true;
                else
                    u378 = true;
                    v426 = false;
                end;

                if v426 then
                    return CONTINUE;
                end;
            end,

            Plasma = function(p427, p428, p429, p430) -- Line: 3493, Name: Plasma
                -- upvalues: emulateEnvironment (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), RaiseZIndex (copy), incam (copy), Able (copy), PlayTween (copy), PlayMesh (copy), Shared (copy), CONTINUE (copy)
                local char = p427.char;
                local _ = p427.id;
                local PrimaryPart = char.PrimaryPart;
                local Cannon = game.ReplicatedStorage.Resources.Cannon;
                local u431, u432 = emulateEnvironment(Cannon, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local _ = p427.Robot;
                local Railgun = p427.Railgun;

                if p427.blast then
                    local cfr = p427.cfr;
                    local v433 = cfr * CFrame.new(1, 0, -3);
                    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Sine);
                    local TweenInfo_new_ret3 = TweenInfo.new(0.15, Enum.EasingStyle.Sine);
                    local TweenInfo_new_ret4 = TweenInfo.new(0.2);
                    local v434 = QuickFX({
                        FX = u431.Maybe,
                        Anchor = v433,
                        Maid = u432._maid
                    });
                    v434:ScaleTo(1.5);

                    for _, descendant in ipairs(v434:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                            descendant:SetAttribute("EmitDuration", 0);
                        end;
                    end;

                    LifeScale({
                        Scale = 0.3,
                        FX = v434
                    });
                    PlayAttachment(v434);
                    local v435 = QuickFX({
                        FX = u431.shoot2,
                        Anchor = v433,
                        Maid = u432._maid
                    });
                    v435:ScaleTo(1.2);
                    PlayAttachment(v435);
                    LifeScale({
                        Scale = 0.5,
                        FX = v435
                    });
                    local u436 = QuickFX({
                        FX = u431.Big,
                        Anchor = v433 * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Maid = u432._maid
                    });
                    u436:ScaleTo(1.5);
                    local u437 = QuickFX({
                        FX = u431.Light,
                        Anchor = cfr * CFrame.new(1, 0, -11) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Maid = u432._maid
                    });
                    u437:ScaleTo(3.5);
                    PlayAttachment(u437);
                    local u438 = QuickFX({
                        FX = u431.Ball,
                        Maid = u432._maid,
                        Anchor = u436.PrimaryPart.CFrame
                    });
                    u438:ScaleTo(6);
                    RaiseZIndex({
                        Count = 12,
                        FX = u438
                    });
                    local u439 = {};
                    local u440 = {};
                    local u441 = false;
                    local u442 = {};
                    local u443 = nil;
                    local u444 = nil;
                    u444 = char.ChildAdded:Connect(function(p445) -- Line: 3566
                        -- upvalues: u441 (ref), u439 (copy), u443 (ref), TweenService (copy), TweenInfo_new_ret4 (copy), TweenInfo_new_ret (copy), u442 (copy), u440 (copy), u437 (copy), u436 (copy), u438 (copy), u444 (ref)
                        if tostring(p445) ~= "StopBall" then
                            return;
                        end;

                        u441 = true;

                        local function bye(p446) -- Line: 3570
                            for _, descendant in ipairs(p446:GetDescendants()) do
                                if descendant:IsA("Trail") or (descendant:IsA("Beam") or descendant:IsA("ParticleEmitter")) then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end;

                        for _, v in ipairs(u439) do
                            v:Pause();
                            game.Debris:AddItem(v, 3);
                        end;

                        if u443 then
                            TweenService:Create(u443, TweenInfo_new_ret4, {
                                Value = 0.001
                            }):Play();
                        end;

                        local function yea(p447) -- Line: 3586
                            -- upvalues: TweenService (ref), TweenInfo_new_ret (ref)
                            TweenService:Create(p447, TweenInfo_new_ret, {
                                Transparency = 1
                            }):Play();
                        end;

                        for _, v in ipairs(u442) do
                            TweenService:Create(v, TweenInfo_new_ret, {
                                Volume = 0
                            }):Play();
                        end;

                        for _, v in ipairs(u440) do
                            if v:IsA("MeshPart") or v:IsA("Part") then
                                TweenService:Create(v, TweenInfo_new_ret, {
                                    Transparency = 1
                                }):Play();
                                bye(v);
                            elseif v:IsA("Model") and (v.PrimaryPart and v.PrimaryPart:IsA("MeshPart")) then
                                TweenService:Create(v.PrimaryPart, TweenInfo_new_ret, {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;

                        for _, v in ipairs({ u437, u436, u438 }) do
                            if v and v.Parent then
                                bye(v);
                            end;

                            if v:IsA("MeshPart") and v.Transparency ~= 1 then
                                TweenService:Create(v, TweenInfo_new_ret, {
                                    Transparency = 1
                                }):Play();
                            elseif v:IsA("Model") and (v.PrimaryPart and v.PrimaryPart:IsA("MeshPart")) then
                                TweenService:Create(v.PrimaryPart, TweenInfo_new_ret, {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;

                        u444:Disconnect();
                    end);
                    task.delay(4, function() -- Line: 3610
                        -- upvalues: u444 (ref)
                        if u444 then
                            u444:Disconnect();
                        end;
                    end);
                    local u448 = incam(PrimaryPart.Position);

                    if not u448 then
                        for _, descendant in ipairs(u438:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant:Destroy();
                            end;
                        end;
                    end;

                    u443 = u432._maid:give(Instance.new("NumberValue"));
                    u432._maid:giveTask(u443.Changed:Connect(function() -- Line: 3625
                        -- upvalues: u438 (copy), u443 (ref)
                        if u438 and u438.Parent then
                            u438:ScaleTo(u443.Value);
                        end;
                    end));
                    u443.Value = 12;
                    local u449 = nil;
                    local u450 = nil;
                    LifeScale({
                        Scale = 0.8,
                        FX = u436
                    });
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://139007244294177",
                        Volume = 10,
                        Parent = u436.PrimaryPart
                    });
                    shared_sfx_ret:Play();
                    local shared_sfx_ret2 = shared.sfx({
                        SoundId = "rbxassetid://102654127732600",
                        Volume = 10,
                        Parent = u436.PrimaryPart
                    });
                    shared_sfx_ret2:Play();
                    table.insert(u442, shared_sfx_ret);
                    table.insert(u442, shared_sfx_ret2);
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u451, u452 = Destruction.RidePart(cfr.Position);

                    local function pcTween(p453, p454, p455) -- Line: 3643
                        -- upvalues: u451 (copy), u452 (copy), TweenService (copy), Destruction (copy)
                        if u451 and (u452 and (not p453.Anchored and #p453:GetJoints() == 0)) then
                            p453.Anchored = true;
                        end;

                        if not (u451 and (u452 and p453.Anchored)) then
                            local v456 = TweenService:Create(p453, p454, {
                                CFrame = p455
                            });
                            v456:Play();

                            return v456;
                        end;

                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = p453.CFrame;
                        game.Debris:AddItem(CFrameValue, p454.Time + 1);
                        local v457 = TweenService:Create(CFrameValue, p454, {
                            Value = p455
                        });
                        v457:Play();
                        local v458 = Destruction.RideFrame and Destruction.RideFrame(u451) or u452;
                        Destruction.RideFollow(p453, CFrameValue, u451, v458:Inverse(), p454.Time);

                        return v457;
                    end;

                    if u438 then
                        u438.PrimaryPart.Anchored = true;
                        pcTween(u438.PrimaryPart, TweenInfo.new(1.26, Enum.EasingStyle.Linear), u436.PrimaryPart.CFrame * CFrame.new(0, 220, 0));
                    end;

                    pcTween(u436.PrimaryPart, TweenInfo.new(0.7, Enum.EasingStyle.Linear), u436.PrimaryPart.CFrame * CFrame.new(0, 90, 0));
                    TweenService:Create(u443, TweenInfo_new_ret2, {
                        Value = 0.01
                    }):Play();
                    task.delay(0.6, function() -- Line: 3668
                        -- upvalues: Able (ref), u436 (copy), shared_sfx_ret (copy), shared_sfx_ret2 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
                        Able({
                            On = false,
                            FX = u436
                        });

                        for _, v in ipairs({ shared_sfx_ret, shared_sfx_ret2 }) do
                            TweenService:Create(v, TweenInfo_new_ret2, {
                                Volume = 0
                            }):Play();
                        end;
                    end);
                    local u459 = nil;
                    task.spawn(function() -- Line: 3677
                        -- upvalues: u438 (copy), u448 (copy), u441 (ref), u459 (ref), u449 (ref), u432 (copy), u431 (copy), workspace_Thrown (copy), u450 (ref)
                        if not (u438 and u448) then
                            return;
                        end;

                        local v460 = tick();
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                        local v461 = 0;

                        while tick() - v460 < 3 and not u441 do
                            v461 = v461 + 1;

                            if v461 % 3 == 0 then
                                local PrimaryPart2 = u438.PrimaryPart;

                                if not PrimaryPart2 then
                                    break;
                                end;

                                local v462 = workspace:Raycast(PrimaryPart2.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                                if v462 then
                                    if not u459 or u449 ~= v462.Instance then
                                        u459 = u432._maid:give(u431.Trail:Clone());
                                        game.Debris:AddItem(u459, 15);
                                        u459.Parent = workspace_Thrown;
                                        u449 = v462.Instance;
                                    end;

                                    if u459 then
                                        u459.CFrame = CFrame.new(v462.Position, v462.Position + v462.Normal) * CFrame.Angles(0, 0, 1.5707963267948966) * CFrame.new(1, 0, -0.1);
                                    end;

                                    if not u450 then
                                        u450 = v462.Normal;
                                    end;
                                elseif u459 and u459.Parent then
                                    game.Debris:AddItem(u459, 8);

                                    for _, child in ipairs(u459:GetChildren()) do
                                        if child:IsA("ParticleEmitter") then
                                            child.Enabled = false;
                                        end;
                                    end;

                                    u459 = nil;
                                end;
                            end;

                            task.wait();
                        end;
                    end);

                    if u438 then
                        task.delay(0.35, function() -- Line: 3717
                            -- upvalues: u438 (copy), PlayTween (ref), task_wait (copy), TweenService (copy), TweenInfo_new_ret3 (copy), u459 (ref), u444 (ref), u441 (ref)
                            for _, descendant in ipairs(u438:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    PlayTween(descendant, {
                                        Time = 0.33,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.33);
                                elseif descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            task_wait(0.1);
                            TweenService:Create(u438.PrimaryPart, TweenInfo_new_ret3, {
                                Transparency = 1
                            }):Play();

                            if u459 then
                                for _, descendant in ipairs(u459:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.33,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.33);
                                    elseif descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end;

                            task_wait(0.25);

                            if u444 then
                                u444:Disconnect();
                            end;

                            u441 = true;
                        end);
                    end;

                    if u448 then
                        task.spawn(function() -- Line: 3746
                            -- upvalues: cfr (copy), u431 (copy), workspace_Thrown (copy), u440 (copy), PlayTween (ref), u439 (copy), task_wait (copy), u441 (ref)
                            local v463 = cfr * CFrame.new(1, 0, -12);
                            local u464 = u431.ShardSphere:Clone();
                            local v465 = v463 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 15, 0);
                            u464.CFrame = CFrame.new(v463.Position, v465.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                            u464.Color = Color3.fromRGB(213, 115, 61);
                            u464.Parent = workspace_Thrown;
                            local Mesh = u464.Mesh;
                            local math_random_ret = math.random(10, 20);
                            Mesh.Scale = Vector3.new(4, math_random_ret, 4) * 1.2;
                            table.insert(u440, u464);
                            local v466 = PlayTween(u464, {
                                EasingStyle = "EntranceExpressive",
                                Time = 0.03,
                                Goal = {
                                    Position = v465.Position
                                }
                            });
                            local v467 = PlayTween(u464.Mesh, {
                                EasingStyle = "EntranceExpressive",
                                Time = 0.03,
                                Goal = {
                                    Scale = Vector3.new(18, 36, 18)
                                }
                            });
                            table.insert(u439, v466);
                            table.insert(u439, v467);
                            local CFrame2 = u464.CFrame;
                            task.spawn(function() -- Line: 3768
                                -- upvalues: task_wait (ref), u441 (ref), u464 (copy), CFrame2 (copy), PlayTween (ref), u439 (ref)
                                task_wait(0.03);
                                local v468 = tick();

                                while task.wait() and (tick() - v468 < 0.05 and not u441) do
                                    local v469 = tick() * 3.141592653589793 / 0.02;
                                    local v470 = math.sin(v469) * 15 + 15;
                                    local math_clamp_ret = math.clamp(v470, 15, 40);
                                    u464.Mesh.Scale = Vector3.new(math_clamp_ret, math_clamp_ret + 30, math_clamp_ret);
                                    u464.CFrame = CFrame2 * CFrame.new(0, (30 - math_clamp_ret) * -1, 0);
                                end;

                                local v471 = PlayTween(u464.Mesh, {
                                    EasingStyle = "EntranceExpressive",
                                    Time = 0.03,
                                    Goal = {
                                        Scale = Vector3.new(0, 72, 0)
                                    }
                                });
                                local v472 = PlayTween(u464, {
                                    EasingStyle = "EntranceExpressive",
                                    Time = 0.03,
                                    Goal = {
                                        CFrame = u464.CFrame * CFrame.new(0, -6, 0)
                                    }
                                });
                                table.insert(u439, v471);
                                table.insert(u439, v472);
                                game.Debris:AddItem(u464, 0.03);
                            end);
                        end);
                    end;

                    if not u448 then
                        return;
                    end;

                    if u441 then
                        return;
                    end;

                    local v473 = u431.Linger:Clone();
                    v473:ScaleTo(0.7);
                    local v474 = PlayMesh({
                        Model = v473,
                        Anchor = cfr * CFrame.new(1, 0, 1) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo_new_ret3
                    });
                    local v475 = u431.Linger:Clone();
                    v475:ScaleTo(1.7);
                    local v476 = PlayMesh({
                        Model = v475,
                        Anchor = cfr * CFrame.new(1, 0, 1) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                    });
                    local v477 = u431.Travel:Clone();
                    v477:ScaleTo(0.7);
                    local v478 = PlayMesh({
                        Model = v477,
                        Anchor = cfr * CFrame.new(1, 0, 1) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    table.insert(u439, v474);
                    table.insert(u439, v476);
                    table.insert(u439, v478);
                    local v479 = v473.PrimaryPart.CFrame * CFrame.Angles(0, 0, -1.5707963267948966);
                    local u480 = Destruction.RideKeep(v479);
                    local u481 = u432._maid:give(Instance.new("NumberValue"));
                    u481.Value = 0.6;
                    TweenService:Create(u481, TweenInfo_new_ret2, {
                        Value = 0.5
                    }):Play();
                    local u482 = nil;

                    for i = 1, 6 do
                        if u441 then
                            return;
                        end;

                        task.spawn(function() -- Line: 3816
                            -- upvalues: u441 (ref), u431 (copy), Destruction (copy), u480 (copy), i (copy), workspace_Thrown (copy), u440 (copy), u482 (ref), task_wait (copy), PlayMesh (ref), Random_new_ret (copy), u481 (copy), u451 (copy), pcTween (copy), PlayTween (ref), u439 (copy), TweenService (copy)
                            if u441 then
                                return;
                            end;

                            math.random(-180, 180);
                            local u483 = u431.Tornado:Clone();
                            local v484 = Destruction.RideGet(u480) * CFrame.new(0, i * -10, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            u483:PivotTo(v484 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                            u483.Parent = workspace_Thrown;
                            table.insert(u440, u483);
                            u482 = u483;
                            u483.Decal.Color3 = Color3.fromRGB(1000, 1000, 1000);
                            game.Debris:AddItem(u483, 3);
                            u483.Mesh.Scale = u483.Mesh.Scale * 0.6;
                            task.spawn(function() -- Line: 3833
                                -- upvalues: u483 (copy), task_wait (ref)
                                local Tornado = require(u483.Tornado);
                                local v485 = 0.25 / #Tornado * 2;

                                for i2 = 1, #Tornado, 2 do
                                    if not u483.Parent then
                                        break;
                                    end;

                                    u483.Decal.Texture = Tornado[i2];
                                    task_wait(v485);
                                    local _ = i2;
                                end;

                                u483:Destroy();
                            end);
                            local v486 = u431.AH:Clone();
                            v486:ScaleTo(1.7);
                            local v487 = {
                                Model = v486
                            };
                            local v488 = Destruction.RideGet(u480) * CFrame.new(1, i * -7, 0) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0);
                            local CFrame_Angles2 = CFrame.Angles;
                            local math_random_ret2 = math.random(0, 360);
                            v487.Anchor = v488 * CFrame_Angles2(math.rad(math_random_ret2), 0, 0);
                            v487.Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine);
                            PlayMesh(v487);
                            task.spawn(function() -- Line: 3851
                                -- upvalues: u441 (ref), u483 (copy), Random_new_ret (ref), u431 (ref), u481 (ref), workspace_Thrown (ref), u451 (ref), pcTween (ref), PlayTween (ref), u440 (ref), u439 (ref)
                                for i2 = 1, 6 do
                                    if u441 then
                                        return;
                                    end;

                                    local CFrame2 = u483.CFrame;
                                    local v489 = Random_new_ret:NextNumber(0.08, 0.1) * 1.3;
                                    local v490 = u431.ShardSphere:Clone();
                                    game.Debris:AddItem(v490, v489);
                                    local Value = u481.Value;
                                    local v491 = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(math.random(-40, 40) * Value, math.random(-40, 40) * Value, math.random(10, 90) * Value);
                                    v490.CFrame = CFrame.new(CFrame2.Position, v491.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    v490.Parent = workspace_Thrown;
                                    local Mesh = v490.Mesh;
                                    local math_random_ret3 = math.random(10, 20);
                                    Mesh.Scale = Vector3.new(4, math_random_ret3, 4) * Value * 2;
                                    local v492 = u451 and pcTween(v490, TweenInfo.new(v489, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), v490.CFrame - v490.Position + v491.Position) or PlayTween(v490, {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v489,
                                        Goal = {
                                            Position = v491.Position
                                        }
                                    });
                                    local Mesh2 = v490.Mesh;
                                    local v493 = {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v489
                                    };
                                    local v494 = {};
                                    local v495 = math.random(30, 40) * 0.5;
                                    v494.Scale = Vector3.new(0, v495, 0) * Value;
                                    v493.Goal = v494;
                                    local v496 = PlayTween(Mesh2, v493);
                                    table.insert(u440, v490);
                                    table.insert(u439, v492);
                                    table.insert(u439, v496);
                                    local _ = i2;
                                end;
                            end);
                            local Decal = u483.Decal;
                            local Mesh = u483.Mesh;
                            Mesh.Scale = Mesh.Scale / 2;
                            local u497 = Random_new_ret:NextNumber(4, 6);
                            task.spawn(function() -- Line: 3876
                                -- upvalues: Mesh (copy), TweenService (ref), u497 (copy), pcTween (ref), u483 (copy), Decal (copy), u439 (ref)
                                local Scale = Mesh.Scale;
                                local v498 = TweenService:Create(Mesh, TweenInfo.new(0.375, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                                    Scale = Vector3.new(Scale.X * u497, Scale.Y * u497, Scale.Z * u497)
                                });
                                local TweenInfo_new_ret5 = TweenInfo.new(0.375, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut);
                                local v499 = u483.CFrame * CFrame.new(0, 10, 0);
                                local CFrame_Angles3 = CFrame.Angles;
                                local math_random_ret3 = math.random(90, 180);
                                local v500 = pcTween(u483, TweenInfo_new_ret5, v499 * CFrame_Angles3(0, math.rad(math_random_ret3), 0));
                                local v501 = TweenService:Create(Decal, TweenInfo.new(0.175, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                                    Color3 = Color3.fromRGB(200, 350, 10000)
                                });
                                v498:Play();
                                v501:Play();
                                table.insert(u439, v500);
                            end);
                        end);
                        task_wait(0.05);
                        local _ = i;
                    end;

                    return;
                end;

                local u502 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://116153572280464" then
                        u502 = v;
                    end;
                end;

                local circle1 = Railgun.circle1;
                local u503, u504 = Shared.g_QuickWeldNew({
                    FX = u431.Ball,
                    Maid = u432._maid,
                    P = char["Right Arm"],
                    C0 = CFrame.new(0, -4, 0) * CFrame.Angles(3.141592653589793, 0, 0)
                });
                Able({
                    On = false,
                    FX = u503
                });
                u503:ScaleTo(0.5);
                local u505 = Shared.g_QuickWeldNew({
                    FX = u431.Charging,
                    Maid = u432._maid,
                    P = circle1,
                    C0 = CFrame.new(-1, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
                });
                Able({
                    On = true,
                    FX = u505
                });
                LifeScale({
                    Scale = 0.2,
                    FX = u505
                });
                local u506 = {};
                local u507 = Cannon.circle1:Clone();
                u507.Parent = game.Workspace.Thrown;
                local Attachment = u507.Attachment;
                game.Debris:AddItem(u507, 6);
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if Destruction.RideOf and Destruction.RideOf(PrimaryPart) then
                    for _, descendant in u507:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") and not descendant.LockedToPart then
                            descendant.LockedToPart = true;
                            descendant:SetAttribute("RideLocked", true);
                        end;
                    end;
                end;

                spawn(function() -- Line: 3931
                    -- upvalues: u505 (copy), u506 (copy)
                    for _, descendant in pairs(u505:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            table.insert(u506, descendant);
                        end;
                    end;
                end);
                local u508 = u432._maid:give(Instance.new("NumberValue"));
                local u509 = false;
                task.delay(5, function() -- Line: 3941
                    -- upvalues: u508 (copy)
                    if u508 and u508.Parent then
                        u508:Destroy();
                    end;
                end);
                local u510 = tick();
                local u511 = nil;
                u511 = u508.Changed:Connect(function() -- Line: 3947
                    -- upvalues: u502 (ref), u510 (copy), u509 (ref), u506 (copy), Attachment (copy), u511 (ref), u503 (copy), u508 (copy), u505 (copy), u504 (copy)
                    if u502 and (u502.IsPlaying or tick() - u510 < 0.3) then
                        if not (Attachment and (Attachment.Parent and (Attachment:FindFirstChild("start") and Attachment:FindFirstChild("star").Parent))) then
                            return u511:Disconnect();
                        end;

                        shared.resizeparticle(Attachment.star, 1.0025);
                        u503:ScaleTo(u508.Value);
                        u505:ScaleTo(u508.Value);
                        u504.C0 = CFrame.new(0, -4 * u508.Value * 0.5, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                    elseif not u509 then
                        u509 = true;

                        for _, v in pairs(u506) do
                            if v:IsA("ParticleEmitter") then
                                v.Enabled = false;
                            end;
                        end;
                    end;
                end);
                task.delay(3, function() -- Line: 3966
                    -- upvalues: u511 (ref)
                    if u511 then
                        u511:Disconnect();
                    end;
                end);
                u503.PrimaryPart.Transparency = 1;
                u508.Value = u503:GetScale();
                TweenService:Create(u508, TweenInfo.new(3.4, Enum.EasingStyle.Sine), {
                    Value = 7
                }):Play();

                for _, descendant in pairs(u503:GetDescendants()) do
                    if descendant:IsA("Trail") or descendant.Parent == u503.PrimaryPart and descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                local u512 = false;
                Railgun.Destroying:Once(function() -- Line: 3978
                    -- upvalues: u512 (ref), Able (ref), u503 (copy), u505 (copy), circle1 (copy), u507 (copy), TweenService (copy)
                    if not u512 then
                        u512 = true;
                        Able({
                            On = false,
                            FX = u503
                        });
                        Able({
                            On = false,
                            FX = u505
                        });
                        Able({
                            On = false,
                            FX = circle1
                        });
                        u507:Destroy();
                        TweenService:Create(u503.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                    end;
                end);
                local v513 = tick();

                while true do
                    task.wait();

                    if Railgun and Railgun.Parent then
                        u507:PivotTo(Railgun.PrimaryPart.Root.Handle.circle1adw.WorldCFrame * CFrame.Angles(0, 3.141592653589793, 0));
                    end;

                    if tick() - v513 > 4 or (char:FindFirstChild("fired") or not (Railgun and Railgun.Parent)) then
                        if not u512 then
                            u512 = true;
                            Able({
                                On = false,
                                FX = u503
                            });
                            Able({
                                On = false,
                                FX = u505
                            });
                            Able({
                                On = false,
                                FX = circle1
                            });
                            u507:Destroy();
                            TweenService:Create(u503.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;

                        return CONTINUE;
                    end;
                end;
            end,

            SeriousSneeze = function(u514, p515, p516, p517) -- Line: 4009, Name: SeriousSneeze
                -- upvalues: emulateEnvironment (copy), QuickFX (copy), PlayAttachment (copy), Able (copy), plr (copy), Shared (copy), PlayMesh (copy), PlayTween (copy), CONTINUE (copy)
                local _ = u514.hit;
                local PrimaryPart = u514.char.PrimaryPart;
                local u518 = {};
                local Sneeze = game.ReplicatedStorage.Resources.Sneeze;
                local u519, u520 = emulateEnvironment(Sneeze, u518, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                PlayAttachment((QuickFX({
                    FX = u519.warn2,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -5)
                })));
                local v521 = QuickFX({
                    FX = u519.im1,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 3.141592653589793, 0)
                });
                v521:ScaleTo(2);
                PlayAttachment(v521);
                local v522 = QuickFX({
                    FX = u519.warn,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -35) * CFrame.Angles(0, 3.141592653589793, 0)
                });
                Able({
                    On = true,
                    FX = v522
                });
                local v523 = QuickFX({
                    FX = u519.wind1,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 3.141592653589793, 0)
                });

                for _, descendant in pairs(v522:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.TimeScale = 0;
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                            TimeScale = 1
                        }):Play();
                    end;
                end;

                for _, descendant in pairs(v523:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {
                            TextureSpeed = descendant.TextureSpeed * 6
                        }):Play();
                    end;
                end;

                local v524 = QuickFX({
                    FX = u519.SmallWind,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 1, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                });

                for _, descendant in pairs(v524:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        descendant.TextureSpeed = descendant.TextureSpeed * 0.5;
                        TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {
                            TextureSpeed = descendant.TextureSpeed * 6
                        }):Play();
                    end;
                end;

                task.spawn(function() -- Line: 4060
                    -- upvalues: plr (ref), u514 (copy), Shared (ref), u519 (copy), Random_new_ret (copy), PlayMesh (ref), PrimaryPart (copy), task_wait (copy)
                    local v525 = tick();

                    while tick() - v525 < 0.6 do
                        if plr.Character == u514.char or plr.Character == u514.hit then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 0.4
                            });
                        end;

                        local v526 = u519.Go:Clone();
                        v526:ScaleTo(Random_new_ret:NextNumber(0.9, 1.1));
                        local v527 = {
                            Model = v526
                        };
                        local v528 = PrimaryPart.CFrame * CFrame.new(0, 0, 3);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        v527.Anchor = v528 * CFrame_Angles(1.5707963267948966, math.rad(math_rad_ret), 0);
                        v527.Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential);
                        PlayMesh(v527);
                        task_wait(0.01);
                    end;
                end);
                task_wait(0.6);
                Able({
                    On = false,
                    FX = v522
                });
                v523:Destroy();
                v524:Destroy();

                if plr.Character == u514.char or plr.Character == u514.hit then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 35,
                        Last = 1
                    });
                end;

                local u529 = {
                    Expo = "Exponential"
                };

                local function Conversion(u530) -- Line: 4095
                    -- upvalues: Sneeze (copy), u520 (copy), u529 (copy), TweenService (copy), workspace_Thrown (copy), u518 (copy)
                    task.spawn(function() -- Line: 4096
                        -- upvalues: u530 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                        local Path = u530.Path;
                        local Anchor = u530.Anchor;
                        local _ = u530.Maid;
                        local u531 = {};
                        local u532 = {};
                        local u533 = {};
                        local u534 = {};
                        local u535 = {};
                        local v536 = {};
                        local u537 = {};
                        local v538 = u530.Moon.tracks[Path.Count];
                        local v539 = Sneeze:FindFirstChild(Path.ID);

                        if v538 and v539 then
                            local u540 = u520._maid:give(v539:Clone());
                            u540.Size = Vector3.new(0, 0, 0);
                            u540.CFrame = Anchor;

                            if v538.Size then
                                for _, v in pairs(v538.Size.frames) do
                                    table.insert(u534, v.f);
                                    table.insert(v536, v.f);
                                end;
                            end;

                            if v538.CFrame then
                                for _, v in pairs(v538.CFrame.frames) do
                                    table.insert(u535, v.f);
                                    table.insert(v536, v.f);
                                end;
                            end;

                            if v538.Transparency then
                                for _, v in pairs(v538.Transparency.frames) do
                                    table.insert(u537, v.f);
                                    table.insert(v536, v.f);
                                end;
                            end;

                            table.sort(u534, function(p541, p542) -- Line: 4143
                                return p541 < p542;
                            end);
                            table.sort(u537, function(p543, p544) -- Line: 4147
                                return p543 < p544;
                            end);
                            table.sort(u535, function(p545, p546) -- Line: 4151
                                return p545 < p546;
                            end);
                            table.sort(v536, function(p547, p548) -- Line: 4155
                                return p547 < p548;
                            end);
                            local u549 = v536[#v536];

                            for _, v in pairs({ "Size", "CFrame", "Transparency" }) do
                                local v550 = v538[v];

                                if v550 then
                                    local v551 = v;

                                    for i, v2 in pairs(v550.frames) do
                                        local v552 = v2.dir or "Out";
                                        local v553 = (not v2.ease or v2.ease == "Constant") and "Linear" or (u529[v2.ease] or v2.ease);

                                        if v551 == "Size" then
                                            u531[i] = {
                                                Frame = v2.f,
                                                Value = v2.v,
                                                Type = v553,
                                                Dir = v552
                                            };
                                        elseif v551 == "CFrame" then
                                            u532[i] = {
                                                Frame = v2.f,
                                                Value = v2.v,
                                                Type = v553,
                                                Dir = v552,
                                                Default = v550.default
                                            };
                                        elseif v551 == "Transparency" then
                                            u533[i] = {
                                                Frame = v2.f,
                                                Value = v2.v,
                                                Type = v553,
                                                Dir = v552
                                            };
                                        end;
                                    end;
                                end;
                            end;

                            local u554 = 0;
                            local u555 = nil;
                            local u556 = nil;
                            local u557 = nil;
                            local u558 = nil;
                            u555 = game:GetService("RunService").Heartbeat:Connect(function(p559) -- Line: 4189
                                -- upvalues: u554 (ref), u534 (copy), u535 (copy), u537 (copy), u556 (ref), u531 (copy), u540 (copy), TweenService (ref), u557 (ref), u532 (copy), Anchor (copy), u558 (ref), u533 (copy), u549 (ref), u555 (ref)
                                u554 = u554 + p559 * 60;
                                local math_ceil_ret = math.ceil(u554);
                                local v560 = tonumber(math_ceil_ret);
                                local v561 = nil;

                                for i, v in pairs(u534) do
                                    if v <= v560 then
                                        v561 = i;
                                    end;
                                end;

                                local v562 = nil;

                                for i, v in pairs(u535) do
                                    if v <= v560 then
                                        v562 = i;
                                    end;
                                end;

                                local v563 = nil;

                                for i, v in pairs(u537) do
                                    if v <= v560 then
                                        v563 = i;
                                    end;
                                end;

                                if u556 ~= v561 then
                                    u556 = v561;
                                    local v564 = u531[v561];
                                    local v565 = u531[v561 + 1];
                                    local Type = v564.Type;
                                    local Dir = v564.Dir;
                                    local Frame = v564.Frame;

                                    if v564 then
                                        u540.Size = v564.Value;
                                    end;

                                    if v565 then
                                        local Value = v565.Value;
                                        TweenService:Create(u540, TweenInfo.new((v565.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                            Size = Value
                                        }):Play();
                                    end;
                                end;

                                if u557 ~= v562 then
                                    u557 = v562;
                                    local v566 = u532[v562];
                                    local v567 = u532[v562 + 1];
                                    local Type = v566.Type;
                                    local Dir = v566.Dir;
                                    local Frame = v566.Frame;
                                    local Default = v566.Default;

                                    if v566 then
                                        u540.CFrame = Anchor * Default:ToObjectSpace(v566.Value);
                                    end;

                                    if v567 then
                                        local v568 = Anchor * Default:ToObjectSpace(v567.Value);
                                        TweenService:Create(u540, TweenInfo.new((v567.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                            CFrame = v568
                                        }):Play();
                                    end;
                                end;

                                if u558 ~= v563 then
                                    u558 = v563;
                                    local v569 = u533[v563];
                                    local v570 = u533[v563 + 1];
                                    local Type = v569.Type;
                                    local Dir = v569.Dir;
                                    local Frame = v569.Frame;

                                    if v569 then
                                        u540.Transparency = v569.Value;
                                    end;

                                    if v570 then
                                        local v571 = v570.Frame - Frame;
                                        local Value = v570.Value;

                                        if u540.Name == "wind3" and u540:IsA("Part") or u540.BrickColor == BrickColor.new("Neon orange") then
                                            u540.Transparency = 1;
                                        else
                                            TweenService:Create(u540, TweenInfo.new(v571 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                Transparency = Value
                                            }):Play();
                                        end;
                                    end;
                                end;

                                if u549 <= v560 then
                                    u555:Disconnect();
                                    u540:Destroy();
                                end;
                            end);
                            u540.Parent = workspace_Thrown;
                            table.insert(u518, u555);
                        end;
                    end);
                end;

                (function(p572) -- Line: 4302, Name: ReadMoon
                    -- upvalues: Sneeze (copy), PrimaryPart (copy), u520 (copy), u519 (copy), u529 (copy), TweenService (copy), workspace_Thrown (copy), u518 (copy)
                    local SEEEEData = require(Sneeze.SEEEEData);

                    for i, v in pairs(SEEEEData.parts) do
                        task.spawn(function() -- Line: 4307
                            -- upvalues: v (copy), i (copy), SEEEEData (copy), PrimaryPart (ref), u520 (ref), u519 (ref), Sneeze (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                            if v == "MeshPart2" then
                                local u573 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -185) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u573 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u573.Path;
                                    local Anchor = u573.Anchor;
                                    local _ = u573.Maid;
                                    local u574 = {};
                                    local u575 = {};
                                    local u576 = {};
                                    local u577 = {};
                                    local u578 = {};
                                    local v579 = {};
                                    local u580 = {};
                                    local v581 = u573.Moon.tracks[Path.Count];
                                    local v582 = Sneeze:FindFirstChild(Path.ID);

                                    if v581 and v582 then
                                        local u583 = u520._maid:give(v582:Clone());
                                        u583.Size = Vector3.new(0, 0, 0);
                                        u583.CFrame = Anchor;

                                        if v581.Size then
                                            for _, v2 in pairs(v581.Size.frames) do
                                                table.insert(u577, v2.f);
                                                table.insert(v579, v2.f);
                                            end;
                                        end;

                                        if v581.CFrame then
                                            for _, v2 in pairs(v581.CFrame.frames) do
                                                table.insert(u578, v2.f);
                                                table.insert(v579, v2.f);
                                            end;
                                        end;

                                        if v581.Transparency then
                                            for _, v2 in pairs(v581.Transparency.frames) do
                                                table.insert(u580, v2.f);
                                                table.insert(v579, v2.f);
                                            end;
                                        end;

                                        table.sort(u577, function(p584, p585) -- Line: 4143
                                            return p584 < p585;
                                        end);
                                        table.sort(u580, function(p586, p587) -- Line: 4147
                                            return p586 < p587;
                                        end);
                                        table.sort(u578, function(p588, p589) -- Line: 4151
                                            return p588 < p589;
                                        end);
                                        table.sort(v579, function(p590, p591) -- Line: 4155
                                            return p590 < p591;
                                        end);
                                        local u592 = v579[#v579];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v593 = v581[v2];

                                            if v593 then
                                                local v594 = v2;

                                                for i2, v3 in pairs(v593.frames) do
                                                    local v595 = v3.dir or "Out";
                                                    local v596 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v594 == "Size" then
                                                        u574[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v596,
                                                            Dir = v595
                                                        };
                                                    elseif v594 == "CFrame" then
                                                        u575[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v596,
                                                            Dir = v595,
                                                            Default = v593.default
                                                        };
                                                    elseif v594 == "Transparency" then
                                                        u576[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v596,
                                                            Dir = v595
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u597 = 0;
                                        local u598 = nil;
                                        local u599 = nil;
                                        local u600 = nil;
                                        local u601 = nil;
                                        u598 = game:GetService("RunService").Heartbeat:Connect(function(p602) -- Line: 4189
                                            -- upvalues: u597 (ref), u577 (copy), u578 (copy), u580 (copy), u599 (ref), u574 (copy), u583 (copy), TweenService (ref), u600 (ref), u575 (copy), Anchor (copy), u601 (ref), u576 (copy), u592 (ref), u598 (ref)
                                            u597 = u597 + p602 * 60;
                                            local math_ceil_ret = math.ceil(u597);
                                            local v603 = tonumber(math_ceil_ret);
                                            local v604 = nil;

                                            for i2, v2 in pairs(u577) do
                                                if v2 <= v603 then
                                                    v604 = i2;
                                                end;
                                            end;

                                            local v605 = nil;

                                            for i2, v2 in pairs(u578) do
                                                if v2 <= v603 then
                                                    v605 = i2;
                                                end;
                                            end;

                                            local v606 = nil;

                                            for i2, v2 in pairs(u580) do
                                                if v2 <= v603 then
                                                    v606 = i2;
                                                end;
                                            end;

                                            if u599 ~= v604 then
                                                u599 = v604;
                                                local v607 = u574[v604];
                                                local v608 = u574[v604 + 1];
                                                local Type = v607.Type;
                                                local Dir = v607.Dir;
                                                local Frame = v607.Frame;

                                                if v607 then
                                                    u583.Size = v607.Value;
                                                end;

                                                if v608 then
                                                    local Value = v608.Value;
                                                    TweenService:Create(u583, TweenInfo.new((v608.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u600 ~= v605 then
                                                u600 = v605;
                                                local v609 = u575[v605];
                                                local v610 = u575[v605 + 1];
                                                local Type = v609.Type;
                                                local Dir = v609.Dir;
                                                local Frame = v609.Frame;
                                                local Default = v609.Default;

                                                if v609 then
                                                    u583.CFrame = Anchor * Default:ToObjectSpace(v609.Value);
                                                end;

                                                if v610 then
                                                    local v611 = Anchor * Default:ToObjectSpace(v610.Value);
                                                    TweenService:Create(u583, TweenInfo.new((v610.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v611
                                                    }):Play();
                                                end;
                                            end;

                                            if u601 ~= v606 then
                                                u601 = v606;
                                                local v612 = u576[v606];
                                                local v613 = u576[v606 + 1];
                                                local Type = v612.Type;
                                                local Dir = v612.Dir;
                                                local Frame = v612.Frame;

                                                if v612 then
                                                    u583.Transparency = v612.Value;
                                                end;

                                                if v613 then
                                                    local v614 = v613.Frame - Frame;
                                                    local Value = v613.Value;

                                                    if u583.Name == "wind3" and u583:IsA("Part") or u583.BrickColor == BrickColor.new("Neon orange") then
                                                        u583.Transparency = 1;
                                                    else
                                                        TweenService:Create(u583, TweenInfo.new(v614 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u592 <= v603 then
                                                u598:Disconnect();
                                                u583:Destroy();
                                            end;
                                        end);
                                        u583.Parent = workspace_Thrown;
                                        table.insert(u518, u598);
                                    end;
                                end);

                                return;
                            end;

                            if v == "MeshPart" then
                                local u615 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -100) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u615 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u615.Path;
                                    local Anchor = u615.Anchor;
                                    local _ = u615.Maid;
                                    local u616 = {};
                                    local u617 = {};
                                    local u618 = {};
                                    local u619 = {};
                                    local u620 = {};
                                    local v621 = {};
                                    local u622 = {};
                                    local v623 = u615.Moon.tracks[Path.Count];
                                    local v624 = Sneeze:FindFirstChild(Path.ID);

                                    if v623 and v624 then
                                        local u625 = u520._maid:give(v624:Clone());
                                        u625.Size = Vector3.new(0, 0, 0);
                                        u625.CFrame = Anchor;

                                        if v623.Size then
                                            for _, v2 in pairs(v623.Size.frames) do
                                                table.insert(u619, v2.f);
                                                table.insert(v621, v2.f);
                                            end;
                                        end;

                                        if v623.CFrame then
                                            for _, v2 in pairs(v623.CFrame.frames) do
                                                table.insert(u620, v2.f);
                                                table.insert(v621, v2.f);
                                            end;
                                        end;

                                        if v623.Transparency then
                                            for _, v2 in pairs(v623.Transparency.frames) do
                                                table.insert(u622, v2.f);
                                                table.insert(v621, v2.f);
                                            end;
                                        end;

                                        table.sort(u619, function(p626, p627) -- Line: 4143
                                            return p626 < p627;
                                        end);
                                        table.sort(u622, function(p628, p629) -- Line: 4147
                                            return p628 < p629;
                                        end);
                                        table.sort(u620, function(p630, p631) -- Line: 4151
                                            return p630 < p631;
                                        end);
                                        table.sort(v621, function(p632, p633) -- Line: 4155
                                            return p632 < p633;
                                        end);
                                        local u634 = v621[#v621];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v635 = v623[v2];

                                            if v635 then
                                                local v636 = v2;

                                                for i2, v3 in pairs(v635.frames) do
                                                    local v637 = v3.dir or "Out";
                                                    local v638 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v636 == "Size" then
                                                        u616[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v638,
                                                            Dir = v637
                                                        };
                                                    elseif v636 == "CFrame" then
                                                        u617[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v638,
                                                            Dir = v637,
                                                            Default = v635.default
                                                        };
                                                    elseif v636 == "Transparency" then
                                                        u618[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v638,
                                                            Dir = v637
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u639 = 0;
                                        local u640 = nil;
                                        local u641 = nil;
                                        local u642 = nil;
                                        local u643 = nil;
                                        u640 = game:GetService("RunService").Heartbeat:Connect(function(p644) -- Line: 4189
                                            -- upvalues: u639 (ref), u619 (copy), u620 (copy), u622 (copy), u641 (ref), u616 (copy), u625 (copy), TweenService (ref), u642 (ref), u617 (copy), Anchor (copy), u643 (ref), u618 (copy), u634 (ref), u640 (ref)
                                            u639 = u639 + p644 * 60;
                                            local math_ceil_ret = math.ceil(u639);
                                            local v645 = tonumber(math_ceil_ret);
                                            local v646 = nil;

                                            for i2, v2 in pairs(u619) do
                                                if v2 <= v645 then
                                                    v646 = i2;
                                                end;
                                            end;

                                            local v647 = nil;

                                            for i2, v2 in pairs(u620) do
                                                if v2 <= v645 then
                                                    v647 = i2;
                                                end;
                                            end;

                                            local v648 = nil;

                                            for i2, v2 in pairs(u622) do
                                                if v2 <= v645 then
                                                    v648 = i2;
                                                end;
                                            end;

                                            if u641 ~= v646 then
                                                u641 = v646;
                                                local v649 = u616[v646];
                                                local v650 = u616[v646 + 1];
                                                local Type = v649.Type;
                                                local Dir = v649.Dir;
                                                local Frame = v649.Frame;

                                                if v649 then
                                                    u625.Size = v649.Value;
                                                end;

                                                if v650 then
                                                    local Value = v650.Value;
                                                    TweenService:Create(u625, TweenInfo.new((v650.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u642 ~= v647 then
                                                u642 = v647;
                                                local v651 = u617[v647];
                                                local v652 = u617[v647 + 1];
                                                local Type = v651.Type;
                                                local Dir = v651.Dir;
                                                local Frame = v651.Frame;
                                                local Default = v651.Default;

                                                if v651 then
                                                    u625.CFrame = Anchor * Default:ToObjectSpace(v651.Value);
                                                end;

                                                if v652 then
                                                    local v653 = Anchor * Default:ToObjectSpace(v652.Value);
                                                    TweenService:Create(u625, TweenInfo.new((v652.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v653
                                                    }):Play();
                                                end;
                                            end;

                                            if u643 ~= v648 then
                                                u643 = v648;
                                                local v654 = u618[v648];
                                                local v655 = u618[v648 + 1];
                                                local Type = v654.Type;
                                                local Dir = v654.Dir;
                                                local Frame = v654.Frame;

                                                if v654 then
                                                    u625.Transparency = v654.Value;
                                                end;

                                                if v655 then
                                                    local v656 = v655.Frame - Frame;
                                                    local Value = v655.Value;

                                                    if u625.Name == "wind3" and u625:IsA("Part") or u625.BrickColor == BrickColor.new("Neon orange") then
                                                        u625.Transparency = 1;
                                                    else
                                                        TweenService:Create(u625, TweenInfo.new(v656 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u634 <= v645 then
                                                u640:Disconnect();
                                                u625:Destroy();
                                            end;
                                        end);
                                        u625.Parent = workspace_Thrown;
                                        table.insert(u518, u640);
                                    end;
                                end);

                                return;
                            end;

                            if v == "MeshPartaa" then
                                local u657 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -50) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u657 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u657.Path;
                                    local Anchor = u657.Anchor;
                                    local _ = u657.Maid;
                                    local u658 = {};
                                    local u659 = {};
                                    local u660 = {};
                                    local u661 = {};
                                    local u662 = {};
                                    local v663 = {};
                                    local u664 = {};
                                    local v665 = u657.Moon.tracks[Path.Count];
                                    local v666 = Sneeze:FindFirstChild(Path.ID);

                                    if v665 and v666 then
                                        local u667 = u520._maid:give(v666:Clone());
                                        u667.Size = Vector3.new(0, 0, 0);
                                        u667.CFrame = Anchor;

                                        if v665.Size then
                                            for _, v2 in pairs(v665.Size.frames) do
                                                table.insert(u661, v2.f);
                                                table.insert(v663, v2.f);
                                            end;
                                        end;

                                        if v665.CFrame then
                                            for _, v2 in pairs(v665.CFrame.frames) do
                                                table.insert(u662, v2.f);
                                                table.insert(v663, v2.f);
                                            end;
                                        end;

                                        if v665.Transparency then
                                            for _, v2 in pairs(v665.Transparency.frames) do
                                                table.insert(u664, v2.f);
                                                table.insert(v663, v2.f);
                                            end;
                                        end;

                                        table.sort(u661, function(p668, p669) -- Line: 4143
                                            return p668 < p669;
                                        end);
                                        table.sort(u664, function(p670, p671) -- Line: 4147
                                            return p670 < p671;
                                        end);
                                        table.sort(u662, function(p672, p673) -- Line: 4151
                                            return p672 < p673;
                                        end);
                                        table.sort(v663, function(p674, p675) -- Line: 4155
                                            return p674 < p675;
                                        end);
                                        local u676 = v663[#v663];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v677 = v665[v2];

                                            if v677 then
                                                local v678 = v2;

                                                for i2, v3 in pairs(v677.frames) do
                                                    local v679 = v3.dir or "Out";
                                                    local v680 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v678 == "Size" then
                                                        u658[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v680,
                                                            Dir = v679
                                                        };
                                                    elseif v678 == "CFrame" then
                                                        u659[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v680,
                                                            Dir = v679,
                                                            Default = v677.default
                                                        };
                                                    elseif v678 == "Transparency" then
                                                        u660[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v680,
                                                            Dir = v679
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u681 = 0;
                                        local u682 = nil;
                                        local u683 = nil;
                                        local u684 = nil;
                                        local u685 = nil;
                                        u682 = game:GetService("RunService").Heartbeat:Connect(function(p686) -- Line: 4189
                                            -- upvalues: u681 (ref), u661 (copy), u662 (copy), u664 (copy), u683 (ref), u658 (copy), u667 (copy), TweenService (ref), u684 (ref), u659 (copy), Anchor (copy), u685 (ref), u660 (copy), u676 (ref), u682 (ref)
                                            u681 = u681 + p686 * 60;
                                            local math_ceil_ret = math.ceil(u681);
                                            local v687 = tonumber(math_ceil_ret);
                                            local v688 = nil;

                                            for i2, v2 in pairs(u661) do
                                                if v2 <= v687 then
                                                    v688 = i2;
                                                end;
                                            end;

                                            local v689 = nil;

                                            for i2, v2 in pairs(u662) do
                                                if v2 <= v687 then
                                                    v689 = i2;
                                                end;
                                            end;

                                            local v690 = nil;

                                            for i2, v2 in pairs(u664) do
                                                if v2 <= v687 then
                                                    v690 = i2;
                                                end;
                                            end;

                                            if u683 ~= v688 then
                                                u683 = v688;
                                                local v691 = u658[v688];
                                                local v692 = u658[v688 + 1];
                                                local Type = v691.Type;
                                                local Dir = v691.Dir;
                                                local Frame = v691.Frame;

                                                if v691 then
                                                    u667.Size = v691.Value;
                                                end;

                                                if v692 then
                                                    local Value = v692.Value;
                                                    TweenService:Create(u667, TweenInfo.new((v692.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u684 ~= v689 then
                                                u684 = v689;
                                                local v693 = u659[v689];
                                                local v694 = u659[v689 + 1];
                                                local Type = v693.Type;
                                                local Dir = v693.Dir;
                                                local Frame = v693.Frame;
                                                local Default = v693.Default;

                                                if v693 then
                                                    u667.CFrame = Anchor * Default:ToObjectSpace(v693.Value);
                                                end;

                                                if v694 then
                                                    local v695 = Anchor * Default:ToObjectSpace(v694.Value);
                                                    TweenService:Create(u667, TweenInfo.new((v694.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v695
                                                    }):Play();
                                                end;
                                            end;

                                            if u685 ~= v690 then
                                                u685 = v690;
                                                local v696 = u660[v690];
                                                local v697 = u660[v690 + 1];
                                                local Type = v696.Type;
                                                local Dir = v696.Dir;
                                                local Frame = v696.Frame;

                                                if v696 then
                                                    u667.Transparency = v696.Value;
                                                end;

                                                if v697 then
                                                    local v698 = v697.Frame - Frame;
                                                    local Value = v697.Value;

                                                    if u667.Name == "wind3" and u667:IsA("Part") or u667.BrickColor == BrickColor.new("Neon orange") then
                                                        u667.Transparency = 1;
                                                    else
                                                        TweenService:Create(u667, TweenInfo.new(v698 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u676 <= v687 then
                                                u682:Disconnect();
                                                u667:Destroy();
                                            end;
                                        end);
                                        u667.Parent = workspace_Thrown;
                                        table.insert(u518, u682);
                                    end;
                                end);

                                return;
                            end;

                            if v == "Shock" then
                                local u699 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -150) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u699 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u699.Path;
                                    local Anchor = u699.Anchor;
                                    local _ = u699.Maid;
                                    local u700 = {};
                                    local u701 = {};
                                    local u702 = {};
                                    local u703 = {};
                                    local u704 = {};
                                    local v705 = {};
                                    local u706 = {};
                                    local v707 = u699.Moon.tracks[Path.Count];
                                    local v708 = Sneeze:FindFirstChild(Path.ID);

                                    if v707 and v708 then
                                        local u709 = u520._maid:give(v708:Clone());
                                        u709.Size = Vector3.new(0, 0, 0);
                                        u709.CFrame = Anchor;

                                        if v707.Size then
                                            for _, v2 in pairs(v707.Size.frames) do
                                                table.insert(u703, v2.f);
                                                table.insert(v705, v2.f);
                                            end;
                                        end;

                                        if v707.CFrame then
                                            for _, v2 in pairs(v707.CFrame.frames) do
                                                table.insert(u704, v2.f);
                                                table.insert(v705, v2.f);
                                            end;
                                        end;

                                        if v707.Transparency then
                                            for _, v2 in pairs(v707.Transparency.frames) do
                                                table.insert(u706, v2.f);
                                                table.insert(v705, v2.f);
                                            end;
                                        end;

                                        table.sort(u703, function(p710, p711) -- Line: 4143
                                            return p710 < p711;
                                        end);
                                        table.sort(u706, function(p712, p713) -- Line: 4147
                                            return p712 < p713;
                                        end);
                                        table.sort(u704, function(p714, p715) -- Line: 4151
                                            return p714 < p715;
                                        end);
                                        table.sort(v705, function(p716, p717) -- Line: 4155
                                            return p716 < p717;
                                        end);
                                        local u718 = v705[#v705];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v719 = v707[v2];

                                            if v719 then
                                                local v720 = v2;

                                                for i2, v3 in pairs(v719.frames) do
                                                    local v721 = v3.dir or "Out";
                                                    local v722 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v720 == "Size" then
                                                        u700[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v722,
                                                            Dir = v721
                                                        };
                                                    elseif v720 == "CFrame" then
                                                        u701[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v722,
                                                            Dir = v721,
                                                            Default = v719.default
                                                        };
                                                    elseif v720 == "Transparency" then
                                                        u702[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v722,
                                                            Dir = v721
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u723 = 0;
                                        local u724 = nil;
                                        local u725 = nil;
                                        local u726 = nil;
                                        local u727 = nil;
                                        u724 = game:GetService("RunService").Heartbeat:Connect(function(p728) -- Line: 4189
                                            -- upvalues: u723 (ref), u703 (copy), u704 (copy), u706 (copy), u725 (ref), u700 (copy), u709 (copy), TweenService (ref), u726 (ref), u701 (copy), Anchor (copy), u727 (ref), u702 (copy), u718 (ref), u724 (ref)
                                            u723 = u723 + p728 * 60;
                                            local math_ceil_ret = math.ceil(u723);
                                            local v729 = tonumber(math_ceil_ret);
                                            local v730 = nil;

                                            for i2, v2 in pairs(u703) do
                                                if v2 <= v729 then
                                                    v730 = i2;
                                                end;
                                            end;

                                            local v731 = nil;

                                            for i2, v2 in pairs(u704) do
                                                if v2 <= v729 then
                                                    v731 = i2;
                                                end;
                                            end;

                                            local v732 = nil;

                                            for i2, v2 in pairs(u706) do
                                                if v2 <= v729 then
                                                    v732 = i2;
                                                end;
                                            end;

                                            if u725 ~= v730 then
                                                u725 = v730;
                                                local v733 = u700[v730];
                                                local v734 = u700[v730 + 1];
                                                local Type = v733.Type;
                                                local Dir = v733.Dir;
                                                local Frame = v733.Frame;

                                                if v733 then
                                                    u709.Size = v733.Value;
                                                end;

                                                if v734 then
                                                    local Value = v734.Value;
                                                    TweenService:Create(u709, TweenInfo.new((v734.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u726 ~= v731 then
                                                u726 = v731;
                                                local v735 = u701[v731];
                                                local v736 = u701[v731 + 1];
                                                local Type = v735.Type;
                                                local Dir = v735.Dir;
                                                local Frame = v735.Frame;
                                                local Default = v735.Default;

                                                if v735 then
                                                    u709.CFrame = Anchor * Default:ToObjectSpace(v735.Value);
                                                end;

                                                if v736 then
                                                    local v737 = Anchor * Default:ToObjectSpace(v736.Value);
                                                    TweenService:Create(u709, TweenInfo.new((v736.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v737
                                                    }):Play();
                                                end;
                                            end;

                                            if u727 ~= v732 then
                                                u727 = v732;
                                                local v738 = u702[v732];
                                                local v739 = u702[v732 + 1];
                                                local Type = v738.Type;
                                                local Dir = v738.Dir;
                                                local Frame = v738.Frame;

                                                if v738 then
                                                    u709.Transparency = v738.Value;
                                                end;

                                                if v739 then
                                                    local v740 = v739.Frame - Frame;
                                                    local Value = v739.Value;

                                                    if u709.Name == "wind3" and u709:IsA("Part") or u709.BrickColor == BrickColor.new("Neon orange") then
                                                        u709.Transparency = 1;
                                                    else
                                                        TweenService:Create(u709, TweenInfo.new(v740 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u718 <= v729 then
                                                u724:Disconnect();
                                                u709:Destroy();
                                            end;
                                        end);
                                        u709.Parent = workspace_Thrown;
                                        table.insert(u518, u724);
                                    end;
                                end);

                                return;
                            end;

                            if v == "Shock1" then
                                local u741 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -80) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u741 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u741.Path;
                                    local Anchor = u741.Anchor;
                                    local _ = u741.Maid;
                                    local u742 = {};
                                    local u743 = {};
                                    local u744 = {};
                                    local u745 = {};
                                    local u746 = {};
                                    local v747 = {};
                                    local u748 = {};
                                    local v749 = u741.Moon.tracks[Path.Count];
                                    local v750 = Sneeze:FindFirstChild(Path.ID);

                                    if v749 and v750 then
                                        local u751 = u520._maid:give(v750:Clone());
                                        u751.Size = Vector3.new(0, 0, 0);
                                        u751.CFrame = Anchor;

                                        if v749.Size then
                                            for _, v2 in pairs(v749.Size.frames) do
                                                table.insert(u745, v2.f);
                                                table.insert(v747, v2.f);
                                            end;
                                        end;

                                        if v749.CFrame then
                                            for _, v2 in pairs(v749.CFrame.frames) do
                                                table.insert(u746, v2.f);
                                                table.insert(v747, v2.f);
                                            end;
                                        end;

                                        if v749.Transparency then
                                            for _, v2 in pairs(v749.Transparency.frames) do
                                                table.insert(u748, v2.f);
                                                table.insert(v747, v2.f);
                                            end;
                                        end;

                                        table.sort(u745, function(p752, p753) -- Line: 4143
                                            return p752 < p753;
                                        end);
                                        table.sort(u748, function(p754, p755) -- Line: 4147
                                            return p754 < p755;
                                        end);
                                        table.sort(u746, function(p756, p757) -- Line: 4151
                                            return p756 < p757;
                                        end);
                                        table.sort(v747, function(p758, p759) -- Line: 4155
                                            return p758 < p759;
                                        end);
                                        local u760 = v747[#v747];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v761 = v749[v2];

                                            if v761 then
                                                local v762 = v2;

                                                for i2, v3 in pairs(v761.frames) do
                                                    local v763 = v3.dir or "Out";
                                                    local v764 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v762 == "Size" then
                                                        u742[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v764,
                                                            Dir = v763
                                                        };
                                                    elseif v762 == "CFrame" then
                                                        u743[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v764,
                                                            Dir = v763,
                                                            Default = v761.default
                                                        };
                                                    elseif v762 == "Transparency" then
                                                        u744[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v764,
                                                            Dir = v763
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u765 = 0;
                                        local u766 = nil;
                                        local u767 = nil;
                                        local u768 = nil;
                                        local u769 = nil;
                                        u766 = game:GetService("RunService").Heartbeat:Connect(function(p770) -- Line: 4189
                                            -- upvalues: u765 (ref), u745 (copy), u746 (copy), u748 (copy), u767 (ref), u742 (copy), u751 (copy), TweenService (ref), u768 (ref), u743 (copy), Anchor (copy), u769 (ref), u744 (copy), u760 (ref), u766 (ref)
                                            u765 = u765 + p770 * 60;
                                            local math_ceil_ret = math.ceil(u765);
                                            local v771 = tonumber(math_ceil_ret);
                                            local v772 = nil;

                                            for i2, v2 in pairs(u745) do
                                                if v2 <= v771 then
                                                    v772 = i2;
                                                end;
                                            end;

                                            local v773 = nil;

                                            for i2, v2 in pairs(u746) do
                                                if v2 <= v771 then
                                                    v773 = i2;
                                                end;
                                            end;

                                            local v774 = nil;

                                            for i2, v2 in pairs(u748) do
                                                if v2 <= v771 then
                                                    v774 = i2;
                                                end;
                                            end;

                                            if u767 ~= v772 then
                                                u767 = v772;
                                                local v775 = u742[v772];
                                                local v776 = u742[v772 + 1];
                                                local Type = v775.Type;
                                                local Dir = v775.Dir;
                                                local Frame = v775.Frame;

                                                if v775 then
                                                    u751.Size = v775.Value;
                                                end;

                                                if v776 then
                                                    local Value = v776.Value;
                                                    TweenService:Create(u751, TweenInfo.new((v776.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u768 ~= v773 then
                                                u768 = v773;
                                                local v777 = u743[v773];
                                                local v778 = u743[v773 + 1];
                                                local Type = v777.Type;
                                                local Dir = v777.Dir;
                                                local Frame = v777.Frame;
                                                local Default = v777.Default;

                                                if v777 then
                                                    u751.CFrame = Anchor * Default:ToObjectSpace(v777.Value);
                                                end;

                                                if v778 then
                                                    local v779 = Anchor * Default:ToObjectSpace(v778.Value);
                                                    TweenService:Create(u751, TweenInfo.new((v778.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v779
                                                    }):Play();
                                                end;
                                            end;

                                            if u769 ~= v774 then
                                                u769 = v774;
                                                local v780 = u744[v774];
                                                local v781 = u744[v774 + 1];
                                                local Type = v780.Type;
                                                local Dir = v780.Dir;
                                                local Frame = v780.Frame;

                                                if v780 then
                                                    u751.Transparency = v780.Value;
                                                end;

                                                if v781 then
                                                    local v782 = v781.Frame - Frame;
                                                    local Value = v781.Value;

                                                    if u751.Name == "wind3" and u751:IsA("Part") or u751.BrickColor == BrickColor.new("Neon orange") then
                                                        u751.Transparency = 1;
                                                    else
                                                        TweenService:Create(u751, TweenInfo.new(v782 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u760 <= v771 then
                                                u766:Disconnect();
                                                u751:Destroy();
                                            end;
                                        end);
                                        u751.Parent = workspace_Thrown;
                                        table.insert(u518, u766);
                                    end;
                                end);

                                return;
                            end;

                            if v == "Shockwave1" then
                                local u783 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(59, 0, -290) * CFrame.Angles(0, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u783 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u783.Path;
                                    local Anchor = u783.Anchor;
                                    local _ = u783.Maid;
                                    local u784 = {};
                                    local u785 = {};
                                    local u786 = {};
                                    local u787 = {};
                                    local u788 = {};
                                    local v789 = {};
                                    local u790 = {};
                                    local v791 = u783.Moon.tracks[Path.Count];
                                    local v792 = Sneeze:FindFirstChild(Path.ID);

                                    if v791 and v792 then
                                        local u793 = u520._maid:give(v792:Clone());
                                        u793.Size = Vector3.new(0, 0, 0);
                                        u793.CFrame = Anchor;

                                        if v791.Size then
                                            for _, v2 in pairs(v791.Size.frames) do
                                                table.insert(u787, v2.f);
                                                table.insert(v789, v2.f);
                                            end;
                                        end;

                                        if v791.CFrame then
                                            for _, v2 in pairs(v791.CFrame.frames) do
                                                table.insert(u788, v2.f);
                                                table.insert(v789, v2.f);
                                            end;
                                        end;

                                        if v791.Transparency then
                                            for _, v2 in pairs(v791.Transparency.frames) do
                                                table.insert(u790, v2.f);
                                                table.insert(v789, v2.f);
                                            end;
                                        end;

                                        table.sort(u787, function(p794, p795) -- Line: 4143
                                            return p794 < p795;
                                        end);
                                        table.sort(u790, function(p796, p797) -- Line: 4147
                                            return p796 < p797;
                                        end);
                                        table.sort(u788, function(p798, p799) -- Line: 4151
                                            return p798 < p799;
                                        end);
                                        table.sort(v789, function(p800, p801) -- Line: 4155
                                            return p800 < p801;
                                        end);
                                        local u802 = v789[#v789];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v803 = v791[v2];

                                            if v803 then
                                                local v804 = v2;

                                                for i2, v3 in pairs(v803.frames) do
                                                    local v805 = v3.dir or "Out";
                                                    local v806 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v804 == "Size" then
                                                        u784[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v806,
                                                            Dir = v805
                                                        };
                                                    elseif v804 == "CFrame" then
                                                        u785[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v806,
                                                            Dir = v805,
                                                            Default = v803.default
                                                        };
                                                    elseif v804 == "Transparency" then
                                                        u786[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v806,
                                                            Dir = v805
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u807 = 0;
                                        local u808 = nil;
                                        local u809 = nil;
                                        local u810 = nil;
                                        local u811 = nil;
                                        u808 = game:GetService("RunService").Heartbeat:Connect(function(p812) -- Line: 4189
                                            -- upvalues: u807 (ref), u787 (copy), u788 (copy), u790 (copy), u809 (ref), u784 (copy), u793 (copy), TweenService (ref), u810 (ref), u785 (copy), Anchor (copy), u811 (ref), u786 (copy), u802 (ref), u808 (ref)
                                            u807 = u807 + p812 * 60;
                                            local math_ceil_ret = math.ceil(u807);
                                            local v813 = tonumber(math_ceil_ret);
                                            local v814 = nil;

                                            for i2, v2 in pairs(u787) do
                                                if v2 <= v813 then
                                                    v814 = i2;
                                                end;
                                            end;

                                            local v815 = nil;

                                            for i2, v2 in pairs(u788) do
                                                if v2 <= v813 then
                                                    v815 = i2;
                                                end;
                                            end;

                                            local v816 = nil;

                                            for i2, v2 in pairs(u790) do
                                                if v2 <= v813 then
                                                    v816 = i2;
                                                end;
                                            end;

                                            if u809 ~= v814 then
                                                u809 = v814;
                                                local v817 = u784[v814];
                                                local v818 = u784[v814 + 1];
                                                local Type = v817.Type;
                                                local Dir = v817.Dir;
                                                local Frame = v817.Frame;

                                                if v817 then
                                                    u793.Size = v817.Value;
                                                end;

                                                if v818 then
                                                    local Value = v818.Value;
                                                    TweenService:Create(u793, TweenInfo.new((v818.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u810 ~= v815 then
                                                u810 = v815;
                                                local v819 = u785[v815];
                                                local v820 = u785[v815 + 1];
                                                local Type = v819.Type;
                                                local Dir = v819.Dir;
                                                local Frame = v819.Frame;
                                                local Default = v819.Default;

                                                if v819 then
                                                    u793.CFrame = Anchor * Default:ToObjectSpace(v819.Value);
                                                end;

                                                if v820 then
                                                    local v821 = Anchor * Default:ToObjectSpace(v820.Value);
                                                    TweenService:Create(u793, TweenInfo.new((v820.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v821
                                                    }):Play();
                                                end;
                                            end;

                                            if u811 ~= v816 then
                                                u811 = v816;
                                                local v822 = u786[v816];
                                                local v823 = u786[v816 + 1];
                                                local Type = v822.Type;
                                                local Dir = v822.Dir;
                                                local Frame = v822.Frame;

                                                if v822 then
                                                    u793.Transparency = v822.Value;
                                                end;

                                                if v823 then
                                                    local v824 = v823.Frame - Frame;
                                                    local Value = v823.Value;

                                                    if u793.Name == "wind3" and u793:IsA("Part") or u793.BrickColor == BrickColor.new("Neon orange") then
                                                        u793.Transparency = 1;
                                                    else
                                                        TweenService:Create(u793, TweenInfo.new(v824 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u802 <= v813 then
                                                u808:Disconnect();
                                                u793:Destroy();
                                            end;
                                        end);
                                        u793.Parent = workspace_Thrown;
                                        table.insert(u518, u808);
                                    end;
                                end);

                                return;
                            end;

                            if v == "Shockwave2" then
                                local u825 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(-59, 0, -290) * CFrame.Angles(0, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u825 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u825.Path;
                                    local Anchor = u825.Anchor;
                                    local _ = u825.Maid;
                                    local u826 = {};
                                    local u827 = {};
                                    local u828 = {};
                                    local u829 = {};
                                    local u830 = {};
                                    local v831 = {};
                                    local u832 = {};
                                    local v833 = u825.Moon.tracks[Path.Count];
                                    local v834 = Sneeze:FindFirstChild(Path.ID);

                                    if v833 and v834 then
                                        local u835 = u520._maid:give(v834:Clone());
                                        u835.Size = Vector3.new(0, 0, 0);
                                        u835.CFrame = Anchor;

                                        if v833.Size then
                                            for _, v2 in pairs(v833.Size.frames) do
                                                table.insert(u829, v2.f);
                                                table.insert(v831, v2.f);
                                            end;
                                        end;

                                        if v833.CFrame then
                                            for _, v2 in pairs(v833.CFrame.frames) do
                                                table.insert(u830, v2.f);
                                                table.insert(v831, v2.f);
                                            end;
                                        end;

                                        if v833.Transparency then
                                            for _, v2 in pairs(v833.Transparency.frames) do
                                                table.insert(u832, v2.f);
                                                table.insert(v831, v2.f);
                                            end;
                                        end;

                                        table.sort(u829, function(p836, p837) -- Line: 4143
                                            return p836 < p837;
                                        end);
                                        table.sort(u832, function(p838, p839) -- Line: 4147
                                            return p838 < p839;
                                        end);
                                        table.sort(u830, function(p840, p841) -- Line: 4151
                                            return p840 < p841;
                                        end);
                                        table.sort(v831, function(p842, p843) -- Line: 4155
                                            return p842 < p843;
                                        end);
                                        local u844 = v831[#v831];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v845 = v833[v2];

                                            if v845 then
                                                local v846 = v2;

                                                for i2, v3 in pairs(v845.frames) do
                                                    local v847 = v3.dir or "Out";
                                                    local v848 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v846 == "Size" then
                                                        u826[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v848,
                                                            Dir = v847
                                                        };
                                                    elseif v846 == "CFrame" then
                                                        u827[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v848,
                                                            Dir = v847,
                                                            Default = v845.default
                                                        };
                                                    elseif v846 == "Transparency" then
                                                        u828[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v848,
                                                            Dir = v847
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u849 = 0;
                                        local u850 = nil;
                                        local u851 = nil;
                                        local u852 = nil;
                                        local u853 = nil;
                                        u850 = game:GetService("RunService").Heartbeat:Connect(function(p854) -- Line: 4189
                                            -- upvalues: u849 (ref), u829 (copy), u830 (copy), u832 (copy), u851 (ref), u826 (copy), u835 (copy), TweenService (ref), u852 (ref), u827 (copy), Anchor (copy), u853 (ref), u828 (copy), u844 (ref), u850 (ref)
                                            u849 = u849 + p854 * 60;
                                            local math_ceil_ret = math.ceil(u849);
                                            local v855 = tonumber(math_ceil_ret);
                                            local v856 = nil;

                                            for i2, v2 in pairs(u829) do
                                                if v2 <= v855 then
                                                    v856 = i2;
                                                end;
                                            end;

                                            local v857 = nil;

                                            for i2, v2 in pairs(u830) do
                                                if v2 <= v855 then
                                                    v857 = i2;
                                                end;
                                            end;

                                            local v858 = nil;

                                            for i2, v2 in pairs(u832) do
                                                if v2 <= v855 then
                                                    v858 = i2;
                                                end;
                                            end;

                                            if u851 ~= v856 then
                                                u851 = v856;
                                                local v859 = u826[v856];
                                                local v860 = u826[v856 + 1];
                                                local Type = v859.Type;
                                                local Dir = v859.Dir;
                                                local Frame = v859.Frame;

                                                if v859 then
                                                    u835.Size = v859.Value;
                                                end;

                                                if v860 then
                                                    local Value = v860.Value;
                                                    TweenService:Create(u835, TweenInfo.new((v860.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u852 ~= v857 then
                                                u852 = v857;
                                                local v861 = u827[v857];
                                                local v862 = u827[v857 + 1];
                                                local Type = v861.Type;
                                                local Dir = v861.Dir;
                                                local Frame = v861.Frame;
                                                local Default = v861.Default;

                                                if v861 then
                                                    u835.CFrame = Anchor * Default:ToObjectSpace(v861.Value);
                                                end;

                                                if v862 then
                                                    local v863 = Anchor * Default:ToObjectSpace(v862.Value);
                                                    TweenService:Create(u835, TweenInfo.new((v862.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v863
                                                    }):Play();
                                                end;
                                            end;

                                            if u853 ~= v858 then
                                                u853 = v858;
                                                local v864 = u828[v858];
                                                local v865 = u828[v858 + 1];
                                                local Type = v864.Type;
                                                local Dir = v864.Dir;
                                                local Frame = v864.Frame;

                                                if v864 then
                                                    u835.Transparency = v864.Value;
                                                end;

                                                if v865 then
                                                    local v866 = v865.Frame - Frame;
                                                    local Value = v865.Value;

                                                    if u835.Name == "wind3" and u835:IsA("Part") or u835.BrickColor == BrickColor.new("Neon orange") then
                                                        u835.Transparency = 1;
                                                    else
                                                        TweenService:Create(u835, TweenInfo.new(v866 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u844 <= v855 then
                                                u850:Disconnect();
                                                u835:Destroy();
                                            end;
                                        end);
                                        u835.Parent = workspace_Thrown;
                                        table.insert(u518, u850);
                                    end;
                                end);

                                return;
                            end;

                            if v == "Wave" then
                                local u867 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -25) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u867 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u867.Path;
                                    local Anchor = u867.Anchor;
                                    local _ = u867.Maid;
                                    local u868 = {};
                                    local u869 = {};
                                    local u870 = {};
                                    local u871 = {};
                                    local u872 = {};
                                    local v873 = {};
                                    local u874 = {};
                                    local v875 = u867.Moon.tracks[Path.Count];
                                    local v876 = Sneeze:FindFirstChild(Path.ID);

                                    if v875 and v876 then
                                        local u877 = u520._maid:give(v876:Clone());
                                        u877.Size = Vector3.new(0, 0, 0);
                                        u877.CFrame = Anchor;

                                        if v875.Size then
                                            for _, v2 in pairs(v875.Size.frames) do
                                                table.insert(u871, v2.f);
                                                table.insert(v873, v2.f);
                                            end;
                                        end;

                                        if v875.CFrame then
                                            for _, v2 in pairs(v875.CFrame.frames) do
                                                table.insert(u872, v2.f);
                                                table.insert(v873, v2.f);
                                            end;
                                        end;

                                        if v875.Transparency then
                                            for _, v2 in pairs(v875.Transparency.frames) do
                                                table.insert(u874, v2.f);
                                                table.insert(v873, v2.f);
                                            end;
                                        end;

                                        table.sort(u871, function(p878, p879) -- Line: 4143
                                            return p878 < p879;
                                        end);
                                        table.sort(u874, function(p880, p881) -- Line: 4147
                                            return p880 < p881;
                                        end);
                                        table.sort(u872, function(p882, p883) -- Line: 4151
                                            return p882 < p883;
                                        end);
                                        table.sort(v873, function(p884, p885) -- Line: 4155
                                            return p884 < p885;
                                        end);
                                        local u886 = v873[#v873];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v887 = v875[v2];

                                            if v887 then
                                                local v888 = v2;

                                                for i2, v3 in pairs(v887.frames) do
                                                    local v889 = v3.dir or "Out";
                                                    local v890 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v888 == "Size" then
                                                        u868[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v890,
                                                            Dir = v889
                                                        };
                                                    elseif v888 == "CFrame" then
                                                        u869[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v890,
                                                            Dir = v889,
                                                            Default = v887.default
                                                        };
                                                    elseif v888 == "Transparency" then
                                                        u870[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v890,
                                                            Dir = v889
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u891 = 0;
                                        local u892 = nil;
                                        local u893 = nil;
                                        local u894 = nil;
                                        local u895 = nil;
                                        u892 = game:GetService("RunService").Heartbeat:Connect(function(p896) -- Line: 4189
                                            -- upvalues: u891 (ref), u871 (copy), u872 (copy), u874 (copy), u893 (ref), u868 (copy), u877 (copy), TweenService (ref), u894 (ref), u869 (copy), Anchor (copy), u895 (ref), u870 (copy), u886 (ref), u892 (ref)
                                            u891 = u891 + p896 * 60;
                                            local math_ceil_ret = math.ceil(u891);
                                            local v897 = tonumber(math_ceil_ret);
                                            local v898 = nil;

                                            for i2, v2 in pairs(u871) do
                                                if v2 <= v897 then
                                                    v898 = i2;
                                                end;
                                            end;

                                            local v899 = nil;

                                            for i2, v2 in pairs(u872) do
                                                if v2 <= v897 then
                                                    v899 = i2;
                                                end;
                                            end;

                                            local v900 = nil;

                                            for i2, v2 in pairs(u874) do
                                                if v2 <= v897 then
                                                    v900 = i2;
                                                end;
                                            end;

                                            if u893 ~= v898 then
                                                u893 = v898;
                                                local v901 = u868[v898];
                                                local v902 = u868[v898 + 1];
                                                local Type = v901.Type;
                                                local Dir = v901.Dir;
                                                local Frame = v901.Frame;

                                                if v901 then
                                                    u877.Size = v901.Value;
                                                end;

                                                if v902 then
                                                    local Value = v902.Value;
                                                    TweenService:Create(u877, TweenInfo.new((v902.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u894 ~= v899 then
                                                u894 = v899;
                                                local v903 = u869[v899];
                                                local v904 = u869[v899 + 1];
                                                local Type = v903.Type;
                                                local Dir = v903.Dir;
                                                local Frame = v903.Frame;
                                                local Default = v903.Default;

                                                if v903 then
                                                    u877.CFrame = Anchor * Default:ToObjectSpace(v903.Value);
                                                end;

                                                if v904 then
                                                    local v905 = Anchor * Default:ToObjectSpace(v904.Value);
                                                    TweenService:Create(u877, TweenInfo.new((v904.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v905
                                                    }):Play();
                                                end;
                                            end;

                                            if u895 ~= v900 then
                                                u895 = v900;
                                                local v906 = u870[v900];
                                                local v907 = u870[v900 + 1];
                                                local Type = v906.Type;
                                                local Dir = v906.Dir;
                                                local Frame = v906.Frame;

                                                if v906 then
                                                    u877.Transparency = v906.Value;
                                                end;

                                                if v907 then
                                                    local v908 = v907.Frame - Frame;
                                                    local Value = v907.Value;

                                                    if u877.Name == "wind3" and u877:IsA("Part") or u877.BrickColor == BrickColor.new("Neon orange") then
                                                        u877.Transparency = 1;
                                                    else
                                                        TweenService:Create(u877, TweenInfo.new(v908 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u886 <= v897 then
                                                u892:Disconnect();
                                                u877:Destroy();
                                            end;
                                        end);
                                        u877.Parent = workspace_Thrown;
                                        table.insert(u518, u892);
                                    end;
                                end);

                                return;
                            end;

                            if v == "light" then
                                local u909 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -25) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u909 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u909.Path;
                                    local Anchor = u909.Anchor;
                                    local _ = u909.Maid;
                                    local u910 = {};
                                    local u911 = {};
                                    local u912 = {};
                                    local u913 = {};
                                    local u914 = {};
                                    local v915 = {};
                                    local u916 = {};
                                    local v917 = u909.Moon.tracks[Path.Count];
                                    local v918 = Sneeze:FindFirstChild(Path.ID);

                                    if v917 and v918 then
                                        local u919 = u520._maid:give(v918:Clone());
                                        u919.Size = Vector3.new(0, 0, 0);
                                        u919.CFrame = Anchor;

                                        if v917.Size then
                                            for _, v2 in pairs(v917.Size.frames) do
                                                table.insert(u913, v2.f);
                                                table.insert(v915, v2.f);
                                            end;
                                        end;

                                        if v917.CFrame then
                                            for _, v2 in pairs(v917.CFrame.frames) do
                                                table.insert(u914, v2.f);
                                                table.insert(v915, v2.f);
                                            end;
                                        end;

                                        if v917.Transparency then
                                            for _, v2 in pairs(v917.Transparency.frames) do
                                                table.insert(u916, v2.f);
                                                table.insert(v915, v2.f);
                                            end;
                                        end;

                                        table.sort(u913, function(p920, p921) -- Line: 4143
                                            return p920 < p921;
                                        end);
                                        table.sort(u916, function(p922, p923) -- Line: 4147
                                            return p922 < p923;
                                        end);
                                        table.sort(u914, function(p924, p925) -- Line: 4151
                                            return p924 < p925;
                                        end);
                                        table.sort(v915, function(p926, p927) -- Line: 4155
                                            return p926 < p927;
                                        end);
                                        local u928 = v915[#v915];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v929 = v917[v2];

                                            if v929 then
                                                local v930 = v2;

                                                for i2, v3 in pairs(v929.frames) do
                                                    local v931 = v3.dir or "Out";
                                                    local v932 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v930 == "Size" then
                                                        u910[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v932,
                                                            Dir = v931
                                                        };
                                                    elseif v930 == "CFrame" then
                                                        u911[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v932,
                                                            Dir = v931,
                                                            Default = v929.default
                                                        };
                                                    elseif v930 == "Transparency" then
                                                        u912[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v932,
                                                            Dir = v931
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u933 = 0;
                                        local u934 = nil;
                                        local u935 = nil;
                                        local u936 = nil;
                                        local u937 = nil;
                                        u934 = game:GetService("RunService").Heartbeat:Connect(function(p938) -- Line: 4189
                                            -- upvalues: u933 (ref), u913 (copy), u914 (copy), u916 (copy), u935 (ref), u910 (copy), u919 (copy), TweenService (ref), u936 (ref), u911 (copy), Anchor (copy), u937 (ref), u912 (copy), u928 (ref), u934 (ref)
                                            u933 = u933 + p938 * 60;
                                            local math_ceil_ret = math.ceil(u933);
                                            local v939 = tonumber(math_ceil_ret);
                                            local v940 = nil;

                                            for i2, v2 in pairs(u913) do
                                                if v2 <= v939 then
                                                    v940 = i2;
                                                end;
                                            end;

                                            local v941 = nil;

                                            for i2, v2 in pairs(u914) do
                                                if v2 <= v939 then
                                                    v941 = i2;
                                                end;
                                            end;

                                            local v942 = nil;

                                            for i2, v2 in pairs(u916) do
                                                if v2 <= v939 then
                                                    v942 = i2;
                                                end;
                                            end;

                                            if u935 ~= v940 then
                                                u935 = v940;
                                                local v943 = u910[v940];
                                                local v944 = u910[v940 + 1];
                                                local Type = v943.Type;
                                                local Dir = v943.Dir;
                                                local Frame = v943.Frame;

                                                if v943 then
                                                    u919.Size = v943.Value;
                                                end;

                                                if v944 then
                                                    local Value = v944.Value;
                                                    TweenService:Create(u919, TweenInfo.new((v944.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u936 ~= v941 then
                                                u936 = v941;
                                                local v945 = u911[v941];
                                                local v946 = u911[v941 + 1];
                                                local Type = v945.Type;
                                                local Dir = v945.Dir;
                                                local Frame = v945.Frame;
                                                local Default = v945.Default;

                                                if v945 then
                                                    u919.CFrame = Anchor * Default:ToObjectSpace(v945.Value);
                                                end;

                                                if v946 then
                                                    local v947 = Anchor * Default:ToObjectSpace(v946.Value);
                                                    TweenService:Create(u919, TweenInfo.new((v946.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v947
                                                    }):Play();
                                                end;
                                            end;

                                            if u937 ~= v942 then
                                                u937 = v942;
                                                local v948 = u912[v942];
                                                local v949 = u912[v942 + 1];
                                                local Type = v948.Type;
                                                local Dir = v948.Dir;
                                                local Frame = v948.Frame;

                                                if v948 then
                                                    u919.Transparency = v948.Value;
                                                end;

                                                if v949 then
                                                    local v950 = v949.Frame - Frame;
                                                    local Value = v949.Value;

                                                    if u919.Name == "wind3" and u919:IsA("Part") or u919.BrickColor == BrickColor.new("Neon orange") then
                                                        u919.Transparency = 1;
                                                    else
                                                        TweenService:Create(u919, TweenInfo.new(v950 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u928 <= v939 then
                                                u934:Disconnect();
                                                u919:Destroy();
                                            end;
                                        end);
                                        u919.Parent = workspace_Thrown;
                                        table.insert(u518, u934);
                                    end;
                                end);

                                return;
                            end;

                            if v == "wind" then
                                local u951 = {
                                    Path = {
                                        Count = i,
                                        ID = v
                                    },
                                    Moon = SEEEEData,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                    Maid = u520._maid,
                                    vfx = u519
                                };
                                task.spawn(function() -- Line: 4096
                                    -- upvalues: u951 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                    local Path = u951.Path;
                                    local Anchor = u951.Anchor;
                                    local _ = u951.Maid;
                                    local u952 = {};
                                    local u953 = {};
                                    local u954 = {};
                                    local u955 = {};
                                    local u956 = {};
                                    local v957 = {};
                                    local u958 = {};
                                    local v959 = u951.Moon.tracks[Path.Count];
                                    local v960 = Sneeze:FindFirstChild(Path.ID);

                                    if v959 and v960 then
                                        local u961 = u520._maid:give(v960:Clone());
                                        u961.Size = Vector3.new(0, 0, 0);
                                        u961.CFrame = Anchor;

                                        if v959.Size then
                                            for _, v2 in pairs(v959.Size.frames) do
                                                table.insert(u955, v2.f);
                                                table.insert(v957, v2.f);
                                            end;
                                        end;

                                        if v959.CFrame then
                                            for _, v2 in pairs(v959.CFrame.frames) do
                                                table.insert(u956, v2.f);
                                                table.insert(v957, v2.f);
                                            end;
                                        end;

                                        if v959.Transparency then
                                            for _, v2 in pairs(v959.Transparency.frames) do
                                                table.insert(u958, v2.f);
                                                table.insert(v957, v2.f);
                                            end;
                                        end;

                                        table.sort(u955, function(p962, p963) -- Line: 4143
                                            return p962 < p963;
                                        end);
                                        table.sort(u958, function(p964, p965) -- Line: 4147
                                            return p964 < p965;
                                        end);
                                        table.sort(u956, function(p966, p967) -- Line: 4151
                                            return p966 < p967;
                                        end);
                                        table.sort(v957, function(p968, p969) -- Line: 4155
                                            return p968 < p969;
                                        end);
                                        local u970 = v957[#v957];

                                        for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                            local v971 = v959[v2];

                                            if v971 then
                                                local v972 = v2;

                                                for i2, v3 in pairs(v971.frames) do
                                                    local v973 = v3.dir or "Out";
                                                    local v974 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                    if v972 == "Size" then
                                                        u952[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v974,
                                                            Dir = v973
                                                        };
                                                    elseif v972 == "CFrame" then
                                                        u953[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v974,
                                                            Dir = v973,
                                                            Default = v971.default
                                                        };
                                                    elseif v972 == "Transparency" then
                                                        u954[i2] = {
                                                            Frame = v3.f,
                                                            Value = v3.v,
                                                            Type = v974,
                                                            Dir = v973
                                                        };
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local u975 = 0;
                                        local u976 = nil;
                                        local u977 = nil;
                                        local u978 = nil;
                                        local u979 = nil;
                                        u976 = game:GetService("RunService").Heartbeat:Connect(function(p980) -- Line: 4189
                                            -- upvalues: u975 (ref), u955 (copy), u956 (copy), u958 (copy), u977 (ref), u952 (copy), u961 (copy), TweenService (ref), u978 (ref), u953 (copy), Anchor (copy), u979 (ref), u954 (copy), u970 (ref), u976 (ref)
                                            u975 = u975 + p980 * 60;
                                            local math_ceil_ret = math.ceil(u975);
                                            local v981 = tonumber(math_ceil_ret);
                                            local v982 = nil;

                                            for i2, v2 in pairs(u955) do
                                                if v2 <= v981 then
                                                    v982 = i2;
                                                end;
                                            end;

                                            local v983 = nil;

                                            for i2, v2 in pairs(u956) do
                                                if v2 <= v981 then
                                                    v983 = i2;
                                                end;
                                            end;

                                            local v984 = nil;

                                            for i2, v2 in pairs(u958) do
                                                if v2 <= v981 then
                                                    v984 = i2;
                                                end;
                                            end;

                                            if u977 ~= v982 then
                                                u977 = v982;
                                                local v985 = u952[v982];
                                                local v986 = u952[v982 + 1];
                                                local Type = v985.Type;
                                                local Dir = v985.Dir;
                                                local Frame = v985.Frame;

                                                if v985 then
                                                    u961.Size = v985.Value;
                                                end;

                                                if v986 then
                                                    local Value = v986.Value;
                                                    TweenService:Create(u961, TweenInfo.new((v986.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Size = Value
                                                    }):Play();
                                                end;
                                            end;

                                            if u978 ~= v983 then
                                                u978 = v983;
                                                local v987 = u953[v983];
                                                local v988 = u953[v983 + 1];
                                                local Type = v987.Type;
                                                local Dir = v987.Dir;
                                                local Frame = v987.Frame;
                                                local Default = v987.Default;

                                                if v987 then
                                                    u961.CFrame = Anchor * Default:ToObjectSpace(v987.Value);
                                                end;

                                                if v988 then
                                                    local v989 = Anchor * Default:ToObjectSpace(v988.Value);
                                                    TweenService:Create(u961, TweenInfo.new((v988.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        CFrame = v989
                                                    }):Play();
                                                end;
                                            end;

                                            if u979 ~= v984 then
                                                u979 = v984;
                                                local v990 = u954[v984];
                                                local v991 = u954[v984 + 1];
                                                local Type = v990.Type;
                                                local Dir = v990.Dir;
                                                local Frame = v990.Frame;

                                                if v990 then
                                                    u961.Transparency = v990.Value;
                                                end;

                                                if v991 then
                                                    local v992 = v991.Frame - Frame;
                                                    local Value = v991.Value;

                                                    if u961.Name == "wind3" and u961:IsA("Part") or u961.BrickColor == BrickColor.new("Neon orange") then
                                                        u961.Transparency = 1;
                                                    else
                                                        TweenService:Create(u961, TweenInfo.new(v992 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Transparency = Value
                                                        }):Play();
                                                    end;
                                                end;
                                            end;

                                            if u970 <= v981 then
                                                u976:Disconnect();
                                                u961:Destroy();
                                            end;
                                        end);
                                        u961.Parent = workspace_Thrown;
                                        table.insert(u518, u976);
                                    end;
                                end);

                                return;
                            end;

                            if v ~= "wind2" then
                                if v == "wind3" then
                                    local u993 = {
                                        Path = {
                                            Count = i,
                                            ID = v
                                        },
                                        Moon = SEEEEData,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -25) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                        Maid = u520._maid,
                                        vfx = u519
                                    };
                                    task.spawn(function() -- Line: 4096
                                        -- upvalues: u993 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                        local Path = u993.Path;
                                        local Anchor = u993.Anchor;
                                        local _ = u993.Maid;
                                        local u994 = {};
                                        local u995 = {};
                                        local u996 = {};
                                        local u997 = {};
                                        local u998 = {};
                                        local v999 = {};
                                        local u1000 = {};
                                        local v1001 = u993.Moon.tracks[Path.Count];
                                        local v1002 = Sneeze:FindFirstChild(Path.ID);

                                        if v1001 and v1002 then
                                            local u1003 = u520._maid:give(v1002:Clone());
                                            u1003.Size = Vector3.new(0, 0, 0);
                                            u1003.CFrame = Anchor;

                                            if v1001.Size then
                                                for _, v2 in pairs(v1001.Size.frames) do
                                                    table.insert(u997, v2.f);
                                                    table.insert(v999, v2.f);
                                                end;
                                            end;

                                            if v1001.CFrame then
                                                for _, v2 in pairs(v1001.CFrame.frames) do
                                                    table.insert(u998, v2.f);
                                                    table.insert(v999, v2.f);
                                                end;
                                            end;

                                            if v1001.Transparency then
                                                for _, v2 in pairs(v1001.Transparency.frames) do
                                                    table.insert(u1000, v2.f);
                                                    table.insert(v999, v2.f);
                                                end;
                                            end;

                                            table.sort(u997, function(p1004, p1005) -- Line: 4143
                                                return p1004 < p1005;
                                            end);
                                            table.sort(u1000, function(p1006, p1007) -- Line: 4147
                                                return p1006 < p1007;
                                            end);
                                            table.sort(u998, function(p1008, p1009) -- Line: 4151
                                                return p1008 < p1009;
                                            end);
                                            table.sort(v999, function(p1010, p1011) -- Line: 4155
                                                return p1010 < p1011;
                                            end);
                                            local u1012 = v999[#v999];

                                            for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                                local v1013 = v1001[v2];

                                                if v1013 then
                                                    local v1014 = v2;

                                                    for i2, v3 in pairs(v1013.frames) do
                                                        local v1015 = v3.dir or "Out";
                                                        local v1016 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                        if v1014 == "Size" then
                                                            u994[i2] = {
                                                                Frame = v3.f,
                                                                Value = v3.v,
                                                                Type = v1016,
                                                                Dir = v1015
                                                            };
                                                        elseif v1014 == "CFrame" then
                                                            u995[i2] = {
                                                                Frame = v3.f,
                                                                Value = v3.v,
                                                                Type = v1016,
                                                                Dir = v1015,
                                                                Default = v1013.default
                                                            };
                                                        elseif v1014 == "Transparency" then
                                                            u996[i2] = {
                                                                Frame = v3.f,
                                                                Value = v3.v,
                                                                Type = v1016,
                                                                Dir = v1015
                                                            };
                                                        end;
                                                    end;
                                                end;
                                            end;

                                            local u1017 = 0;
                                            local u1018 = nil;
                                            local u1019 = nil;
                                            local u1020 = nil;
                                            local u1021 = nil;
                                            u1018 = game:GetService("RunService").Heartbeat:Connect(function(p1022) -- Line: 4189
                                                -- upvalues: u1017 (ref), u997 (copy), u998 (copy), u1000 (copy), u1019 (ref), u994 (copy), u1003 (copy), TweenService (ref), u1020 (ref), u995 (copy), Anchor (copy), u1021 (ref), u996 (copy), u1012 (ref), u1018 (ref)
                                                u1017 = u1017 + p1022 * 60;
                                                local math_ceil_ret = math.ceil(u1017);
                                                local v1023 = tonumber(math_ceil_ret);
                                                local v1024 = nil;

                                                for i2, v2 in pairs(u997) do
                                                    if v2 <= v1023 then
                                                        v1024 = i2;
                                                    end;
                                                end;

                                                local v1025 = nil;

                                                for i2, v2 in pairs(u998) do
                                                    if v2 <= v1023 then
                                                        v1025 = i2;
                                                    end;
                                                end;

                                                local v1026 = nil;

                                                for i2, v2 in pairs(u1000) do
                                                    if v2 <= v1023 then
                                                        v1026 = i2;
                                                    end;
                                                end;

                                                if u1019 ~= v1024 then
                                                    u1019 = v1024;
                                                    local v1027 = u994[v1024];
                                                    local v1028 = u994[v1024 + 1];
                                                    local Type = v1027.Type;
                                                    local Dir = v1027.Dir;
                                                    local Frame = v1027.Frame;

                                                    if v1027 then
                                                        u1003.Size = v1027.Value;
                                                    end;

                                                    if v1028 then
                                                        local Value = v1028.Value;
                                                        TweenService:Create(u1003, TweenInfo.new((v1028.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            Size = Value
                                                        }):Play();
                                                    end;
                                                end;

                                                if u1020 ~= v1025 then
                                                    u1020 = v1025;
                                                    local v1029 = u995[v1025];
                                                    local v1030 = u995[v1025 + 1];
                                                    local Type = v1029.Type;
                                                    local Dir = v1029.Dir;
                                                    local Frame = v1029.Frame;
                                                    local Default = v1029.Default;

                                                    if v1029 then
                                                        u1003.CFrame = Anchor * Default:ToObjectSpace(v1029.Value);
                                                    end;

                                                    if v1030 then
                                                        local v1031 = Anchor * Default:ToObjectSpace(v1030.Value);
                                                        TweenService:Create(u1003, TweenInfo.new((v1030.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                            CFrame = v1031
                                                        }):Play();
                                                    end;
                                                end;

                                                if u1021 ~= v1026 then
                                                    u1021 = v1026;
                                                    local v1032 = u996[v1026];
                                                    local v1033 = u996[v1026 + 1];
                                                    local Type = v1032.Type;
                                                    local Dir = v1032.Dir;
                                                    local Frame = v1032.Frame;

                                                    if v1032 then
                                                        u1003.Transparency = v1032.Value;
                                                    end;

                                                    if v1033 then
                                                        local v1034 = v1033.Frame - Frame;
                                                        local Value = v1033.Value;

                                                        if u1003.Name == "wind3" and u1003:IsA("Part") or u1003.BrickColor == BrickColor.new("Neon orange") then
                                                            u1003.Transparency = 1;
                                                        else
                                                            TweenService:Create(u1003, TweenInfo.new(v1034 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                                Transparency = Value
                                                            }):Play();
                                                        end;
                                                    end;
                                                end;

                                                if u1012 <= v1023 then
                                                    u1018:Disconnect();
                                                    u1003:Destroy();
                                                end;
                                            end);
                                            u1003.Parent = workspace_Thrown;
                                            table.insert(u518, u1018);
                                        end;
                                    end);
                                end;

                                return;
                            end;

                            local u1035 = {
                                Path = {
                                    Count = i,
                                    ID = v
                                },
                                Moon = SEEEEData,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -15) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                                Maid = u520._maid,
                                vfx = u519
                            };
                            task.spawn(function() -- Line: 4096
                                -- upvalues: u1035 (copy), Sneeze (ref), u520 (ref), u529 (ref), TweenService (ref), workspace_Thrown (ref), u518 (ref)
                                local Path = u1035.Path;
                                local Anchor = u1035.Anchor;
                                local _ = u1035.Maid;
                                local u1036 = {};
                                local u1037 = {};
                                local u1038 = {};
                                local u1039 = {};
                                local u1040 = {};
                                local v1041 = {};
                                local u1042 = {};
                                local v1043 = u1035.Moon.tracks[Path.Count];
                                local v1044 = Sneeze:FindFirstChild(Path.ID);

                                if v1043 and v1044 then
                                    local u1045 = u520._maid:give(v1044:Clone());
                                    u1045.Size = Vector3.new(0, 0, 0);
                                    u1045.CFrame = Anchor;

                                    if v1043.Size then
                                        for _, v2 in pairs(v1043.Size.frames) do
                                            table.insert(u1039, v2.f);
                                            table.insert(v1041, v2.f);
                                        end;
                                    end;

                                    if v1043.CFrame then
                                        for _, v2 in pairs(v1043.CFrame.frames) do
                                            table.insert(u1040, v2.f);
                                            table.insert(v1041, v2.f);
                                        end;
                                    end;

                                    if v1043.Transparency then
                                        for _, v2 in pairs(v1043.Transparency.frames) do
                                            table.insert(u1042, v2.f);
                                            table.insert(v1041, v2.f);
                                        end;
                                    end;

                                    table.sort(u1039, function(p1046, p1047) -- Line: 4143
                                        return p1046 < p1047;
                                    end);
                                    table.sort(u1042, function(p1048, p1049) -- Line: 4147
                                        return p1048 < p1049;
                                    end);
                                    table.sort(u1040, function(p1050, p1051) -- Line: 4151
                                        return p1050 < p1051;
                                    end);
                                    table.sort(v1041, function(p1052, p1053) -- Line: 4155
                                        return p1052 < p1053;
                                    end);
                                    local u1054 = v1041[#v1041];

                                    for _, v2 in pairs({ "Size", "CFrame", "Transparency" }) do
                                        local v1055 = v1043[v2];

                                        if v1055 then
                                            local v1056 = v2;

                                            for i2, v3 in pairs(v1055.frames) do
                                                local v1057 = v3.dir or "Out";
                                                local v1058 = (not v3.ease or v3.ease == "Constant") and "Linear" or (u529[v3.ease] or v3.ease);

                                                if v1056 == "Size" then
                                                    u1036[i2] = {
                                                        Frame = v3.f,
                                                        Value = v3.v,
                                                        Type = v1058,
                                                        Dir = v1057
                                                    };
                                                elseif v1056 == "CFrame" then
                                                    u1037[i2] = {
                                                        Frame = v3.f,
                                                        Value = v3.v,
                                                        Type = v1058,
                                                        Dir = v1057,
                                                        Default = v1055.default
                                                    };
                                                elseif v1056 == "Transparency" then
                                                    u1038[i2] = {
                                                        Frame = v3.f,
                                                        Value = v3.v,
                                                        Type = v1058,
                                                        Dir = v1057
                                                    };
                                                end;
                                            end;
                                        end;
                                    end;

                                    local u1059 = 0;
                                    local u1060 = nil;
                                    local u1061 = nil;
                                    local u1062 = nil;
                                    local u1063 = nil;
                                    u1060 = game:GetService("RunService").Heartbeat:Connect(function(p1064) -- Line: 4189
                                        -- upvalues: u1059 (ref), u1039 (copy), u1040 (copy), u1042 (copy), u1061 (ref), u1036 (copy), u1045 (copy), TweenService (ref), u1062 (ref), u1037 (copy), Anchor (copy), u1063 (ref), u1038 (copy), u1054 (ref), u1060 (ref)
                                        u1059 = u1059 + p1064 * 60;
                                        local math_ceil_ret = math.ceil(u1059);
                                        local v1065 = tonumber(math_ceil_ret);
                                        local v1066 = nil;

                                        for i2, v2 in pairs(u1039) do
                                            if v2 <= v1065 then
                                                v1066 = i2;
                                            end;
                                        end;

                                        local v1067 = nil;

                                        for i2, v2 in pairs(u1040) do
                                            if v2 <= v1065 then
                                                v1067 = i2;
                                            end;
                                        end;

                                        local v1068 = nil;

                                        for i2, v2 in pairs(u1042) do
                                            if v2 <= v1065 then
                                                v1068 = i2;
                                            end;
                                        end;

                                        if u1061 ~= v1066 then
                                            u1061 = v1066;
                                            local v1069 = u1036[v1066];
                                            local v1070 = u1036[v1066 + 1];
                                            local Type = v1069.Type;
                                            local Dir = v1069.Dir;
                                            local Frame = v1069.Frame;

                                            if v1069 then
                                                u1045.Size = v1069.Value;
                                            end;

                                            if v1070 then
                                                local Value = v1070.Value;
                                                TweenService:Create(u1045, TweenInfo.new((v1070.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                    Size = Value
                                                }):Play();
                                            end;
                                        end;

                                        if u1062 ~= v1067 then
                                            u1062 = v1067;
                                            local v1071 = u1037[v1067];
                                            local v1072 = u1037[v1067 + 1];
                                            local Type = v1071.Type;
                                            local Dir = v1071.Dir;
                                            local Frame = v1071.Frame;
                                            local Default = v1071.Default;

                                            if v1071 then
                                                u1045.CFrame = Anchor * Default:ToObjectSpace(v1071.Value);
                                            end;

                                            if v1072 then
                                                local v1073 = Anchor * Default:ToObjectSpace(v1072.Value);
                                                TweenService:Create(u1045, TweenInfo.new((v1072.Frame - Frame) * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                    CFrame = v1073
                                                }):Play();
                                            end;
                                        end;

                                        if u1063 ~= v1068 then
                                            u1063 = v1068;
                                            local v1074 = u1038[v1068];
                                            local v1075 = u1038[v1068 + 1];
                                            local Type = v1074.Type;
                                            local Dir = v1074.Dir;
                                            local Frame = v1074.Frame;

                                            if v1074 then
                                                u1045.Transparency = v1074.Value;
                                            end;

                                            if v1075 then
                                                local v1076 = v1075.Frame - Frame;
                                                local Value = v1075.Value;

                                                if u1045.Name == "wind3" and u1045:IsA("Part") or u1045.BrickColor == BrickColor.new("Neon orange") then
                                                    u1045.Transparency = 1;
                                                else
                                                    TweenService:Create(u1045, TweenInfo.new(v1076 * 0.0167, Enum.EasingStyle[Type], Enum.EasingDirection[Dir]), {
                                                        Transparency = Value
                                                    }):Play();
                                                end;
                                            end;
                                        end;

                                        if u1054 <= v1065 then
                                            u1060:Disconnect();
                                            u1045:Destroy();
                                        end;
                                    end);
                                    u1045.Parent = workspace_Thrown;
                                    table.insert(u518, u1060);
                                end;
                            end);
                        end);
                    end;
                end)();
                local v1077 = QuickFX({
                    FX = u519.mainaja,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 30) * CFrame.Angles(0, 0, 1.9198621771937625)
                });
                v1077:ScaleTo(2);

                for _, child in pairs(v1077.PrimaryPart:GetChildren()) do
                    if child.Name == "main1" and child:IsA("Part") then
                        TweenService:Create(child.imwind, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            CFrame = child.CFrame * CFrame.new(0, 0, -400)
                        }):Play();
                    end;
                end;

                for _, descendant in pairs(v1077:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Exponential), {
                            TextureSpeed = 0.3
                        }):Play();
                        PlayTween(descendant, {
                            Time = 1,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 1);
                    end;
                end;

                local v1078 = QuickFX({
                    FX = u519.LastImpact,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -385) * CFrame.Angles(0, 3.141592653589793, 0)
                });
                Able({
                    On = true,
                    FX = v1078
                });
                local v1079 = QuickFX({
                    FX = u519.Bro,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -275) * CFrame.Angles(0, 0, 0)
                });

                for _, descendant in pairs(v1079:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Exponential), {
                            TextureSpeed = 0.3
                        }):Play();
                        PlayTween(descendant, {
                            Time = 3,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 3);
                    end;
                end;

                local v1080 = QuickFX({
                    FX = u519.BigWIND,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 3.141592653589793, 0)
                });

                for _, descendant in pairs(v1080:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.TimeScale = 0;
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                            TimeScale = 2
                        }):Play();
                    end;
                end;

                PlayAttachment((QuickFX({
                    FX = u519.FulImpact,
                    Maid = u520._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -155) * CFrame.Angles(0, 3.141592653589793, 0)
                })));
                task_wait(0.5);

                for _, descendant in pairs(v1080:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(5, Enum.EasingStyle.Exponential), {
                            TextureSpeed = 0.3
                        }):Play();
                        PlayTween(descendant, {
                            Time = 2,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 2);
                    end;
                end;

                Able({
                    On = false,
                    FX = v1078
                });

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 4414
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local cs = Shared.cs;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            Railgun = function(u1081, p1082, p1083, p1084) -- Line: 4435, Name: Railgun
                -- upvalues: emulateEnvironment (copy), Shared (copy), Able (copy), PlayAttachment (copy), cs (copy), PlayMesh (copy), QuickFX (copy), LifeScale (copy), CONTINUE (copy)
                local char = u1081.char;
                local _ = u1081.id;
                local PrimaryPart = char.PrimaryPart;
                local Railgun = game.ReplicatedStorage.Resources.Railgun;
                local u1085, u1086 = emulateEnvironment(Railgun, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                local Railgun2 = u1081.Railgun;
                local VfxUtils = require(game.ReplicatedStorage.VfxUtils);
                local v1087;

                if u1081.Fire or u1081.Fire2 then
                    v1087 = nil;
                else
                    v1087 = g_QuickWeldNew({
                        FX = u1085.Charge,
                        Maid = u1086._maid,
                        P = Railgun2.PrimaryPart,
                        C0 = CFrame.new(0, 0, -11)
                    });
                    v1087:AddTag(char.Name .. "rg");
                    Able({
                        On = true,
                        FX = v1087
                    });
                    task_wait(0.2);
                    PlayAttachment((g_QuickWeldNew({
                        FX = u1085.Pre,
                        Maid = u1086._maid,
                        P = Railgun2.PrimaryPart,
                        C0 = CFrame.new(0, 0, -10) * CFrame.Angles(0, 0, 0)
                    })));
                    task_wait(0.2);
                end;

                if not (u1081.Fire or u1081.Fire2) then
                    return;
                end;

                local v1088 = u1081.Fire and (v1087 or cs:GetTagged(char.Name .. "rg")[1]);

                if v1088 then
                    v1088:RemoveTag(char.Name .. "rg");
                    Able({
                        On = false,
                        FX = v1088
                    });
                end;

                if u1081.Fire then
                    PlayAttachment((g_QuickWeldNew({
                        FX = u1085.Pre2,
                        Maid = u1086._maid,
                        P = Railgun2.PrimaryPart,
                        C0 = CFrame.new(0, 0, -10) * CFrame.Angles(0, 0, 0)
                    })));
                    local v1089 = g_QuickWeldNew({
                        FX = u1085.Full,
                        Maid = u1086._maid,
                        P = Railgun2.PrimaryPart,
                        C0 = CFrame.new(0, 0, -10)
                    });
                    Able({
                        On = true,
                        FX = v1089
                    });
                    task_wait(0.45);
                    Able({
                        On = false,
                        FX = v1089
                    });
                    task_wait(0.05);
                    local v1090 = g_QuickWeldNew({
                        FX = u1085.Pre3,
                        Maid = u1086._maid,
                        P = Railgun2.PrimaryPart,
                        C0 = CFrame.new(0, 0, -10) * CFrame.Angles(0, 0, 0)
                    });
                    Able({
                        On = true,
                        FX = v1090
                    });
                    task_wait(0.07);
                    Able({
                        On = false,
                        FX = v1090
                    });
                    task_wait(0.1);
                    local _, v1091, _ = Railgun2.PrimaryPart.CFrame:ToOrientation();
                    local v1092 = CFrame.new(Railgun2.PrimaryPart.Position) * CFrame.Angles(0, v1091, 0) * CFrame.Angles(0, 1.5707963267948966, -1.5707963267948966);
                    local v1093 = u1085.BallGl:Clone();
                    v1093:ScaleTo(1.5);
                    PlayMesh({
                        Rider = PrimaryPart,
                        Model = v1093,
                        EndT = v1093.Start.Transparency,
                        Anchor = v1092 * v1093.Start:GetAttribute("Offset"),
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
                    });

                    for _, child in pairs(u1085.BallsPhase1:GetChildren()) do
                        local v1094 = child:Clone();
                        v1094:ScaleTo(1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v1094,
                            EndT = v1094.Start.Transparency,
                            Anchor = v1092 * v1094.Start:GetAttribute("Offset") * CFrame.new(0, 0, -1.6),
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Elastic)
                        });
                    end;

                    task_wait(0.034999999999999996);
                end;

                if u1081.Fire2 then
                    local _, v1095, _ = Railgun2.PrimaryPart.CFrame:ToOrientation();
                    local v1096 = CFrame.new(Railgun2.PrimaryPart.Position) * CFrame.Angles(0, v1095, 0) * CFrame.Angles(0, 1.5707963267948966, -1.5707963267948966);
                    local u1097 = {
                        FireProjectile = u1086._maid:give(Railgun.DragonZ.FireProjectile:Clone()),
                        StartSlashs = u1086._maid:give(Railgun.DragonZ.StartSlashs:Clone()),
                        Meshs = u1086._maid:give(Railgun.DragonZ.Meshs:Clone())
                    };
                    local u1098 = v1096 * CFrame.new(0, -35, 0) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966);
                    task.spawn(function() -- Line: 4546
                        -- upvalues: u1081 (copy), u1085 (copy), TweenService (copy), PlayMesh (ref), PrimaryPart (copy), task_wait (copy), QuickFX (ref), u1086 (copy), Railgun (copy), Shared (ref), PlayAttachment (ref)
                        local v1099 = u1081.CFrame * CFrame.new(
                            -0.473449707,
                            1.59979248,
                            4.14627075,
                            -6.03595218e-9,
                            -0.0190692842,
                            -0.999818206,
                            -1,
                            -5.41814629e-8,
                            7.07043935e-9,
                            -5.43064402e-8,
                            0.999818206,
                            -0.0190692842
                        );

                        for _, child in pairs(u1085.AnotherPhase:GetChildren()) do
                            local v1100 = child:Clone();

                            if child.Name == "Ring" then
                                TweenService:Create(v1100.Start, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                    Color = Color3.fromRGB(213, 115, 61)
                                }):Play();
                            end;

                            v1100:ScaleTo(1);
                            PlayMesh({
                                Rider = PrimaryPart,
                                Model = v1100,
                                EndT = v1100.Start.Transparency,
                                Anchor = v1099 * v1100.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                Info = TweenInfo.new(0.1, Enum.EasingStyle.Linear)
                            });
                        end;

                        task_wait(0.016);

                        for _, child in pairs(u1085.BallsPhase2:GetChildren()) do
                            local v1101 = child:Clone();
                            v1101:ScaleTo(1);
                            PlayMesh({
                                Rider = PrimaryPart,
                                Model = v1101,
                                EndT = v1101.Start.Transparency,
                                Anchor = v1099 * v1101.Start:GetAttribute("Offset") * CFrame.new(0, 0, -1.6),
                                Info = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
                            });
                        end;

                        task_wait(0.016);

                        for _, child in pairs(u1085.BallsPhase3:GetChildren()) do
                            local v1102 = child:Clone();
                            v1102:ScaleTo(1);
                            PlayMesh({
                                Rider = PrimaryPart,
                                Model = v1102,
                                EndT = v1102.Start.Transparency,
                                Anchor = v1099 * v1102.Start:GetAttribute("Offset") * CFrame.new(0, 0, -1.6),
                                Info = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
                            });
                        end;

                        task_wait(0.002);
                        local v1103 = u1085.BallGl2:Clone();

                        for _, v in pairs({ v1103.End, v1103.Start }) do
                            local Highlight = Instance.new("Highlight");
                            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                            Highlight.FillTransparency = 1;
                            Highlight.FillColor = Color3.fromRGB(255, 0, 0);
                            Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
                            Highlight.OutlineTransparency = 1;
                            Highlight.Parent = v;
                        end;

                        v1103:ScaleTo(1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v1103,
                            EndT = v1103.Start.Transparency,
                            Anchor = v1099 * v1103.Start:GetAttribute("Offset"),
                            Info = TweenInfo.new(0.05, Enum.EasingStyle.Quad)
                        });
                        local v1104 = QuickFX({
                            FX = u1085.Impact,
                            Maid = u1086._maid,
                            Anchor = v1099 * Railgun.Impact.IMPACT:GetAttribute("Offset")
                        });
                        Shared.RidePin(v1104, PrimaryPart, 3, true);
                        PlayAttachment(v1104);
                        task_wait(0.002);

                        for _, child in pairs(u1085.AnotherPhase2:GetChildren()) do
                            local v1105 = child:Clone();
                            v1105:ScaleTo(1);

                            if child.Name == "Ring" then
                                PlayMesh({
                                    Rider = PrimaryPart,
                                    Model = v1105,
                                    EndT = v1105.Start.Transparency,
                                    Anchor = v1099 * v1105.Start:GetAttribute("Offset") * CFrame.new(0, 0, -1.6),
                                    Info = TweenInfo.new(0.045, Enum.EasingStyle.Linear)
                                });
                            else
                                PlayMesh({
                                    Rider = PrimaryPart,
                                    Model = v1105,
                                    EndT = v1105.Start.Transparency,
                                    Anchor = v1099 * v1105.Start:GetAttribute("Offset") * CFrame.new(0, 0, -1.6),
                                    Info = TweenInfo.new(0.06, Enum.EasingStyle.Linear)
                                });
                                TweenService:Create(v1105.Start, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                    Color = Color3.fromRGB(213, 115, 61)
                                }):Play();
                            end;
                        end;

                        local v1106 = u1085.Wind:Clone();
                        v1106:ScaleTo(1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v1106,
                            Anchor = v1099 * v1106.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                        });
                        task_wait(0.002);

                        for _, child in pairs(u1085.BallsPhase4:GetChildren()) do
                            local v1107 = child:Clone();
                            v1107:ScaleTo(1);
                            PlayMesh({
                                Rider = PrimaryPart,
                                Model = v1107,
                                EndT = v1107.Start.Transparency,
                                Anchor = v1099 * v1107.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                Info = TweenInfo.new(0.045, Enum.EasingStyle.Linear)
                            });
                        end;

                        task_wait(0.002);
                        local v1108 = u1085.WW:Clone();
                        v1108:ScaleTo(1);
                        PlayMesh({
                            EndT = 0,
                            Rider = PrimaryPart,
                            Model = v1108,
                            Anchor = v1099 * v1108.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(0.055, Enum.EasingStyle.Linear)
                        });
                        task_wait(0.002);
                        local v1109 = u1085.wind2:Clone();
                        v1109:ScaleTo(1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v1109,
                            Anchor = v1099 * v1109.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                        });
                    end);
                    (function(p1110, p1111) -- Line: 4650, Name: FireProjectile
                        -- upvalues: u1081 (copy), workspace_Thrown (copy), VfxUtils (copy), Railgun2 (copy), u1098 (copy), LifeScale (ref), Shared (ref), PrimaryPart (copy), task_wait (copy), u1097 (copy)
                        local u1112 = 0;
                        local u1113 = 0;
                        local CFrame_new_ret = CFrame.new();
                        local u1114 = nil;
                        task.delay(0.3, function() -- Line: 4656
                            -- upvalues: u1114 (ref)
                            u1114 = true;
                        end);
                        local u1115 = p1111[p1110];
                        local u1116 = u1081.CFrame * CFrame.new(0, 1, -3).Position;
                        u1115.Parent = workspace_Thrown;
                        u1115.Size = Vector3.new(0, 4, 4);
                        game.Debris:AddItem(u1115, 1.5);
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local v1117, v1118 = Destruction.RidePart(u1116);
                        local u1119;

                        if v1117 and v1118 then
                            u1119 = Instance.new("CFrameValue");
                            u1119.Value = u1115.CFrame;
                            game.Debris:AddItem(u1119, 1.6);
                            Destruction.RideFollow(u1115, u1119, v1117, v1118:Inverse(), 1.5);
                        else
                            u1119 = nil;
                        end;

                        local Beams1 = u1115:FindFirstChild("Beams1");
                        local u1120;

                        if Beams1 then
                            u1120 = Beams1:FindFirstChild("Att0-1");
                        else
                            u1120 = Beams1;
                        end;

                        local u1121;

                        if Beams1 then
                            u1121 = Beams1:FindFirstChild("Att1-1");
                        else
                            u1121 = Beams1;
                        end;

                        local Beams2 = u1115:FindFirstChild("Beams2");
                        local u1122 = {};

                        if Beams2 then
                            for i = 1, 6 do
                                local v1123 = Beams2:FindFirstChild((tostring(i)));
                                local v1124;

                                if v1123 then
                                    local v1125 = v1123:FindFirstChild("Att0-1");
                                    local v1126 = v1123:FindFirstChild("Att1-1");

                                    if v1125 and v1126 then
                                        table.insert(u1122, {
                                            Att0 = v1125,
                                            Att1 = v1126
                                        });
                                        v1124 = i;
                                    else
                                        v1124 = i;
                                    end;
                                else
                                    v1124 = i;
                                end;
                            end;
                        end;

                        local Trails = u1115:FindFirstChild("Trails");
                        local v1127 = {};

                        if Trails then
                            for i = 1, 4 do
                                local v1128 = Trails:FindFirstChild((tostring(i)));
                                local v1129;

                                if v1128 then
                                    local v1130 = v1128:FindFirstChild("Att0-1");
                                    local v1131 = v1128:FindFirstChild("Att1-1");

                                    if v1130 and v1131 then
                                        table.insert(v1127, {
                                            Att0 = v1130,
                                            Att1 = v1131
                                        });
                                        v1129 = i;
                                    else
                                        v1129 = i;
                                    end;
                                else
                                    v1129 = i;
                                end;
                            end;
                        end;

                        local u1132 = 0;
                        local dmg = u1081.dmg;
                        local v1133 = u1081.CFrame * CFrame.new(0, 1, -1600).Position;
                        local Unit = (v1133 - u1116).Unit;
                        local math_min_ret = math.min((v1133 - u1116).Magnitude, dmg);
                        VfxUtils.BeamPlay(u1115.Beams1, 0, 0, 0.05);
                        VfxUtils.BeamPlay(u1115.Beams2, 0, 0, 0.5);
                        VfxUtils.TrailEnabled(u1115, 1);
                        VfxUtils.ParticleEnabled(u1115, 0.1);

                        if Trails then
                            local Trails2 = u1115.Trails;
                            Trails2.Position = Vector3.new(-math_min_ret / 10, 0, 0);
                            task.delay(0.1, function() -- Line: 4731
                                -- upvalues: Trails2 (copy), math_min_ret (copy)
                                Trails2.Position = Vector3.new(math_min_ret / 2, 0, 0);
                            end);

                            for _, v in ipairs(v1127) do
                                v.Att0.Position = Vector3.new(-4, 4, 0);
                                v.Att1.Position = Vector3.new(4, 4, 0);
                            end;
                        end;

                        for _, descendant in ipairs(u1115.Things:GetDescendants()) do
                            if descendant:IsA("Attachment") then
                                descendant.Position = Vector3.new(-math_min_ret / 10, 0, 0);
                                task.delay(0.05, function() -- Line: 4744
                                    -- upvalues: descendant (copy), math_min_ret (copy)
                                    descendant.Position = Vector3.new(math_min_ret / 2, 0, 0);
                                end);
                            end;
                        end;

                        task.spawn(function() -- Line: 4750, Name: UpdateProjectile
                            -- upvalues: u1114 (ref), u1132 (ref), math_min_ret (copy), u1115 (copy), u1116 (copy), Unit (copy), u1119 (ref), u1112 (ref), CFrame_new_ret (ref), Beams1 (copy), u1120 (copy), u1121 (copy), u1122 (copy), VfxUtils (ref)
                            while not u1114 do
                                u1132 = u1132 + 120;
                                u1132 = math.min(u1132, math_min_ret);
                                u1115.Size = Vector3.new(u1132, u1115.Size.Y, u1115.Size.Z);
                                local v1134 = u1116 + Unit * (u1132 / 2);
                                local v1135 = CFrame.new(v1134, v1134 + Unit) * CFrame.new(0, 0, -1.25) * CFrame.Angles(0, 1.5707963267948966, 0);

                                if u1119 then
                                    u1119.Value = v1135;
                                else
                                    u1115.CFrame = v1135;
                                end;

                                local v1136 = u1132 / 2;
                                local v1137 = u1115.Size.Y / 2;
                                local _ = u1115.Size.Z / 2;
                                u1112 = v1136;
                                CFrame_new_ret = u1115.CFrame;

                                if Beams1 and (u1120 and u1121) then
                                    u1120.Position = Vector3.new(-v1136, 0, 0);
                                    u1121.Position = Vector3.new(v1136, 0, 0);
                                end;

                                for _, v in ipairs(u1122) do
                                    v.Att0.Position = Vector3.new(-v1136, v1137, 0);
                                    v.Att1.Position = Vector3.new(v1136, v1137, 0);
                                end;

                                VfxUtils.Tween(u1115, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                    Size = Vector3.new(u1115.Size.X, 0, 0)
                                });
                                task.delay(0.6, function() -- Line: 4786
                                    -- upvalues: VfxUtils (ref), u1115 (ref)
                                    VfxUtils.Tween(u1115, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    });
                                end);
                                task.wait(0.05);
                            end;
                        end);
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map };
                        local v1138 = game.Workspace:Raycast(Railgun2.PrimaryPart.CFrame.Position, Railgun2.PrimaryPart.CFrame.UpVector * -1000, RaycastParams_new_ret);

                        if v1138 then
                            CFrame_new_ret = CFrame.new(v1138.Position);
                            local u1139 = {};
                            local PrimaryPart2 = Railgun2.PrimaryPart;

                            local function StartEffects(p1140, p1141, p1142, p1143) -- Line: 4807
                                -- upvalues: u1098 (ref), workspace_Thrown (ref), VfxUtils (ref), Railgun2 (ref), PrimaryPart2 (copy)
                                local u1144 = p1143[p1142];
                                u1144:PivotTo(u1098 * CFrame.new(0, 1, -8) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                u1144.Parent = workspace_Thrown;
                                VfxUtils.BeamPlay(u1144, 0, 0.02, 0.02);
                                task.spawn(function() -- Line: 4813
                                    -- upvalues: u1144 (copy)
                                    for _, v in ipairs({ 0.5, 0.55, 0.65, 0.7, 0.75, 0.8, 0.85, 0.9, 0.95, 1, 1.05, 1.1, 1.15, 1.2, 1.25, 1.3, 1.35, 1.4, 1.45, 1.5, 1.55, 1.6, 1.65, 1.7, 1.75, 1.8, 1.85, 1.9, 1.95, 2, 2.05, 2.1, 2.15, 2.2, 2.25, 2.3, 2.35, 2.4, 2.45, 2.5 }) do
                                        u1144:ScaleTo(v);
                                        task.wait(0.005);
                                    end;
                                end);
                                local v1145 = {
                                    CFrame = u1144.Slashs.CFrame * CFrame.Angles(0, math.random(-180, 180), 0)
                                };
                                VfxUtils.Tween(u1144.Slashs, TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), v1145);
                                task.delay(0.1, function() -- Line: 4830
                                    -- upvalues: u1144 (copy)
                                    u1144:Destroy();
                                end);
                                local RaycastParams_new_ret2 = RaycastParams.new();
                                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                                RaycastParams_new_ret2.FilterDescendantsInstances = { Railgun2 };

                                local function IsOnGround() -- Line: 4838
                                    -- upvalues: PrimaryPart2 (ref), RaycastParams_new_ret2 (copy)
                                    local v1146 = workspace:Raycast(PrimaryPart2.Position, Vector3.new(0, -5, 0), RaycastParams_new_ret2);

                                    return v1146 and (v1146.Position - PrimaryPart2.Position).Magnitude <= 5 and true or false;
                                end;

                                local v1147 = workspace:Raycast(PrimaryPart2.Position, Vector3.new(0, -5, 0), RaycastParams_new_ret2);

                                if v1147 and (v1147.Position - PrimaryPart2.Position).Magnitude <= 5 and true or false then
                                end;
                            end;

                            local function Explosion(p1148, p1149, p1150, p1151) -- Line: 4858
                                -- upvalues: workspace_Thrown (ref), LifeScale (ref), VfxUtils (ref), CFrame_new_ret (ref), u1139 (copy), u1113 (ref), Railgun2 (ref)
                                local v1152 = p1151[p1148];
                                v1152.Parent = workspace_Thrown;
                                LifeScale({
                                    Scale = 1,
                                    FX = v1152
                                });
                                VfxUtils.ParticleEmit(v1152, 0);
                                v1152.Position = CFrame_new_ret * Vector3.new(0, 0, 0);
                                table.insert(u1139, v1152);
                                game.Debris:AddItem(v1152, 2);
                                u1113 = v1152;
                                local RaycastParams_new_ret2 = RaycastParams.new();
                                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                                RaycastParams_new_ret2.FilterDescendantsInstances = { Railgun2 };

                                local function _(p1153, p1154) -- Line: 4873
                                    -- upvalues: RaycastParams_new_ret2 (copy)
                                    local v1155 = workspace:Raycast(p1153.Position, Vector3.new(0, 1000, 0), RaycastParams_new_ret2);
                                    local v1156 = workspace:Raycast(p1153.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret2);

                                    return v1155 and v1155.Distance <= p1154 and true or (v1156 and v1156.Distance <= p1154 and true or false);
                                end;

                                local v1157 = workspace:Raycast(v1152.Position, Vector3.new(0, 1000, 0), RaycastParams_new_ret2);
                                local v1158 = workspace:Raycast(v1152.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret2);

                                if not (v1157 and v1157.Distance <= 10 or v1158 and v1158.Distance <= 10) then
                                    return v1152;
                                end;

                                for i = 1, 6 do
                                    local u1159 = p1151[p1150]:Clone();
                                    local Position = v1152.Position;
                                    local math_random_ret = math.random(-55, 55);
                                    u1159.Position = Position + Vector3.new(math_random_ret, 1, math.random(-55, 55));
                                    u1159.Parent = workspace;
                                    VfxUtils.ParticleEmit(u1159, 0);
                                    task.delay(3.5, function() -- Line: 4894
                                        -- upvalues: u1159 (copy)
                                        u1159:Destroy();
                                    end);
                                    local _ = i;
                                end;

                                return v1152;
                            end;

                            local function Meshes(p1160, p1161, p1162, p1163) -- Line: 4902
                                -- upvalues: CFrame_new_ret (ref), Shared (ref), PrimaryPart (ref), VfxUtils (ref), Railgun2 (ref)
                                for i = 1, 9 do
                                    local u1164 = p1163[p1160]:Clone();
                                    u1164:PivotTo(CFrame_new_ret * CFrame.new(0, math.random(-65, 65), math.random(-65, 65)));
                                    u1164:ScaleTo(i / 2 * 8);
                                    u1164.Parent = workspace;
                                    Shared.RidePin(u1164, PrimaryPart, 1.6, true);
                                    VfxUtils.Tween(u1164.PrimaryPart, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        Size = Vector3.new(0, 0, 0),
                                        Transparency = 1
                                    });
                                    VfxUtils.Tween(u1164.In, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        Size = Vector3.new(0, 0, 0)
                                    });
                                    task.delay(1.5, function() -- Line: 4920
                                        -- upvalues: u1164 (copy)
                                        u1164:Destroy();
                                    end);
                                    local _ = i;
                                end;

                                local RaycastParams_new_ret2 = RaycastParams.new();
                                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                                RaycastParams_new_ret2.FilterDescendantsInstances = { Railgun2 };

                                local function _(p1165, p1166) -- Line: 4929
                                    -- upvalues: RaycastParams_new_ret2 (copy)
                                    local v1167 = workspace:Raycast(p1165.Position, Vector3.new(0, 1000, 0), RaycastParams_new_ret2);
                                    local v1168 = workspace:Raycast(p1165.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret2);

                                    return v1167 and v1167.Distance <= p1166 and true or (v1168 and v1168.Distance <= p1166 and true or false);
                                end;

                                local PrimaryPart3 = Railgun2.PrimaryPart;
                                local v1169 = workspace:Raycast(PrimaryPart3.Position, Vector3.new(0, 1000, 0), RaycastParams_new_ret2);
                                local v1170 = workspace:Raycast(PrimaryPart3.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret2);

                                if not (v1169 and v1169.Distance <= 8 or v1170 and v1170.Distance <= 8) then
                                    return;
                                end;

                                local u1171 = p1163[p1161];
                                u1171:ScaleTo(1);
                                u1171.Parent = workspace;
                                u1171:PivotTo(CFrame_new_ret * CFrame.new(0, 10, 0));
                                Shared.RideTween(u1171.Start, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                    Transparency = 1,
                                    Size = u1171.End.Size,
                                    CFrame = u1171.End.CFrame
                                }, PrimaryPart);
                                local u1172 = p1163[p1162];
                                u1172:ScaleTo(1.5);
                                u1172.Parent = workspace;
                                u1172:PivotTo(CFrame_new_ret * CFrame.new(0, 5, 0));
                                Shared.RideTween(u1172.Start, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                    Transparency = 1,
                                    Size = u1172.End.Size,
                                    CFrame = u1172.End.CFrame
                                }, PrimaryPart);
                                task.delay(1, function() -- Line: 4967
                                    -- upvalues: u1171 (copy), u1172 (copy)
                                    u1171:Destroy();
                                    u1172:Destroy();
                                end);
                            end;

                            task_wait(0.04);
                            StartEffects("Start", "StartSmokes", "StartSlashs", u1097);
                            Meshes("ExplosionMesh", "Things", "Things1", u1097.Meshs);
                        end;

                        return u1115;
                    end)("FireProjectile", u1097);

                    return CONTINUE;
                end;
            end,

            Weboom = function(u1173, p1174, p1175, p1176) -- Line: 4992, Name: Weboom
                -- upvalues: emulateEnvironment (copy), Shared (copy), PlayAttachment (copy), QuickFX (copy), rnum (copy), PlayMesh (copy), CONTINUE (copy)
                local char = u1173.char;
                local id = u1173.id;
                local _ = char.PrimaryPart;
                local v1177 = {};
                local u1178, u1179 = emulateEnvironment(game.ReplicatedStorage.Resources.Weboom, v1177, 10);
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local Robot = u1173.Robot;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        break;
                    end;
                end;

                local v1180 = u1178.erm:Clone();
                local v1181 = Shared.g_QuickWeldNew({
                    FX = v1180,
                    P = char.Torso,
                    C0 = CFrame.Angles(1.5707963267948966, 0, 0),
                    Maid = u1179._maid
                });

                if not u1173.finisher then
                    PlayAttachment(v1181);
                end;

                local function u1193() -- Line: 5037
                    -- upvalues: u1193 (ref), Robot (copy), TweenService (copy), u1173 (copy), QuickFX (ref), u1178 (copy), u1179 (copy), PlayAttachment (ref), rnum (ref), PlayMesh (ref), Random_new_ret (copy), task_wait (copy), Shared (ref)
                    u1193 = function() -- Line: 5038
                    end;

                    Robot.RootPart.Anchored = true;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v1182, v1183 = Destruction.RidePart(Robot.RootPart.Position);
                    local v1184 = Robot.RootPart.CFrame * CFrame.new(0, 4, 4);

                    if v1182 and v1183 then
                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = Robot.RootPart.CFrame;
                        game.Debris:AddItem(CFrameValue, 1.5);
                        TweenService:Create(CFrameValue, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            Value = v1184
                        }):Play();
                        Destruction.RideFollow(Robot.RootPart, CFrameValue, v1182, v1183:Inverse(), 0.65);
                    else
                        TweenService:Create(Robot.RootPart, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            CFrame = v1184
                        }):Play();
                    end;

                    if not u1173.finisher then
                        shared.sfx({
                            SoundId = "rbxassetid://122828951168365",
                            Volume = 5,
                            Parent = Robot.RootPart
                        }):Play();
                    end;

                    task.delay(0.2, function() -- Line: 5062
                        -- upvalues: u1173 (ref), Robot (ref)
                        if u1173.finisher then
                            shared.sfx({
                                Volume = 5,
                                SoundId = ({ "rbxassetid://100715205212731", "rbxassetid://124611418186232", "rbxassetid://108308302183441" })[u1173.finisher],
                                Parent = Robot.RootPart
                            }):Play();
                        end;
                    end);
                    task.delay(0.3, function() -- Line: 5072
                        -- upvalues: QuickFX (ref), u1178 (ref), u1179 (ref), Robot (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref), Random_new_ret (ref), task_wait (ref), Shared (ref)
                        local u1185 = QuickFX({
                            FX = u1178.explo,
                            Maid = u1179._maid,
                            Anchor = Robot.RootPart.Bone.WorldCFrame
                        });
                        task.spawn(function() -- Line: 5076
                            -- upvalues: u1185 (copy), PlayAttachment (ref), Robot (ref), u1178 (ref), rnum (ref), PlayMesh (ref), Random_new_ret (ref), task_wait (ref), Shared (ref)
                            local v1186 = tick();
                            u1185:ScaleTo(0.7);
                            PlayAttachment(u1185);
                            task.delay(0.1, function() -- Line: 5080
                                -- upvalues: Robot (ref)
                                for _, descendant in pairs(Robot:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        descendant.Transparency = 1;
                                    elseif descendant:IsA("Trail") then
                                        descendant:Destroy();
                                    elseif descendant:IsA("ParticleEmitter") then
                                        descendant:Destroy();
                                    end;
                                end;
                            end);
                            task.delay(0.1, function() -- Line: 5092
                                -- upvalues: u1178 (ref), rnum (ref), PlayMesh (ref), Robot (ref), Random_new_ret (ref), task_wait (ref)
                                for i = 1, 3 do
                                    local v1187 = u1178.WindTime:Clone();
                                    v1187:ScaleTo(rnum(0.8, 1) * 1.5);
                                    local v1188 = {
                                        T = 0.85,
                                        Rider = Robot.RootPart,
                                        Model = v1187
                                    };
                                    local v1189 = Robot.RootPart.Bone.WorldCFrame * CFrame.new(0, Random_new_ret:NextNumber(0, 0.5), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v1190 = Random_new_ret:NextNumber(-15, 15);
                                    local math_rad_ret = math.rad(v1190);
                                    local v1191 = Random_new_ret:NextNumber(0, 360, 0);
                                    local math_rad_ret2 = math.rad(v1191);
                                    local v1192 = Random_new_ret:NextNumber(-15, 15);
                                    v1188.Anchor = v1189 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1192)));
                                    v1188.Info = TweenInfo.new(Random_new_ret:NextNumber(0.9, 1.62), Enum.EasingStyle.Exponential);
                                    PlayMesh(v1188);
                                    task_wait(0.1);
                                    local _ = i;
                                end;
                            end);

                            while tick() - v1186 < 0.3 do
                                u1185:SetPrimaryPartCFrame(Robot.RootPart.Bone.WorldCFrame);
                                task.wait();
                            end;

                            Shared.RidePin(u1185, Robot.RootPart, 2.5, true);
                        end);
                    end);
                end;

                local AttributeChangedSignal = Robot:GetAttributeChangedSignal("explode");
                table.insert(v1177, AttributeChangedSignal:Connect(u1193));

                if Robot:GetAttribute("explode") then
                    u1193();
                end;

                return CONTINUE;
            end,

            WhirlwindDrop = function(p1194, p1195, p1196, p1197) -- Line: 5127, Name: WhirlwindDrop
                -- upvalues: emulateEnvironment (copy), Shared (copy), smartEmit (copy), ray (copy), CONTINUE (copy)
                local char = p1194.char;
                local id = p1194.id;
                local PrimaryPart = char.PrimaryPart;
                local u1198 = {};
                local WhirlwindDrop = game.ReplicatedStorage.Resources.WhirlwindDrop;
                local u1199, _ = emulateEnvironment(WhirlwindDrop, u1198, 10);
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local _ = task.wait;
                local u1200 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u1200 = v;
                        break;
                    end;
                end;

                if u1200 and u1200.IsPlaying then
                    table.insert(u1198, char.Humanoid.AnimationPlayed:Connect(function(p1201) -- Line: 5152
                        -- upvalues: u1200 (ref)
                        if p1201.Animation.AnimationId == "rbxassetid://17857880283" then
                            u1200 = p1201;
                        end;
                    end));
                    local workspace_Thrown = workspace.Thrown;

                    local function WindBeam(p1202, p1203, p1204, u1205) -- Line: 5160
                        -- upvalues: WhirlwindDrop (copy), u1198 (copy), char (copy), workspace_Thrown (copy), Shared (ref), TweenService (copy)
                        local u1206 = WhirlwindDrop.SpinBeam:Clone();
                        table.insert(u1198, u1206);
                        u1206:ScaleTo(Random.new():NextNumber(p1202, p1203));
                        local v1207 = Random.new():NextNumber(0, 360);
                        local CFrame2 = char.HumanoidRootPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v1208 = Random.new():NextNumber(-5, 10);
                        local math_rad_ret = math.rad(v1208);
                        local math_rad_ret2 = math.rad(v1207);
                        local v1209 = Random.new():NextNumber(-5, 10);
                        u1206:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1209))));
                        u1206.Parent = workspace_Thrown;
                        Shared.RidePin(u1206, char.HumanoidRootPart, 0.4);
                        task.delay(0.37 * u1205, function() -- Line: 5167
                            -- upvalues: u1206 (copy)
                            u1206:Destroy();
                        end);

                        for _, descendant in pairs(u1206.PrimaryPart:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                local Width0 = descendant.Width0;
                                local Width1 = descendant.Width1;
                                descendant.Width0 = 0;
                                descendant.Width1 = 0;
                                TweenService:Create(descendant, TweenInfo.new(0.03 * u1205, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Brightness = p1204
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(0.25 * u1205, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Width1 = Width1,
                                    Width0 = Width0
                                }):Play();
                                task.delay(0.031, function() -- Line: 5180
                                    -- upvalues: TweenService (ref), descendant (copy), u1205 (copy)
                                    TweenService:Create(descendant, TweenInfo.new(0.3 * u1205, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Brightness = 0,
                                        TextureSpeed = -1.5
                                    }):Play();
                                end);
                            end;
                        end;
                    end;

                    local function TrailEffect() -- Line: 5188
                        -- upvalues: WhirlwindDrop (copy), u1198 (copy), char (copy)
                        task.spawn(function() -- Line: 5189
                            -- upvalues: WhirlwindDrop (ref), u1198 (ref), char (ref)
                            local u1210 = WhirlwindDrop.CharFX.WindTrail:Clone();
                            table.insert(u1198, u1210);
                            task.delay(1.5, function() -- Line: 5192
                                -- upvalues: u1210 (copy)
                                u1210:Destroy();
                            end);
                            local v1211 = Random.new():NextNumber(3, -3);
                            local v1212 = Random.new():NextNumber(1.75, -1.75);
                            local Random_new_ret = Random.new();
                            u1210.Position = Vector3.new(v1211, v1212, Random_new_ret:NextNumber(3, -3));
                            u1210.Parent = char.Torso;

                            if require(game.ReplicatedStorage.Destruction).RidePart(char.Torso.Position) then
                                for _, descendant in u1210:GetDescendants() do
                                    if descendant:IsA("Trail") and (descendant.MaxLength == 0 or descendant.MaxLength > 3) then
                                        descendant.MaxLength = 3;
                                    end;
                                end;
                            end;

                            task.wait(0.3);

                            for _, descendant in pairs(u1210:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end);
                    end;

                    task.delay(0.135, function() -- Line: 5215
                        -- upvalues: WhirlwindDrop (copy), u1198 (copy), char (copy), u1200 (ref)
                        for i = 1, 6 do
                            task.spawn(function() -- Line: 5189
                                -- upvalues: WhirlwindDrop (ref), u1198 (ref), char (ref)
                                local u1213 = WhirlwindDrop.CharFX.WindTrail:Clone();
                                table.insert(u1198, u1213);
                                task.delay(1.5, function() -- Line: 5192
                                    -- upvalues: u1213 (copy)
                                    u1213:Destroy();
                                end);
                                local v1214 = Random.new():NextNumber(3, -3);
                                local v1215 = Random.new():NextNumber(1.75, -1.75);
                                local Random_new_ret = Random.new();
                                u1213.Position = Vector3.new(v1214, v1215, Random_new_ret:NextNumber(3, -3));
                                u1213.Parent = char.Torso;

                                if require(game.ReplicatedStorage.Destruction).RidePart(char.Torso.Position) then
                                    for _, descendant in u1213:GetDescendants() do
                                        if descendant:IsA("Trail") and (descendant.MaxLength == 0 or descendant.MaxLength > 3) then
                                            descendant.MaxLength = 3;
                                        end;
                                    end;
                                end;

                                task.wait(0.3);

                                for _, descendant in pairs(u1213:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);

                            if not (u1200 and u1200.IsPlaying) then
                                return;
                            end;

                            task.wait(0.08);
                            local _ = i;
                        end;
                    end);
                    local u1216 = WhirlwindDrop.CharFX.Spin:Clone();
                    table.insert(u1198, u1216);
                    task.delay(0.4, function() -- Line: 5226
                        -- upvalues: u1200 (ref), u1216 (copy), char (copy)
                        if not (u1200 and u1200.IsPlaying) then
                            return;
                        end;

                        u1216.Parent = char.Torso;
                        task.wait(1);
                        u1216:Destroy();
                    end);
                    task.delay(0.35, function() -- Line: 5235
                        -- upvalues: u1200 (ref), WindBeam (copy)
                        if not (u1200 and u1200.IsPlaying) then
                            return;
                        end;

                        for i = 1, 3 do
                            WindBeam(0.35, 0.65, 1.25, 1);

                            if not (u1200 and u1200.IsPlaying) then
                                return;
                            end;

                            task.wait(0.025);
                            local _ = i;
                        end;
                    end);
                    task.delay(0.77, function() -- Line: 5249
                        -- upvalues: u1216 (copy), WhirlwindDrop (copy), u1198 (copy), char (copy)
                        for _, descendant in pairs(u1216:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        local v1217 = WhirlwindDrop.CharFX.LegTrail:Clone();
                        table.insert(u1198, v1217);
                        v1217.Parent = char["Left Leg"];

                        if require(game.ReplicatedStorage.Destruction).RidePart(char["Left Leg"].Position) then
                            for _, descendant in v1217:GetDescendants() do
                                if descendant:IsA("Trail") and (descendant.MaxLength == 0 or descendant.MaxLength > 3) then
                                    descendant.MaxLength = 3;
                                end;
                            end;
                        end;

                        task.wait(0.33);
                        v1217:Destroy();
                    end);
                    task.delay(0.93, function() -- Line: 5265
                        -- upvalues: u1200 (ref), WindBeam (copy)
                        if not (u1200 and u1200.IsPlaying) then
                            return;
                        end;

                        for i = 1, 4 do
                            WindBeam(0.9, 2.5, 0.6, (Random.new():NextNumber(1.3, 1.55)));

                            if not (u1200 and u1200.IsPlaying) then
                                return;
                            end;

                            task.wait(0.012);
                            local _ = i;
                        end;
                    end);
                    task.delay(0.89, function() -- Line: 5281
                        -- upvalues: u1200 (ref), u1199 (copy), u1198 (copy), PrimaryPart (copy), smartEmit (ref), ray (ref), Shared (ref)
                        if not (u1200 and u1200.IsPlaying) then
                            return;
                        end;

                        local TweenService2 = game:GetService("TweenService");
                        local u1218 = u1199.GroundImpact:Clone();
                        table.insert(u1198, u1218);
                        u1218:SetPrimaryPartCFrame(PrimaryPart.CFrame);
                        u1218.Parent = workspace.Thrown;
                        task.delay(7, function() -- Line: 5298
                            -- upvalues: u1218 (copy)
                            u1218:Destroy();
                        end);

                        for _, descendant in pairs(u1218.DownLines:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        task.wait();
                        local Tagged = game:GetService("CollectionService"):GetTagged("Interactable");
                        table.insert(Tagged, workspace.Thrown);
                        table.insert(Tagged, workspace.Live);
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local Map = workspace:FindFirstChild("Map");
                        local v1219 = nil;
                        local v1220 = nil;

                        local function wdLive(p1221) -- Line: 5310
                            -- upvalues: Map (copy)
                            while p1221 and (p1221.Parent and p1221.Parent ~= Map) do
                                p1221 = p1221.Parent;
                            end;

                            local v1222;

                            if Map == nil or (p1221 == nil or p1221.Parent ~= Map) then
                                v1222 = false;
                            else
                                v1222 = p1221:GetAttribute("DestructionLive") ~= nil;
                            end;

                            return v1222;
                        end;

                        for i = 1, 40 do
                            v1220, v1219 = ray({
                                dir = Vector3.new(0, -1000, 0),
                                orig = PrimaryPart.Position,
                                Ignore = Tagged
                            });

                            if not (v1220 and (Destruction.IsDestructible and Destruction.IsDestructible(v1220) or wdLive(v1220))) or Destruction.RidePart and Destruction.RidePart(v1219) then
                                break;
                            end;

                            table.insert(Tagged, v1220);
                            local _ = i;
                        end;

                        if not v1219 then
                            v1220, v1219 = ray({
                                dir = Vector3.new(0, -200, 0),
                                orig = PrimaryPart.Position
                            });
                        end;

                        u1218:SetPrimaryPartCFrame(CFrame.new(v1219 or PrimaryPart.Position - Vector3.new(0, 3, 0)));
                        Shared.RidePin(u1218, PrimaryPart, 7, true);
                        task.wait(0.12);

                        if not (u1200 and u1200.IsPlaying) then
                            return;
                        end;

                        if v1220 then
                            v1220 = require(game.ReplicatedStorage.Destruction).IsDestructible(v1220);
                        end;

                        for _, descendant in pairs(u1218.Ground:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and (not v1220 or descendant.Name ~= "mark") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local ShockwaveStart = u1218.ShockwaveStart;
                        ShockwaveStart.Decal.Transparency = 0;
                        local ShockwaveEnd = u1218.ShockwaveEnd;
                        Shared.RideTween(ShockwaveStart, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = ShockwaveEnd.CFrame
                        });
                        TweenService2:Create(ShockwaveStart.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Scale = ShockwaveEnd.Mesh.Scale
                        }):Play();
                        TweenService2:Create(ShockwaveStart.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        local Start = u1218.Start;
                        Start.Transparency = 0.2;
                        local End = u1218.End;
                        Shared.RideTween(Start, TweenInfo.new(0.75, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Transparency = 1,
                            CFrame = End.CFrame,
                            Size = End.Size
                        });
                    end);

                    return CONTINUE;
                end;
            end,

            SkyRuler = function(p1223, p1224, p1225, p1226) -- Line: 5363, Name: SkyRuler
                -- upvalues: emulateEnvironment (copy), PlayAttachment (copy), PlayMesh (copy), rnum (copy), incam (copy), CONTINUE (copy)
                local char = p1223.char;
                local id = p1223.id;
                local u1227 = nil;
                local PrimaryPart = char.PrimaryPart;
                local v1228 = {};
                local u1229, u1230 = emulateEnvironment(game.ReplicatedStorage.Resources.SkyRuler, v1228, 10);
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;

                if p1223.throw then
                    local v1231 = u1230._maid:give(u1229.ThrowDown:Clone());
                    v1231:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -2));
                    v1231.Parent = workspace_Thrown;
                    v1231:ScaleTo(2);
                    PlayAttachment(v1231);
                    local v1232 = u1229.GoGround:Clone();
                    v1232:ScaleTo(0.7);
                    v1232:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -7, 0) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v1232,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });

                    for i = 1, 5 do
                        local v1233 = u1229.WindTime:Clone();
                        v1233:ScaleTo(rnum(0.85, 1));
                        local v1234 = {
                            T = 0.9,
                            Model = v1233
                        };
                        local v1235 = PrimaryPart.CFrame * CFrame.new(0, -i * 2, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v1236 = rnum(-45, 45);
                        local math_rad_ret = math.rad(v1236);
                        local v1237 = rnum(0, 360);
                        local math_rad_ret2 = math.rad(v1237);
                        local v1238 = rnum(-45, 45);
                        v1234.Anchor = v1235 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1238)));
                        v1234.Info = TweenInfo.new(rnum(0.2, 0.33), Enum.EasingStyle.Sine);
                        PlayMesh(v1234);
                        task_wait(0.05);
                        local _ = i;
                    end;
                end;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u1227 = v;
                        break;
                    end;
                end;

                if u1227 and u1227.IsPlaying then
                    table.insert(v1228, char.Humanoid.AnimationPlayed:Connect(function(p1239) -- Line: 5409
                        -- upvalues: u1227 (ref)
                        if p1239.Animation.AnimationId == "rbxassetid://17889080495" then
                            u1227 = p1239;
                        end;
                    end));
                    local TweenService = game:GetService("TweenService");
                    local u1240 = { 16721863001, 16721863231, 16721863445, 16721864078, 16721864518, 16721864869, 16721865233, 16721865615, 16721865940, 16721866180, 16721866180, 16721866619, 16721866865, 16721866865, 16721867247, 16721867615, 16721868042, 16721868042, 16721868818, 16721868818, 16721870037, 16721870037, 16721870621, 16721870876, 16721871181, 16721871438, 16721872372, 16721872372, 16721872372, 16721872372 };

                    local function Wind3(p1241) -- Line: 5419
                        -- upvalues: u1230 (copy), u1229 (copy), workspace_Thrown (copy), TweenService (copy), u1240 (copy), task_wait (copy)
                        local u1242 = u1230._maid:give(u1229.Untwist:Clone());
                        u1242:SetPrimaryPartCFrame(p1241);
                        u1242:ScaleTo(1.2);
                        u1242.Parent = workspace_Thrown;
                        task.spawn(function() -- Line: 5425
                            -- upvalues: u1242 (copy), TweenService (ref), u1240 (ref), task_wait (ref)
                            for i, child in pairs(u1242:GetChildren()) do
                                local v1243 = child.Mesh.Scale * 0.6;
                                child.Decal.Transparency = 0.92;
                                child.Mesh.Scale = v1243;
                                TweenService:Create(child.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    Scale = v1243 + Vector3.new(0, -0.1, 0)
                                }):Play();
                                TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    CFrame = child.CFrame * CFrame.new(0, i == 1 and 1.5 or -1.5, 0)
                                }):Play();
                                TweenService:Create(child.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                    Scale = v1243 + Vector3.new(0.1, 0.4, 0.1)
                                }):Play();
                                TweenService:Create(child, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                task.delay(0.16, function() -- Line: 5434
                                    -- upvalues: u1242 (ref)
                                    u1242:Destroy();
                                end);
                            end;

                            while u1242.Parent do
                                for i = 1, #u1240, 4 do
                                    local v1244;

                                    if u1242.Parent then
                                        u1242.WindReverse.Decal.Texture = "rbxassetid://" .. u1240[i];
                                        u1242.WindReverse1.Decal.Texture = "rbxassetid://" .. u1240[i];
                                        task_wait(0.6 / #u1240);
                                        v1244 = i;
                                    else
                                        v1244 = i;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    task.delay(0.8, function() -- Line: 5451
                        -- upvalues: u1229 (copy), PrimaryPart (copy), PlayMesh (ref), task_wait (copy), u1227 (ref), char (copy), incam (ref), PrimaryPart (copy), Wind3 (copy)
                        local v1245 = u1229.Last3:Clone();
                        v1245:ScaleTo(2.8);
                        v1245:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                        PlayMesh({
                            T = 0.7,
                            EndT = 1,
                            Model = v1245,
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                        });
                        task.spawn(function() -- Line: 5457
                            -- upvalues: u1229 (ref), PrimaryPart (ref), PlayMesh (ref), task_wait (ref)
                            for i = 1, 3 do
                                local v1246 = (i - 1) * 0.35 + 1;
                                local v1247 = u1229.NewWind:Clone();
                                v1247:ScaleTo(v1246 * 3.8);
                                v1247:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, v1246 * 85) * CFrame.Angles(0, -1.5707963267948966, 0));
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v1247,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                });
                                local v1248 = u1229.LastNew:Clone();
                                v1248:ScaleTo(v1246 * 1.2);
                                v1248:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, v1246 * 5) * CFrame.Angles(0, -1.5707963267948966, 0));
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v1248,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                });
                                task_wait(0.07);
                                local _ = i;
                            end;
                        end);
                        local u1249 = nil;
                        u1249 = shared.loop(function() -- Line: 5475
                            -- upvalues: u1227 (ref), char (ref), u1249 (ref), incam (ref), PrimaryPart (ref), Wind3 (ref)
                            if not u1227.IsPlaying or char:FindFirstChild("Slowdown") then
                                return u1249();
                            end;

                            if incam(PrimaryPart.Position) then
                                local CFrame2 = PrimaryPart.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                Wind3(CFrame2 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                            end;
                        end, 30);
                    end);

                    return CONTINUE;
                end;
            end,

            VanishingKick = function(p1250, p1251, p1252, p1253) -- Line: 5489, Name: VanishingKick
                -- upvalues: emulateEnvironment (copy), LifeScale (copy), PlayAttachment (copy), smartEmit (copy), PlayMesh (copy), Able (copy), CONTINUE (copy)
                local char = p1250.char;
                local id = p1250.id;
                local _ = char.PrimaryPart;
                local VanishingKick = game.ReplicatedStorage.Resources.VanishingKick;
                local u1254, u1255 = emulateEnvironment(VanishingKick, {}, 10);
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local u1256 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u1256 = v;
                        break;
                    end;
                end;

                if not (u1256 and u1256.IsPlaying) then
                    return;
                end;

                local _ = char.Humanoid;
                local HumanoidRootPart = char.HumanoidRootPart;
                local TweenService = game:GetService("TweenService");
                local u1257 = { 16721863001, 16721863231, 16721863445, 16721864078, 16721864518, 16721864869, 16721865233, 16721865615, 16721865940, 16721866180, 16721866180, 16721866619, 16721866865, 16721866865, 16721867247, 16721867615, 16721868042, 16721868042, 16721868818, 16721868818, 16721870037, 16721870037, 16721870621, 16721870876, 16721871181, 16721871438, 16721872372, 16721872372, 16721872372, 16721872372 };

                local function EnableTrail(p1258, p1259, p1260) -- Line: 5519
                    -- upvalues: TweenService (copy)
                    local v1261 = p1259.Attachment0:Clone();
                    local v1262 = p1259.Attachment1:Clone();
                    v1261.Parent = p1258;
                    v1262.Parent = p1258;
                    local v1263 = {};
                    local u1264 = {};

                    for _, child in pairs(p1259:GetChildren()) do
                        if child:IsA("Trail") then
                            local v1265 = child:Clone();
                            v1265.Attachment0 = v1261;
                            v1265.Attachment1 = v1262;
                            v1265.Parent = p1258;

                            if (v1265.MaxLength == 0 or v1265.MaxLength > 3) and require(game.ReplicatedStorage.Destruction).RidePart(p1258.Position) then
                                v1265.MaxLength = 3;
                            end;

                            v1265.Lifetime = v1265.Lifetime * 3;
                            table.insert(v1263, v1265);
                            table.insert(u1264, v1265);
                        end;
                    end;

                    table.insert(v1263, v1261);
                    table.insert(v1263, v1262);
                    task.delay(p1260, function() -- Line: 5546
                        -- upvalues: u1264 (copy), TweenService (ref)
                        for _, v in pairs(u1264) do
                            if v:IsA("Trail") then
                                TweenService:Create(v, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                    Lifetime = 0
                                }):Play();
                                game:GetService("Debris"):AddItem(v, 0.7);
                            end;
                        end;
                    end);

                    return v1263;
                end;

                if p1250.Second then
                    EnableTrail(char["Left Leg"], VanishingKick.Trail2, 0.8);
                    EnableTrail(char["Right Arm"], VanishingKick.Trail2, 0.8);

                    local function u1270(p1266) -- Line: 5562
                        -- upvalues: u1255 (copy), u1254 (copy), workspace_Thrown (copy), TweenService (copy), u1257 (copy), task_wait (copy)
                        local u1267 = u1255._maid:give(u1254.Untwist:Clone());
                        u1267:SetPrimaryPartCFrame(p1266);
                        u1267:ScaleTo(0.6);
                        u1267.Parent = workspace_Thrown;
                        task.delay(0.16, function() -- Line: 5567
                            -- upvalues: u1267 (copy)
                            u1267:Destroy();
                        end);
                        task.spawn(function() -- Line: 5571
                            -- upvalues: u1267 (copy), TweenService (ref), u1257 (ref), task_wait (ref)
                            local v1268 = u1267.WindReverse.Mesh.Scale * 0.6;
                            u1267.WindReverse.Decal.Transparency = 0.8;
                            u1267.WindReverse.Mesh.Scale = v1268;
                            TweenService:Create(u1267.WindReverse.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                Scale = v1268 + Vector3.new(0, -0.1, 0)
                            }):Play();
                            TweenService:Create(u1267.WindReverse, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                CFrame = u1267.PrimaryPart.CFrame * CFrame.new(0, -1.5, 0)
                            }):Play();
                            TweenService:Create(u1267.WindReverse.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                Scale = v1268 + Vector3.new(0.1, 0.4, 0.1)
                            }):Play();
                            TweenService:Create(u1267.WindReverse.Decal, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();

                            while u1267.Parent do
                                for i = 1, #u1257, 4 do
                                    local v1269;

                                    if u1267.Parent then
                                        u1267.WindReverse.Decal.Texture = "rbxassetid://" .. u1257[i];
                                        task_wait(0.6 / #u1257);
                                        v1269 = i;
                                    else
                                        v1269 = i;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    task.delay(0.3, function() -- Line: 5594
                        -- upvalues: u1256 (ref), u1270 (copy), HumanoidRootPart (copy), task_wait (copy)
                        for i = 1, 10 do
                            if not (u1256 and u1256.IsPlaying) then
                                return;
                            end;

                            local CFrame2 = HumanoidRootPart.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            u1270(CFrame2 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                            task_wait(0.04);
                            local _ = i;
                        end;
                    end);
                    task.delay(0.25, function() -- Line: 5606
                        -- upvalues: u1256 (ref), u1255 (copy), u1254 (copy), HumanoidRootPart (copy), LifeScale (ref), workspace_Thrown (copy), PlayAttachment (ref)
                        if not (u1256 and u1256.IsPlaying) then
                            return;
                        end;

                        local v1271 = u1255._maid:give(u1254.Wind2:Clone());
                        v1271:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0));
                        v1271:ScaleTo(3);
                        LifeScale({
                            Scale = 0.7,
                            FX = v1271
                        });
                        v1271.Parent = workspace_Thrown;
                        PlayAttachment(v1271);
                    end);
                    task_wait(0.7);

                    if not (u1256 and u1256.IsPlaying) then
                        return;
                    end;

                    task_wait(0.1);

                    if not (u1256 and u1256.IsPlaying) then
                        return;
                    end;

                    local v1272 = u1255._maid:give(u1254.Stomp:Clone());
                    v1272:ScaleTo(1.4);
                    v1272:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -2) * CFrame.Angles(0, 0, 0));
                    v1272.Parent = workspace_Thrown;
                    PlayAttachment(v1272);

                    return;
                end;

                local u1273 = u1254.tpthing:Clone();
                game:GetService("Debris"):AddItem(u1273, 10);
                u1273.Parent = char.Torso;
                local shared_flashhide = shared.flashhide;

                if not shared_flashhide then
                    shared_flashhide = setmetatable({}, {
                        __mode = "k"
                    });
                    shared.flashhide = shared_flashhide;
                end;

                task.spawn(function() -- Line: 5674, Name: TP
                    -- upvalues: shared_flashhide (ref), char (copy), u1255 (copy), u1254 (copy), HumanoidRootPart (copy), LifeScale (ref), PlayAttachment (ref), u1273 (copy), smartEmit (ref), u1256 (ref)
                    for i = 1, 4 do
                        local v1274 = shared_flashhide[char];
                        local v1275;

                        if v1274 then
                            v1275 = i;
                        else
                            v1274 = {
                                depth = 0,
                                prev = {},
                                old = {}
                            };
                            shared_flashhide[char] = v1274;
                            v1275 = i;

                            for _, descendant in pairs(char:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    v1274.prev[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                end;
                            end;
                        end;

                        v1274.depth = v1274.depth + 1;

                        for i2 in pairs(v1274.prev) do
                            i2.Transparency = 1;
                        end;

                        if v1275 < 4 then
                            task.wait(0.02);
                        else
                            task.wait(0.05);
                        end;

                        local v1276 = u1255._maid:give(u1254.TP:Clone());
                        v1276:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -2));
                        LifeScale({
                            Scale = 0.5,
                            FX = v1276
                        });
                        v1276.Parent = workspace.Thrown;
                        PlayAttachment(v1276);

                        if not u1254.tpthing.LockedToPart and require(game.ReplicatedStorage.Destruction).RidePart(HumanoidRootPart.Position) then
                            u1273.LockedToPart = false;
                        end;

                        smartEmit(u1273, 15);
                        v1274.depth = v1274.depth - 1;

                        if v1274.depth <= 0 then
                            if shared_flashhide[char] == v1274 then
                                shared_flashhide[char] = nil;
                            end;

                            for i2, v in pairs(v1274.old) do
                                i2.Enabled = v;
                            end;

                            for i2, v in pairs(v1274.prev) do
                                i2.Transparency = v;
                            end;
                        end;

                        if not (u1256 and u1256.IsPlaying) then
                            break;
                        end;

                        task.wait(0.05);
                    end;
                end);
                local v1277 = u1254.Lines:Clone();
                local Weld = Instance.new("Weld");
                Weld.Part0 = v1277.PrimaryPart;
                Weld.Part1 = HumanoidRootPart;
                Weld.C0 = CFrame.new(0, -2, 1) * CFrame.Angles(1.5707963267948966, 0, 0);
                Weld.Parent = v1277;
                v1277.Parent = workspace.Thrown;

                for _, descendant in pairs(v1277:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Rate = descendant.Rate * 2;
                    end;
                end;

                local v1278 = u1254.Go:Clone();
                v1278:ScaleTo(0.8);
                v1278:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0));
                PlayMesh({
                    T = 1,
                    EndT = 1,
                    Model = v1278,
                    Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                });
                task.wait(0.05);

                if not (u1256 and u1256.IsPlaying) then
                    return;
                end;

                local v1279 = u1254.Go:Clone();
                v1279:ScaleTo(0.6);
                v1279:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0));
                PlayMesh({
                    T = 1,
                    EndT = 1,
                    Model = v1279,
                    Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                });
                task.wait(0.205);
                Able({
                    On = false,
                    FX = v1277
                });
                task.wait(0.4);

                if u1256 and u1256.IsPlaying then
                    local v1280 = u1254.NewPurp:Clone();
                    v1280:ScaleTo(0.8);
                    v1280:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 0, 15) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 1,
                        EndT = 0,
                        Model = v1280,
                        Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                    });
                    local v1281 = u1254.Long:Clone();
                    v1281:ScaleTo(0.6);
                    v1281:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 1, 15) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 1,
                        EndT = 0,
                        Model = v1281,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v1282 = u1254.Last:Clone();
                    v1282:ScaleTo(1.2);
                    v1282:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 0, 25) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v1282,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    local v1283 = u1254.New:Clone();
                    v1283:ScaleTo(0.5);
                    v1283:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame.new(0, 0, 5) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v1283,
                        Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                    });

                    return CONTINUE;
                end;
            end,

            FlyingKicks = function(p1284, p1285, p1286, p1287) -- Line: 5792, Name: FlyingKicks
                -- upvalues: emulateEnvironment (copy), rnum (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p1284.char;
                local id = p1284.id;
                local _ = char.PrimaryPart;
                local u1288 = {};
                local FlyingKicks = game.ReplicatedStorage.Resources.FlyingKicks;
                local v1289, _ = emulateEnvironment(FlyingKicks, u1288, 10);
                local v1290 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v1290 = v;
                        break;
                    end;
                end;

                if v1290 and v1290.IsPlaying then
                    local _ = char.Humanoid;
                    local _ = char.HumanoidRootPart;

                    local function u1298(p1291, p1292, p1293) -- Line: 5816
                        -- upvalues: u1288 (copy)
                        table.insert(u1288, p1292);
                        local v1294 = p1292.Attachment0:Clone();
                        table.insert(u1288, v1294);
                        local v1295 = p1292.Attachment1:Clone();
                        table.insert(u1288, v1295);
                        v1294.Parent = p1291;
                        v1295.Parent = p1291;
                        local v1296 = {};

                        for _, child in pairs(p1292:GetChildren()) do
                            if child:IsA("Trail") then
                                local v1297 = child:Clone();
                                v1297.Attachment0 = v1294;
                                v1297.Attachment1 = v1295;
                                v1297.Parent = p1291;

                                if (v1297.MaxLength == 0 or v1297.MaxLength > 3) and require(game.ReplicatedStorage.Destruction).RidePart(p1291.Position) then
                                    v1297.MaxLength = 3;
                                end;

                                table.insert(v1296, v1297);
                            end;
                        end;

                        table.insert(v1296, v1294);
                        table.insert(v1296, v1295);

                        for _, v in pairs(v1296) do
                            game.Debris:AddItem(v, p1293);
                        end;

                        return v1296;
                    end;

                    task.spawn(function() -- Line: 5848
                        -- upvalues: u1298 (copy), char (copy), FlyingKicks (copy)
                        u1298(char["Left Leg"], FlyingKicks.Trail:Clone(), 3);
                        task.wait(1);
                        u1298(char["Left Leg"], FlyingKicks.Trail2:Clone(), 2);
                        u1298(char["Right Leg"], FlyingKicks.Trail2:Clone(), 2);
                    end);
                    task.wait(0.3);

                    for i = 1, 15 do
                        local math_random_ret = math.random(0, 360);
                        local _ = i;

                        for i2 = 1, 2 do
                            local v1299 = v1289.Last:Clone();
                            v1299:ScaleTo(rnum(0.2, 0.3));

                            if i2 == 2 then
                                v1299.Start.Decal.Color3 = Color3.fromRGB(45, 45, 185);
                            end;

                            v1299:SetPrimaryPartCFrame(char["Left Leg"].CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Model = v1299,
                                Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                            });
                            local _ = i2;
                        end;

                        task.wait(0.05);
                    end;

                    task.wait(0.9);
                    task.wait(1);

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 5890
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            EsperAwk = function(p1300, p1301, p1302, p1303) -- Line: 5915, Name: EsperAwk
                -- upvalues: emulateEnvironment (copy), ts (copy), PlayMesh (copy), PlayAttachment (copy), RaiseZIndex (copy), rnum (copy), LifeScale (copy), ray (copy), Able (copy), plr (copy), Lib (copy), CONTINUE (copy)
                local char = p1300.char;
                local id = p1300.id;
                local PrimaryPart = char.PrimaryPart;
                local u1304 = {};
                local u1305, u1306 = emulateEnvironment(game.ReplicatedStorage.Resources.EsperAwakening, u1304, 10);
                local v1307 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v1307 = v;
                        break;
                    end;
                end;

                if v1307 and v1307.IsPlaying then
                    local u1308 = not shared.cull.work(PrimaryPart.Position, 120);
                    shared.sfx({
                        SoundId = "rbxassetid://16735855359",
                        Volume = 10,
                        Parent = char.Torso
                    }):Play();
                    local u1309 = nil;
                    task.spawn(function() -- Line: 5943, Name: Arms
                        -- upvalues: char (copy), u1305 (copy), ts (ref), PlayMesh (ref), u1306 (copy), PlayAttachment (ref), RaiseZIndex (ref), rnum (ref), PrimaryPart (copy)
                        local v1310 = char:FindFirstChild("Left Arm");
                        local v1311 = char:FindFirstChild("Right Arm");

                        if v1310 and v1311 then
                            for _, v in ipairs({ v1310, v1311 }) do
                                local v1312 = u1305.Army:Clone();
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v1312.PrimaryPart;
                                Weld.Part1 = v;
                                v1312:ScaleTo(0.9099999999999999);
                                Weld.Parent = v1312.PrimaryPart;
                                v1312.Parent = workspace.Thrown;
                                Weld.C0 = CFrame.new(0, -1, 0);
                                ts:Create(Weld, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    C0 = CFrame.new(0, 0.7, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                PlayMesh({
                                    T = 1,
                                    Skip = true,
                                    Model = v1312,
                                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                                });
                                local v1313 = u1305.Army:Clone();
                                local Weld2 = Instance.new("Weld");
                                Weld2.Part0 = v1313.PrimaryPart;
                                Weld2.Part1 = v;
                                v1313:ScaleTo(1.9500000000000002);
                                Weld2.Parent = v1313.PrimaryPart;
                                v1313.Parent = workspace.Thrown;
                                Weld2.C0 = CFrame.new(0, -1, 0);
                                ts:Create(Weld2, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    C0 = CFrame.new(0, 0.7, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Skip = true,
                                    Model = v1313,
                                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                });
                                local v1314 = u1306._maid:give(u1305.Warning:Clone());
                                local Weld3 = Instance.new("Weld");
                                Weld3.Part0 = v1314.PrimaryPart;
                                Weld3.Part1 = v;
                                v1314:ScaleTo(0.65);
                                Weld3.C0 = CFrame.new(0, 0.5, 0);
                                Weld3.Parent = v1314.PrimaryPart;
                                v1314.Parent = workspace.Thrown;
                                PlayAttachment(v1314);
                                task.delay(0.26, function() -- Line: 5982
                                    -- upvalues: u1306 (ref), u1305 (ref), v (copy), RaiseZIndex (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                                    local v1315 = u1306._maid:give(u1305.Land:Clone());
                                    local Weld4 = Instance.new("Weld");
                                    Weld4.Part0 = v1315.PrimaryPart;
                                    Weld4.Part1 = v;
                                    RaiseZIndex({
                                        Count = 1,
                                        FX = v1315
                                    });
                                    v1315:ScaleTo(2.21);
                                    Weld4.C0 = CFrame.new(0, 0.3, 0);
                                    Weld4.Parent = v1315.PrimaryPart;
                                    v1315.Parent = workspace.Thrown;
                                    PlayAttachment(v1315);
                                    local v1316 = u1306._maid:give(u1305.Up:Clone());
                                    local Weld5 = Instance.new("Weld");
                                    Weld5.Part0 = v1316.PrimaryPart;
                                    Weld5.Part1 = v;
                                    RaiseZIndex({
                                        Count = 0.5,
                                        FX = v1316
                                    });
                                    v1316:ScaleTo(0.45499999999999996);
                                    Weld5.C0 = CFrame.new(0, 0.7, 0);
                                    Weld5.Parent = v1315.PrimaryPart;
                                    v1316.Parent = workspace.Thrown;
                                    PlayAttachment(v1316);

                                    for i = 1, 2 do
                                        local v1317 = u1305.WindTime:Clone();
                                        v1317:ScaleTo(rnum(0.15, 0.35) * 1.3);
                                        local v1318 = {
                                            T = 0.9,
                                            Model = v1317
                                        };
                                        local v1319 = v.CFrame * CFrame.new(0, -1, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local v1320 = rnum(-15, -15);
                                        local math_rad_ret = math.rad(v1320);
                                        local v1321 = rnum(0, 360);
                                        local math_rad_ret2 = math.rad(v1321);
                                        local v1322 = rnum(-15, -15);
                                        v1318.Anchor = v1319 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1322)));
                                        v1318.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                        PlayMesh(v1318);
                                        local _ = i;
                                    end;

                                    for i = 1, 3 do
                                        v1315:ScaleTo(i * 0.7);
                                        PlayAttachment(v1315);
                                        task.wait(0.05);
                                        local _ = i;
                                    end;
                                end);
                            end;

                            task.delay(0.25, function() -- Line: 6019
                                -- upvalues: u1306 (ref), u1305 (ref), PrimaryPart (ref), PlayAttachment (ref), PlayMesh (ref), rnum (ref)
                                local v1323 = u1306._maid:give(u1305.General:Clone());
                                v1323:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, -2) * CFrame.Angles(1.5707963267948966, 0, 0));
                                v1323:ScaleTo(0.45);
                                v1323.Parent = workspace.Thrown;
                                PlayAttachment(v1323);
                                local v1324 = u1305.Tets1:Clone();
                                v1324:ScaleTo(0.5);
                                local v1325 = {
                                    T = 1,
                                    Model = v1324
                                };
                                local v1326 = v1323.PrimaryPart.CFrame * CFrame.new(0, 0, -0.3);
                                local CFrame_Angles = CFrame.Angles;
                                local v1327 = rnum(0, 360);
                                v1325.Anchor = v1326 * CFrame_Angles(1.5707963267948966, math.rad(v1327), 0);
                                v1325.Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad);
                                PlayMesh(v1325);
                                local v1328 = u1305.Tets1:Clone();
                                v1328:ScaleTo(0.6);
                                local v1329 = {
                                    T = 1,
                                    Model = v1328
                                };
                                local v1330 = v1323.PrimaryPart.CFrame * CFrame.new(0, 0, -0.2);
                                local CFrame_Angles2 = CFrame.Angles;
                                local v1331 = rnum(0, 360);
                                v1329.Anchor = v1330 * CFrame_Angles2(1.5707963267948966, math.rad(v1331), 0);
                                v1329.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                                PlayMesh(v1329);
                            end);
                        end;
                    end);

                    local function Wave() -- Line: 6039
                        -- upvalues: u1306 (copy), u1305 (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref)
                        for i = 1, 2 do
                            local v1332 = u1306._maid:give(u1305.Wave:Clone());
                            v1332:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                            v1332.Parent = workspace.Thrown;
                            local v1333 = i;

                            for _, descendant in ipairs(v1332:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Brightness = descendant.Brightness * 2;
                                end;
                            end;

                            v1332:ScaleTo((math.clamp(v1333, 0, 1.5)));

                            if v1333 == 1 then
                                LifeScale({
                                    Scale = 0.5,
                                    FX = v1332
                                });
                            end;

                            PlayAttachment(v1332);
                            task.wait(0.1);
                        end;

                        local v1334 = u1306._maid:give(u1305.Whirl:Clone());
                        v1334:SetPrimaryPartCFrame(PrimaryPart.CFrame);
                        v1334:ScaleTo(4);
                        v1334.Parent = workspace.Thrown;
                        LifeScale({
                            Scale = 2,
                            FX = v1334
                        });
                        PlayAttachment(v1334);
                    end;

                    local u1335 = u1306._maid:give(Instance.new("NumberValue"));
                    local u1336 = {};
                    local u1337 = false;
                    u1335.Value = 0.8;
                    u1306._maid:giveTask(u1335.Changed:Connect(function() -- Line: 6070
                        -- upvalues: u1337 (ref)
                        u1337 = true;
                    end));
                    task.spawn(function() -- Line: 6074
                        -- upvalues: u1335 (copy), u1306 (copy), u1337 (ref), u1336 (copy)
                        local Value = u1335.Value;

                        while u1306._maid and not u1306._maid.destroyed do
                            if u1337 then
                                u1337 = false;
                                local Value2 = u1335.Value;

                                if Value2 ~= Value then
                                    Value = Value2;

                                    for i, v in pairs(u1336) do
                                        if i:IsA("Model") and i.Parent then
                                            i:ScaleTo(v * Value2);
                                        end;
                                    end;
                                end;
                            end;

                            task.wait(0.05);
                        end;
                    end);

                    local function TornadoFirst() -- Line: 6093
                        -- upvalues: ray (ref), PrimaryPart (copy), u1306 (copy), u1336 (copy), u1305 (copy), u1335 (copy), ts (ref), PlayMesh (ref), rnum (ref)
                        local v1338, v1339 = ray({
                            dir = Vector3.new(0, -15, 0),
                            orig = (PrimaryPart.CFrame * CFrame.new(0, 0, -4)).Position
                        });
                        local v1340 = v1338 and {
                            Position = v1339,
                            Hit = v1338
                        };

                        if v1340 then
                            local v1341, v1342, v1343 = PrimaryPart.CFrame:ToOrientation();
                            local u1344 = u1306._maid:give(Instance.new("Part"));
                            u1344.Size = Vector3.new(1, 1, 1);
                            u1344.CanCollide = false;
                            u1344.Anchored = true;
                            u1344.CFrame = CFrame.new(v1340.Position) * CFrame.Angles(v1341, v1342, v1343);
                            u1344.Transparency = 1;
                            u1344.Name = "TornadoMain";
                            u1344.Parent = workspace.Thrown;
                            u1336[u1344] = 1;
                            game.Debris:AddItem(u1344, 12);
                            local u1345 = {};
                            task.spawn(function() -- Line: 6121
                                -- upvalues: u1344 (copy), u1345 (copy)
                                local v1346 = tick();

                                while u1344.Parent do
                                    if tick() - v1346 < 5 then
                                        for _, v in ipairs(u1345) do
                                            if v.Name == "Dotted" then
                                                v.C0 = v.C0 * CFrame.Angles(0, 0.10471975511965978, 0);
                                            else
                                                v.C0 = v.C0 * CFrame.Angles(0, 0.15707963267948966, 0);
                                            end;
                                        end;
                                    end;

                                    game:GetService("RunService").Heartbeat:Wait();
                                end;
                            end);
                            local u1347 = u1306._maid:give(u1305.TParticles2:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u1347.PrimaryPart;
                            Weld.Part1 = u1344;
                            Weld.C0 = CFrame.new(0, -2, 0);
                            Weld.Parent = u1347.PrimaryPart;
                            u1347.Parent = workspace.Thrown;
                            u1347:ScaleTo(1 * u1335.Value);
                            table.insert(u1345, Weld);
                            u1336[u1347] = 1;
                            ts:Create(u1335, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                Value = 5
                            }):Play();
                            task.delay(3.76, function() -- Line: 6150
                                -- upvalues: u1347 (copy), ts (ref), u1335 (ref)
                                u1347.Part.OhNo.Bro.Enabled = false;
                                ts:Create(u1335, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    Value = 0.7
                                }):Play();
                                task.wait(0.525);
                                u1347.Part.OhNo.Bro.Enabled = true;
                                ts:Create(u1335, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Value = 7
                                }):Play();
                            end);
                            local u1348 = u1306._maid:give(u1305.NadoSmoke:Clone());
                            local Weld2 = Instance.new("Weld");
                            Weld2.Part0 = u1348.PrimaryPart;
                            Weld2.Part1 = u1344;
                            Weld2.C0 = CFrame.new(0, 0, 0);
                            Weld2.Parent = u1348.PrimaryPart;
                            u1348.Parent = workspace.Thrown;
                            u1348:ScaleTo(0.9 * u1335.Value);
                            u1336[u1348] = 0.9;
                            local Color = v1340.Hit.Color;

                            for _, descendant in ipairs(u1348:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Color = ColorSequence.new(Color);
                                end;
                            end;

                            local u1349 = u1306._maid:give(u1305.Dotted:Clone());
                            local Weld3 = Instance.new("Weld");
                            Weld3.Part0 = u1349.PrimaryPart;
                            Weld3.Part1 = u1344;
                            Weld3.C0 = CFrame.new(0, -9, 0);
                            Weld3.Name = "Dotted";
                            Weld3.Parent = u1349.PrimaryPart;
                            u1349.Parent = workspace.Thrown;
                            u1349:ScaleTo(0.8 * u1335.Value);
                            table.insert(u1345, Weld3);
                            u1336[u1349] = 0.8;

                            for _, descendant in ipairs(u1347:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.75, descendant.Lifetime.Max * 0.75);
                                end;
                            end;

                            task.spawn(function() -- Line: 6194
                                -- upvalues: u1344 (copy), u1335 (ref), u1305 (ref), PlayMesh (ref), u1345 (copy), rnum (ref), u1347 (copy), u1348 (copy), u1349 (copy)
                                local v1350 = tick();

                                while tick() - v1350 < 4.95 do
                                    local v1351 = tick() - v1350;
                                    local CFrame2 = u1344.CFrame;
                                    local Value = u1335.Value;
                                    local v1352 = u1305.TBottom:Clone();
                                    v1352:ScaleTo(3.25 * Value);
                                    v1352:SetPrimaryPartCFrame(CFrame2);
                                    PlayMesh({
                                        T = 0.8,
                                        Skip = true,
                                        Model = v1352,
                                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                    });
                                    local Weld4 = Instance.new("Weld");
                                    Weld4.Part0 = v1352.PrimaryPart;
                                    Weld4.Part1 = u1344;
                                    Weld4.Parent = v1352.PrimaryPart;
                                    local v1353 = u1305.Bottoms2:Clone();
                                    v1353:ScaleTo(1.25 * Value);
                                    v1353:SetPrimaryPartCFrame(CFrame2 * CFrame.new(0, 40 * Value, 0));
                                    PlayMesh({
                                        T = 1,
                                        Skip = true,
                                        Model = v1353,
                                        Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                                    });
                                    local Weld5 = Instance.new("Weld");
                                    Weld5.Part0 = v1353.PrimaryPart;
                                    Weld5.Part1 = u1344;
                                    Weld5.C0 = CFrame.new(0, -1, 0);
                                    Weld5.Parent = v1353.PrimaryPart;
                                    table.insert(u1345, Weld5);

                                    if v1351 < 4.5 then
                                        local v1354 = u1305.Bottoms3:Clone();
                                        v1354:ScaleTo(1 * Value);
                                        v1354:SetPrimaryPartCFrame(CFrame2 * CFrame.new(0, 40 * Value, 0));
                                        PlayMesh({
                                            T = 1,
                                            Skip = true,
                                            Model = v1354,
                                            Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                                        });
                                        local Weld6 = Instance.new("Weld");
                                        Weld6.Part0 = v1354.PrimaryPart;
                                        Weld6.Part1 = u1344;
                                        local CFrame_new_ret = CFrame.new(0, -1, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(0, 360);
                                        Weld6.C0 = CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0);
                                        Weld6.Parent = v1354.PrimaryPart;
                                        table.insert(u1345, Weld6);
                                    end;

                                    local v1355 = u1305.WindTimeGreen:Clone();
                                    v1355:ScaleTo(rnum(0.8, 1.3) * Value);
                                    local v1356 = CFrame2 * CFrame.new(0, rnum(4, 15), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-35, 35);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-35, 35);
                                    v1355:SetPrimaryPartCFrame(v1356 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    PlayMesh({
                                        T = 0.8,
                                        Model = v1355,
                                        Info = TweenInfo.new(rnum(0.12, 0.2), Enum.EasingStyle.Sine)
                                    });
                                    task.wait(0.13);
                                end;

                                for _, descendant in ipairs(u1347:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                for _, descendant in ipairs(u1348:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                for _, descendant in ipairs(u1349:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                        end;
                    end;

                    local CFrame2 = PrimaryPart.CFrame;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u1357 = Destruction.RideKeep(CFrame2);

                    local function Trails() -- Line: 6267
                        -- upvalues: Destruction (copy), u1357 (copy), u1306 (copy), rnum (ref), u1304 (copy), ts (ref), u1309 (ref), Able (ref)
                        task.wait(0.5);
                        local v1358 = Destruction.RideGet(u1357);
                        local u1359 = true;
                        task.delay(8, function() -- Line: 6271
                            -- upvalues: u1359 (ref)
                            u1359 = false;
                        end);
                        local u1360 = {};

                        for i = 1, 12 do
                            local u1361 = u1306._maid:give(Instance.new("NumberValue"));
                            local u1362 = u1306._maid:give(Instance.new("NumberValue"));
                            local u1363 = u1306._maid:give(Instance.new("NumberValue"));
                            local v1364 = rnum(0, 360);
                            local Part = Instance.new("Part");
                            table.insert(u1304, Part);
                            Part.CanCollide = false;

                            if type(u1357) == "table" then
                                Part.Anchored = true;
                                Part:SetAttribute("RideOwn", true);
                            end;

                            Part.Color = Color3.fromRGB(91, 93, 105);
                            Part.Material = Enum.Material.Slate;
                            local v1365 = rnum(1, 3);
                            local v1366 = rnum(1, 3);
                            local v1367 = Vector3.new(v1365, v1366, rnum(1, 3)) * 2;
                            Part.Size = v1367;
                            Part.CFrame = v1358;
                            local v1368 = v1367 * rnum(1.15, 1.7);
                            Part.Size = Vector3.new(0, 0, 0);
                            u1360[Part] = {
                                Dist = u1361,
                                Height = u1362,
                                Spin = u1363,
                                Rot = v1364,
                                Peak = v1368,
                                Trough = v1368 * 0.35,
                                frequency = rnum(0.5, 1.5)
                            };
                            u1361.Value = rnum(3, 6);
                            ts:Create(u1361, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = rnum(20, 95)
                            }):Play();
                            ts:Create(u1362, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = rnum(1, 15)
                            }):Play();
                            ts:Create(u1363, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = rnum(0.3, 0.4)
                            }):Play();
                            Part.Parent = workspace.Thrown;
                            ts:Create(Part, TweenInfo.new(rnum(0.9, 1), Enum.EasingStyle.Sine), {
                                Size = v1368 * 0.5
                            }):Play();

                            if i == 1 then
                                u1309 = shared.sfx({
                                    SoundId = "rbxassetid://16735588084",
                                    Volume = 1,
                                    Parent = Part
                                });
                                u1309:Play();
                            end;

                            task.delay(3, function() -- Line: 6315
                                -- upvalues: ts (ref), u1362 (copy), rnum (ref), u1361 (copy), u1363 (copy)
                                ts:Create(u1362, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    Value = rnum(15, 25)
                                }):Play();
                                ts:Create(u1361, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    Value = rnum(45, 65)
                                }):Play();
                                ts:Create(u1363, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    Value = rnum(0.6, 0.7)
                                }):Play();
                            end);
                            task.delay(1, function() -- Line: 6321
                                -- upvalues: u1359 (ref), Part (copy), u1360 (copy), ts (ref)
                                if not u1359 then
                                    return;
                                end;

                                local function pulse() -- Line: 6323
                                    -- upvalues: u1359 (ref), Part (ref), u1360 (ref), ts (ref), pulse (copy)
                                    if not (u1359 and (Part.Parent and not u1360[Part].Finished)) then
                                        return;
                                    end;

                                    local u1369 = u1360[Part];
                                    local u1370 = 1 / u1369.frequency * 0.5;
                                    local v1371 = ts:Create(Part, TweenInfo.new(u1370, Enum.EasingStyle.Sine), {
                                        Size = u1369.Peak
                                    });
                                    v1371:Play();
                                    v1371.Completed:Connect(function() -- Line: 6329
                                        -- upvalues: u1359 (ref), Part (ref), u1360 (ref), ts (ref), u1370 (copy), u1369 (copy), pulse (ref)
                                        if not (u1359 and (Part.Parent and not u1360[Part].Finished)) then
                                            return;
                                        end;

                                        local v1372 = ts:Create(Part, TweenInfo.new(u1370, Enum.EasingStyle.Sine), {
                                            Size = u1369.Trough
                                        });
                                        v1372:Play();
                                        v1372.Completed:Connect(function() -- Line: 6333
                                            -- upvalues: u1359 (ref), Part (ref), u1360 (ref), pulse (ref)
                                            if u1359 and (Part.Parent and not u1360[Part].Finished) then
                                                pulse();
                                            end;
                                        end);
                                    end);
                                end;

                                pulse();
                            end);
                            local _ = i;
                        end;

                        local v1373 = 0;
                        local v1374 = tick();
                        local v1375 = type(u1357) == "table" and game:GetService("RunService").RenderStepped or game:GetService("RunService").Heartbeat;

                        while u1359 do
                            local v1376 = tick() - v1374;

                            if v1376 > 9 then
                                return;
                            end;

                            local v1377 = Destruction.RideGet(u1357);

                            for i, v in pairs(u1360) do
                                v1373 = v1373 + v.Spin.Value;
                                i.CFrame = v1377 * CFrame.Angles(0, -math.rad(v1373 + v.Rot), 0) * CFrame.new(0, v.Height.Value, v.Dist.Value);

                                if v1376 > 3.7 and not v.Finished then
                                    v.Finished = true;

                                    if u1309 then
                                        ts:Create(u1309, TweenInfo.new(rnum(0.1, 0.2) * 3, Enum.EasingStyle.Sine), {
                                            Volume = 0
                                        }):Play();
                                    end;

                                    ts:Create(i, TweenInfo.new(rnum(0.1, 0.2), Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                    Able({
                                        On = false,
                                        FX = i
                                    });
                                end;
                            end;

                            v1375:Wait();
                        end;
                    end;

                    local function WavesBaby() -- Line: 6452
                        -- upvalues: u1306 (copy), ts (ref), u1305 (copy), rnum (ref), PlayMesh (ref), Lib (ref), char (copy), PrimaryPart (copy), Destruction (copy), u1357 (copy)
                        local v1378 = tick();
                        local u1379 = u1306._maid:give(Instance.new("NumberValue"));
                        u1379.Value = 4;
                        ts:Create(u1379, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Value = 9
                        }):Play();
                        task.delay(4.5, function() -- Line: 6459
                            -- upvalues: ts (ref), u1379 (copy)
                            ts:Create(u1379, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                                Value = 25
                            }):Play();
                        end);
                        local v1380 = 0;

                        while true do
                            local v1381 = tick() - v1378;

                            if v1381 >= 5 then
                                break;
                            end;

                            v1380 = v1380 + 1;
                            local Value = u1379.Value;
                            local v1382 = u1305.Downward:Clone();
                            v1382:ScaleTo(rnum(0.15, 0.35) * Value);
                            local v1383 = {
                                T = 0.95,
                                Model = v1382
                            };
                            local v1384 = Lib.getTorsoCF(char) * CFrame.new(0, rnum(-5, 0), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v1385 = rnum(-15, 15);
                            local math_rad_ret = math.rad(v1385);
                            local v1386 = rnum(0, 360);
                            local math_rad_ret2 = math.rad(v1386);
                            local v1387 = rnum(-15, 15);
                            v1383.Anchor = v1384 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1387)));
                            v1383.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                            PlayMesh(v1383);

                            if v1380 % 3 == 0 then
                                local v1388 = u1305.BROO2:Clone();
                                v1388:ScaleTo(rnum(0.15, 0.35) * Value);
                                v1388.Start.Decal.Transparency = 1;
                                ts:Create(v1388.Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                                ts:Create(v1388.Start.Mesh, TweenInfo.new(rnum(0.15, 0.35), Enum.EasingStyle.Sine), {
                                    Scale = Vector3.new(2, 0.4, 0.4)
                                }):Play();
                                local v1389 = {
                                    T = 1,
                                    Model = v1388
                                };
                                local v1390 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 5), 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v1389.Anchor = v1390 * CFrame_Angles2(0, math.rad(math_random_ret), 1.5707963267948966);
                                v1389.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                PlayMesh(v1389);
                            end;

                            if v1380 % 8 == 0 and v1381 < 3.5 then
                                local v1391 = Destruction.RideGet(u1357);
                                local v1392 = u1305.Detail:Clone();
                                v1392:ScaleTo(0.35 * Value);
                                local v1393 = {
                                    T = 1,
                                    Model = v1392
                                };
                                local v1394 = v1391 * CFrame.new(0, rnum(0, 5), 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v1393.Anchor = v1394 * CFrame_Angles2(0, math.rad(math_random_ret), 0);
                                v1393.Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                                PlayMesh(v1393);
                            end;

                            task.wait(0.04);
                        end;
                    end;

                    local function FinalBlast() -- Line: 6493
                        -- upvalues: Destruction (copy), u1357 (copy), u1309 (ref), ts (ref), u1306 (copy), u1305 (copy), LifeScale (ref), RaiseZIndex (ref), PlayAttachment (ref), PrimaryPart (copy), rnum (ref), PlayMesh (ref)
                        local v1395 = Destruction.RideGet(u1357);

                        for i = 1, 2 do
                            shared.sfx({
                                SoundId = "rbxassetid://17448100915",
                                Volume = 10,
                                CFrame = v1395
                            }):Play();
                            local _ = i;
                        end;

                        if u1309 then
                            ts:Create(u1309, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Volume = 0
                            }):Play();
                        end;

                        local v1396 = u1306._maid:give(u1305.EsperVa2r:Clone());
                        v1396:SetPrimaryPartCFrame(v1395);
                        v1396.Parent = workspace.Thrown;
                        v1396:ScaleTo(1.7);
                        LifeScale({
                            Scale = 0.6,
                            FX = v1396
                        });
                        RaiseZIndex({
                            Count = 4,
                            FX = v1396
                        });
                        PlayAttachment(v1396);
                        local v1397 = u1306._maid:give(u1305.General:Clone());
                        v1397:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                        v1397:ScaleTo(7.45);
                        v1397.Parent = workspace.Thrown;
                        LifeScale({
                            Scale = 0.6,
                            FX = v1397
                        });
                        PlayAttachment(v1397);

                        for i = 1, 4 do
                            local v1398 = u1305.WindTime:Clone();
                            v1398:ScaleTo(rnum(0.15, 0.35) * i * 5);
                            local v1399 = {
                                T = 1,
                                Model = v1398
                            };
                            local v1400 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 5), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v1399.Anchor = v1400 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                            v1399.Info = TweenInfo.new(rnum(0.4, 0.7), Enum.EasingStyle.Sine);
                            PlayMesh(v1399);
                            task.wait(0.12);
                            local _ = i;
                        end;
                    end;

                    local function SlamTarget(p1401) -- Line: 6530
                        -- upvalues: u1305 (copy), rnum (ref), PlayMesh (ref)
                        local v1402 = u1305.UHOH:Clone();
                        v1402:ScaleTo(rnum(0.15, 0.35) * 5);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v1402:SetPrimaryPartCFrame(p1401 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v1402,
                            Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                        });
                    end;

                    task.spawn(function() -- Line: 6368, Name: Come
                        -- upvalues: u1305 (copy), rnum (ref), PlayMesh (ref), PrimaryPart (copy), ts (ref), u1306 (copy), PlayAttachment (ref), plr (ref), u1308 (copy), TornadoFirst (copy)
                        task.spawn(function() -- Line: 6369
                            -- upvalues: u1305 (ref), rnum (ref), PlayMesh (ref), PrimaryPart (ref)
                            for i = 1, 4 do
                                local v1403 = u1305.BROO:Clone();
                                v1403:ScaleTo(rnum(0.8, 1.8));
                                local v1404 = {
                                    T = 1,
                                    Model = v1403
                                };
                                local v1405 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-15, 15);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(0, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(70, 100);
                                v1404.Anchor = v1405 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                v1404.Info = TweenInfo.new(rnum(0.2, 0.35), Enum.EasingStyle.Sine);
                                PlayMesh(v1404);
                                task.wait(0.12);
                                local _ = i;
                            end;
                        end);
                        task.spawn(function() -- Line: 6378
                            -- upvalues: u1305 (ref), rnum (ref), ts (ref), PlayMesh (ref), PrimaryPart (ref)
                            task.wait(0.1);

                            for i = 1, 4 do
                                local v1406 = u1305.BROO:Clone();
                                v1406:ScaleTo(rnum(0.8, 1));
                                v1406.Start.Decal.Transparency = 1;
                                ts:Create(v1406.Start.Decal, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                                ts:Create(v1406.Start.Mesh, TweenInfo.new(rnum(0.25, 0.45), Enum.EasingStyle.Sine), {
                                    Scale = Vector3.new(2, 0.4, 0.4)
                                }):Play();
                                local v1407 = {
                                    T = 1,
                                    Model = v1406
                                };
                                local v1408 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v1407.Anchor = v1408 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                                v1407.Info = TweenInfo.new(rnum(0.5, 0.65), Enum.EasingStyle.Sine);
                                PlayMesh(v1407);
                                task.wait(0.12);
                                local _ = i;
                            end;
                        end);

                        for i = 1, 4 do
                            local v1409 = u1305.AnotherWind:Clone();
                            v1409:ScaleTo(rnum(0.5, 1));
                            local v1410 = {
                                T = 0.9,
                                Model = v1409
                            };
                            local v1411 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1, 0) * CFrame.new(0, rnum(-0.5, 0.5), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-15, 15);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(0, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-15, 15);
                            v1410.Anchor = v1411 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            v1410.Info = TweenInfo.new(rnum(0.4, 0.9), Enum.EasingStyle.Sine);
                            PlayMesh(v1410);
                            local _ = i;
                        end;

                        task.delay(0.2, function() -- Line: 6397
                            -- upvalues: u1306 (ref), u1305 (ref), PrimaryPart (ref), PlayAttachment (ref)
                            local v1412 = u1306._maid:give(u1305.Begin:Clone());
                            v1412:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 3, 0));
                            v1412.Parent = workspace.Thrown;
                            v1412:ScaleTo(2);
                            PlayAttachment(v1412);
                        end);
                        task.wait(0.55);

                        for i = 1, 4 do
                            local v1413 = u1305.AnotherOUt:Clone();
                            v1413:ScaleTo(rnum(1.5, 3.7));
                            local v1414 = {
                                T = 0.96,
                                Model = v1413
                            };
                            local v1415 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1, 0) * CFrame.new(0, rnum(-0.5, 0.5), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-15, 15);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(0, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-15, 15);
                            v1414.Anchor = v1415 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            v1414.Info = TweenInfo.new(rnum(0.3, 0.5), Enum.EasingStyle.Sine);
                            PlayMesh(v1414);
                            local _ = i;
                        end;

                        task.spawn(function() -- Line: 6413
                            -- upvalues: u1305 (ref), rnum (ref), ts (ref), PlayMesh (ref), PrimaryPart (ref)
                            task.wait(0.1);

                            for i = 1, 4 do
                                local v1416 = u1305.BROO2:Clone();
                                v1416:ScaleTo(rnum(2, 3));
                                v1416.Start.Decal.Transparency = 1;
                                ts:Create(v1416.Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                                ts:Create(v1416.Start.Mesh, TweenInfo.new(rnum(0.15, 0.35), Enum.EasingStyle.Sine), {
                                    Scale = Vector3.new(2, 0.4, 0.4)
                                }):Play();
                                local v1417 = {
                                    T = 1,
                                    Model = v1416
                                };
                                local v1418 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v1417.Anchor = v1418 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                                v1417.Info = TweenInfo.new(rnum(1.4, 2.55), Enum.EasingStyle.Sine);
                                PlayMesh(v1417);
                                task.wait(0.12);
                                local _ = i;
                            end;
                        end);
                        task.spawn(function() -- Line: 6426
                            -- upvalues: u1305 (ref), rnum (ref), PlayMesh (ref), PrimaryPart (ref), ts (ref)
                            task.wait(0.1);

                            for i = 1, 4 do
                                local v1419 = u1305.WindTime:Clone();
                                v1419:ScaleTo(rnum(0.15, 0.35) * 9);
                                local v1420 = {
                                    T = 0.95,
                                    Model = v1419
                                };
                                local v1421 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 8), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v1422 = rnum(-15, 15);
                                local math_rad_ret = math.rad(v1422);
                                local v1423 = rnum(0, 360);
                                local math_rad_ret2 = math.rad(v1423);
                                local v1424 = rnum(-15, 15);
                                v1420.Anchor = v1421 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1424)));
                                v1420.Info = TweenInfo.new(rnum(0.2, 0.45), Enum.EasingStyle.Sine);
                                PlayMesh(v1420);
                                local _ = i;
                            end;

                            for i = 1, 4 do
                                local v1425 = u1305.BROO2:Clone();
                                v1425:ScaleTo(rnum(3, 4.5));
                                v1425.Start.Decal.Transparency = 1;
                                ts:Create(v1425.Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                                ts:Create(v1425.Start.Mesh, TweenInfo.new(rnum(0.15, 0.35), Enum.EasingStyle.Sine), {
                                    Scale = Vector3.new(2, 0.4, 0.4)
                                }):Play();
                                local v1426 = {
                                    T = 1,
                                    Model = v1425
                                };
                                local v1427 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 5), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v1426.Anchor = v1427 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                                v1426.Info = TweenInfo.new(rnum(0.4, 0.7), Enum.EasingStyle.Sine);
                                PlayMesh(v1426);
                                task.wait(0.12);
                                local _ = i;
                            end;
                        end);

                        if plr:GetAttribute("S_PotatoMode") or u1308 then
                            return;
                        end;

                        TornadoFirst();
                    end);
                    task.delay(0.55, Wave);

                    if not u1308 then
                        task.delay(0.55, WavesBaby);
                    end;

                    task.delay(5.2, FinalBlast);
                    task.delay(5, function() -- Line: 6543
                        -- upvalues: u1306 (copy), u1305 (copy), Lib (ref), char (copy), PlayAttachment (ref)
                        local v1428 = u1306._maid:give(u1305.IDEK:Clone());
                        v1428:SetPrimaryPartCFrame(Lib.getTorsoCF(char) * CFrame.new(0, 3, 0));
                        v1428.Parent = workspace.Thrown;
                        v1428:ScaleTo(4);
                        PlayAttachment(v1428);
                    end);

                    if not u1308 then
                        task.spawn(Trails);
                    end;

                    return CONTINUE;
                end;
            end,

            ExpulsivePushFinisher = function(p1429, p1430, p1431, p1432) -- Line: 6559, Name: ExpulsivePushFinisher
                -- upvalues: emulateEnvironment (copy), RaiseZIndex (copy), PlayAttachment (copy), LifeScale (copy), ts (copy), Able (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p1429.char;
                local id = p1429.id;
                local PrimaryPart = char.PrimaryPart;
                local v1433, v1434 = emulateEnvironment(game.ReplicatedStorage.Resources.CrushingPushFinisher, {}, 5);
                local v1435 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v1435 = v;
                        break;
                    end;
                end;

                if v1435 and v1435.IsPlaying then
                    local v1436 = char:FindFirstChild("Right Arm");

                    if v1436 then
                        local v1437 = v1434._maid:give(v1433.Warning:Clone());
                        v1437:ScaleTo(0.45);
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v1437.PrimaryPart;
                        Weld.Part1 = v1436;
                        Weld.Parent = v1437.PrimaryPart;
                        Weld.C0 = CFrame.new(0, 1, 0);
                        v1437.Parent = workspace.Thrown;
                        RaiseZIndex({
                            Count = 2,
                            FX = v1437
                        });
                        PlayAttachment(v1437);
                        task.wait(0.1);

                        if not (v1435 and v1435.IsPlaying) then
                            return;
                        end;

                        local u1438 = v1434._maid:give(v1433.Charge:Clone());
                        u1438:ScaleTo(0.5);
                        local Weld2 = Instance.new("Weld");
                        Weld2.Part0 = u1438.PrimaryPart;
                        Weld2.Part1 = v1436;
                        Weld2.Parent = u1438.PrimaryPart;
                        Weld2.C0 = CFrame.new(0, 1.2, 0);
                        u1438.Parent = workspace.Thrown;
                        RaiseZIndex({
                            Count = 1,
                            FX = u1438
                        });
                        LifeScale({
                            Scale = 0.8,
                            FX = u1438
                        });
                        PlayAttachment(u1438);
                        local u1439 = v1434._maid:give(Instance.new("NumberValue"));
                        v1434._maid:giveTask(u1439.Changed:Connect(function() -- Line: 6612
                            -- upvalues: u1438 (copy), u1439 (copy)
                            u1438:ScaleTo(u1439.Value);
                        end));
                        u1439.Value = 0.5;
                        ts:Create(u1439, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                            Value = 1.2
                        }):Play();
                        task.wait(0.65);

                        if not (v1435 and v1435.IsPlaying) then
                            return;
                        end;

                        shared.sfx({
                            SoundId = "rbxassetid://16699264098",
                            Volume = 8,
                            CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -3)
                        }):Play();
                        local v1440 = v1434._maid:give(v1433.Fire:Clone());
                        v1440:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 1, -3));
                        v1440.Parent = workspace.Thrown;
                        LifeScale({
                            Scale = 1.5,
                            FX = v1440
                        });
                        PlayAttachment(v1440);
                        local Torso = char:FindFirstChild("Torso");

                        if Torso and Torso:FindFirstChild("GreenAura") then
                            Able({
                                On = false,
                                FX = Torso.GreenAura
                            });
                        end;

                        local v1441 = v1434._maid:give(v1433.Final:Clone());
                        v1441:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.3, -3) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v1441.Parent = workspace.Thrown;
                        v1441:ScaleTo(0.6);
                        PlayAttachment(v1441);
                        LifeScale({
                            Scale = 0.7,
                            FX = v1441
                        });
                        u1438:Destroy();

                        for i = 1, 2 do
                            v1434.ItsWindTime = v1434._maid:give(v1433.Try:Clone());
                            local ItsWindTime = v1434.ItsWindTime;
                            local v1442 = PrimaryPart.CFrame * CFrame.new(0, 0.3, i * -2);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            ItsWindTime:SetPrimaryPartCFrame(v1442 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                            v1434.ItsWindTime:ScaleTo(i * 0.4);
                            v1434.ItsWindTime.Parent = workspace.Thrown;
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Model = v1434.ItsWindTime,
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                            });
                            local _ = i;
                        end;

                        v1434.Swirl = v1434._maid:give(v1433.Swirl:Clone());
                        local Swirl = v1434.Swirl;
                        local v1443 = PrimaryPart.CFrame * CFrame.new(0, 0.3, -2);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        Swirl:SetPrimaryPartCFrame(v1443 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                        v1434.Swirl:ScaleTo(0.7);
                        v1434.Swirl.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v1434.Swirl,
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                        v1434.Bru = v1434._maid:give(v1433.Bru:Clone());
                        local Bru = v1434.Bru;
                        local v1444 = PrimaryPart.CFrame * CFrame.new(0, 0.3, -5);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        Bru:SetPrimaryPartCFrame(v1444 * CFrame_Angles2(1.5707963267948966, math.rad(math_random_ret2), 0));
                        v1434.Bru:ScaleTo(0.55);
                        v1434.Bru.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v1434.Bru,
                            Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
                        });
                        v1434.SmokeRing2 = v1434._maid:give(v1433.SmokeRing2:Clone());
                        v1434.SmokeRing2:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0));
                        v1434.SmokeRing2:ScaleTo(0.4);
                        v1434.SmokeRing2.Parent = workspace.Thrown;
                        PlayAttachment(v1434.SmokeRing2);
                        v1434.Sm4 = v1434._maid:give(v1433.Sm4:Clone());
                        v1434.Sm4:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0));
                        v1434.Sm4:ScaleTo(0.4);
                        v1434.Sm4.Parent = workspace.Thrown;
                        PlayAttachment(v1434.Sm4);
                        v1434.Sm5 = v1434._maid:give(v1433.Sm5:Clone());
                        v1434.Sm5:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0));
                        v1434.Sm5:ScaleTo(0.7);
                        v1434.Sm5.Parent = workspace.Thrown;
                        PlayAttachment(v1434.Sm5);
                        task.wait(0.05);

                        if not (v1435 and v1435.IsPlaying) then
                            return;
                        end;

                        v1434.Swirl = v1434._maid:give(v1433.Swirl:Clone());
                        local Swirl2 = v1434.Swirl;
                        local v1445 = PrimaryPart.CFrame * CFrame.new(0, 0.3, -2.3);
                        local CFrame_Angles3 = CFrame.Angles;
                        local math_random_ret3 = math.random(0, 360);
                        Swirl2:SetPrimaryPartCFrame(v1445 * CFrame_Angles3(1.5707963267948966, math.rad(math_random_ret3), 0));
                        v1434.Swirl:ScaleTo(0.85);
                        v1434.Swirl.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v1434.Swirl,
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                        local v1446 = v1434._maid:give(v1433.BeamsRedux:Clone());
                        v1446:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, 0));
                        v1446:ScaleTo(1);

                        for _, descendant in pairs(v1446:GetDescendants()) do
                            if string.match(descendant.Name, "Far") then
                                local CFrame2 = descendant.CFrame;
                                descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, 10);
                                ts:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                    CFrame = CFrame2
                                }):Play();
                            else
                                descendant:IsA("Beam");
                            end;
                        end;

                        local u1447 = {};

                        for _, descendant in pairs(v1446:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                u1447[descendant] = descendant.TextureSpeed;
                            end;
                        end;

                        local u1448 = v1434._maid:give(Instance.new("NumberValue"));
                        v1434._maid:giveTask(u1448.Changed:Connect(function() -- Line: 6734
                            -- upvalues: u1447 (copy), u1448 (copy)
                            for i, v in pairs(u1447) do
                                i.TextureSpeed = v * u1448.Value;
                            end;
                        end));
                        u1448.Value = 3.5;
                        task.delay(0.1, function() -- Line: 6741
                            -- upvalues: ts (ref), u1448 (copy)
                            ts:Create(u1448, TweenInfo.new(0.76, Enum.EasingStyle.Sine), {
                                Value = 0.1
                            }):Play();
                        end);
                        local u1449 = {};

                        for _, descendant in pairs(v1446:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                u1449[descendant] = descendant.Transparency;
                            end;
                        end;

                        local u1450 = v1434._maid:give(Instance.new("NumberValue"));
                        v1434._maid:give(u1450.Changed:Connect(function() -- Line: 6753
                            -- upvalues: u1449 (copy), u1450 (copy)
                            for i, v in pairs(u1449) do
                                local Keypoints = v.Keypoints;

                                for i2, v2 in pairs(v.Keypoints) do
                                    Keypoints[i2] = NumberSequenceKeypoint.new(v2.Time, v2.Value * u1450.Value);
                                end;

                                i.Transparency = NumberSequence.new(Keypoints);
                            end;
                        end));
                        ts:Create(u1450, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                            Value = 1.2
                        }):Play();
                        u1450.Value = 1;
                        v1446.Parent = workspace.Thrown;
                    end;

                    local v1451 = v1434._maid:give(v1433.BeamsRedux:Clone());
                    v1451:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -1, -20) * CFrame.Angles(0, 3.141592653589793, 0));
                    v1451:ScaleTo(0.8);

                    for _, descendant in pairs(v1451:GetDescendants()) do
                        if string.match(descendant.Name, "Far") then
                            if string.match(descendant.Name, "Left") then
                                local v1452 = descendant.CFrame * CFrame.new(-22, 0, 0);
                                descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, -15);
                                ts:Create(descendant, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                    CFrame = v1452
                                }):Play();
                            else
                                local v1453 = descendant.CFrame * CFrame.new(22, 0, 0);
                                descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, -15);
                                ts:Create(descendant, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                    CFrame = v1453
                                }):Play();
                            end;
                        else
                            descendant:IsA("Beam");
                        end;
                    end;

                    local u1454 = {};

                    for _, descendant in pairs(v1451:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            u1454[descendant] = descendant.TextureSpeed;
                        end;
                    end;

                    local u1455 = v1434._maid:give(Instance.new("NumberValue"));
                    v1434._maid:giveTask(u1455.Changed:Connect(function() -- Line: 6802
                        -- upvalues: u1454 (copy), u1455 (copy)
                        for i, v in pairs(u1454) do
                            i.TextureSpeed = v * u1455.Value;
                        end;
                    end));
                    u1455.Value = 3.5;
                    task.delay(0.1, function() -- Line: 6809
                        -- upvalues: ts (ref), u1455 (copy)
                        ts:Create(u1455, TweenInfo.new(0.66, Enum.EasingStyle.Sine), {
                            Value = 0.1
                        }):Play();
                    end);
                    local u1456 = {};

                    for _, descendant in pairs(v1451:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            u1456[descendant] = descendant.Transparency;
                        end;
                    end;

                    local u1457 = v1434._maid:give(Instance.new("NumberValue"));
                    v1434._maid:give(u1457.Changed:Connect(function() -- Line: 6821
                        -- upvalues: u1456 (copy), u1457 (copy)
                        for i, v in pairs(u1456) do
                            local Keypoints = v.Keypoints;

                            for i2, v2 in pairs(v.Keypoints) do
                                Keypoints[i2] = NumberSequenceKeypoint.new(v2.Time, v2.Value * u1457.Value);
                            end;

                            i.Transparency = NumberSequence.new(Keypoints);
                        end;
                    end));
                    ts:Create(u1457, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                        Value = 1.2
                    }):Play();
                    u1457.Value = 1;
                    v1451.Parent = workspace.Thrown;

                    return CONTINUE;
                end;
            end,

            Ricochet = function(p1458, p1459, p1460, p1461) -- Line: 6838, Name: Ricochet
                -- upvalues: Shared (copy), emulateEnvironment (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), RaiseZIndex (copy), Able (copy), Lib (copy), CONTINUE (copy)
                local char = p1458.char;
                local id = p1458.id;
                local v1462 = nil;
                local PrimaryPart = char.PrimaryPart;
                local _ = Shared.script;
                local v1463, v1464 = emulateEnvironment(game.ReplicatedStorage.Resources.Ricochet, {}, 20);
                local _ = workspace.Thrown;
                local _ = task.wait;

                if p1458.Impact then
                    local v1465 = v1464._maid:give(v1463.Stomp:Clone());
                    v1465:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(-0.7853981633974483, 0, 0));
                    v1465.Parent = workspace.Thrown;
                    v1465:ScaleTo(2);
                    LifeScale({
                        Scale = 0.5,
                        FX = v1465
                    });
                    PlayAttachment(v1465);

                    if p1458.hit then
                        local v1466 = v1464._maid:give(v1463.YAY:Clone());
                        v1466:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(-0.7853981633974483, 0, 0));
                        v1466.Parent = workspace.Thrown;
                        v1466:ScaleTo(8);
                        LifeScale({
                            Scale = 0.4,
                            FX = v1466
                        });
                        PlayAttachment(v1466);
                        local v1467 = v1463.Upper:Clone();
                        v1467:ScaleTo(2.5);
                        v1467:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(-0.7853981633974483, 0, 0));
                        v1467.Parent = workspace.Thrown;
                        LifeScale({
                            Scale = 1,
                            FX = v1467
                        });
                        PlayAttachment(v1467);
                        local v1468 = v1463.BROO:Clone();
                        v1468:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(0.7853981633974483, -1.5707963267948966, 0));
                        v1468:ScaleTo(2.5);
                        PlayMesh({
                            T = 1,
                            Model = v1468,
                            Info = TweenInfo.new(1.15, Enum.EasingStyle.Exponential)
                        });
                        local v1469 = v1463.Flory:Clone();
                        v1469:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(0.7853981633974483, -1.5707963267948966, 0));
                        v1469:ScaleTo(0.7);
                        PlayMesh({
                            T = 1,
                            Model = v1469,
                            Info = TweenInfo.new(1.15, Enum.EasingStyle.Exponential)
                        });
                    end;

                    return;
                end;

                if p1458.Next then
                    local hit = p1458.hit;
                    local v1470 = v1463.YAY:Clone();
                    local Weld = Instance.new("Weld");
                    v1470:SetPrimaryPartCFrame(hit.Torso.CFrame);
                    v1470.Parent = workspace.Thrown;
                    Weld.Part0 = v1470.PrimaryPart;
                    Weld.Part1 = hit.Torso;
                    Weld.Parent = v1470;
                    RaiseZIndex({
                        Count = 10,
                        FX = v1470
                    });
                    LifeScale({
                        Scale = 1.5,
                        FX = v1470
                    });
                    v1470:ScaleTo(10);
                    PlayAttachment(v1470);
                    local v1471 = v1463.FinalLand:Clone();
                    v1471:SetPrimaryPartCFrame(hit.Torso.CFrame);
                    v1471.Parent = workspace.Thrown;
                    RaiseZIndex({
                        Count = 6,
                        FX = v1471
                    });
                    LifeScale({
                        Scale = 0.4,
                        FX = v1471
                    });
                    v1471:ScaleTo(2);
                    PlayAttachment(v1471);
                    task.wait(0.55);
                    p1458.rocks:ClearAllChildren();
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, workspace.Live };
                    local v1472 = game.Workspace:Raycast(hit.Torso.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

                    if v1472 then
                        for i = 1, 3 do
                            local v1473 = v1463.FinalLand:Clone();
                            v1473:SetPrimaryPartCFrame(CFrame.new(v1472.Position));
                            LifeScale({
                                FX = v1473,
                                Scale = i * 0.4
                            });
                            v1473.Parent = workspace.Thrown;
                            v1473:ScaleTo(i * 1);
                            PlayAttachment(v1473);
                            local _ = i;
                        end;

                        local v1474 = v1463.TatsuVa2r:Clone();
                        v1474:SetPrimaryPartCFrame(CFrame.new(v1472.Position));
                        v1474.Parent = workspace.Thrown;
                        RaiseZIndex({
                            Count = 1,
                            FX = v1474
                        });
                        LifeScale({
                            Scale = 0.3,
                            FX = v1474
                        });
                        v1474:ScaleTo(1);
                        PlayAttachment(v1474);
                        local v1475 = v1463.Impact2:Clone();
                        v1475:ScaleTo(1.5);
                        v1475:SetPrimaryPartCFrame(CFrame.new(v1472.Position) * CFrame.Angles(0, 0, 0));
                        v1475.Parent = workspace.Thrown;
                        LifeScale({
                            Scale = 2,
                            FX = v1475
                        });
                        PlayAttachment(v1475);
                        local v1476 = v1463.Smokey:Clone();
                        v1476:ScaleTo(1);
                        v1476:SetPrimaryPartCFrame(CFrame.new(v1472.Position) * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v1476,
                            Info = TweenInfo.new(1.2, Enum.EasingStyle.Exponential)
                        });
                        local v1477 = v1463.Smokey:Clone();
                        v1477:ScaleTo(1.5);
                        v1477:SetPrimaryPartCFrame(CFrame.new(v1472.Position) * CFrame.Angles(0, 0, -1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v1477,
                            Info = TweenInfo.new(1.4, Enum.EasingStyle.Exponential)
                        });
                        local v1478 = v1463.BROO2:Clone();
                        v1478:ScaleTo(4);
                        v1478:SetPrimaryPartCFrame(CFrame.new(v1472.Position) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Model = v1478,
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                    end;

                    return;
                end;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v1462 = v;
                        break;
                    end;
                end;

                if not (v1462 and v1462.IsPlaying) then
                    return;
                end;

                task.wait(1.6);

                if not (v1462 and v1462.IsPlaying) then
                    return;
                end;

                local v1479 = v1463.Flory2:Clone();
                v1479:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                v1479:ScaleTo(1.7);
                PlayMesh({
                    T = 1,
                    Model = v1479,
                    Info = TweenInfo.new(2.15, Enum.EasingStyle.Exponential)
                });
                local v1480 = v1464._maid:give(v1463.Grab:Clone());
                v1480:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.5, -1.2) * CFrame.Angles(-0.7853981633974483, 0, 0));
                v1480.Parent = workspace.Thrown;
                v1480:ScaleTo(1);
                LifeScale({
                    Scale = 1.3,
                    FX = v1480
                });
                PlayAttachment(v1480);
                task.wait(0.35);

                if not (v1462 and v1462.IsPlaying) then
                    return;
                end;

                local v1481 = v1464._maid:give(v1463.Spin2:Clone());
                local Weld = Instance.new("Weld");
                Weld.Part0 = v1481.PrimaryPart;
                Weld.Part1 = PrimaryPart;
                LifeScale({
                    Scale = 1,
                    FX = v1481
                });
                Weld.Parent = v1481;
                v1481.Parent = workspace.Thrown;
                Able({
                    On = true,
                    FX = v1481
                });
                task.wait(1.57);
                Able({
                    On = false,
                    FX = v1481
                });

                if v1462 and v1462.IsPlaying then
                    local v1482 = v1463.Smokey:Clone();
                    v1482:ScaleTo(1);
                    v1482:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                    PlayMesh({
                        T = 1,
                        Model = v1482,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                    });
                    local v1483 = v1463.Smokey:Clone();
                    v1483:ScaleTo(1.5);
                    v1483:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 9, 0) * CFrame.Angles(0, 0, -1.5707963267948966));
                    PlayMesh({
                        T = 1,
                        Model = v1483,
                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                    });
                    local v1484 = v1463.Upper:Clone();
                    v1484:ScaleTo(2.5);
                    v1484:SetPrimaryPartCFrame(Lib.getTorsoCF(char));
                    v1484.Parent = workspace.Thrown;
                    LifeScale({
                        Scale = 0.8,
                        FX = v1484
                    });
                    PlayAttachment(v1484);

                    return CONTINUE;
                end;
            end,

            MeteorEffect = function(u1485, p1486, p1487, p1488) -- Line: 7045, Name: MeteorEffect
                -- upvalues: Shared (copy), emulateEnvironment (copy), RaiseZIndex (copy), LifeScale (copy), incam (copy), PlayAttachment (copy), Lib (copy), ts (copy), Able (copy), PlayTween (copy), rnum (copy), PlayMesh (copy), plr (copy), legacy (copy), smartEmit (copy), CONTINUE (copy)
                local char = u1485.char;
                local id = u1485.id;
                local PrimaryPart = char.PrimaryPart;
                local u1489 = {};
                local _ = Shared.script;
                local u1490, u1491 = emulateEnvironment(game.ReplicatedStorage.Resources.Meteor, u1489, 12);
                local u1492 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u1492 = v;
                        break;
                    end;
                end;

                if u1492 and u1492.IsPlaying or u1485.meteor then
                    local _ = u1485.Target;
                    local gpos = u1485.gpos;
                    local u1493 = {
                        Position = gpos,
                        Hit = u1485.hit
                    };

                    if not u1493.Hit and (u1485.meteor and (u1485.Offset and typeof(gpos) == "Vector3")) then
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, workspace:FindFirstChild("Live") };
                        local v1494 = workspace:Raycast(gpos + Vector3.new(0, 8, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);
                        u1493.Hit = v1494 and v1494.Instance or workspace.Terrain;
                    end;

                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u1495;

                    if typeof(gpos) == "Vector3" then
                        u1495 = Destruction.RideKeep(gpos) or nil;
                    else
                        u1495 = nil;
                    end;

                    local function mNow() -- Line: 7085
                        -- upvalues: u1495 (copy), u1493 (copy), Destruction (copy), gpos (ref)
                        if type(u1495) == "table" then
                            u1493.Position = Destruction.RideGet(u1495);
                            gpos = u1493.Position;
                        end;

                        return u1493.Position;
                    end;

                    local CFrame_new_ret = CFrame.new((u1485.RootCFrame or PrimaryPart.CFrame).Position);
                    local u1496 = Destruction.RideKeep(CFrame_new_ret);
                    local u1497 = type(u1496) == "table" and game:GetService("RunService").RenderStepped or game:GetService("RunService").Heartbeat;

                    local function ThrowMeteor() -- Line: 7096
                        -- upvalues: u1493 (copy), char (copy), PrimaryPart (copy), u1485 (copy), u1490 (copy), u1491 (copy), RaiseZIndex (ref), LifeScale (ref), incam (ref), PlayAttachment (ref), u1495 (copy), Destruction (copy), gpos (ref), Lib (ref), ts (ref), Able (ref), PlayTween (ref), rnum (ref), PlayMesh (ref), plr (ref), Shared (ref), u1489 (copy), legacy (ref), smartEmit (ref)
                        if u1493.Hit then
                            char:SetPrimaryPartCFrame(CFrame.new(PrimaryPart.Position, u1485.Target.Position * Vector3.new(1, 0, 1) + Vector3.new(0, PrimaryPart.Position.Y, 0)));
                            local u1498 = u1490.Meteorite:Clone();
                            local Offset = u1485.Offset;
                            local CFrame_new_ret2 = CFrame.new(u1493.Position, Offset.Position);
                            local v1499 = CFrame.new(Offset.Position, CFrame_new_ret2.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                            local _, _, _ = v1499:ToOrientation();
                            u1498:SetPrimaryPartCFrame(v1499);
                            local v1500 = u1491._maid:give(u1490.Flash:Clone());
                            v1500:SetPrimaryPartCFrame(v1499 * CFrame.new(0, 250, 0));
                            v1500.Parent = workspace.Thrown;
                            v1500:ScaleTo(25);
                            RaiseZIndex({
                                Count = 100,
                                FX = v1500
                            });

                            for _, descendant in pairs(v1500:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Brightness = descendant.Brightness + 100;
                                    descendant.ZOffset = descendant.ZOffset + 300;
                                    descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") + 10);
                                end;
                            end;

                            LifeScale({
                                Scale = 0.5,
                                FX = v1500
                            });

                            if incam(v1500.PrimaryPart.Position) then
                                PlayAttachment(v1500);
                            end;

                            if u1485.snap then
                                return;
                            end;

                            task.spawn(function() -- Line: 7126
                                -- upvalues: Offset (copy), u1493 (ref)
                                if not workspace:GetAttribute("Raining") then
                                    return;
                                end;

                                local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                                local Position = Offset.Position;
                                local Position2 = u1493.Position;
                                local CLOUD_HEIGHT = SkySplit.CLOUD_HEIGHT;

                                if CLOUD_HEIGHT < Position.Y and Position2.Y < CLOUD_HEIGHT then
                                    local v1501 = (Position.Y - CLOUD_HEIGHT) / (Position.Y - Position2.Y);
                                    local v1502 = Position:Lerp(Position2, v1501);
                                    local v1503 = (Position2 - Position) * Vector3.new(1, 0, 1);
                                    task.wait((math.max(0, 3.4 * v1501 - 1.2)));
                                    SkySplit.Open("Circle", CFrame.lookAlong(Vector3.new(v1502.X, Position2.Y, v1502.Z), v1503.Magnitude > 0.01 and v1503.Unit or Vector3.new(0, 0, -1)), {
                                        Scale = 1.2,
                                        CloudPush = 510,
                                        LightTo = Position2
                                    });
                                end;
                            end);
                            task.delay(1.5, function() -- Line: 7141
                                -- upvalues: u1495 (ref), u1493 (ref), Destruction (ref), gpos (ref), CFrame_new_ret2 (copy), u1491 (ref), u1490 (ref), Lib (ref), char (ref), LifeScale (ref), ts (ref), Able (ref)
                                local v1504;

                                if type(u1495) == "table" then
                                    if type(u1495) == "table" then
                                        u1493.Position = Destruction.RideGet(u1495);
                                        gpos = u1493.Position;
                                    end;

                                    v1504 = u1493.Position or CFrame_new_ret2.Position;
                                else
                                    v1504 = CFrame_new_ret2.Position;
                                end;

                                local u1505 = u1491._maid:give(u1490.WindProj:Clone());
                                u1505:SetPrimaryPartCFrame(CFrame.new(Lib.getTorsoCF(char) * CFrame.new(0, 2, -2).Position, v1504) * CFrame.Angles(1.5707963267948966, 0, 0));
                                LifeScale({
                                    Scale = 0.5,
                                    FX = u1505
                                });
                                u1505.Parent = workspace.Thrown;
                                shared.sfx({
                                    SoundId = "rbxassetid://16738275545",
                                    Volume = 3,
                                    Parent = u1505.PrimaryPart
                                }):Play();
                                local u1506 = u1491._maid:give(Instance.new("NumberValue"));
                                u1491._maid:giveTask(u1506.Changed:Connect(function() -- Line: 7155
                                    -- upvalues: u1505 (copy), u1506 (copy)
                                    u1505:ScaleTo(u1506.Value);
                                end));
                                local v1507;

                                if type(u1495) == "table" then
                                    v1507 = Destruction.RideFrame(u1495.Ride);
                                else
                                    v1507 = false;
                                end;

                                if v1507 then
                                    local CFrame2 = u1505.PrimaryPart.CFrame;
                                    local CFrameValue = Instance.new("CFrameValue");
                                    CFrameValue.Value = CFrame2;
                                    ts:Create(CFrameValue, TweenInfo.new(1.1, Enum.EasingStyle.Linear), {
                                        Value = CFrame2 - CFrame2.Position + v1504
                                    }):Play();
                                    Destruction.RideFollow(u1505.PrimaryPart, CFrameValue, u1495.Ride, v1507:Inverse(), 1.2);
                                else
                                    ts:Create(u1505.PrimaryPart, TweenInfo.new(1.1, Enum.EasingStyle.Linear), {
                                        Position = CFrame_new_ret2.Position
                                    }):Play();
                                end;

                                task.wait(1);
                                Able({
                                    On = false,
                                    FX = u1505
                                });
                            end);
                            local v1508 = CFrame.new(CFrame_new_ret2.Position, v1499.Position) * CFrame.Angles(-1.5707963267948966, 0, 0);
                            local v1509;

                            if type(u1495) == "table" then
                                v1509 = Destruction.RideFrame(u1495.Ride);
                            else
                                v1509 = false;
                            end;

                            if v1509 then
                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = u1498.PrimaryPart.CFrame;
                                ts:Create(CFrameValue, TweenInfo.new(3.4, Enum.EasingStyle.Linear), {
                                    Value = v1508
                                }):Play();
                                Destruction.RideFollow(u1498.PrimaryPart, CFrameValue, u1495.Ride, v1509:Inverse(), 3.5);
                            else
                                ts:Create(u1498.PrimaryPart, TweenInfo.new(3.4, Enum.EasingStyle.Linear), {
                                    CFrame = v1508
                                }):Play();
                            end;

                            shared.sfx({
                                SoundId = "rbxassetid://16736625257",
                                RollOffMaxDistance = 150000,
                                RollOffMinDistance = 150000,
                                Volume = 3,
                                CFrame = u1498.PrimaryPart.CFrame
                            }):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://16736625130",
                                RollOffMaxDistance = 600,
                                Volume = 8,
                                Parent = u1498.PrimaryPart,
                                RollOffMode = Enum.RollOffMode.LinearSquare
                            }):Play();
                            task.delay(1.2, function() -- Line: 7200
                                -- upvalues: u1498 (copy), PlayTween (ref), rnum (ref)
                                for _, descendant in pairs(u1498:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        PlayTween(descendant, {
                                            EasingStyle = "Linear",
                                            Time = rnum(1.5, 2),
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                    end;
                                end;
                            end);

                            for _, descendant in pairs(u1498:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and (descendant.Parent.Name ~= "Debri" and descendant.Name ~= "FIYAAA") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 1.5, descendant.Lifetime.Max * 1.5);
                                    descendant:SetAttribute("EmitDelay", nil);
                                end;
                            end;

                            local u1510 = u1491._maid:give(Instance.new("NumberValue"));
                            u1491._maid:give(u1510.Changed:Connect(function() -- Line: 7217
                                -- upvalues: u1498 (copy), u1510 (copy)
                                u1498:ScaleTo(u1510.Value);
                            end));
                            u1510.Value = 0.1;
                            u1498.Parent = workspace.Thrown;
                            task.spawn(function() -- Line: 7223
                                -- upvalues: u1490 (ref), u1498 (copy), PlayMesh (ref), u1510 (copy)
                                local v1511 = tick();
                                local v1512 = u1490.TBottom:Clone();
                                v1512:ScaleTo(35);
                                v1512:SetPrimaryPartCFrame(u1498.PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0));
                                PlayMesh({
                                    T = 0,
                                    Model = v1512,
                                    Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                                });
                                local v1513 = u1490.TBottom:Clone();
                                v1513:ScaleTo(15);
                                v1513:SetPrimaryPartCFrame(u1498.PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0));
                                PlayMesh({
                                    T = 0,
                                    Model = v1513,
                                    Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                                });
                                task.wait(0.4);

                                while tick() - v1511 < 1.8 do
                                    local v1514 = u1490.TBottom:Clone();
                                    v1514:ScaleTo(1 * u1510.Value);
                                    v1514:SetPrimaryPartCFrame(u1498.PrimaryPart.CFrame * CFrame.Angles(0, 0, 0));
                                    PlayMesh({
                                        T = 0.8,
                                        Skip = true,
                                        Model = v1514,
                                        Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                                    });
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = v1514.PrimaryPart;
                                    Weld.Part1 = u1498.PrimaryPart;
                                    Weld.C0 = CFrame.Angles(3.141592653589793, 0, 0);
                                    Weld.Parent = v1514.PrimaryPart;
                                    task.wait(0.3);
                                end;
                            end);
                            ts:Create(u1510, TweenInfo.new(1.4, Enum.EasingStyle.Linear), {
                                Value = 30
                            }):Play();
                            CFrame.new(u1493.Position);
                            local v1515 = tick();

                            repeat
                                task.wait();
                            until tick() - v1515 > 3.35 or char:FindFirstChild("meteorexplode");

                            local CFrame_new = CFrame.new;

                            if type(u1495) == "table" then
                                u1493.Position = Destruction.RideGet(u1495);
                                gpos = u1493.Position;
                            end;

                            CFrame_new(u1493.Position);

                            for _, descendant in pairs(u1498:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                elseif descendant:IsA("BasePart") then
                                    descendant.Transparency = 1;
                                end;
                            end;

                            local v1516 = u1491._maid:give(u1490.ExploVar1:Clone());
                            v1516:SetPrimaryPartCFrame(CFrame.new(u1493.Position));
                            v1516.Parent = workspace.Thrown;
                            v1516:ScaleTo(14);
                            PlayAttachment(v1516);
                            shared.sfx({
                                SoundId = "rbxassetid://16736624985",
                                RollOffMaxDistance = 400,
                                Volume = 10,
                                CFrame = CFrame.new(u1493.Position),
                                RollOffMode = Enum.RollOffMode.LinearSquare
                            }):Play();
                            local Character = plr.Character;
                            local v1517;

                            if Character then
                                v1517 = Character.PrimaryPart;
                            else
                                v1517 = Character;
                            end;

                            if Character == u1485.char or v1517 and (v1517.Position - u1493.Position).magnitude <= 200 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 17,
                                    Last = 1
                                });
                            end;

                            task.delay(0, function() -- Line: 7293
                                -- upvalues: u1495 (ref), u1493 (ref), Destruction (ref), gpos (ref), u1490 (ref), ts (ref), incam (ref), rnum (ref), u1489 (ref), legacy (ref), smartEmit (ref), Shared (ref), u1485 (ref)
                                if type(u1495) == "table" then
                                    u1493.Position = Destruction.RideGet(u1495);
                                    gpos = u1493.Position;
                                end;

                                local _ = u1493.Position;
                                local v1518 = u1490.Explosion:Clone();
                                v1518:ScaleTo(4);
                                v1518:PivotTo(CFrame.new(gpos - Vector3.new(0, 4.35, 0)) * CFrame.Angles(-0, 0, 0));
                                v1518.Parent = workspace.Thrown;
                                game.Debris:AddItem(v1518, 10);
                                ts:Create(v1518.Mark.Decal, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                    Transparency = 1
                                }):Play();

                                for i = 1, incam(u1493.Position) and 36 or 12 do
                                    local Part = Instance.new("Part");
                                    local v1519 = rnum(1, 3);
                                    local v1520 = rnum(1, 3);
                                    Part.Size = Vector3.new(v1519, v1520, rnum(1, 3));
                                    local CFrame_new_ret3 = CFrame.new(u1493.Position + Vector3.new(0, 10, 0));
                                    local CFrame_Angles = CFrame.Angles;
                                    local v1521 = rnum(-360, 360);
                                    local math_rad_ret = math.rad(v1521);
                                    local v1522 = rnum(-360, 360);
                                    local math_rad_ret2 = math.rad(v1522);
                                    local v1523 = rnum(-360, 360);
                                    Part.CFrame = CFrame_new_ret3 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1523)));
                                    Part.CollisionGroup = "nocol";
                                    local Position = Part.Position;
                                    local v1524 = rnum(-1, 1);
                                    local v1525 = rnum(-1, 1);
                                    Part.Position = Position + Vector3.new(v1524, v1525, rnum(-1, 1));
                                    Part.Size = Part.Size * rnum(3, 3.5);
                                    Part.Material = Enum.Material.Rock;
                                    Part.Color = Color3.fromRGB(52, 41, 41);

                                    if math.random(1, 4) == 1 then
                                        Part.Color = BrickColor.new("Neon orange").Color;
                                        Part.Material = Enum.Material.Neon;
                                        Part.Size = Part.Size * 0.4;
                                    end;

                                    Part.Parent = workspace.Thrown;
                                    local BodyVelocity = Instance.new("BodyVelocity");
                                    BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                                    local v1526 = rnum(-15, 15);
                                    local v1527 = rnum(25, 45);
                                    BodyVelocity.Velocity = Vector3.new(v1526, v1527, rnum(-15, 15)) * 6;
                                    BodyVelocity.Parent = Part;
                                    game:GetService("Debris"):AddItem(BodyVelocity, 0.15);

                                    if math.random(1, 3) == 1 then
                                        task.delay(rnum(4, 8), function() -- Line: 7353
                                            -- upvalues: Part (copy)
                                            Part.CanCollide = false;
                                        end);
                                    else
                                        local u1528 = nil;
                                        u1528 = Part.Touched:Connect(function(p1529) -- Line: 7327
                                            -- upvalues: rnum (ref), Part (copy), u1528 (ref)
                                            if p1529.CollisionGroup ~= "nocol" then
                                                shared.sfx({
                                                    SoundId = ({ "rbxassetid://9943386552", "rbxassetid://9943386691", "rbxassetid://9943386842", "rbxassetid://9943386977", "rbxassetid://9943387069", "rbxassetid://9943387151", "rbxassetid://9943387221" })[math.random(1, 7)],
                                                    Volume = rnum(0.3, 0.4) * 4,
                                                    Parent = Part
                                                }):Play();
                                                task.delay(rnum(4, 8), function() -- Line: 7345
                                                    -- upvalues: Part (ref)
                                                    Part.CanCollide = false;
                                                end);

                                                return u1528:Disconnect();
                                            end;
                                        end);
                                        table.insert(u1489, u1528);
                                    end;

                                    table.insert(u1489, Part);
                                    local _ = i;
                                end;

                                local Hit = u1493.Hit;

                                if Hit then
                                    local v1530 = legacy.Wind:Clone();
                                    v1530.Parent = workspace.Thrown;
                                    v1530.Position = u1493.Position - Vector3.new(0, 25, 0);
                                    v1530.UpSmoke.Color = ColorSequence.new(Hit.Color);
                                    local UpSmoke = v1530.UpSmoke;
                                    local v1531, v1532 = require(game.ReplicatedStorage.Destruction).RidePart(u1493.Position);

                                    if v1531 and v1532 then
                                        local Attachment = Instance.new("Attachment");
                                        Attachment.CFrame = v1532:ToObjectSpace(v1530.CFrame);
                                        Attachment.Parent = v1531;
                                        UpSmoke.LockedToPart = true;
                                        UpSmoke.Parent = Attachment;
                                        game:GetService("Debris"):AddItem(Attachment, 6);
                                    end;

                                    smartEmit(UpSmoke, 25);
                                    game:service("Debris"):AddItem(v1530, 6);
                                end;

                                for i = 1, 2 do
                                    if type(u1495) == "table" then
                                        u1493.Position = Destruction.RideGet(u1495);
                                        gpos = u1493.Position;
                                    end;

                                    local _ = u1493.Position;
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = u1485.Seed,
                                        start = u1493.Position + Vector3.new(0, 0.2, 0),
                                        ["end"] = Vector3.new(0, -14, 0),
                                        size = i * 6,
                                        sizemult = i + 4,
                                        amount = 7,
                                        nodebris = true,
                                        NoUpSmoke = true,
                                        nosound = true,
                                        nosmoke = true,
                                        stronger = i == 1 and {
                                            minus = -3
                                        } or false
                                    });
                                    task.wait(0.095);
                                    local _ = i;
                                end;
                            end);
                            task.delay(0.1, function() -- Line: 7400
                                -- upvalues: u1495 (ref), u1493 (ref), Destruction (ref), gpos (ref), u1490 (ref), PrimaryPart (ref), PlayMesh (ref)
                                local CFrame_new2 = CFrame.new;

                                if type(u1495) == "table" then
                                    u1493.Position = Destruction.RideGet(u1495);
                                    gpos = u1493.Position;
                                end;

                                local v1533 = CFrame_new2(u1493.Position);

                                for i = 1, 2 do
                                    local v1534 = u1490.BROO:Clone();
                                    v1534:ScaleTo(i * 6);
                                    v1534:SetPrimaryPartCFrame(v1533 * CFrame.new(0, 0.5, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 1,
                                        Model = v1534,
                                        Info = TweenInfo.new(i * 2, Enum.EasingStyle.Sine)
                                    });
                                    local _ = i;
                                end;
                            end);
                            task.spawn(function() -- Line: 7411
                                -- upvalues: u1495 (ref), u1493 (ref), Destruction (ref), gpos (ref), u1490 (ref), rnum (ref), PrimaryPart (ref), PlayMesh (ref)
                                for i = 1, 9 do
                                    local CFrame_new2 = CFrame.new;

                                    if type(u1495) == "table" then
                                        u1493.Position = Destruction.RideGet(u1495);
                                        gpos = u1493.Position;
                                    end;

                                    local v1535 = CFrame_new2(u1493.Position);
                                    local v1536 = u1490.WindTime:Clone();
                                    v1536:ScaleTo(rnum(6, 9, 5));
                                    local v1537 = v1535 * CFrame.new(0, 0.5, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-15, 15);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-15, 15);
                                    v1536:SetPrimaryPartCFrame(v1537 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    PlayMesh({
                                        T = 0.9,
                                        Model = v1536,
                                        Info = TweenInfo.new(rnum(0.45, 0.75), Enum.EasingStyle.Sine)
                                    });
                                    task.wait(0.05);
                                    local _ = i;
                                end;
                            end);

                            for i = 1, 4 do
                                local CFrame_new2 = CFrame.new;

                                if type(u1495) == "table" then
                                    u1493.Position = Destruction.RideGet(u1495);
                                    gpos = u1493.Position;
                                end;

                                local v1538 = CFrame_new2(u1493.Position);
                                local v1539 = u1491._maid:give(u1490.Whirl:Clone());
                                local v1540 = v1538 * CFrame.new(0, 3, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v1541 = rnum(-15, 15);
                                local math_rad_ret = math.rad(v1541);
                                local v1542 = rnum(0, 360);
                                local math_rad_ret2 = math.rad(v1542);
                                local v1543 = rnum(-15, 15);
                                v1539:SetPrimaryPartCFrame(v1540 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1543))));
                                v1539:ScaleTo(rnum(3, 4.5) * i);
                                LifeScale({
                                    FX = v1539,
                                    Scale = rnum(0.7, 0.9)
                                });
                                v1539.Parent = workspace.Thrown;
                                PlayAttachment(v1539);
                                task.wait(0.1);
                                local _ = i;
                            end;
                        end;
                    end;

                    if u1485.meteor or u1485.snap then
                        return ThrowMeteor();
                    end;

                    local function Fire() -- Line: 7439
                        -- upvalues: u1492 (ref), Lib (ref), char (copy), u1491 (copy), u1490 (copy), LifeScale (ref), PlayAttachment (ref), Able (ref), PlayMesh (ref)
                        if not u1492.IsPlaying then
                            return;
                        end;

                        local v1544 = Lib.getTorsoCF(char) * CFrame.Angles(-0.7853981633974483, 0, 0) * CFrame.new(0, -3, 0);
                        local v1545 = u1491._maid:give(u1490.Fire:Clone());
                        v1545:SetPrimaryPartCFrame(v1544);
                        v1545.Parent = workspace.Thrown;
                        v1545:ScaleTo(4);
                        LifeScale({
                            Scale = 0.7,
                            FX = v1545
                        });
                        PlayAttachment(v1545);
                        local Torso = char:FindFirstChild("Torso");

                        if Torso and Torso:FindFirstChild("GreenAura") then
                            Able({
                                On = false,
                                FX = Torso.GreenAura
                            });
                        end;

                        local v1546 = u1491._maid:give(u1490.Final:Clone());
                        v1546:SetPrimaryPartCFrame(v1544 * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v1546.Parent = workspace.Thrown;
                        v1546:ScaleTo(2.4);
                        PlayAttachment(v1546);
                        LifeScale({
                            Scale = 0.7,
                            FX = v1546
                        });
                        local v1547 = u1491._maid:give(u1490.Effect:Clone());
                        v1547:SetPrimaryPartCFrame(v1544 * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v1547.Parent = workspace.Thrown;
                        v1547:ScaleTo(32);
                        LifeScale({
                            Scale = 1.6,
                            FX = v1547
                        });
                        PlayAttachment(v1547);

                        for i = 1, 2 do
                            u1491.ItsWindTime = u1491._maid:give(u1490.Try:Clone());
                            local ItsWindTime = u1491.ItsWindTime;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            ItsWindTime:SetPrimaryPartCFrame(v1544 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                            u1491.ItsWindTime:ScaleTo(i * 0.4);
                            u1491.ItsWindTime.Parent = workspace.Thrown;
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Model = u1491.ItsWindTime,
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                            });
                            local _ = i;
                        end;

                        u1491.Swirl = u1491._maid:give(u1490.Swirl:Clone());
                        local Swirl = u1491.Swirl;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        Swirl:SetPrimaryPartCFrame(v1544 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                        u1491.Swirl:ScaleTo(2.8);
                        u1491.Swirl.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = u1491.Swirl,
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                        u1491.Bru = u1491._maid:give(u1490.Bru:Clone());
                        local Bru = u1491.Bru;
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        Bru:SetPrimaryPartCFrame(v1544 * CFrame_Angles2(1.5707963267948966, math.rad(math_random_ret2), 0));
                        u1491.Bru:ScaleTo(2.2);
                        u1491.Bru.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = u1491.Bru,
                            Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
                        });
                        task.wait(0.05);

                        if not u1492.IsPlaying then
                            return;
                        end;

                        u1491.Swirl = u1491._maid:give(u1490.Swirl:Clone());
                        local Swirl2 = u1491.Swirl;
                        local CFrame_Angles3 = CFrame.Angles;
                        local math_random_ret3 = math.random(0, 360);
                        Swirl2:SetPrimaryPartCFrame(v1544 * CFrame_Angles3(1.5707963267948966, math.rad(math_random_ret3), 0));
                        u1491.Swirl:ScaleTo(3.4);
                        u1491.Swirl.Parent = workspace.Thrown;
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = u1491.Swirl,
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                    end;

                    local function u1555() -- Line: 7502
                        -- upvalues: u1492 (ref), u1491 (copy), rnum (ref), u1490 (copy), Destruction (copy), u1496 (copy), ts (ref), PlayTween (ref), u1497 (copy)
                        if not u1492.IsPlaying then
                            return;
                        end;

                        task.wait(0.2);

                        if not u1492.IsPlaying then
                            return;
                        end;

                        local u1548 = true;
                        task.delay(6, function() -- Line: 7511
                            -- upvalues: u1548 (ref)
                            u1548 = false;
                        end);
                        local v1549 = {};

                        for i = 1, 8 do
                            local u1550 = u1491._maid:give(Instance.new("NumberValue"));
                            local v1551 = u1491._maid:give(Instance.new("NumberValue"));
                            local v1552 = u1491._maid:give(Instance.new("NumberValue"));
                            local v1553 = rnum(0, 360);
                            local u1554 = u1491._maid:give(u1490.Trail:Clone());
                            u1554.PrimaryPart.CFrame = Destruction.RideGet(u1496);

                            if type(u1496) == "table" then
                                u1554.PrimaryPart:SetAttribute("RideOwn", true);
                            end;

                            v1549[u1554] = {
                                Dist = u1550,
                                Height = v1551,
                                Spin = v1552,
                                Rot = v1553
                            };
                            u1550.Value = rnum(3, 6);
                            ts:Create(u1550, TweenInfo.new(1.25, Enum.EasingStyle.Sine), {
                                Value = rnum(11, 25)
                            }):Play();
                            ts:Create(v1551, TweenInfo.new(rnum(1.5, 3.2), Enum.EasingStyle.Sine), {
                                Value = 47
                            }):Play();
                            ts:Create(v1552, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                Value = rnum(10, 25)
                            }):Play();
                            u1554.Parent = workspace.Thrown;
                            task.delay(1.25, function() -- Line: 7529
                                -- upvalues: ts (ref), u1550 (copy), u1554 (copy), PlayTween (ref)
                                ts:Create(u1550, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    Value = 0
                                }):Play();

                                for _, descendant in pairs(u1554:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 1,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                    end;
                                end;
                            end);
                            local _ = i;
                        end;

                        tick();

                        while u1548 do
                            for i, v in pairs(v1549) do
                                if i.PrimaryPart then
                                    i.PrimaryPart.CFrame = Destruction.RideGet(u1496) * CFrame.Angles(0, 0 + v.Spin.Value, 0) * CFrame.new(0, v.Height.Value, v.Dist.Value);
                                end;
                            end;

                            if not u1492.IsPlaying then
                                break;
                            end;

                            u1497:Wait();
                        end;
                    end;

                    task.delay(0.3, function() -- Line: 7558, Name: Up
                        -- upvalues: u1492 (ref), u1555 (copy), u1490 (copy), PrimaryPart (copy), PlayMesh (ref), u1491 (copy), LifeScale (ref), PlayAttachment (ref), char (copy), Able (ref), plr (ref), Shared (ref), ts (ref)
                        if not u1492.IsPlaying then
                            return;
                        end;

                        task.spawn(u1555);
                        task.wait(0.2);

                        if not u1492.IsPlaying then
                            return;
                        end;

                        local v1556 = u1490.Bottom:Clone();
                        local v1557 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v1556:SetPrimaryPartCFrame(v1557 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                        v1556:ScaleTo(4);
                        PlayMesh({
                            T = 0.7,
                            EndT = 1,
                            Model = v1556,
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Circular)
                        });
                        local v1558 = u1490.MainWave2:Clone();
                        v1558:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                        v1558:ScaleTo(1.4);
                        PlayMesh({
                            T = 0.7,
                            EndT = 1,
                            Model = v1558,
                            Info = TweenInfo.new(0.24, Enum.EasingStyle.Circular)
                        });
                        local v1559 = u1490.MainWave2:Clone();
                        v1559:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                        v1559:ScaleTo(1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 0,
                            Model = v1559,
                            Info = TweenInfo.new(0.16, Enum.EasingStyle.Circular)
                        });
                        local v1560 = u1491._maid:give(u1490.General:Clone());
                        v1560:SetPrimaryPartCFrame(v1556.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                        v1560.Parent = workspace.Thrown;
                        v1560:ScaleTo(3);
                        LifeScale({
                            Scale = 2,
                            FX = v1560
                        });
                        PlayAttachment(v1560);
                        local v1561 = u1491._maid:give(u1490.Perp:Clone());
                        v1561:SetPrimaryPartCFrame(v1556.PrimaryPart.CFrame * CFrame.Angles(0, 0, 0));
                        v1561.Parent = workspace.Thrown;
                        v1561:ScaleTo(6);
                        LifeScale({
                            Scale = 2,
                            FX = v1561
                        });
                        PlayAttachment(v1561);
                        task.wait(0.05);

                        if not u1492.IsPlaying then
                            return;
                        end;

                        task.delay(0.4, function() -- Line: 7602
                            -- upvalues: u1492 (ref), char (ref), u1491 (ref), u1490 (ref), Able (ref), PlayAttachment (ref), plr (ref), Shared (ref), LifeScale (ref), ts (ref)
                            if not u1492.IsPlaying then
                                return;
                            end;

                            local u1562 = char:FindFirstChild("Left Arm");

                            if u1562 then
                                local u1563 = u1491._maid:give(u1490.TatsuCMON:Clone());
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = u1563.PrimaryPart;
                                Weld.Part1 = u1562;
                                Weld.C0 = CFrame.new(0, 2, 0);
                                Weld.Parent = u1563.PrimaryPart;
                                Able({
                                    On = false,
                                    FX = u1563
                                });
                                u1563.Parent = workspace.Thrown;
                                task.delay(0.45, function() -- Line: 7617
                                    -- upvalues: u1492 (ref), u1491 (ref), u1490 (ref), u1562 (copy), PlayAttachment (ref), char (ref), plr (ref), Shared (ref), Able (ref), u1563 (copy), LifeScale (ref)
                                    if not u1492.IsPlaying then
                                        return;
                                    end;

                                    local v1564 = u1491._maid:give(u1490.MANFRICK:Clone());
                                    v1564:SetPrimaryPartCFrame(u1562.CFrame * CFrame.new(0, -1, 0));
                                    v1564.Parent = workspace.Thrown;
                                    v1564:ScaleTo(3);
                                    PlayAttachment(v1564);

                                    if char == plr.Character then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 5
                                        });
                                    end;

                                    task.wait(0.1);
                                    Able({
                                        On = true,
                                        FX = u1563
                                    });
                                    task.wait(2.25);
                                    v1564:ScaleTo(6);

                                    for _, descendant in pairs(v1564:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant:SetAttribute("EmitDelay", 0);
                                        end;
                                    end;

                                    LifeScale({
                                        Scale = 0.5,
                                        FX = v1564
                                    });
                                    PlayAttachment(v1564);
                                end);
                                u1563:ScaleTo(0.5);
                                task.wait(3);
                                Able({
                                    On = false,
                                    FX = u1563
                                });

                                for _, descendant in pairs(u1563:GetDescendants()) do
                                    if descendant:IsA("PointLight") then
                                        ts:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                            Brightness = 0
                                        }):Play();
                                    end;
                                end;
                            end;
                        end);
                        local v1565 = u1490.Shock:Clone();
                        v1565:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0));
                        v1565:ScaleTo(0.8);
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v1565,
                            Info = TweenInfo.new(0.4, Enum.EasingStyle.Quad)
                        });
                        local v1566 = u1490.Twirly:Clone();
                        v1566:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -4, 0));
                        v1566:ScaleTo(3);
                        PlayMesh({
                            T = 0.9,
                            EndT = 1,
                            Model = v1566,
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                        });
                        local v1567 = u1490.Windy:Clone();
                        v1567:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                        v1567:ScaleTo(1.4);
                        PlayMesh({
                            T = 0.9,
                            EndT = 1,
                            Model = v1567,
                            Info = TweenInfo.new(0.9, Enum.EasingStyle.Quad)
                        });
                        local v1568 = u1490.Uppy:Clone();
                        local CFrame2 = PrimaryPart.CFrame;
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        v1568:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                        v1568:ScaleTo(1.52);
                        PlayMesh({
                            T = 0.3,
                            EndT = 1,
                            Model = v1568,
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                        });
                    end);

                    return CONTINUE;
                end;
            end,

            ExpulsivePush = function(p1569, p1570, p1571, p1572) -- Line: 7692, Name: ExpulsivePush
                -- upvalues: emulateEnvironment (copy), RaiseZIndex (copy), LifeScale (copy), ts (copy), Able (copy), PlayAttachment (copy), rnum (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p1569.char;
                local id = p1569.id;
                local PrimaryPart = char.PrimaryPart;
                local v1573 = {};
                local u1574, v1575 = emulateEnvironment(game.ReplicatedStorage.Resources.CrushingPush, v1573, 5);
                local u1576 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u1576 = v;
                        break;
                    end;
                end;

                if not (u1576 and u1576.IsPlaying) then
                    return;
                end;

                table.insert(v1573, char.Humanoid.AnimationPlayed:Connect(function(p1577) -- Line: 7712
                    -- upvalues: u1576 (ref)
                    if p1577.Animation.AnimationId == "rbxassetid://16699717165" then
                        u1576 = p1577;
                    end;
                end));
                local u1578 = v1575._maid:give(u1574.Proj:Clone());
                u1578:ScaleTo(1.6);
                local Weld = Instance.new("Weld");
                Weld.Part0 = u1578.PrimaryPart;
                Weld.Part1 = char.Torso;
                Weld.Parent = u1578.PrimaryPart;
                RaiseZIndex({
                    Count = 3,
                    FX = u1578
                });
                u1578.Parent = workspace.Thrown;
                local u1579 = v1575._maid:give(Instance.new("NumberValue"));
                v1575._maid:give(u1579.Changed:Connect(function() -- Line: 7728
                    -- upvalues: u1578 (copy), u1579 (copy)
                    u1578:ScaleTo(u1579.Value);
                end));
                u1579.Value = 1.6;
                LifeScale({
                    Scale = 0.7,
                    FX = u1578
                });
                ts:Create(u1579, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                    Value = 5
                }):Play();
                task.delay(0.6, function() -- Line: 7736
                    -- upvalues: Able (ref), u1578 (copy)
                    Able({
                        On = false,
                        FX = u1578
                    });
                end);
                shared.sfx({
                    SoundId = "rbxassetid://16600477972",
                    Volume = 2.75,
                    Parent = PrimaryPart
                }):Play();
                task.wait(0.533);

                if u1576 and u1576.IsPlaying then
                    local v1580 = { CFrame.new(-3, 0, -1.5), CFrame.new(3, 0, -1.5) * CFrame.Angles(0, 3.141592653589793, 0) };

                    for _, v in pairs(v1580) do
                        local u1581 = u1574.SideBlast:Clone();
                        u1581:SetPrimaryPartCFrame(PrimaryPart.CFrame * v);
                        u1581.Parent = workspace.Thrown;
                        u1581:ScaleTo(0.5);
                        PlayAttachment(u1581);
                        local v1582 = u1574.Effect:Clone();
                        v1582:SetPrimaryPartCFrame(PrimaryPart.CFrame * v);
                        v1582.Parent = workspace.Thrown;
                        v1582:ScaleTo(8);
                        PlayAttachment(v1582);
                        task.delay(0.1, function() -- Line: 7764
                            -- upvalues: u1576 (ref), u1574 (copy), rnum (ref), PlayMesh (ref), u1581 (copy)
                            if not (u1576 and u1576.IsPlaying) then
                                return;
                            end;

                            for i = 1, 4 do
                                local v1583;

                                if math.random(1, 2) == 1 then
                                    v1583 = u1574.WindTime:Clone();
                                else
                                    v1583 = u1574.WindTime2:Clone();
                                end;

                                v1583:ScaleTo(rnum(0.6, 1) + 1);
                                local v1584 = {
                                    T = 0.9,
                                    Model = v1583
                                };
                                local CFrame2 = u1581.PrimaryPart.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local v1585 = rnum(0, 360);
                                v1584.Anchor = CFrame2 * CFrame_Angles(1.5707963267948966, math.rad(v1585), 1.5707963267948966);
                                v1584.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                PlayMesh(v1584);
                                local _ = i;
                            end;
                        end);
                    end;

                    local v1586 = u1574.Effect:Clone();
                    v1586:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                    v1586.Parent = workspace.Thrown;
                    v1586:ScaleTo(8);
                    RaiseZIndex({
                        Count = 2,
                        FX = v1586
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v1586
                    });
                    PlayAttachment(v1586);

                    return CONTINUE;
                end;
            end
        };
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;