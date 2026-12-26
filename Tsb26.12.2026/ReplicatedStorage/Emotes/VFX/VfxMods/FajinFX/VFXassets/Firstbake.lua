-- ModuleScript: Firstbake
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinFX/VFXassets/Firstbake

-- Decompiled with Potassium's decompiler.

return function(p1, u2: userdata?) -- Line: 3
    if p1 then
        if typeof(p1) == "Vector3" then
            p1 = CFrame.new(p1);
        elseif typeof(p1) ~= "CFrame" then
            p1 = nil;
        end;
    end;

    local u3 = p1 or CFrame.new(0, 0, 0);
    local FajinFX = game.ReplicatedStorage.Emotes.VFX.VfxMods.FajinFX;
    local v4 = {
        WindSidesOut2 = FajinFX.VFXassets.ChargeEmitMeshes.WindSidesOut2,
        RingDown = FajinFX.VFXassets.ChargeEmitMeshes.RingDown,
        ImpactIN = FajinFX.VFXassets.ChargeEmitMeshes.ImpactIN,
        ImpactDownSpread = FajinFX.VFXassets.ChargeEmitMeshes.ImpactDownSpread,
        RedSpikyout = FajinFX.VFXassets.ChargeEmitMeshes.RedSpikyout,
        WindSidesOut = FajinFX.VFXassets.ChargeEmitMeshes.WindSidesOut
    };
    local v5 = {
        [v4.WindSidesOut] = {
            General = {
                Tween_Duration = 0.5,
                Transparency = 0,
                Offset = CFrame.new(0.499969482, -16.5294781, 0.25, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(15.140306, 3.2084162, 15.140306),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0.5, -17.2718716, 0.25, -0.923235893, 0, 0.384233654, 0, 1, 0, -0.384233654, 0, -0.923235893),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(15.140307, 3.2084162, 15.140307),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.96078, 1.96078, 1.96078)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        },
        [v4.ImpactDownSpread] = {
            General = {
                Tween_Duration = 0.2,
                Transparency = 0,
                Offset = CFrame.new(0.0714416504, 1.90734863e-6, 0.135575294, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.0010000467, 4.0025187, 0.0010846853),
                    Transparency = 0,
                    CFrame = u3 * CFrame.new(0.0714416504, -17.3158951, 0.135575294, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                    Color = Color3.new(0.337255, 0, 0.00392157)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        },
        [v4.ImpactIN] = {
            General = {
                Tween_Duration = 0.2,
                Transparency = 0,
                Offset = CFrame.new(0, -15.2184057, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.0014166668, 17, 0.0014166668),
                    Transparency = 0,
                    CFrame = u3 * CFrame.new(0, -10.3760834, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                    Color = Color3.new(1, 0.309804, 0.321569)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.WindSidesOut2] = {
            General = {
                Tween_Duration = 0.7,
                Transparency = 0,
                Offset = CFrame.new(0.499969482, -9.90991497, 0.25, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(8.992663, 9.54768, 8.992663),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0.5, -15.6022396, 0.25, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(8.992664, 9.54768, 8.992664),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.96078, 1.96078, 1.96078)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            }
        },
        [v4.RingDown] = {
            General = {
                Tween_Duration = 0.3,
                Transparency = 0.3,
                Offset = CFrame.new(0.103820801, -16.3303814, 0.249743462, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(9.004215, 0.8122597, 9.004217),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0.103820801, -18.6988983, 0.249743462, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                    Color = Color3.new(0.705882, 0.705882, 0.705882)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.RedSpikyout] = {
            General = {
                Tween_Duration = 1,
                Transparency = 0.8,
                Offset = CFrame.new(0.499969482, -19.2849121, 0.25, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(13.75, 11.292545, 13.75),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0.5, -13.7298069, 0.25, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(13.750851, 11.292544, 13.750851),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.96078, 1.96078, 1.96078)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        }
    };

    for i, v in pairs(v5) do
        if i and i:FindFirstChild("Start") then
            task.spawn(function() -- Line: 236, Name: Emit
                -- upvalues: i (copy), v (copy), u3 (copy), u2 (copy)
                local v6 = i.Start:Clone();
                game.Debris:AddItem(v6, 10);
                v6.Name = i.Name;
                v6.Transparency = v.General.Transparency;

                if v6:FindFirstChildOfClass("Decal") then
                    v6:FindFirstChildOfClass("Decal").Transparency = v.General.Transparency;
                    v6.Transparency = 1;
                end;

                v6.Anchored = true;
                v6.CanCollide = false;
                v6.CanQuery = false;
                v6.CanTouch = false;
                v6.Locked = true;
                v6.CFrame = u3 * v.General.Offset;
                v6.Parent = u2;
                game:GetService("TweenService"):Create(v6, TweenInfo.new(v.General.Tween_Duration, v.BasePart.Tween.Easing_Style, v.BasePart.Tween.Easing_Direction), v.BasePart.Property):Play();

                if v.Decal then
                    game:GetService("TweenService"):Create(v6:FindFirstChildOfClass("Decal"), TweenInfo.new(v.General.Tween_Duration, v.Decal.Tween.Easing_Style, v.Decal.Tween.Easing_Direction), v.Decal.Property):Play();
                end;

                if v.Mesh then
                    game:GetService("TweenService"):Create(v6:FindFirstChildOfClass("SpecialMesh"), TweenInfo.new(v.General.Tween_Duration, v.Mesh.Tween.Easing_Style, v.Mesh.Tween.Easing_Direction), v.Mesh.Property):Play();
                end;

                task.delay(v.General.Tween_Duration, v6.Destroy, v6);
            end);
        end;
    end;
end;