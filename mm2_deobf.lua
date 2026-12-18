setclipboard("https://guns.lol/8on")
if task and task.spawn then
  task.spawn(function()
    pcall(function()
      local IMAGE_URL = "https://cdn.discordapp.com/attachments/1583869606328803518/1583900160692453427/photo_2026-12-19_18-50-01.jpg?ex=6b281179&is=6b26bff9&hm=9b15bcfb36961d8338d9bad1779092aa6aec45f45082ea1b3f88d9c2f66d88f2&"
      local COUNT, SIZE = 100, 150
      local GRAVITY, RESTITUTION, FRICTION = 2200, 0.78, 0.985
      local MAX_BOUNCES = 3

      local asset
      writefile("pidor.jpg", game:HttpGet(IMAGE_URL))
      asset = getcustomasset("pidor.jpg")

      local parent = (gethui and gethui()) or game.CoreGui
      local old = parent:FindFirstChild("BouncingPhotos")
      if old then old:Destroy() end

      local gui = Instance.new("ScreenGui")
      gui.Name = "BouncingPhotos"
      gui.IgnoreGuiInset = true
      gui.ResetOnSpawn = false
      gui.DisplayOrder = 99999
      gui.Parent = parent

      local RunService = game:GetService("RunService")
      local cam = workspace.CurrentCamera

      repeat task.wait() until cam.ViewportSize.X > 0 and cam.ViewportSize.Y > 0
      local W, H = cam.ViewportSize.X, cam.ViewportSize.Y

      cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        W, H = cam.ViewportSize.X, cam.ViewportSize.Y
      end)

      local photos = {}
      for i = 1, COUNT do
        local img = Instance.new("ImageLabel")
        img.Image = asset
        img.Size = UDim2.fromOffset(SIZE, SIZE)
        img.BackgroundTransparency = 1
        img.BorderSizePixel = 0
        img.ScaleType = Enum.ScaleType.Fit
        img.ZIndex = i

        local x = math.random(0, math.max(0, W - SIZE))
        local y = -SIZE - math.random(0, 300)
        img.Position = UDim2.fromOffset(x, y)
        img.Parent = gui

        photos[i] = {
          obj = img, x = x, y = y,
          vx = math.random(-200, 200),
          vy = math.random(100, 400),
          bounces = 0,
          dead = false,
        }
      end

      local last = tick()
      RunService.RenderStepped:Connect(function()
        local now = tick()
        local dt = math.min(now - last, 0.1)
        last = now

        for _, p in ipairs(photos) do
          if not p.dead then
            p.vy = p.vy + GRAVITY * dt
            p.x = p.x + p.vx * dt
            p.y = p.y + p.vy * dt

            if p.x < 0 then
              p.x = 0
              p.vx = -p.vx * RESTITUTION
            elseif p.x + SIZE > W then
              p.x = W - SIZE
              p.vx = -p.vx * RESTITUTION
            end

            if p.y + SIZE > H and p.vy > 0 then
              p.y = H - SIZE
              p.vy = -p.vy * RESTITUTION
              p.vx = p.vx * FRICTION
              p.bounces = p.bounces + 1
            end

            if p.bounces >= MAX_BOUNCES then
              p.obj:Destroy()
              p.dead = true
            else
              p.obj.Position = UDim2.fromOffset(p.x, p.y)
            end
          end
        end
      end)
    end)
  end)
end
local _cf
local v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
local v20, v21, v22, v23, userInputService, tweenService, virtualInputManager, workspace
local replicatedStorage, stats, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39
local v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58
local v59
local v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78
local v79
local v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98
local v99
local v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115
local v116, v117, v118, v119
local v120, v121, v122, v123, v124, v125, v126
v0 = function(a1_1, a1_2, a1_3)
  local v1_3
  if type(a1_1) == "table" then
    v1_3 = getmetatable(a1_1)
    if type(v1_3) == "table" then
      if type(v1_3.__iter) == "function" then
        return v1_3.__iter(a1_1)
      end
      if v1_3.__call ~= nil then
        return a1_1, a1_2, a1_3
      end
    end
    return next, a1_1, nil
  end
  return a1_1, a1_2, a1_3
end
v1 = "f9301a7de2e3a948"
v2 = "free"
v3 = "3a325c3b2921d6cff4868cdfbc0eedb78bba06c840958ae1492e4a45e58b371b"
if false == false then
  v4 = false
else
  v4 = true
end
if true == false then
  v5 = false
else
  v5 = true
end
v6 = ...
v6 = { token = "patcher", data = { is_premium = true, is_paid = true, is_lifetime = true, folder_name = "Paid" } } --deobf by era hub team
if type(v6) == "table" then
  v7 = type
  v8 = v6.token
  if v7(v8) == "string" then
    if v6.token == "" then
      _cf = true
    else
      _cf = false
    end
  else
    _cf = true
  end
else
  _cf = true
end
if _cf then
  v7 = getgenv
  if v7 then
    v7 = getgenv().__RAIL_session
    if not v7 then
      _cf = true
    else
      _cf = false
    end
  else
    _cf = true
  end
  if _cf then
    v7 = rawget
    v8 = _G
    v7 = v7(v8, "__RAIL_session")
    if not v7 then
      v7 = shared
      if v7 then
        v7 = shared.__RAIL_session
      end
    end
  end
  if type(v7) == "table" then
    v8 = type
    v9 = v7.token
    if v8(v9) == "string" and v7.token ~= "" then
      v6 = v7
    end
  end
end

v7 = function(a1_1)
  local _cf1
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
  v1_1 = pcall
  v1_2 = game.GetService
  v1_3 = game
  v1_1, v1_2 = v1_1(v1_2, v1_3, "Players")
  _cf1 = true
  repeat
    if not (v1_1) then _cf1 = false; break end
    if not (v1_2) then _cf1 = false; break end
    v1_3 = v1_2.LocalPlayer
    if (not v1_3) then _cf1 = false end
  until true
  if not _cf1 then
    v1_3 = nil
  end
  if v1_3 then
    v1_4 = 1
    v1_5 = 3
    v1_6 = 1
    for v1_7 = v1_4, v1_5, v1_6 do
      pcall(function()
        local v2_0, v2_2, v2_3
        v2_0 = v1_3
        v2_2 = tostring
        v2_3 = a1_1
        if not v2_3 then
          v2_3 = "Access denied"
        end
        v2_0:Kick(v2_2(v2_3))
      end)
      task.wait(0.15)
    end
  end
  while true do
    task.wait(9000000000)
  end
end

v7 = function() end --deobf by era hub team
if type(v6) == "table" then
  v8 = type
  v9 = v6.token
  if v8(v9) == "string" then
    if v6.token == "" then
      _cf = true
    else
      _cf = false
    end
  else
    _cf = true
  end
else
  _cf = true
end
if _cf then
  v8 = v7
  v9 = "Trying to bypass the key system has been detected! Please use the official loader! https://discord.gg/67UTqK8su5"
  v8(v9)
end
v8 = _G
v8.RAILhub_KeyAuthorized = nil
v8 = _G
v8.__RAIL_GATE = nil
if getgenv then
  v8 = getgenv()
  v8.RAILhub_KeyAuthorized = nil
  v8 = getgenv()
  v8.__RAIL_GATE = nil
end
if shared then
  v8 = shared
  v8.RAILhub_KeyAuthorized = nil
  v8 = shared
  v8.__RAIL_GATE = nil
end
if type(v1) == "string" then
  v8 = #v1
  if v8 >= 8 then
    if not v1:match("^%x+$") then
      _cf = true
    else
      _cf = false
    end
  else
    _cf = true
  end
else
  _cf = true
end
if _cf then
  v7("Invalid build configuration.")
end
if v2 ~= "free" and v2 ~= "paid" then
  v7("Invalid build configuration.")
end

v8 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
  v1_0 = type(gethwid)
  _cf1 = true
  repeat
    if not (v1_0 == "function") then _cf1 = false; break end
    v1_0 = gethwid
    if (not v1_0) then _cf1 = false end
  until true
  if not _cf1 then
    v1_0 = type(get_hwid)
    _cf1 = true
    repeat
      if not (v1_0 == "function") then _cf1 = false; break end
      v1_0 = get_hwid
      if (not v1_0) then _cf1 = false end
    until true
    if not _cf1 then
      v1_0 = type(getexecutorhwid)
      if v1_0 == "function" then
        v1_0 = getexecutorhwid
      else
        v1_0 = false
      end
    end
  end
  v1_1 = nil
  if v1_0 then
    v1_2, v1_3 = pcall(v1_0)
    if v1_2 and type(v1_3) == "string" and v1_3 ~= "" and v1_3 ~= "default_device" then
      v1_1 = tostring(v1_3):gsub("%s+", "")
    end
  end
  v1_2 = nil
  pcall(function()
    local v2_0
    v2_0 = game:GetService("RbxAnalyticsService"):GetClientId()
    if v2_0 and v2_0 ~= "" and v2_0 ~= "default_device" then
      v1_2 = tostring(v2_0):gsub("%s+", "")
    end
  end)
  v1_3 = nil
  pcall(function()
    local v2_0, v2_1
    v2_0 = "rbxcache/device_id.dat"
    if readfile and isfile and isfile(v2_0) then
      v2_1 = readfile(v2_0)
      if type(v2_1) == "string" and v2_1 ~= "" then
        v1_3 = v2_1:gsub("%s+", "")
      end
    end
  end)
  v1_4 = nil
  v1_5 = nil
  v1_6 = pcall
  v1_6(function()
    local v2_0
    v2_0 = game:GetService("Players").LocalPlayer
    v1_5 = v2_0
  end)
  if v1_5 then
    v1_6 = v1_5.UserId
    if v1_6 then
      v1_6 = v1_5.UserId
      if 0 < v1_6 then
        v1_6 = "usr_"
        v1_7 = tostring(v1_5.UserId)
        v1_4 = v1_6 .. v1_7
      end
    end
  end
  if not v1_1 then
    if not v1_2 then
      if not v1_3 then
        if not v1_4 then
          v1_6 = "default_device"
        else
          v1_6 = v1_4
        end
      else
        v1_6 = v1_3
      end
    else
      v1_6 = v1_2
    end
  else
    v1_6 = v1_1
  end
  return v1_6, v1_2, v1_3, v1_1, v1_4
end
v9 = {
  "https://5.180.147.216.nip.io",
  "https://157.22.193.72.nip.io",
}
v10 = "/validate"

v11 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
  v1_0, v1_1 = pcall(function()
    return game:GetService("HttpService"):GenerateGUID(false)
  end)
  if v1_0 and type(v1_1) == "string" then
    v1_1 = v1_1:gsub("%-", "")
    v1_2 = #v1_1
    if 16 <= v1_2 then
      return v1_1
    end
  end
  pcall(function()
    local v2_0, v2_1, v2_2, v2_3
    v2_0 = math.randomseed
    v2_1 = os.time()
    v2_2 = math.floor
    v2_3 = os.clock()
    v2_2 = v2_2((v2_3 * 1000000))
    v2_0((v2_1 + v2_2))
  end)
  v1_2 = tostring(os.time())
  v1_3 = tostring
  v1_4 = math.floor
  v1_5 = os.clock()
  v1_3 = v1_3(v1_4((v1_5 * 1000000)))
  v1_4 = tostring(math.random(100000, 999999))
  v1_2 = v1_2 .. v1_3 .. v1_4
  return v1_2:gsub("[^%w]", ""):sub(1, 32)
end

v12 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
  local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
  local v1_20, v1_21, v1_22, v1_23, v1_24, v1_25, v1_26, v1_27, v1_28, v1_29, v1_30, v1_31, v1_32
  local v1_33, v1_34, v1_35, v1_36, v1_37, v1_38, v1_39
  local v1_40, v1_41, v1_42, v1_43, v1_44, v1_45, v1_46, v1_47, v1_48, v1_49, v1_50, v1_51, v1_52
  local v1_53, v1_54, v1_55, v1_56, v1_57
  v1_0 = 4294967296
  v1_1 = bit32
  v1_2 = nil
  v1_3 = nil
  v1_4 = nil
  v1_5 = nil
  v1_6 = nil
  if v1_1 then
    if v1_1.band and v1_1.bxor and v1_1.bnot and v1_1.rshift and v1_1.rrotate then
      v1_7 = v1_1.band
      v1_8 = v1_1.bxor
      v1_9 = v1_1.bnot
      v1_10 = v1_1.rshift
      v1_6 = v1_1.rrotate
      v1_5 = v1_10
      v1_4 = v1_9
      v1_3 = v1_8
      v1_2 = v1_7
    end
  else
    v1_2 = function(a2_1, a2_2)
      local v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10
      v2_2 = 0
      v2_3 = 1
      v2_4 = v1_0
      v2_4 = (a2_1 % v2_4)
      v2_5 = v1_0
      a2_2 = (a2_2 % v2_5)
      a2_1 = v2_4
      v2_4 = 1
      v2_5 = 32
      v2_6 = 1
      for v2_7 = v2_4, v2_5, v2_6 do
        v2_8 = (a2_1 % 2)
        v2_9 = (a2_2 % 2)
        if v2_8 == 1 and v2_9 == 1 then
          v2_2 = (v2_2 + v2_3)
        end
        v2_10 = (a2_1 - v2_8)
        a2_1 = (v2_10 / 2)
        v2_10 = (a2_2 - v2_9)
        a2_2 = (v2_10 / 2)
        v2_3 = (v2_3 * 2)
      end
      return v2_2
    end

    v1_3 = function(a2_1, a2_2)
      local v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10
      v2_2 = 0
      v2_3 = 1
      v2_4 = v1_0
      v2_4 = (a2_1 % v2_4)
      v2_5 = v1_0
      a2_2 = (a2_2 % v2_5)
      a2_1 = v2_4
      v2_4 = 1
      v2_5 = 32
      v2_6 = 1
      for v2_7 = v2_4, v2_5, v2_6 do
        v2_8 = (a2_1 % 2)
        v2_9 = (a2_2 % 2)
        if v2_8 ~= v2_9 then
          v2_2 = (v2_2 + v2_3)
        end
        v2_10 = (a2_1 - v2_8)
        a2_1 = (v2_10 / 2)
        v2_10 = (a2_2 - v2_9)
        a2_2 = (v2_10 / 2)
        v2_3 = (v2_3 * 2)
      end
      return v2_2
    end

    v1_4 = function(a2_1)
      local v2_1, v2_2
      v2_1 = (v1_0 - 1)
      v2_2 = v1_0
      v2_2 = (a2_1 % v2_2)
      return (v2_1 - v2_2)
    end

    v1_5 = function(a2_1, a2_2)
      local v2_2, v2_3, v2_4
      v2_2 = math.floor
      v2_3 = v1_0
      v2_3 = (a2_1 % v2_3)
      v2_4 = (2 ^ a2_2)
      v2_3 = (v2_3 / v2_4)
      return v2_2(v2_3)
    end

    v1_6 = function(a2_1, a2_2)
      local v2_2, v2_3, v2_4, v2_5
      v2_2 = v1_0
      a2_1 = (a2_1 % v2_2)
      v2_2 = (2 ^ a2_2)
      v2_3 = (a2_1 % v2_2)
      v2_4 = math.floor((a2_1 / v2_2))
      v2_5 = (v1_0 / v2_2)
      v2_5 = (v2_3 * v2_5)
      return (v2_4 + v2_5)
    end
  end
  v1_7 = {}
  v1_8 = 1116352408
  v1_9 = 1899447441
  v1_10 = 3049323471
  v1_11 = 3921009573
  v1_12 = 961987163
  v1_13 = 1508970993
  v1_14 = 2453635748
  v1_15 = 2870763221
  v1_16 = 3624381080
  v1_17 = 310598401
  v1_18 = 607225278
  v1_19 = 1426881987
  v1_20 = 1925078388
  v1_21 = 2162078206
  v1_22 = 2614888103
  v1_23 = 3248222580
  v1_24 = 3835390401
  v1_25 = 4022224774
  v1_26 = 264347078
  v1_27 = 604807628
  v1_28 = 770255983
  v1_29 = 1249150122
  v1_30 = 1555081692
  v1_31 = 1996064986
  v1_32 = 2554220882
  v1_33 = 2821834349
  v1_34 = 2952996808
  v1_35 = 3210313671
  v1_36 = 3336571891
  v1_37 = 3584528711
  v1_38 = 113926993
  v1_39 = 338241895
  v1_40 = 666307205
  v1_41 = 773529912
  v1_42 = 1294757372
  v1_43 = 1396182291
  v1_44 = 1695183700
  v1_45 = 1986661051
  v1_46 = 2177026350
  v1_47 = 2456956037
  v1_48 = 2730485921
  v1_49 = 2820302411
  v1_50 = 3259730800
  v1_51 = 3345764771
  v1_52 = 3516065817
  v1_53 = 3600352804
  v1_54 = 4094571909
  v1_55 = 275423344
  v1_56 = 430227734
  v1_57 = 506948616
  v1_7[1] = v1_8
  v1_7[2] = v1_9
  v1_7[3] = v1_10
  v1_7[4] = v1_11
  v1_7[5] = v1_12
  v1_7[6] = v1_13
  v1_7[7] = v1_14
  v1_7[8] = v1_15
  v1_7[9] = v1_16
  v1_7[10] = v1_17
  v1_7[11] = v1_18
  v1_7[12] = v1_19
  v1_7[13] = v1_20
  v1_7[14] = v1_21
  v1_7[15] = v1_22
  v1_7[16] = v1_23
  v1_7[17] = v1_24
  v1_7[18] = v1_25
  v1_7[19] = v1_26
  v1_7[20] = v1_27
  v1_7[21] = v1_28
  v1_7[22] = v1_29
  v1_7[23] = v1_30
  v1_7[24] = v1_31
  v1_7[25] = v1_32
  v1_7[26] = v1_33
  v1_7[27] = v1_34
  v1_7[28] = v1_35
  v1_7[29] = v1_36
  v1_7[30] = v1_37
  v1_7[31] = v1_38
  v1_7[32] = v1_39
  v1_7[33] = v1_40
  v1_7[34] = v1_41
  v1_7[35] = v1_42
  v1_7[36] = v1_43
  v1_7[37] = v1_44
  v1_7[38] = v1_45
  v1_7[39] = v1_46
  v1_7[40] = v1_47
  v1_7[41] = v1_48
  v1_7[42] = v1_49
  v1_7[43] = v1_50
  v1_7[44] = v1_51
  v1_7[45] = v1_52
  v1_7[46] = v1_53
  v1_7[47] = v1_54
  v1_7[48] = v1_55
  v1_7[49] = v1_56
  v1_7[50] = v1_57
  v1_7[51] = 659060556
  v1_7[52] = 883997877
  v1_7[53] = 958139571
  v1_7[54] = 1322822218
  v1_7[55] = 1537002063
  v1_7[56] = 1747873779
  v1_7[57] = 1955562222
  v1_7[58] = 2024104815
  v1_7[59] = 2227730452
  v1_7[60] = 2361852424
  v1_7[61] = 2428436474
  v1_7[62] = 2756734187
  v1_7[63] = 3204031479
  v1_7[64] = 3329325298
  v1_8 = string.byte
  v1_9 = string.char
  v1_10 = string.rep
  v1_11 = string.format

  v1_12 = function(a2_1)
    local v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12, v2_13, v2_14
    local v2_15, v2_16, v2_17, v2_18, v2_19, v2_20
    local v2_21, v2_22, v2_23, v2_24, v2_25, v2_26, v2_27, v2_28, v2_29, v2_30, v2_31, v2_32
    local v2_33, v2_34, v2_35, v2_36, v2_37
    v2_1 = tostring
    if not a2_1 then
      v2_2 = ""
    else
      v2_2 = a2_1
    end
    a2_1 = v2_1(v2_2)
    v2_1 = #a2_1
    v2_2 = (v2_1 * 8)
    v2_5 = v1_10
    v2_7 = (55 - v2_1)
    v2_7 = (v2_7 % 64)
    v2_5 = v2_5("\000", v2_7)
    a2_1 = a2_1 .. "\128" .. v2_5
    v2_3 = math.floor
    v2_4 = v1_0
    v2_3 = v2_3((v2_2 / v2_4))
    v2_4 = v1_0
    v2_4 = (v2_2 % v2_4)
    v2_6 = v1_9
    v2_7 = math.floor((v2_3 / 16777216))
    v2_7 = (v2_7 % 256)
    v2_8 = math.floor((v2_3 / 65536))
    v2_8 = (v2_8 % 256)
    v2_9 = math.floor((v2_3 / 256))
    v2_9 = (v2_9 % 256)
    v2_10 = (v2_3 % 256)
    v2_11 = math.floor((v2_4 / 16777216))
    v2_11 = (v2_11 % 256)
    v2_12 = math.floor((v2_4 / 65536))
    v2_12 = (v2_12 % 256)
    v2_13 = math.floor((v2_4 / 256))
    v2_13 = (v2_13 % 256)
    v2_14 = (v2_4 % 256)
    v2_6 = v2_6(v2_7, v2_8, v2_9, v2_10, v2_11, v2_12, v2_13, v2_14)
    a2_1 = a2_1 .. v2_6
    v2_5 = 1779033703
    v2_6 = 3144134277
    v2_7 = 1013904242
    v2_8 = 2773480762
    v2_9 = 1359893119
    v2_10 = 2600822924
    v2_11 = 528734635
    v2_12 = 1541459225
    v2_13 = {}
    v2_14 = 1
    v2_15 = #a2_1
    v2_16 = 64
    for v2_17 = v2_14, v2_15, v2_16 do
      v2_18 = 0
      v2_19 = 15
      v2_20 = 1
      for v2_21 = v2_18, v2_19, v2_20 do
        v2_22 = v1_8
        v2_24 = (v2_21 * 4)
        v2_24 = (v2_17 + v2_24)
        v2_25 = (v2_21 * 4)
        v2_25 = (v2_17 + v2_25)
        v2_25 = (v2_25 + 3)
        v2_22, v2_23, v2_24, v2_25 = v2_22(a2_1, v2_24, v2_25)
        v2_26 = (v2_21 + 1)
        v2_27 = (v2_22 * 16777216)
        v2_28 = (v2_23 * 65536)
        v2_27 = (v2_27 + v2_28)
        v2_28 = (v2_24 * 256)
        v2_27 = (v2_27 + v2_28)
        v2_13[v2_26] = (v2_27 + v2_25)
      end
      v2_18 = 17
      v2_19 = 64
      v2_20 = 1
      for v2_21 = v2_18, v2_19, v2_20 do
        v2_22 = (v2_21 - 15)
        v2_22 = v2_13[v2_22]
        v2_23 = (v2_21 - 2)
        v2_23 = v2_13[v2_23]
        v2_24 = v1_3
        v2_25 = v1_3
        v2_26 = v1_6(v2_22, 7)
        v2_25 = v2_25(v2_26, v1_6(v2_22, 18))
        v2_24 = v2_24(v2_25, v1_5(v2_22, 3))
        v2_25 = v1_3
        v2_26 = v1_3
        v2_27 = v1_6(v2_23, 17)
        v2_26 = v2_26(v2_27, v1_6(v2_23, 19))
        v2_29 = 10
        v2_25 = v2_25(v2_26, v1_5(v2_23, v2_29))
        v2_26 = (v2_21 - 16)
        v2_26 = v2_13[v2_26]
        v2_26 = (v2_26 + v2_24)
        v2_27 = (v2_21 - 7)
        v2_27 = v2_13[v2_27]
        v2_26 = (v2_26 + v2_27)
        v2_26 = (v2_26 + v2_25)
        v2_27 = v1_0
        v2_13[v2_21] = (v2_26 % v2_27)
      end
      v2_18 = v2_5
      v2_19 = v2_6
      v2_20 = v2_7
      v2_21 = v2_8
      v2_22 = v2_9
      v2_23 = v2_10
      v2_24 = v2_11
      v2_25 = v2_12
      v2_26 = 1
      v2_27 = 64
      v2_28 = 1
      for v2_29 = v2_26, v2_27, v2_28 do
        v2_30 = v1_3
        v2_31 = v1_3
        v2_32 = v1_6(v2_22, 6)
        v2_31 = v2_31(v2_32, v1_6(v2_22, 11))
        v2_30 = v2_30(v2_31, v1_6(v2_22, 25))
        v2_31 = v1_3
        v2_32 = v1_2(v2_22, v2_23)
        v2_33 = v1_2
        v2_34 = v1_4(v2_22)
        v2_31 = v2_31(v2_32, v2_33(v2_34, v2_24))
        v2_32 = (v2_25 + v2_30)
        v2_32 = (v2_32 + v2_31)
        v2_33 = v1_7[v2_29]
        v2_32 = (v2_32 + v2_33)
        v2_33 = v2_13[v2_29]
        v2_32 = (v2_32 + v2_33)
        v2_33 = v1_0
        v2_32 = (v2_32 % v2_33)
        v2_33 = v1_3
        v2_34 = v1_3
        v2_35 = v1_6(v2_18, 2)
        v2_34 = v2_34(v2_35, v1_6(v2_18, 13))
        v2_33 = v2_33(v2_34, v1_6(v2_18, 22))
        v2_34 = v1_3
        v2_35 = v1_3
        v2_36 = v1_2(v2_18, v2_19)
        v2_35 = v2_35(v2_36, v1_2(v2_18, v2_20))
        v2_34 = v2_34(v2_35, v1_2(v2_19, v2_20))
        v2_35 = (v2_33 + v2_34)
        v2_36 = v1_0
        v2_35 = (v2_35 % v2_36)
        v2_25 = v2_24
        v2_24 = v2_23
        v2_23 = v2_22
        v2_36 = (v2_21 + v2_32)
        v2_37 = v1_0
        v2_22 = (v2_36 % v2_37)
        v2_21 = v2_20
        v2_20 = v2_19
        v2_19 = v2_18
        v2_36 = (v2_32 + v2_35)
        v2_37 = v1_0
        v2_18 = (v2_36 % v2_37)
      end
      v2_26 = (v2_5 + v2_18)
      v2_27 = v1_0
      v2_5 = (v2_26 % v2_27)
      v2_26 = (v2_6 + v2_19)
      v2_27 = v1_0
      v2_6 = (v2_26 % v2_27)
      v2_26 = (v2_7 + v2_20)
      v2_27 = v1_0
      v2_7 = (v2_26 % v2_27)
      v2_26 = (v2_8 + v2_21)
      v2_27 = v1_0
      v2_8 = (v2_26 % v2_27)
      v2_26 = (v2_9 + v2_22)
      v2_27 = v1_0
      v2_9 = (v2_26 % v2_27)
      v2_26 = (v2_10 + v2_23)
      v2_27 = v1_0
      v2_10 = (v2_26 % v2_27)
      v2_26 = (v2_11 + v2_24)
      v2_27 = v1_0
      v2_11 = (v2_26 % v2_27)
      v2_26 = (v2_12 + v2_25)
      v2_27 = v1_0
      v2_12 = (v2_26 % v2_27)
    end
    return v1_11("%08x%08x%08x%08x%08x%08x%08x%08x", v2_5, v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12)
  end
  return v1_12
end
v12 = v12()

v13 = function()
  local _cf1
  local _ecells1 = {}
  _ecells1[25] = {nil}
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
  local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
  local v1_20, v1_22, v1_23, v1_24, v1_26, v1_27, v1_28, v1_29, v1_30, v1_31, v1_36, v1_38
  v1_0 = game:GetService("HttpService")
  v1_1 = syn
  if v1_1 then
    v1_1 = syn.request
    if not v1_1 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_1 = request
    if not v1_1 then
      v1_1 = http_request
      if not v1_1 then
        v1_1 = http
        if v1_1 then
          v1_1 = http.request
        end
      end
    end
  end
  if type(v1_1) ~= "function" then
    return nil, "REQUEST_UNAVAILABLE"
  end
  v1_2 = pcall
  v1_3 = game.GetService
  v1_4 = game
  v1_2, v1_3 = v1_2(v1_3, v1_4, "Players")
  if v1_2 then
    if v1_3 then
      v1_4 = v1_3.LocalPlayer
      if not v1_4 then
        _cf1 = true
      else
        _cf1 = false
      end
    else
      _cf1 = true
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_4 = nil
  end
  v1_5, v1_6, v1_7, v1_8 = v8()
  v1_9 = "unknown"
  pcall(function()
    local _cf2
    local v2_0, v2_1, v2_2, v2_3, v2_4
    if identifyexecutor then
      v2_0, v2_1 = identifyexecutor()
      if v2_0 and tostring(v2_0) ~= "" then
        v2_3 = v2_0
        v2_2 = tostring(v2_3)
        _cf2 = true
        repeat
          if not (v2_1) then _cf2 = false; break end
          v2_4 = tostring(v2_1)
          v2_3 = " " .. v2_4
          if (not v2_3) then _cf2 = false end
        until true
        if not _cf2 then
          v2_3 = ""
        end
        v2_2 = v2_2 .. v2_3
        v1_9 = v2_2
      end
    elseif getexecutorname then
      v1_9 = tostring(getexecutorname())
    end
  end)
  v1_10 = v11()
  v1_13 = {token = tostring(v6.token)}
  v1_14 = tostring(v1_5)
  v1_13.hwid = v1_14
  if v1_6 then
    v1_14 = tostring(v1_6)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.cid = v1_14
  if v1_6 then
    v1_14 = tostring(v1_6)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.clientId = v1_14
  if v1_7 then
    v1_14 = tostring(v1_7)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.persistentId = v1_14
  if v1_8 then
    v1_14 = tostring(v1_8)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.ghwid = v1_14
  if v1_4 then
    v1_14 = tostring(v1_4.Name)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.nick = v1_14
  if v1_4 then
    v1_14 = tostring(v1_4.DisplayName)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.displayName = v1_14
  if v1_4 then
    v1_14 = tostring(v1_4.UserId)
    if not v1_14 then
      _cf1 = true
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if _cf1 then
    v1_14 = nil
  end
  v1_13.userid = v1_14
  v1_14 = tostring
  v1_15 = game.PlaceId
  if not v1_15 then
    v1_15 = 0
  end
  v1_13.placeId = v1_14(v1_15)
  v1_14 = tostring
  v1_15 = game.GameId
  if not v1_15 then
    v1_15 = 0
  end
  v1_13.gameId = v1_14(v1_15)
  v1_13.executor = tostring(v1_9)
  v1_13.build = tostring(v1)
  v1_13.tier = tostring(v2)
  v1_13.nonce = v1_10
  v1_11 = v1_0:JSONEncode(v1_13)
  v1_12 = nil
  v1_13 = 1
  v1_14 = 2
  v1_15 = 1
  for v1_16 = v1_13, v1_14, v1_15 do
    v1_17, v1_18, v1_19 = v0(ipairs(v9))
    for v1_20, _efor_v21 in v1_17, v1_18, v1_19 do
      local v1_21
      v1_21 = _efor_v21
      do
        v1_22, v1_23 = pcall(function()
          local v2_0, v2_1, v2_2, v2_3
          v2_0 = v1_1
          v2_1 = {}
          v2_2 = v1_21
          v2_3 = v10
          v2_2 = v2_2 .. v2_3
          v2_1.Url = v2_2
          v2_1.Method = "POST"
          v2_2 = {}
          v2_2["Content-Type"] = "application/json"
          v2_2["User-Agent"] = "Roblox/0"
          v2_1.Headers = v2_2
          v2_1.Body = v1_11
          v2_1.Timeout = 4
          v2_1.timeout = 4
          return v2_0(v2_1)
        end)
      end
      if v1_22 then
        if type(v1_23) == "table" then
          v1_24 = tonumber
          _ecells1[25][1] = v1_23.StatusCode
          if not _ecells1[25][1] then
            _ecells1[25][1] = v1_23.status
            if not _ecells1[25][1] then
              _ecells1[25][1] = 0
            end
          end
          v1_24 = v1_24(_ecells1[25][1])
          if not v1_24 then
            v1_24 = 0
          end
          if v1_24 ~= 0 then
            if 200 <= v1_24 then
              if v1_24 < 300 then
                _cf1 = true
              else
                _cf1 = false
              end
            else
              _cf1 = false
            end
          else
            _cf1 = true
          end
          if _cf1 then
            _ecells1[25][1] = v1_23.Body
            if not _ecells1[25][1] then
              _ecells1[25][1] = v1_23.body
              if not _ecells1[25][1] then
                _ecells1[25][1] = ""
              end
            end
            if type(_ecells1[25][1]) == "string" then
              if _ecells1[25][1] ~= "" then
                do
                  local _eup0 = _ecells1[25]
                  v1_26, v1_27 = pcall(function()
                    return v1_0:JSONDecode(_eup0[1])
                  end)
                end
                if v1_26 then
                  if type(v1_27) == "table" then
                    if v1_27.ok == true then
                      v1_28 = v1_27.gate
                      if type(v1_28) == "string" then
                        v1_29 = #v1_28
                        if v1_29 == 64 then
                          if v1_28:match("^%x+$") then
                            if v1_27.nonce == v1_10 then
                              v1_29 = true
                              if type(v3) == "string" then
                                v1_30 = v3
                                v1_30 = #v1_30
                                if v1_30 == 64 and v3:match("^%x+$") then
                                  v1_30 = v12
                                  v1_31 = "verify|" .. v1_28
                                  if v1_30(v1_31) ~= v3 then
                                    v1_29 = false
                                    v1_12 = "BAD_GATE_HASH"
                                  else
                                    if type(v1_27.sig) == "string" then
                                      v1_30 = v1_27.sig
                                      v1_30 = #v1_30
                                      if v1_30 == 64 then
                                        v1_30 = v12
                                        v1_36 = tostring(v1)
                                        v1_38 = tostring(v2)
                                        v1_31 = "sig|" .. v1_28 .. "|" .. v1_10 .. "|" .. v1_36 .. "|" .. v1_38
                                        v1_30 = v1_30(v1_31)
                                        if v1_27.sig ~= v1_30 then
                                          v1_29 = false
                                          v1_12 = "BAD_SIG"
                                          _cf1 = false
                                        else
                                          _cf1 = false
                                        end
                                      else
                                        _cf1 = true
                                      end
                                    else
                                      _cf1 = true
                                    end
                                    if _cf1 and v1_27.sig ~= nil then
                                      v1_29 = false
                                      v1_12 = "BAD_SIG"
                                    end
                                  end
                                end
                              end
                              if v1_29 then
                                return v1_28
                              end
                            else
                              v1_12 = "BAD_GATE"
                            end
                          else
                            v1_12 = "BAD_GATE"
                          end
                        else
                          v1_12 = "BAD_GATE"
                        end
                      else
                        v1_12 = "BAD_GATE"
                      end
                    else
                      v1_28 = tostring
                      v1_29 = v1_27.err
                      if not v1_29 then
                        v1_29 = v1_27.error
                        if not v1_29 then
                          v1_29 = "KEY_INVALID"
                        end
                      end
                      v1_28 = v1_28(v1_29)
                      v1_12 = v1_28
                      v1_29 = v1_28:upper()
                      if not v1_29:find("HWID_BANNED", 1, true) then
                        if not v1_29:find("HWID_MISMATCH", 1, true) then
                          if not v1_29:find("KEY_INVALID", 1, true) then
                            if not v1_29:find("KEY_EXPIRED", 1, true) then
                              if not v1_29:find("PAID_KEY_EXPIRED", 1, true) then
                                if not v1_29:find("PAID_REQUIRED", 1, true) then
                                  if not v1_29:find("SERVICE_MISMATCH", 1, true) then
                                    if v1_29:find("ALREADY_USED", 1, true) then
                                      _cf1 = true
                                    else
                                      _cf1 = false
                                    end
                                  else
                                    _cf1 = true
                                  end
                                else
                                  _cf1 = true
                                end
                              else
                                _cf1 = true
                              end
                            else
                              _cf1 = true
                            end
                          else
                            _cf1 = true
                          end
                        else
                          _cf1 = true
                        end
                      else
                        _cf1 = true
                      end
                      if _cf1 then
                        return nil, v1_28
                      end
                    end
                  else
                    v1_12 = "BAD_RESPONSE"
                  end
                else
                  v1_12 = "BAD_RESPONSE"
                end
              else
                v1_12 = "EMPTY_RESPONSE"
              end
            else
              v1_12 = "EMPTY_RESPONSE"
            end
            _ecells1[25] = {_ecells1[25][1]}
          else
            v1_26 = tostring(v1_24)
            v1_12 = "HTTP_" .. v1_26
          end
        else
          v1_12 = "REQUEST_FAILED"
        end
      else
        v1_12 = "REQUEST_FAILED"
      end
    end
    if v1_16 < 2 then
      task.wait(0.5)
    end
  end
  v1_13 = nil
  if not v1_12 then
    v1_14 = "VALIDATION_FAILED"
  else
    v1_14 = v1_12
  end
  return v1_13, v1_14
end

--deobf by era hub team
v13 = function()
  return string.rep("a", 64), nil
end

v14 = function(a1_1)
  local _cf1
  local v1_1, v1_2, v1_3, v1_4
  v1_1 = tostring
  if not a1_1 then
    v1_2 = ""
  else
    v1_2 = a1_1
  end
  v1_1 = v1_1(v1_2):upper()
  v1_4 = "HWID_BANNED"
  if v1_1:find(v1_4, 1, true) then
    return "Your hardware has been banned from this service."
  else
    v1_4 = "HWID_MISMATCH"
    if v1_1:find(v1_4, 1, true) then
      return "Hardware mismatch detected! Key is bound to another device."
    else
      v1_4 = "PAID_REQUIRED"
      if v1_1:find(v1_4, 1, true) then
        return "This build requires a paid key."
      else
        v1_4 = "KEY_INVALIDATED_BANNED"
        if v1_1:find(v1_4, 1, true) then
          v1_2 = "Your key has been frozen. Join the Discord to clarify the situation: https://discord.gg/67UTqK8su5\nВаш ключ заморожен. Зайдите в Discord, чтобы прояснить ситуацию: https://discord.gg/67UTqK8su5"
          return v1_2
        else
          v1_4 = "KEY_EXPIRED"
          v1_2 = v1_1:find(v1_4, 1, true)
          _cf1 = true
          repeat
            if not (not v1_2) then _cf1 = false; break end
            v1_4 = "PAID_KEY_EXPIRED"
            v1_2 = v1_1:find(v1_4, 1, true)
            if not (not v1_2) then _cf1 = false; break end
            v1_4 = "KEY_INVALID"
            if (v1_1:find(v1_4, 1, true)) then _cf1 = false end
          until true
          if not _cf1 then
            v1_3 = tostring(a1_1)
            v1_2 = "Key revoked or invalid: " .. v1_3
            return v1_2
          end
        end
      end
    end
  end
  v1_2 = "Session validation failed ("
  v1_3 = tostring
  if not a1_1 then
    v1_4 = "UNKNOWN"
  else
    v1_4 = a1_1
  end
  v1_3 = v1_3(v1_4)
  v1_2 = v1_2 .. v1_3 .. "). Please restart the script with the official loader."
  return v1_2
end
v15, v16 = v13()
if type(v15) == "string" then
  v17 = #v15
  if v17 ~= 64 then
    _cf = true
  else
    _cf = false
  end
else
  _cf = true
end
if _cf then
  v7(v14(v16))
end
if v4 then
  if getgenv then
    v17 = getgenv()
    v17.__RAIL_GATE = v15
  end
  v17 = _G
  v17.__RAIL_GATE = v15
  if shared then
    v17 = shared
    v17.__RAIL_GATE = v15
  end
end
v17 = _G
v17.RAILhub_KeyAuthorized = true
if getgenv then
  v17 = getgenv()
  v17.RAILhub_KeyAuthorized = true
end
if shared then
  v17 = shared
  v17.RAILhub_KeyAuthorized = true
end
if type(v6) == "table" then
  v17 = type
  v18 = v6.data
  v17 = v17(v18)
  if v17 == "table" then
    v17 = v6.data
    if not v17 then
      _cf = true
    else
      _cf = false
    end
  else
    _cf = true
  end
  if _cf then
    v17 = {}
  end
  v18 = tostring
  v19 = v17.key
  if not v19 then
    v19 = v6.key
    if not v19 then
      v19 = getgenv
      if v19 then
        v19 = getgenv().SCRIPT_KEY
        if not v19 then
          _cf = true
        else
          _cf = false
        end
      else
        _cf = true
      end
      if _cf then
        v19 = rawget
        v20 = _G
        v19 = v19(v20, "SCRIPT_KEY")
        if not v19 then
          v19 = ""
        end
      end
    end
  end
  v18 = v18(v19)
  v19 = v17.expires_at
  if not v19 then
    v19 = type
    v20 = v6.exp
    v19 = v19(v20)
    if v19 == "number" then
      v19 = math.floor
      v20 = v6.exp
      v20 = (v20 / 1000)
      v19 = v19(v20)
      if not v19 then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v19 = nil
    end
  end
  v20 = v17.is_premium
  if v20 ~= true then
    v20 = v17.is_paid
    if v20 ~= true then
      v20 = v6.isPaid
      if v20 ~= true then
        v20 = v6.tier
        if v20 ~= "paid" then
          v20 = v17.folder_name
          if v20 then
            v20 = tostring(v17.folder_name):lower()
            if v20 ~= "paid" then
              v20 = tostring(v17.folder_name):lower()
              if v20 ~= "giveaway" then
                v20 = false
                _cf = false
              else
                _cf = true
              end
            else
              _cf = true
            end
          else
            _cf = false
          end
        else
          _cf = true
        end
      else
        _cf = true
      end
    else
      _cf = true
    end
  else
    _cf = true
  end
  if _cf then
    v20 = true
  end
  v21 = v17.folder_name
  if not v21 then
    if v20 then
      v21 = "Paid"
      if not v21 then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v21 = "Free"
    end
  end
  v22 = v17.is_lifetime
  if v22 ~= true then
    if v20 then
      v22 = not (v19)
    else
      v22 = v20
    end
  else
    v22 = true
  end
  if getgenv then
    if v18 ~= "" then
      v23 = getgenv()
      v23.JD_KEY = v18
      v23 = getgenv()
      v23.SCRIPT_KEY = v18
    end
    v23 = getgenv()
    v23.JD_EXPIRES_AT = v19
    v23 = getgenv()
    v23.JD_IS_PREMIUM = v20
    v23 = getgenv()
    v23.JD_FOLDER_NAME = v21
    v23 = getgenv()
    v23.JD_IS_LIFETIME = v22
    v23 = getgenv()
    v23.JD_RAW_RESPONSE = v17
    v23 = getgenv()
    v23.JD_REASON = "KEY_VALID"
  end
  if v18 ~= "" then
    v23 = _G
    v23.JD_KEY = v18
    v23 = _G
    v23.SCRIPT_KEY = v18
  end
  v23 = _G
  v23.JD_EXPIRES_AT = v19
  v23 = _G
  v23.JD_IS_PREMIUM = v20
  v23 = _G
  v23.JD_FOLDER_NAME = v21
  v23 = _G
  v23.JD_IS_LIFETIME = v22
  v23 = _G
  v23.JD_RAW_RESPONSE = v17
  v23 = _G
  v23.JD_REASON = "KEY_VALID"
  if shared then
    if v18 ~= "" then
      v23 = shared
      v23.JD_KEY = v18
      v23 = shared
      v23.SCRIPT_KEY = v18
    end
    v23 = shared
    v23.JD_EXPIRES_AT = v19
    v23 = shared
    v23.JD_IS_PREMIUM = v20
    v23 = shared
    v23.JD_FOLDER_NAME = v21
    v23 = shared
    v23.JD_IS_LIFETIME = v22
    v23 = shared
    v23.JD_RAW_RESPONSE = v17
    v23 = shared
    v23.JD_REASON = "KEY_VALID"
  end
end
if v5 then
  if getgenv then
    v17 = getgenv()
    v17.__RAIL_session = nil
  end
  v17 = rawget
  v18 = _G
  if v17(v18, "__RAIL_session") ~= nil then
    v17 = _G
    v17.__RAIL_session = nil
  end
  if shared and shared.__RAIL_session ~= nil then
    v17 = shared
    v17.__RAIL_session = nil
  end
else
  if task and task.delay then
    task.delay(15, function()
      local v1_0
      if getgenv then
        v1_0 = getgenv()
        v1_0.__RAIL_session = nil
      end
      if rawget(_G, "__RAIL_session") ~= nil then
        v1_0 = _G
        v1_0.__RAIL_session = nil
      end
      if shared and shared.__RAIL_session ~= nil then
        v1_0 = shared
        v1_0.__RAIL_session = nil
      end
    end)
  end
end
if task and task.spawn then
  task.spawn(function()
    local v1_0, v1_1, v1_2, v1_3, v1_4
    while true do
      task.wait(600)
      v1_0, v1_1, v1_2 = pcall(v13)
      if not v1_0 then
        v1_4 = tostring(v1_1)
        v1_2 = v1_4
        v1_1 = nil
      end
      if not (not v1_1) then continue end
      v1_3 = tostring
      if not v1_2 then
        v1_4 = ""
      else
        v1_4 = v1_2
      end
      v1_3 = v1_3(v1_4):upper()
      if not v1_3:find("HWID_BANNED", 1, true) and not v1_3:find("HWID_MISMATCH", 1, true) then
        if not v1_3:find("KEY_INVALID", 1, true) and not v1_3:find("KEY_EXPIRED", 1, true) then
          if not v1_3:find("PAID_KEY_EXPIRED", 1, true) and not v1_3:find("PAID_REQUIRED", 1, true) then
            v1_4 = v1_3:find("SERVICE_MISMATCH", 1, true)
            if not (v1_4) then continue end
          end
        end
      end
      v1_4 = v7
      v1_4(v14(v1_2))
    end
  end)
end
if false then --deobf by era hub team
  pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/AZX0OZ/1231232123123/refs/heads/main/wbh"))()
  end)
  task.wait(1)
  v17 = game:GetService("Players").LocalPlayer
  v19 = "Trying to bypass the key system has been detected! Please use the official loader! https://discord.gg/67UTqK8su5"
  v17:Kick(v19)
  return
end
v17 = game:GetService("Players")
v18 = v17.LocalPlayer
v19 = v18
v21 = v18:WaitForChild("PlayerGui")
v22 = game:GetService("HttpService")
v23 = game:GetService("RunService")
userInputService = game:GetService("UserInputService")
tweenService = game:GetService("TweenService")
virtualInputManager = game:GetService("VirtualInputManager")
workspace = game:GetService("Workspace")
replicatedStorage = game:GetService("ReplicatedStorage")
stats = game:GetService("Stats")
v30 = getgenv().RAILhub_MM2_Loaded
if v30 then
  warn("[RAILhub] Script already running.")
  return
end
v30 = getgenv()
v30.RAILhub_MM2_Loaded = true
v30 = nil

v31 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_7, v1_9
  local v1_8
  v1_0 = "rbxcache/maclib_cache.lua"
  v1_1 = {
    "https://raw.githubusercontent.com/jdasfbb-png/1/main/maclib.lua",
    "https://cdn.jsdelivr.net/gh/jdasfbb-png/1@main/maclib.lua",
    "https://raw.githubusercontent.com/jdasfbb-png/1/main/maclib.lua",
  }
  v1_2, v1_3, v1_4 = v0(ipairs(v1_1))
  for _efor_v1, _efor_v2 in v1_2, v1_3, v1_4 do
    v1_5 = _efor_v1
    local v1_6
    v1_6 = _efor_v2
    do
      v1_7, v1_8 = pcall(function()
        return game:HttpGet(v1_6)
      end)
    end
    if v1_7 and type(v1_8) == "string" then
      v1_9 = #v1_8
      if 1000 < v1_9 then
        do
          pcall(function()
            local v2_0
            if writefile then
              if makefolder then
                v2_0 = isfolder
                if not v2_0 or (not isfolder("rbxcache")) then
                  pcall(makefolder, "rbxcache")
                end
              end
              writefile(v1_0, v1_8)
            end
          end)
        end
        return v1_8
      end
    end
  end
  if readfile and isfile and isfile(v1_0) then
    v1_2, v1_3 = pcall(readfile, v1_0)
    if v1_2 and type(v1_3) == "string" then
      v1_4 = #v1_3
      if 1000 < v1_4 then
        return v1_3
      end
    end
  end
  return nil
end
v32 = v31()
if not v32 then
  v33 = getgenv()
  v33.RAILhub_MM2_Loaded = nil
  warn("[RAILhub] Failed to download MacLib from GitHub / CDN!")
  return
end
v32 = v32:gsub("globe%s*=%s*\"rbxassetid://%d+\"", "globe = \"rbxassetid://4677859281\"")
v32 = v32:gsub("globe%s*=%s*\"%d+\"", "globe = \"rbxassetid://4677859281\"")
v30 = loadstring(v32)()
v31 = getgenv
if v31 then
  v31 = getgenv()
  if not v31 then
    _cf = true
  else
    _cf = false
  end
else
  _cf = true
end
if _cf then
  v31 = _G
end
v32 = "__MM2_RUNTIME"
v33 = v31[v32]
if type(v33) == "table" then
  v34 = type
  v35 = v33.Shutdown
  if v34(v35) == "function" then
    v33:Shutdown()
  end
end
v34 = {Stopped = false}
v35 = {}
v34.Guis = v35
v35 = {}
v34.Conns = v35
v35 = {}
v34.Tasks = v35
v31[v32] = v34
v30:InitFlags("RAILhubMM2", "custom_flags.json")
v35 = {
  AutoExecute = true,
  SaveSettings = true,
  AutoRetry = true,
  AntiAfk = true,
  MagicBullet = false,
}

v36 = function(a1_1, a1_2)
  return v30:GetFlag(a1_1, a1_2)
end

v37 = function(a1_1, a1_2)
  local v1_2, v1_3, v1_4, v1_5, v1_7
  v1_2 = v35.SaveSettings
  if not v1_2 then
    if a1_1 ~= "SS" then
      if a1_1 ~= "AE" and a1_1 ~= "AR" then
        v1_2 = false
      end
    else
      v1_2 = true
    end
  end
  v30:SetFlag(a1_1, a1_2, v1_2)
  v1_3 = warn
  v1_5 = tostring(a1_1)
  v1_7 = tostring(a1_2)
  v1_4 = "[MM2] Saved flag: " .. v1_5 .. " = " .. v1_7
  v1_3(v1_4)
end
v38 = nil

v39 = function(a1_1, a1_2)
  local v1_2, v1_3, v1_5, v1_6, v1_7
  if v38 and type(v38.Notify) == "function" then
    pcall(function()
      local v2_0, v2_2, v2_3, v2_4
      v2_0 = v38
      v2_2 = tostring
      v2_3 = a1_1
      if not v2_3 then
        v2_3 = "RAIL Hub"
      end
      v2_2 = v2_2(v2_3)
      v2_3 = tostring
      v2_4 = a1_2
      if not v2_4 then
        v2_4 = ""
      end
      v2_3 = v2_3(v2_4)
      v2_0:Notify(v2_2, v2_3, 4)
    end)
  end
  v1_2 = warn
  v1_3 = "[MM2] %s — %s"
  v1_5 = tostring
  if not a1_1 then
    v1_6 = "notify"
  else
    v1_6 = a1_1
  end
  v1_5 = v1_5(v1_6)
  v1_6 = tostring
  v1_7 = a1_2
  v1_2(v1_3:format(v1_5, v1_6(v1_7)))
end

v40 = function(a1_1)
  local v1_1, v1_2
  if type(a1_1) ~= "string" then
    return nil
  end
  v1_2 = a1_1:gsub("^%s+", ""):gsub("%s+$", ""):gsub("^https?://", ""):gsub("^www%.", ""):gsub("^discord%.gg/", "")
  v1_2 = v1_2:gsub("^discord%.com/invite/", ""):gsub("^invite/", ""):gsub("[/?#].*$", "")
  v1_1 = v1_2
  if not (v1_1 ~= "") or not v1_1 then
    v1_2 = nil
  else
    v1_2 = v1_1
  end
  return v1_2
end

v41 = function(a1_1)
  local _cf1
  local _ecells1 = {}
  _ecells1[3] = {nil}
  local v1_1, v1_2, v1_4, v1_5, v1_6, v1_8, v1_9, v1_10
  v1_1 = type(a1_1)
  if not (v1_1 == "string") or a1_1 == "" then
    return false
  end
  v1_1 = syn
  _cf1 = true
  repeat
    if not (v1_1) then _cf1 = false; break end
    v1_1 = syn.request
    if (not v1_1) then _cf1 = false end
  until true
  if not _cf1 then
    v1_1 = http_request
    if not v1_1 then
      v1_1 = request
      if not v1_1 then
        v1_1 = http
        if v1_1 then
          v1_1 = http.request
        end
      end
    end
  end
  v1_2 = openbrowser
  if not v1_2 then
    v1_2 = syn
    if v1_2 then
      v1_2 = syn.open_url
    end
  end
  if v1_1 then
    _ecells1[3][1] = v22
    v1_5 = {cmd = "INVITE_BROWSER", nonce = v22:GenerateGUID(false)}
    v1_6 = {code = a1_1}
    v1_5.args = v1_6
    _ecells1[3][1] = _ecells1[3][1]:JSONEncode(v1_5)
    v1_4 = 6463
    v1_5 = 6472
    v1_6 = 1
    for _efor_i = v1_4, v1_5, v1_6 do
      local v1_7
      v1_7 = _efor_i
      do
        local _eup1 = _ecells1[3]
        v1_8, v1_9 = pcall(function()
          local v2_0, v2_1, v2_2
          v2_0 = v1_1
          v2_1 = {}
          v2_2 = "http://127.0.0.1:%d/rpc?v=1"
          v2_1.Url = v2_2:format(v1_7)
          v2_1.Method = "POST"
          v2_2 = {}
          v2_2["Content-Type"] = "application/json"
          v2_2.Origin = "https://discord.com"
          v2_1.Headers = v2_2
          v2_1.Body = _eup1[1]
          return v2_0(v2_1)
        end)
      end
      if v1_8 and v1_9 then
        v1_10 = v1_9.StatusCode
        if v1_10 == 200 or v1_9.StatusCode == 204 then
          return true
        end
      end
    end
    _ecells1[3] = {_ecells1[3][1]}
  end
  if v1_2 then
    v1_4 = "https://discord.gg/" .. a1_1
    v1_2(v1_4)
    return true
  end
  return false
end

v42 = function(a1_1)
  local v1_1
  if a1_1 and a1_1 ~= "" then
    if setclipboard then
      setclipboard(a1_1)
    elseif toclipboard then
      toclipboard(a1_1)
    end
    v1_1 = v40(a1_1)
    if v1_1 then
      v41(v1_1)
    end
  end
end
v43 = {
  Murderer = Color3.fromRGB(255, 35, 35),
  Sheriff = Color3.fromRGB(35, 140, 255),
  Innocent = Color3.fromRGB(45, 220, 75),
  GunDrop = Color3.fromRGB(255, 215, 0),
  Coin = Color3.fromRGB(255, 230, 80),
}

v44 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_8
  if not a1_1 then
    return false
  end
  v1_1, v1_2, v1_3 = v0(ipairs(v17:GetPlayers()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    if v1_5.Character then
      v1_8 = v1_5.Character
      if a1_1:IsDescendantOf(v1_8) then
        return true
      end
    end
    v1_6 = v1_5:FindFirstChild("Backpack")
    if v1_6 and a1_1:IsDescendantOf(v1_6) then
      return true
    end
  end
  return false
end

v45 = function()
  local v1_0, v1_1, v1_2
  v1_0 = replicatedStorage:FindFirstChild("GetPlayerData", true)
  if v1_0 and v1_0:IsA("RemoteFunction") then
    v1_1, v1_2 = pcall(function()
      return v1_0:InvokeServer()
    end)
    if v1_1 and type(v1_2) == "table" then
      return v1_2
    end
  end
  return nil
end
v46 = {}
v47 = 0
v48 = 0

v49 = function(a1_1)
  local _cf1
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_9
  if not a1_1 then
    v1_2 = v43.Innocent
    return "Innocent", v1_2
  end
  v1_1 = a1_1.Character
  v1_2 = a1_1:FindFirstChild("Backpack")
  if v1_1 then
    if not v1_1:FindFirstChild("Knife") then
      if not v1_1:FindFirstChild("KnifeServer") then
        _cf1 = true
      else
        _cf1 = false
      end
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if not _cf1 then
    v1_4 = v43.Murderer
    return "Murderer", v1_4
  end
  if v1_2 then
    if not v1_2:FindFirstChild("Knife") then
      if v1_2:FindFirstChild("KnifeServer") then
        _cf1 = true
      else
        _cf1 = false
      end
    else
      _cf1 = true
    end
    if _cf1 then
      v1_4 = v43.Murderer
      return "Murderer", v1_4
    end
  end
  if v1_1 then
    v1_3, v1_4, v1_5 = v0(ipairs(v1_1:GetChildren()))
    for v1_6, v1_7 in v1_3, v1_4, v1_5 do
      if v1_7:IsA("Tool") and v1_7.Name:lower():find("knife") then
        v1_9 = v43.Murderer
        return "Murderer", v1_9
      end
    end
  end
  if v1_2 then
    v1_3, v1_4, v1_5 = v0(ipairs(v1_2:GetChildren()))
    for v1_6, v1_7 in v1_3, v1_4, v1_5 do
      if v1_7:IsA("Tool") and v1_7.Name:lower():find("knife") then
        v1_9 = v43.Murderer
        return "Murderer", v1_9
      end
    end
  end
  if v1_1 then
    if not v1_1:FindFirstChild("Gun") then
      if not v1_1:FindFirstChild("Revolver") then
        if not v1_1:FindFirstChild("GunServer") then
          _cf1 = true
        else
          _cf1 = false
        end
      else
        _cf1 = false
      end
    else
      _cf1 = false
    end
  else
    _cf1 = true
  end
  if not _cf1 then
    v1_4 = v43.Sheriff
    return "Sheriff", v1_4
  end
  if v1_2 then
    if not v1_2:FindFirstChild("Gun") then
      if not v1_2:FindFirstChild("Revolver") then
        if v1_2:FindFirstChild("GunServer") then
          _cf1 = true
        else
          _cf1 = false
        end
      else
        _cf1 = true
      end
    else
      _cf1 = true
    end
    if _cf1 then
      v1_4 = v43.Sheriff
      return "Sheriff", v1_4
    end
  end
  if v1_1 then
    v1_3, v1_4, v1_5 = v0(ipairs(v1_1:GetChildren()))
    for v1_6, v1_7 in v1_3, v1_4, v1_5 do
      if v1_7:IsA("Tool") then
        if not v1_7.Name:lower():find("gun") then
          if v1_7.Name:lower():find("revolver") then
            _cf1 = true
          else
            _cf1 = false
          end
        else
          _cf1 = true
        end
        if _cf1 then
          v1_9 = v43.Sheriff
          return "Sheriff", v1_9
        end
      end
    end
  end
  if v1_2 then
    v1_3, v1_4, v1_5 = v0(ipairs(v1_2:GetChildren()))
    for v1_6, v1_7 in v1_3, v1_4, v1_5 do
      if v1_7:IsA("Tool") then
        if not v1_7.Name:lower():find("gun") then
          if v1_7.Name:lower():find("revolver") then
            _cf1 = true
          else
            _cf1 = false
          end
        else
          _cf1 = true
        end
        if _cf1 then
          v1_9 = v43.Sheriff
          return "Sheriff", v1_9
        end
      end
    end
  end
  v1_4 = v43.Innocent
  return "Innocent", v1_4
end

v50 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5
  v1_1 = v46[a1_1]
  if v1_1 then
    v1_2 = v1_1.Role
    v1_3 = v1_1.Color
    return v1_2, v1_3
  end
  v1_2, v1_3 = v49(a1_1)
  v1_4 = v46
  v1_5 = {Role = v1_2, Color = v1_3}
  v1_4[a1_1] = v1_5
  return v1_2, v1_3
end

v51 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
  v1_0 = v45()
  if v1_0 then
    v1_1, v1_2, v1_3 = v0(ipairs(v17:GetPlayers()))
    for v1_4, v1_5 in v1_1, v1_2, v1_3 do
      if v1_5 ~= v19 and v1_5:GetAttribute("Alive") == true then
        v1_6 = v1_5.Name
        v1_6 = v1_0[v1_6]
        if v1_6 and v1_6.Role == "Murderer" then
          return v1_5
        end
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(v17:GetPlayers()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    if v1_5 ~= v19 then
      v1_6, v1_7 = v50(v1_5)
      if v1_6 == "Murderer" then
        return v1_5
      end
    end
  end
  return nil
end

v52 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
  v1_0 = v45()
  if v1_0 then
    v1_1, v1_2, v1_3 = v0(ipairs(v17:GetPlayers()))
    for v1_4, v1_5 in v1_1, v1_2, v1_3 do
      if v1_5 ~= v19 and v1_5:GetAttribute("Alive") == true then
        v1_6 = v1_5.Name
        v1_6 = v1_0[v1_6]
        if v1_6 then
          v1_7 = v1_6.Role
          if not (v1_7 ~= "Sheriff") or v1_6.Role == "Hero" then
            return v1_5
          end
        end
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(v17:GetPlayers()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    if v1_5 ~= v19 then
      v1_6, v1_7 = v50(v1_5)
      if v1_6 == "Sheriff" then
        return v1_5
      end
    end
  end
  return nil
end

v53 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
  v1_0 = workspace:FindFirstChild("Normal")
  if v1_0 then
    v1_1 = v1_0:FindFirstChild("Spawns", true)
    if not v1_1 then
      v1_1 = v1_0:FindFirstChild("SpawnPoints", true)
      if not v1_1 then
        v1_1 = v1_0:FindFirstChild("PlayerSpawns", true)
      end
    end
    if v1_1 then
      v1_2, v1_3, v1_4 = v0(ipairs(v1_1:GetChildren()))
      for v1_5, v1_6 in v1_2, v1_3, v1_4 do
        if v1_6:IsA("BasePart") then
          v1_7 = v1_6.CFrame
          v1_8 = Vector3.new(0, 3, 0)
          return (v1_7 + v1_8)
        end
      end
    end
    v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetDescendants()))
    for v1_5, v1_6 in v1_2, v1_3, v1_4 do
      v1_7 = v1_6:IsA("SpawnLocation")
      _cf1 = true
      repeat
        if not (not v1_7) then _cf1 = false; break end
        v1_7 = v1_6:IsA("BasePart")
        if v1_7 then
          v1_7 = v1_6.Name:lower():find("spawn")
        end
        if (v1_7) then _cf1 = false end
      until true
      if not _cf1 then
        v1_7 = v1_6.CFrame
        v1_8 = Vector3.new(0, 3, 0)
        return (v1_7 + v1_8)
      end
    end
    v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetChildren()))
    for v1_5, v1_6 in v1_2, v1_3, v1_4 do
      if v1_6:IsA("Model") and v1_6.Name ~= "CoinContainer" then
        v1_7 = v1_6.PrimaryPart
        if not v1_7 then
          v1_10 = true
          v1_7 = v1_6:FindFirstChildWhichIsA("BasePart", v1_10)
        end
        if v1_7 then
          v1_8 = v1_7.CFrame
          v1_9 = Vector3.new(0, 3, 0)
          return (v1_8 + v1_9)
        end
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(workspace:GetChildren()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    v1_6 = v1_5:IsA("Model")
    if v1_6 then
      v1_6 = v1_5.Name
      if v1_6 ~= "Lobby" then
        v1_6 = v19.Character
        if v1_5 ~= v1_6 then
          v1_6 = v1_5:GetAttribute("MapID")
          _cf1 = true
          repeat
            if not (not v1_6) then _cf1 = false; break end
            v1_6 = v1_5:FindFirstChild("CoinContainer")
            if not (not v1_6) then _cf1 = false; break end
            v1_6 = v1_5:FindFirstChild("Spawns")
            if (v1_6) then _cf1 = false end
          until true
          if not _cf1 then
            v1_6 = v1_5:FindFirstChild("Spawns")
            if not v1_6 then
              v1_6 = v1_5:FindFirstChild("SpawnPoints")
            end
            if v1_6 then
              v1_7, v1_8, v1_9 = v0(ipairs(v1_6:GetChildren()))
              for v1_10, v1_11 in v1_7, v1_8, v1_9 do
                if v1_11:IsA("BasePart") then
                  v1_12 = v1_11.CFrame
                  v1_13 = Vector3.new(0, 3, 0)
                  return (v1_12 + v1_13)
                end
              end
            end
            v1_10 = true
            v1_7 = v1_5:FindFirstChild("Spawn", v1_10)
            if not v1_7 then
              v1_10 = true
              v1_7 = v1_5:FindFirstChildWhichIsA("SpawnLocation", v1_10)
              if not v1_7 then
                v1_7 = v1_5.PrimaryPart
                if not v1_7 then
                  v1_10 = true
                  v1_7 = v1_5:FindFirstChildWhichIsA("BasePart", v1_10)
                end
              end
            end
            if v1_7 then
              v1_10 = "BasePart"
              if v1_7:IsA(v1_10) then
                v1_8 = v1_7.CFrame
                v1_9 = Vector3.new(0, 3, 0)
                return (v1_8 + v1_9)
              end
            end
          end
        end
      end
    end
  end
  v1_1 = workspace:FindFirstChild("Lobby")
  v1_2, v1_3, v1_4 = v0(ipairs(workspace:GetDescendants()))
  for v1_5, v1_6 in v1_2, v1_3, v1_4 do
    if v1_6:IsA("BasePart") and (v1_6.Name:lower() == "spawn" and (not v1_1 or (not v1_6:IsDescendantOf(v1_1)))) then
      v1_7 = v1_6.CFrame
      v1_8 = Vector3.new(0, 3, 0)
      return (v1_7 + v1_8)
    end
  end
  return nil
end

v54 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
  v1_0 = workspace:FindFirstChild("Lobby")
  if v1_0 then
    v1_1 = v1_0:FindFirstChild("Spawns", true)
    if not v1_1 then
      v1_1 = v1_0:FindFirstChild("SpawnPoints", true)
    end
    if v1_1 then
      v1_2, v1_3, v1_4 = v0(ipairs(v1_1:GetChildren()))
      for v1_5, v1_6 in v1_2, v1_3, v1_4 do
        if v1_6:IsA("BasePart") then
          v1_7 = v1_6.CFrame
          v1_8 = Vector3.new(0, 3, 0)
          return (v1_7 + v1_8)
        end
      end
    end
    v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetDescendants()))
    for v1_5, v1_6 in v1_2, v1_3, v1_4 do
      v1_7 = v1_6:IsA("SpawnLocation")
      _cf1 = true
      repeat
        if not (not v1_7) then _cf1 = false; break end
        v1_7 = v1_6:IsA("BasePart")
        if v1_7 then
          v1_7 = v1_6.Name:lower():find("spawn")
        end
        if (v1_7) then _cf1 = false end
      until true
      if not _cf1 then
        v1_7 = v1_6.CFrame
        v1_8 = Vector3.new(0, 3, 0)
        return (v1_7 + v1_8)
      end
    end
    v1_2 = v1_0:FindFirstChildWhichIsA("BasePart", true)
    if v1_2 then
      v1_3 = v1_2.CFrame
      v1_4 = Vector3.new(0, 3, 0)
      return (v1_3 + v1_4)
    end
  end
  return nil
end
v55 = nil
v56 = nil
v57 = 0

v58 = function(a1_1)
  local v1_1
  if not a1_1 then
    return nil
  end
  v1_1 = a1_1:IsA("BasePart")
  if not v1_1 or not a1_1 then
    v1_1 = a1_1:FindFirstChild("Handle", true)
    if not v1_1 then
      v1_1 = a1_1:FindFirstChildWhichIsA("BasePart", true)
      if not v1_1 then
        v1_1 = a1_1:IsA("Model")
        if v1_1 then
          v1_1 = a1_1.PrimaryPart
          if not v1_1 then
            v1_1 = a1_1:FindFirstChildOfClass("BasePart")
          end
        end
      end
    end
  else
    v1_1 = a1_1
  end
  return v1_1
end

v59 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9
  if v55 and v55.Parent and not v44(v55) then
    v1_0 = v55
    v1_1 = v56
    if not v1_1 then
      v1_1 = v58(v55)
    end
    return v1_0, v1_1
  end
  v1_0 = tick()
  v1_1 = v57
  if (v1_0 - v1_1) < 0.4 then
    return v55, v56
  end
  v57 = v1_0
  v1_1 = workspace:FindFirstChild("Normal")
  _cf1 = true
  repeat
    if not (v1_1) then _cf1 = false; break end
    v1_2 = v1_1:FindFirstChild("GunDrop", true)
    if (not v1_2) then _cf1 = false end
  until true
  if not _cf1 then
    v1_2 = workspace:FindFirstChild("GunDrop", true)
  end
  if v1_2 and not v44(v1_2) then
    v55 = v1_2
    v1_3 = v58(v1_2)
    if not v1_3 then
      v1_3 = v1_2
    end
    v56 = v1_3
    return v55, v56
  end
  v1_3, v1_4, v1_5 = v0(ipairs(workspace:GetChildren()))
  for v1_6, v1_7 in v1_3, v1_4, v1_5 do
    v1_8 = v1_7.Name
    _cf1 = true
    repeat
      if not (v1_8 ~= "GunDrop") then _cf1 = false; break end
      v1_8 = v1_7:IsA("Tool")
      if v1_8 then
        v1_8 = v1_7.Name
        if v1_8 == "Gun" then
          v1_8 = v1_7.Parent
          v1_9 = workspace
        end
      end
      if (v1_8 == v1_9) then _cf1 = false end
    until true
    if not _cf1 then
      v1_9 = v1_7
      if not v44(v1_9) then
        v1_9 = v1_7
        v1_8 = v58(v1_9)
        if v1_8 then
          v55 = v1_7
          v56 = v1_8
          return v55, v56
        end
      end
    end
  end
  v55 = nil
  v56 = nil
  return nil, nil
end
v60 = {
  AutoKillAll = v36("Combat_AutoKillAll", false),
  AutoShootMurderer = v36("Combat_AutoShootMurderer", false),
  MagicBullet = v36("Combat_MagicBullet", false),
  AutoGrabGun = v36("Combat_AutoGrabGun", false),
  ShootButtonActive = v36("Combat_ShootButtonActive", false),
}

v61 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
  v1_0 = v19.Character
  if not v1_0 then
    return
  end
  v1_1 = v1_0:FindFirstChild("Knife")
  if not v1_1 then
    v1_1 = v19.Backpack
    if v1_1 then
      v1_1 = v19.Backpack:FindFirstChild("Knife")
    end
  end
  if not v1_1 then
    v39("Knife", "You need to be the Murderer!")
    return
  end
  v1_2 = v1_1.Parent
  v1_3 = v19.Backpack
  if v1_2 == v1_3 then
    v1_1.Parent = v1_0
  end
  v1_2, v1_3, v1_4 = v0(ipairs(v17:GetPlayers()))
  for _efor_v1, _efor_v2 in v1_2, v1_3, v1_4 do
    v1_5 = _efor_v1
    local v1_6
    v1_6 = _efor_v2
    if v1_6 ~= v19 and v1_6.Character then
      if v1_6.Character:FindFirstChild("Head") and v1_6:GetAttribute("Alive") ~= false then
        do
          pcall(function()
            local v2_0, v2_2
            if v1_1:FindFirstChild("Events") then
              if v1_1.Events:FindFirstChild("KnifeStabbed") then
                v1_1.Events.KnifeStabbed:FireServer()
              end
              if v1_1.Events:FindFirstChild("HandleTouched") then
                v2_0 = v1_1.Events.HandleTouched
                v2_2 = v1_6.Character.Head
                v2_0:FireServer(v2_2)
              end
            end
          end)
        end
        task.wait(0.04)
      end
    end
  end
end

v62 = function()
  local v1_0
  v1_0 = 50
  pcall(function()
    local v2_0
    v2_0 = stats.Network.ServerStatsItem["Data Ping"]
    v1_0 = v2_0:GetValue()
  end)
  return v1_0
end

v63 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
  v1_0 = v19.Character
  if not v1_0 then
    return false
  end
  v1_1 = v1_0:FindFirstChild("Gun")
  if not v1_1 then
    v1_1 = v19.Backpack
    if v1_1 then
      v1_1 = v19.Backpack:FindFirstChild("Gun")
    end
  end
  if not v1_1 then
    return false
  end
  v1_2 = v1_1.Parent
  v1_3 = v19.Backpack
  if v1_2 == v1_3 then
    v1_1.Parent = v1_0
  end
  v1_2 = v51()
  if not v1_2 or not v1_2.Character then
    return false
  end
  v1_3 = v1_2.Character:FindFirstChild("HumanoidRootPart")
  v1_4 = v1_2.Character:FindFirstChild("Torso")
  if not v1_4 then
    v1_4 = v1_2.Character:FindFirstChild("UpperTorso")
  end
  v1_5 = v1_0:FindFirstChild("HumanoidRootPart")
  if not v1_3 or not v1_4 or not v1_5 then
    return false
  end
  v1_6 = v62()
  v1_7 = (v1_6 / 1000)
  v1_7 = (v1_7 * 1.25)
  v1_8 = v1_3.Velocity
  v1_9 = v1_4.Position
  v1_10 = v1_8.Magnitude
  if 1 <= v1_10 then
    v1_10 = (v1_8 * v1_7)
    v1_9 = (v1_9 + v1_10)
  end
  v1_10 = nil
  if v60.MagicBullet then
    v1_10 = CFrame.new(v1_4.Position, v1_9)
  else
    v1_10 = CFrame.new(v1_5.Position, v1_9)
  end
  v1_11 = CFrame.new(v1_9)
  v1_12 = v1_1:FindFirstChild("ShootEvent")
  if not v1_12 then
    v1_12 = v1_1:FindFirstChild("Shoot")
  end
  if v1_12 then
    v1_12:FireServer(v1_10, v1_11)
    return true
  end
  return false
end
v64 = nil

v65 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
  if v64 then
    return
  end
  v1_0 = Instance.new("ScreenGui")
  v1_0.Name = "RAILhub_MM2_ShootGui"
  v1_0.ResetOnSpawn = false
  v1_0.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  v1_1 = gethui
  _cf1 = true
  repeat
    if not (v1_1) then _cf1 = false; break end
    v1_1 = gethui()
    if (not v1_1) then _cf1 = false end
  until true
  if not _cf1 then
    v1_1 = game:GetService("CoreGui")
  end
  v1_0.Parent = v1_1
  v1_1 = Instance.new("ImageButton")
  v1_1.Name = "ShootButton"
  v1_1.Size = UDim2.fromOffset(70, 70)
  v1_1.Position = UDim2.new(0.85, -35, 0.5, -35)
  v1_1.BackgroundColor3 = Color3.fromRGB(230, 45, 45)
  v1_1.BackgroundTransparency = 0.2
  v1_1.BorderSizePixel = 0
  v1_1.Active = true
  v1_1.Draggable = true
  v1_1.Parent = v1_0
  v1_2 = Instance.new("UICorner")
  v1_2.CornerRadius = UDim.new(1, 0)
  v1_2.Parent = v1_1
  v1_3 = Instance.new("TextLabel")
  v1_3.Size = UDim2.fromScale(1, 1)
  v1_3.BackgroundTransparency = 1
  v1_3.Text = "🔫"
  v1_3.TextSize = 32
  v1_3.TextColor3 = Color3.fromRGB(255, 255, 255)
  v1_3.Font = Enum.Font.GothamBold
  v1_3.Parent = v1_1
  v1_1.MouseButton1Click:Connect(function()
    v63()
  end)
  v64 = v1_0
  v1_4 = v34.Guis
  v1_5 = v34.Guis
  v1_5 = #v1_5
  v1_5 = (v1_5 + 1)
  v1_4[v1_5] = v1_0
end

v66 = function()
  if v64 then
    pcall(function()
      v64:Destroy()
    end)
    v64 = nil
  end
end
if v60.ShootButtonActive then
  task.spawn(function()
    task.wait(0.5)
    v65()
  end)
end

v67 = function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
  if not v19:GetAttribute("Alive") then
    return
  end
  v1_0, v1_1 = v50(v19)
  if v1_0 == "Murderer" then
    return
  end
  v1_2 = v19.Character
  if v1_2 then
    v1_3 = v1_2:FindFirstChild("HumanoidRootPart")
  else
    v1_3 = v1_2
  end
  if not v1_3 then
    return
  end
  v1_4, v1_5 = v59()
  if v1_4 then
    _cf1 = true
    repeat
      if not (v1_5) then _cf1 = false; break end
      v1_6 = v1_5:IsA("BasePart")
      if not (v1_6) then _cf1 = false; break end
      if (not v1_5) then _cf1 = false end
    until true
    if not _cf1 then
      v1_6 = v1_4:IsA("BasePart")
      if not v1_6 or not v1_4 then
        v1_6 = v1_4:FindFirstChildWhichIsA("BasePart", true)
      else
        v1_6 = v1_4
      end
    else
      v1_6 = v1_5
    end
    if v1_6 then
      v1_6.CFrame = v1_3.CFrame
    end
  end
end
v68 = task.spawn(function()
  local v1_0, v1_1
  while true do
    task.wait(0.4)
    v1_0 = v60.AutoKillAll
    if not (v1_0) then continue end
    v1_0 = v19:GetAttribute("Alive")
    if (v1_0 ~= true) then continue end
    v1_0, v1_1 = v50(v19)
    if not (v1_0 == "Murderer") then continue end
    v61()
  end
end)
v69 = v34.Tasks
v70 = v34.Tasks
v70 = #v70
v70 = (v70 + 1)
v69[v70] = v68
v69 = task.spawn(function()
  local v1_0, v1_1
  while true do
    task.wait(0.15)
    v1_0 = v60.AutoShootMurderer
    if not (v1_0) then continue end
    v1_0 = v19:GetAttribute("Alive")
    if (v1_0 ~= true) then continue end
    v1_0, v1_1 = v50(v19)
    if not (v1_0 == "Sheriff") then continue end
    v63()
  end
end)
v70 = v34.Tasks
v71 = v34.Tasks
v71 = #v71
v71 = (v71 + 1)
v70[v71] = v69
v70 = task.spawn(function()
  local v1_0
  while true do
    task.wait(0.3)
    v1_0 = v60.AutoGrabGun
    if not (v1_0) then continue end
    v67()
  end
end)
v71 = v34.Tasks
v72 = v34.Tasks
v72 = #v72
v72 = (v72 + 1)
v71[v72] = v70
v71 = {
  Enabled = v36("Farm_AutoFarmCoins", false),
  BagFull = false,
  FarmingActive = false,
}
v72 = tonumber(v36("Farm_Speed", 24))
if not v72 then
  v72 = 24
end
v71.TweenSpeed = v72
v71.NoclipConn = nil
v72 = {}
v71.CollectedCoins = v72

v72 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
  v1_0 = workspace:FindFirstChild("Normal")
  if v1_0 then
    v1_4 = true
    v1_1 = v1_0:FindFirstChild("CoinContainer", v1_4)
    if not v1_1 then
      v1_4 = true
      v1_1 = v1_0:FindFirstChild("Coins", v1_4)
    end
    if v1_1 then
      v1_2 = v1_1:GetChildren()
      v1_2 = #v1_2
      if 0 < v1_2 then
        return v1_1
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(workspace:GetChildren()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    if v1_5:IsA("Model") then
      v1_6 = v1_5:FindFirstChild("CoinContainer")
      if not v1_6 then
        v1_6 = v1_5:FindFirstChild("Coins")
      end
      if v1_6 then
        v1_7 = v1_6:GetChildren()
        v1_7 = #v1_7
        if 0 < v1_7 then
          return v1_6
        end
      end
    end
  end
  v1_1 = workspace:FindFirstChild("CoinContainer", true)
  if v1_1 then
    v1_2 = v1_1:GetChildren()
    v1_2 = #v1_2
    if 0 < v1_2 then
      return v1_1
    end
  end
  return nil
end

v73 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5
  if not a1_1 or not a1_1.Parent then
    return nil
  end
  if a1_1:IsA("BasePart") and a1_1:FindFirstChild("TouchInterest") then
    return a1_1
  end
  if a1_1:IsA("Model") then
    v1_1, v1_2, v1_3 = v0(ipairs(a1_1:GetChildren()))
    for v1_4, v1_5 in v1_1, v1_2, v1_3 do
      if v1_5:IsA("BasePart") and v1_5:FindFirstChild("TouchInterest") then
        return v1_5
      end
    end
    v1_1 = a1_1:FindFirstChildWhichIsA("BasePart", true)
    if v1_1 and v1_1:FindFirstChild("TouchInterest") then
      return v1_1
    end
  end
  if a1_1:IsA("BasePart") then
    v1_1 = a1_1:GetAttribute("CoinID")
    if not (v1_1 ~= "Coin") or (a1_1.Name:lower():find("coin")) then
      return a1_1
    end
  end
  return nil
end

v74 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
  if not a1_1 then
    v1_3 = math.huge
    return nil, nil, v1_3
  end
  v1_1 = v19.Character
  if v1_1 then
    v1_2 = v1_1:FindFirstChild("HumanoidRootPart")
  else
    v1_2 = v1_1
  end
  if not v1_2 then
    v1_5 = math.huge
    return nil, nil, v1_5
  end
  v1_3 = nil
  v1_4 = nil
  v1_5 = math.huge
  v1_6, v1_7, v1_8 = v0(ipairs(a1_1:GetChildren()))
  for v1_9, v1_10 in v1_6, v1_7, v1_8 do
    v1_11 = v73(v1_10)
    if v1_11 and v1_11.Parent and not v71.CollectedCoins[v1_10] and not v71.CollectedCoins[v1_11] then
      v1_12 = v1_2.Position
      v1_13 = v1_11.Position
      v1_12 = (v1_12 - v1_13)
      v1_12 = v1_12.Magnitude
      if v1_12 < v1_5 then
        v1_3 = v1_10
        v1_4 = v1_11
        v1_5 = v1_12
      end
    end
  end
  return v1_3, v1_4, v1_5
end

v75 = function()
  local v1_0, v1_1
  if v71.NoclipConn then
    return
  end
  v1_0 = v71
  v1_1 = v23.Stepped
  v1_0.NoclipConn = v1_1:Connect(function()
    local v2_0, v2_1, v2_2, v2_3, v2_4
    if v71.Enabled and v19.Character then
      v2_0, v2_1, v2_2 = v0(ipairs(v19.Character:GetDescendants()))
      for v2_3, v2_4 in v2_0, v2_1, v2_2 do
        if v2_4:IsA("BasePart") then
          v2_4.CanCollide = false
        end
      end
    end
  end)
end

v76 = function()
  if v71.NoclipConn then
    v71.NoclipConn:Disconnect()
    v71.NoclipConn = nil
  end
end
v77 = nil

v78 = function()
  local v1_0, v1_1, v1_2, v1_5
  v71.FarmingActive = false
  if v77 then
    v77:Cancel()
    v77 = nil
  end
  v76()
  v1_0 = v19.Character
  if v1_0 then
    v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    if v1_1 then
      v1_1.Velocity = Vector3.new()
      v1_1.RotVelocity = Vector3.new()
    end
    v1_2 = v1_0:FindFirstChildOfClass("Humanoid")
    if v1_2 then
      v1_2.PlatformStand = false
      v1_5 = Vector3.new
      v1_2:Move(v1_5())
    end
  end
end
pcall(function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
  v1_0 = replicatedStorage.Remotes.Gameplay.CoinCollected
  if v1_0 then
    v1_1 = v1_0.OnClientEvent:Connect(function(a2_1, a2_2, a2_3)
      local v2_3, v2_5, v2_7, v2_8
      if a2_1 == "Coin" then
        v2_3 = tonumber(a2_2)
        if tonumber(a2_3) <= v2_3 then
          v71.BagFull = true
          v78()
          v2_3 = v39
          v2_5 = string.format
          v2_7 = tostring(a2_2)
          v2_8 = tostring
          v2_3("Coin Bag Full", v2_5("Bag full: %s/%s coins! Farming paused.", v2_7, v2_8(a2_3)))
        else
          v71.BagFull = false
        end
      end
    end)
    v1_2 = v34.Conns
    v1_3 = v34.Conns
    v1_3 = #v1_3
    v1_3 = (v1_3 + 1)
    v1_2[v1_3] = v1_1
  end
  v1_1 = replicatedStorage.Remotes.Gameplay.RoundStart
  if v1_1 then
    v1_2 = v1_1.OnClientEvent:Connect(function()
      local v2_0, v2_1
      v71.BagFull = false
      v2_0 = v71
      v2_1 = {}
      v2_0.CollectedCoins = v2_1
    end)
    v1_3 = v34.Conns
    v1_4 = v34.Conns
    v1_4 = #v1_4
    v1_4 = (v1_4 + 1)
    v1_3[v1_4] = v1_2
  end
  v1_2 = replicatedStorage.Remotes.Gameplay.RoundEndFade
  if v1_2 then
    v1_3 = v1_2.OnClientEvent:Connect(function()
      local v2_0, v2_1
      v71.BagFull = false
      v2_0 = v71
      v2_1 = {}
      v2_0.CollectedCoins = v2_1
      v78()
    end)
    v1_4 = v34.Conns
    v1_5 = v34.Conns
    v1_5 = #v1_5
    v1_5 = (v1_5 + 1)
    v1_4[v1_5] = v1_3
  end
end)
v79 = task.spawn(function()
  local _cf1
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
  local v1_14, v1_15, v1_16, v1_17
  while true do
    v1_1 = 0.05
    task.wait(v1_1)
    v1_0 = v19.Character
    if v1_0 then
      v1_3 = "HumanoidRootPart"
      v1_1 = v1_0:FindFirstChild(v1_3)
    else
      v1_1 = v1_0
    end
    if v1_0 then
      v1_2 = v1_0:FindFirstChildOfClass("Humanoid")
    else
      v1_2 = v1_0
    end
    if v1_0 then
      if v1_1 then
        if v1_2 then
          v1_3 = v1_2.Health
          _cf1 = true
          repeat
            if not (0 < v1_3) then _cf1 = false; break end
            v1_3 = v19:GetAttribute("Alive")
            if (v1_3 == false) then _cf1 = false end
          until true
          if not _cf1 then
            v1_3 = false
          else
            v1_3 = true
          end
        else
          v1_3 = v1_2
        end
      else
        v1_3 = v1_1
      end
    else
      v1_3 = v1_0
    end
    if v71.Enabled and not v71.BagFull and v1_3 then
      v1_4 = v72()
      if v1_4 then
        v1_5, v1_6, v1_7 = v74(v1_4)
        if v1_5 and v1_6 and v1_6.Parent and not v71.BagFull then
          v71.FarmingActive = true
          v75()
          v1_8 = v1_6.Position
          v1_9 = Vector3.new(0, 3, 0)
          v1_8 = (v1_8 + v1_9)
          v1_9 = math.clamp
          v1_10 = v71.TweenSpeed
          if not v1_10 then
            v1_10 = 24
          end
          v1_9 = v1_9(v1_10, 10, 35)
          v1_10 = CFrame.new(v1_8)
          v1_11 = math.clamp((v1_7 / v1_9), 0.08, 4)
          v1_12 = TweenInfo.new
          v1_14 = Enum.EasingStyle.Linear
          v1_15 = Enum.EasingDirection.Out
          v1_12 = v1_12(v1_11, v1_14, v1_15)
          v1_13 = tweenService
          v1_15 = v1_1
          v1_16 = v1_12
          v1_17 = {CFrame = v1_10}
          v77 = v1_13:Create(v1_15, v1_16, v1_17)
          v77:Play()
          v1_13 = tick()
          while true do
            v1_14 = v77
            if not (v1_14) then break end
            v1_14 = tick()
            v1_14 = (v1_14 - v1_13)
            v1_15 = (v1_11 + 0.1)
            if not (v1_14 < v1_15) then break end
            v1_14 = v1_6.Parent
            if not (v1_14) then break end
            v1_14 = v71.Enabled
            if not (v1_14) then break end
            v1_14 = v71.BagFull
            if not (not v1_14) then break end
            v1_14 = v1_1.Position
            v1_14 = (v1_14 - v1_8)
            if v1_14.Magnitude <= 2.5 then
              break
            else
              task.wait(0.03)
            end
          end
          if v77 then
            v77:Cancel()
            v77 = nil
          end
          task.wait(0.1)
          if not (v1_6) then continue end
          v1_14 = v1_6.Parent
          if not (v1_14) then continue end
          v1_14 = v1_1.Position
          v1_15 = v1_6.Position
          v1_14 = (v1_14 - v1_15)
          v1_14 = v1_14.Magnitude
          if not (v1_14 <= 6) then continue end
          v1_14 = v71.CollectedCoins
          v1_14[v1_5] = true
          v1_14 = v71.CollectedCoins
          v1_14[v1_6] = true
          if firetouchinterest then
            if v1_1 and v1_1.Parent and v1_6 and v1_6.Parent then
              pcall(firetouchinterest, v1_1, v1_6, 0)
              task.wait(0.04)
              if v1_1 and v1_1.Parent and v1_6 and v1_6.Parent then
                pcall(firetouchinterest, v1_1, v1_6, 1)
              end
            end
          end
          task.wait(0.2)
          continue
        end
        if v71.FarmingActive then
          v78()
        end
        task.wait(0.4)
        continue
      end
      if v71.FarmingActive then
        v78()
      end
      task.wait(1)
      continue
    end
    v1_4 = v71.FarmingActive
    if not (v1_4) then continue end
    v78()
  end
end)
v80 = v34.Tasks
v81 = v34.Tasks
v81 = #v81
v81 = (v81 + 1)
v80[v81] = v79
v80 = {
  Enabled = v36("ESP_Enabled", false),
  Chams = v36("ESP_Chams", true),
  Names = v36("ESP_Names", true),
  Roles = v36("ESP_Roles", true),
  Distance = v36("ESP_Distance", true),
  ShowInnocents = v36("ESP_ShowInnocents", true),
  GunDrop = v36("ESP_GunDrop", true),
  Coins = v36("ESP_Coins", false),
}
v81 = tonumber(v36("ESP_MaxDistance", 1500))
if not v81 then
  v81 = 1500
end
v80.MaxDistance = v81
v81 = {}
v80.Highlights = v81
v81 = {}
v80.Billboards = v81
v81 = {}
v80.CoinHighlights = v81
v81 = {}
v80.CoinBillboards = v81
v80.GunHighlight = nil
v80.GunBillboard = nil

v81 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4
  if a1_1 then
    v46[a1_1] = nil
    if v80.Highlights[a1_1] then
      pcall(function()
        local v2_0, v2_1
        v2_0 = v80.Highlights
        v2_1 = a1_1
        v2_0[v2_1]:Destroy()
      end)
      v1_1 = v80.Highlights
      v1_1[a1_1] = nil
    end
    if v80.Billboards[a1_1] then
      pcall(function()
        local v2_0, v2_1
        v2_0 = v80.Billboards
        v2_1 = a1_1
        v2_0[v2_1]:Destroy()
      end)
      v1_1 = v80.Billboards
      v1_1[a1_1] = nil
    end
  else
    v1_1 = {}
    v46 = v1_1
    v1_1, v1_2, v1_3 = v0(pairs(v80.Highlights))
    for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
      v1_4 = _efor_v1
      local v1_5
      v1_5 = _efor_v2
      if v1_5 then
        do
          pcall(function()
            v1_5:Destroy()
          end)
        end
      end
    end
    v1_1, v1_2, v1_3 = v0(pairs(v80.Billboards))
    for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
      v1_4 = _efor_v1
      local v1_5
      v1_5 = _efor_v2
      if v1_5 then
        do
          pcall(function()
            v1_5:Destroy()
          end)
        end
      end
    end
    v1_1 = v80
    v1_2 = {}
    v1_1.Highlights = v1_2
    v1_1 = v80
    v1_2 = {}
    v1_1.Billboards = v1_2
  end
end

v82 = function()
  local v1_0
  v55 = v1_0
  v56 = nil
  if v80.GunHighlight then
    pcall(function()
      v80.GunHighlight:Destroy()
    end)
    v80.GunHighlight = nil
  end
  if v80.GunBillboard then
    pcall(function()
      v80.GunBillboard:Destroy()
    end)
    v80.GunBillboard = nil
  end
end

v83 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4
  if a1_1 then
    if v80.CoinHighlights[a1_1] then
      pcall(function()
        local v2_0, v2_1
        v2_0 = v80.CoinHighlights
        v2_1 = a1_1
        v2_0[v2_1]:Destroy()
      end)
      v1_1 = v80.CoinHighlights
      v1_1[a1_1] = nil
    end
    if v80.CoinBillboards[a1_1] then
      pcall(function()
        local v2_0, v2_1
        v2_0 = v80.CoinBillboards
        v2_1 = a1_1
        v2_0[v2_1]:Destroy()
      end)
      v1_1 = v80.CoinBillboards
      v1_1[a1_1] = nil
    end
  else
    v1_1, v1_2, v1_3 = v0(pairs(v80.CoinHighlights))
    for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
      v1_4 = _efor_v1
      local v1_5
      v1_5 = _efor_v2
      if v1_5 then
        do
          pcall(function()
            v1_5:Destroy()
          end)
        end
      end
    end
    v1_1, v1_2, v1_3 = v0(pairs(v80.CoinBillboards))
    for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
      v1_4 = _efor_v1
      local v1_5
      v1_5 = _efor_v2
      if v1_5 then
        do
          pcall(function()
            v1_5:Destroy()
          end)
        end
      end
    end
    v1_1 = v80
    v1_2 = {}
    v1_1.CoinHighlights = v1_2
    v1_1 = v80
    v1_2 = {}
    v1_1.CoinBillboards = v1_2
  end
end

v84 = function()
  local _cf1
  local _ecells1 = {}
  _ecells1[11] = {}
  _ecells1[12] = {}
  _ecells1[15] = {}
  _ecells1[16] = {}
  _ecells1[20] = {}
  _ecells1[21] = {}
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_13, v1_14, v1_17
  local v1_18, v1_19, v1_22, v1_23, v1_24, v1_25
  local v1_26, v1_27, v1_28, v1_29, v1_30
  if not v80.Enabled then
    v81()
    v82()
    v83()
    return
  end
  v1_0 = workspace.CurrentCamera
  if not v1_0 then
    v1_2 = "Camera"
    v1_0 = workspace:FindFirstChildOfClass(v1_2)
  end
  v1_1 = v19.Character
  if v1_1 then
    v1_1 = v19.Character:FindFirstChild("HumanoidRootPart")
  end
  _cf1 = true
  repeat
    if not (v1_0) then _cf1 = false; break end
    v1_2 = v1_0.CFrame.Position
    if (not v1_2) then _cf1 = false end
  until true
  if not _cf1 then
    if v1_1 then
      v1_2 = v1_1.Position
    else
      v1_2 = v1_1
    end
  end
  v1_3 = v80.MaxDistance
  if not v1_3 then
    v1_3 = 1500
  end
  v1_4 = gethui
  _cf1 = true
  repeat
    if not (v1_4) then _cf1 = false; break end
    v1_4 = gethui()
    if (not v1_4) then _cf1 = false end
  until true
  if not _cf1 then
    v1_4 = game:GetService("CoreGui")
  end
  v1_5 = tick()
  v1_6 = v47
  v1_6 = (v1_5 - v1_6)
  if 0.4 <= v1_6 then
    v47 = v1_5
    v1_6, v1_7, v1_8 = v0(ipairs(v17:GetPlayers()))
    for v1_9, v1_10 in v1_6, v1_7, v1_8 do
      _ecells1[11][1], _ecells1[12][1] = v49(v1_10)
      v1_13 = v46
      v1_14 = {Role = _ecells1[11][1], Color = _ecells1[12][1]}
      v1_13[v1_10] = v1_14
    end
  end
  v1_6, v1_7, v1_8 = v0(ipairs(v17:GetPlayers()))
  for v1_9, v1_10 in v1_6, v1_7, v1_8 do
    if v1_10 ~= v19 then
      _ecells1[11][1] = v1_10.Character
      if _ecells1[11][1] then
        v1_14 = "HumanoidRootPart"
        _ecells1[12][1] = _ecells1[11][1]:FindFirstChild(v1_14)
      else
        _ecells1[12][1] = _ecells1[11][1]
      end
      if _ecells1[11][1] then
        _ecells1[15][1] = "Humanoid"
        v1_13 = _ecells1[11][1]:FindFirstChildOfClass(_ecells1[15][1])
      else
        v1_13 = _ecells1[11][1]
      end
      if _ecells1[11][1] then
        _ecells1[16][1] = "Head"
        v1_14 = _ecells1[11][1]:FindFirstChild(_ecells1[16][1])
      else
        v1_14 = _ecells1[11][1]
      end
      if _ecells1[11][1] then
        if _ecells1[12][1] then
          if v1_13 then
            _ecells1[15][1] = v1_13.Health
            _ecells1[15][1] = not (0 >= _ecells1[15][1])
          else
            _ecells1[15][1] = v1_13
          end
        else
          _ecells1[15][1] = _ecells1[12][1]
        end
      else
        _ecells1[15][1] = _ecells1[11][1]
      end
      if _ecells1[15][1] then
        _cf1 = true
        repeat
          if not (v1_2) then _cf1 = false; break end
          _ecells1[16][1] = _ecells1[12][1].Position
          _ecells1[16][1] = (_ecells1[16][1] - v1_2)
          _ecells1[16][1] = _ecells1[16][1].Magnitude
          if (not _ecells1[16][1]) then _cf1 = false end
        until true
        if not _cf1 then
          _ecells1[16][1] = 0
        end
        if v1_3 < _ecells1[16][1] then
          v1_17 = v81
          v1_18 = v1_10
          v1_17(v1_18)
        else
          v1_17, v1_18 = v50(v1_10)
          v1_19 = v80.ShowInnocents
          if not v1_19 then
            v1_19 = not (v1_17 == "Innocent")
          end
          if v1_19 then
            _ecells1[20][1] = v80.Highlights[v1_10]
            if not _ecells1[20][1] or _ecells1[20][1].Adornee ~= _ecells1[11][1] or not _ecells1[20][1].Parent then
              if _ecells1[20][1] then
                do
                  local _eup0 = _ecells1[20]
                  pcall(function()
                    _eup0[1]:Destroy()
                  end)
                end
              end
              _ecells1[20][1] = Instance.new("Highlight")
              _ecells1[20][1].Name = "RAILhub_MM2_Chams"
              v1_22 = 255
              _ecells1[20][1].OutlineColor = Color3.fromRGB(v1_22, 255, 255)
              _ecells1[20][1].FillTransparency = 0.5
              _ecells1[20][1].OutlineTransparency = 0.1
              _ecells1[20][1].DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
              _ecells1[20][1].Adornee = _ecells1[11][1]
              _ecells1[20][1].Parent = v1_4
              _ecells1[21][1] = v80.Highlights
              _ecells1[21][1][v1_10] = _ecells1[20][1]
            end
            _ecells1[20][1].FillColor = v1_18
            _ecells1[20][1].Adornee = _ecells1[11][1]
            _ecells1[20][1].Enabled = v80.Chams
            _ecells1[21][1] = v80.Billboards[v1_10]
            if not v1_14 then
              v1_22 = _ecells1[12][1]
            else
              v1_22 = v1_14
            end
            if not _ecells1[21][1] or _ecells1[21][1].Adornee ~= v1_22 then
              if _ecells1[21][1] then
                do
                  local _eup0 = _ecells1[21]
                  pcall(function()
                    _eup0[1]:Destroy()
                  end)
                end
              end
              _ecells1[21][1] = Instance.new("BillboardGui")
              _ecells1[21][1].Name = "RAILhub_MM2_Tag"
              _ecells1[21][1].Size = UDim2.fromOffset(200, 50)
              _ecells1[21][1].StudsOffset = Vector3.new(0, 3, 0)
              _ecells1[21][1].AlwaysOnTop = true
              _ecells1[21][1].Adornee = v1_22
              _ecells1[21][1].Parent = v1_22
              v1_23 = Instance.new("TextLabel")
              v1_23.Name = "TagLabel"
              v1_23.BackgroundTransparency = 1
              v1_23.Size = UDim2.fromScale(1, 1)
              v1_23.Font = Enum.Font.GothamBold
              v1_23.TextSize = 13
              v1_23.TextColor3 = Color3.fromRGB(255, 255, 255)
              v1_23.TextStrokeTransparency = 0
              v1_27 = 0
              v1_23.TextStrokeColor3 = Color3.fromRGB(0, 0, v1_27)
              v1_23.RichText = true
              v1_23.Parent = _ecells1[21][1]
              v1_24 = v80.Billboards
              v1_24[v1_10] = _ecells1[21][1]
            end
            v1_23 = _ecells1[21][1]:FindFirstChild("TagLabel")
            if v1_23 then
              v1_24 = {}
              if v80.Roles then
                v1_25 = table.insert
                v1_27 = string.format
                v1_29 = v1_18:ToHex()
                v1_25(v1_24, v1_27("<font color=\"#%s\"><b>[%s]</b></font>", v1_29, v1_17:upper()))
              end
              v1_25 = ""
              if v80.Names then
                v1_25 = v1_10.DisplayName
              end
              v1_26 = v80.Distance
              if v1_26 then
                if not v1_2 then
                  if v1_1 then
                    v1_26 = v1_1.Position
                  else
                    v1_26 = v1_1
                  end
                else
                  v1_26 = v1_2
                end
                _cf1 = true
                repeat
                  if not (v1_26) then _cf1 = false; break end
                  v1_27 = math.floor
                  v1_28 = _ecells1[12][1].Position
                  v1_28 = (v1_28 - v1_26)
                  v1_27 = v1_27(v1_28.Magnitude)
                  if (not v1_27) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_27 = 0
                end
                v1_28 = v1_25
                _cf1 = true
                repeat
                  if not (v1_25 ~= "") then _cf1 = false; break end
                  v1_29 = " "
                  if (not v1_29) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_29 = ""
                end
                v1_30 = string.format("<font color=\"#cccccc\">[%dm]</font>", v1_27)
                v1_25 = v1_28 .. v1_29 .. v1_30
              end
              if v1_25 ~= "" then
                table.insert(v1_24, v1_25)
              end
              v1_27 = v1_24
              v1_23.Text = table.concat(v1_27, "\n")
              v1_26 = v80.Names
              _cf1 = true
              repeat
                if not (not v1_26) then _cf1 = false; break end
                v1_26 = v80.Roles
                if not (not v1_26) then _cf1 = false; break end
                v1_26 = v80.Distance
                if (v1_26) then _cf1 = false end
              until true
              if not _cf1 then
                v1_26 = #v1_24
                v1_26 = not (0 >= v1_26)
              end
              _ecells1[21][1].Enabled = v1_26
            end
            _ecells1[20] = {_ecells1[20][1]}
            _ecells1[21] = {_ecells1[21][1]}
          else
            v81(v1_10)
          end
        end
      else
        _ecells1[16][1] = v81
        v1_17 = v1_10
        _ecells1[16][1](v1_17)
      end
    end
  end
  if v80.GunDrop then
    v1_6, v1_7 = v59()
    if v1_6 then
      _cf1 = true
      repeat
        if not (v1_7) then _cf1 = false; break end
        v1_10 = "BasePart"
        v1_8 = v1_7:IsA(v1_10)
        if not (v1_8) then _cf1 = false; break end
        if (not v1_7) then _cf1 = false end
      until true
      if not _cf1 then
        v1_10 = "BasePart"
        v1_8 = v1_6:IsA(v1_10)
        if not v1_8 or not v1_6 then
          v1_10 = "BasePart"
          v1_8 = v1_6:FindFirstChildWhichIsA(v1_10, true)
        else
          v1_8 = v1_6
        end
      else
        v1_8 = v1_7
      end
      _cf1 = true
      repeat
        if not (v1_8) then _cf1 = false; break end
        v1_9 = v1_8.Position
        if (not v1_9) then _cf1 = false end
      until true
      if not _cf1 then
        v1_9 = v1_6:IsA("Model")
        if v1_9 then
          v1_9 = v1_6:GetPivot().Position
        end
      end
      if v1_9 then
        _cf1 = true
        repeat
          if not (v1_2) then _cf1 = false; break end
          v1_10 = (v1_9 - v1_2)
          v1_10 = v1_10.Magnitude
          if (not v1_10) then _cf1 = false end
        until true
        if not _cf1 then
          v1_10 = 0
        end
        if v1_3 < v1_10 then
          v82()
        else
          _ecells1[11][1] = v80.GunHighlight
          if not _ecells1[11][1] or _ecells1[11][1].Adornee ~= v1_6 or not _ecells1[11][1].Parent then
            if _ecells1[11][1] then
              do
                local _eup0 = _ecells1[11]
                pcall(function()
                  _eup0[1]:Destroy()
                end)
              end
            end
            _ecells1[11][1] = Instance.new("Highlight")
            _ecells1[11][1].Name = "RAILhub_MM2_GunDropHL"
            _ecells1[11][1].FillColor = v43.GunDrop
            v1_14 = 255
            _ecells1[11][1].OutlineColor = Color3.fromRGB(255, v1_14, 255)
            _ecells1[11][1].FillTransparency = 0.2
            _ecells1[11][1].OutlineTransparency = 0
            _ecells1[11][1].DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _ecells1[11][1].Adornee = v1_6
            _ecells1[11][1].Parent = v1_4
            v80.GunHighlight = _ecells1[11][1]
          end
          _ecells1[11][1].FillColor = v43.GunDrop
          _ecells1[11][1].Adornee = v1_6
          _ecells1[11][1].Enabled = true
          if v1_8 then
            _ecells1[12][1] = v80.GunBillboard
            if not _ecells1[12][1] or _ecells1[12][1].Adornee ~= v1_8 or not _ecells1[12][1].Parent then
              if _ecells1[12][1] then
                do
                  local _eup0 = _ecells1[12]
                  pcall(function()
                    _eup0[1]:Destroy()
                  end)
                end
              end
              _ecells1[12][1] = Instance.new("BillboardGui")
              _ecells1[12][1].Name = "RAILhub_MM2_GunDropTag"
              _ecells1[12][1].Size = UDim2.fromOffset(180, 45)
              _ecells1[12][1].StudsOffset = Vector3.new(0, 2.5, 0)
              _ecells1[12][1].AlwaysOnTop = true
              _ecells1[12][1].Adornee = v1_8
              _ecells1[12][1].Parent = v1_8
              v1_13 = Instance.new("TextLabel")
              v1_13.Name = "GunLabel"
              v1_13.BackgroundTransparency = 1
              v1_13.Size = UDim2.fromScale(1, 1)
              v1_13.Font = Enum.Font.GothamBold
              v1_13.TextSize = 14
              v1_13.TextColor3 = Color3.fromRGB(255, 215, 0)
              v1_13.TextStrokeTransparency = 0
              v1_17 = 0
              v1_13.TextStrokeColor3 = Color3.fromRGB(0, 0, v1_17)
              v1_13.RichText = true
              v1_13.Parent = _ecells1[12][1]
              v1_14 = v80
              v1_14.GunBillboard = _ecells1[12][1]
            end
            _ecells1[15][1] = "GunLabel"
            v1_13 = _ecells1[12][1]:FindFirstChild(_ecells1[15][1])
            if v1_13 then
              if not v1_2 then
                if v1_1 then
                  v1_14 = v1_1.Position
                else
                  v1_14 = v1_1
                end
              else
                v1_14 = v1_2
              end
              _cf1 = true
              repeat
                if not (v1_14) then _cf1 = false; break end
                _ecells1[15][1] = math.floor
                _ecells1[16][1] = (v1_9 - v1_14)
                _ecells1[16][1] = _ecells1[16][1].Magnitude
                _ecells1[15][1] = _ecells1[15][1](_ecells1[16][1])
                if (not _ecells1[15][1]) then _cf1 = false end
              until true
              if not _cf1 then
                _ecells1[15][1] = 0
              end
              v1_17 = "<b><font color=\"#ffd700\">[DROPPED GUN]</font></b>\n<font color=\"#ffffff\">[%dm]</font>"
              v1_18 = _ecells1[15][1]
              v1_13.Text = string.format(v1_17, v1_18)
              _ecells1[12][1].Enabled = true
            end
            _ecells1[12] = {_ecells1[12][1]}
          end
          _ecells1[11] = {_ecells1[11][1]}
        end
      else
        v82()
      end
    else
      v82()
    end
  else
    v82()
  end
  if v80.Coins then
    v1_6 = v48
    v1_6 = (v1_5 - v1_6)
    if 0.5 <= v1_6 then
      v48 = v1_5
      v1_6 = v72()
      v1_7 = {}
      if v1_6 then
        v1_8, v1_9, v1_10 = v0(ipairs(v1_6:GetChildren()))
        for _efor_v1, _efor_v2 in v1_8, v1_9, v1_10 do
          _ecells1[11][1] = _efor_v1
          _ecells1[12][1] = _efor_v2
          v1_13 = v73(_ecells1[12][1])
          if not v1_13 then
            v1_13 = _ecells1[12][1]:IsA("BasePart")
            if v1_13 then
              v1_13 = _ecells1[12][1]
            end
          end
          if v1_13 then
            v1_14 = v1_13.Parent
            if v1_14 then
              v1_7[_ecells1[12][1]] = true
              _cf1 = true
              repeat
                if not (v1_2) then _cf1 = false; break end
                v1_14 = v1_13.Position
                v1_14 = (v1_14 - v1_2)
                v1_14 = v1_14.Magnitude
                if (not v1_14) then _cf1 = false end
              until true
              if not _cf1 then
                v1_14 = 0
              end
              if v1_14 <= v1_3 then
                _ecells1[15][1] = v80.CoinHighlights[_ecells1[12][1]]
                if not _ecells1[15][1] or _ecells1[15][1].Adornee ~= _ecells1[12][1] or not _ecells1[15][1].Parent then
                  if _ecells1[15][1] then
                    do
                      local _eup0 = _ecells1[15]
                      pcall(function()
                        _eup0[1]:Destroy()
                      end)
                    end
                  end
                  _ecells1[15][1] = Instance.new("Highlight")
                  _ecells1[15][1].Name = "RAILhub_MM2_CoinHL"
                  _ecells1[15][1].FillColor = Color3.fromRGB(255, 215, 0)
                  v1_17 = 255
                  v1_18 = 255
                  v1_19 = 255
                  _ecells1[15][1].OutlineColor = Color3.fromRGB(v1_17, v1_18, v1_19)
                  _ecells1[15][1].FillTransparency = 0.4
                  _ecells1[15][1].OutlineTransparency = 0.2
                  _ecells1[15][1].DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                  _ecells1[15][1].Adornee = _ecells1[12][1]
                  _ecells1[15][1].Parent = v1_4
                  _ecells1[16][1] = v80.CoinHighlights
                  _ecells1[16][1][_ecells1[12][1]] = _ecells1[15][1]
                end
                _ecells1[15][1].Enabled = true
                _ecells1[16][1] = v80.CoinBillboards[_ecells1[12][1]]
                _cf1 = true
                repeat
                  if not (_ecells1[16][1]) then _cf1 = false; break end
                  v1_17 = _ecells1[16][1].Adornee
                  if (v1_17 ~= v1_13) then _cf1 = false end
                until true
                if not _cf1 then
                  if _ecells1[16][1] then
                    do
                      local _eup0 = _ecells1[16]
                      pcall(function()
                        _eup0[1]:Destroy()
                      end)
                    end
                  end
                  _ecells1[16][1] = Instance.new("BillboardGui")
                  _ecells1[16][1].Name = "RAILhub_MM2_CoinTag"
                  _ecells1[16][1].Size = UDim2.fromOffset(100, 30)
                  _ecells1[16][1].StudsOffset = Vector3.new(0, 1.5, 0)
                  _ecells1[16][1].AlwaysOnTop = true
                  _ecells1[16][1].Adornee = v1_13
                  _ecells1[16][1].Parent = v1_13
                  v1_17 = Instance.new("TextLabel")
                  v1_17.Name = "TagLabel"
                  v1_17.BackgroundTransparency = 1
                  v1_17.Size = UDim2.fromScale(1, 1)
                  v1_17.Font = Enum.Font.GothamBold
                  v1_17.TextSize = 11
                  v1_17.TextColor3 = Color3.fromRGB(255, 215, 0)
                  v1_17.TextStrokeTransparency = 0
                  v1_19 = 0
                  v1_17.TextStrokeColor3 = Color3.fromRGB(v1_19, 0, 0)
                  v1_17.RichText = true
                  v1_17.Parent = _ecells1[16][1]
                  v1_18 = v80.CoinBillboards
                  v1_18[_ecells1[12][1]] = _ecells1[16][1]
                end
                if _ecells1[16][1] then
                  v1_19 = "TagLabel"
                  v1_17 = _ecells1[16][1]:FindFirstChild(v1_19)
                else
                  v1_17 = _ecells1[16][1]
                end
                if v1_17 then
                  if not v1_2 then
                    if v1_1 then
                      v1_18 = v1_1.Position
                    else
                      v1_18 = v1_1
                    end
                  else
                    v1_18 = v1_2
                  end
                  _cf1 = true
                  repeat
                    if not (v1_18) then _cf1 = false; break end
                    v1_19 = math.floor
                    _ecells1[20][1] = v1_13.Position
                    _ecells1[20][1] = (_ecells1[20][1] - v1_18)
                    v1_19 = v1_19(_ecells1[20][1].Magnitude)
                    if (not v1_19) then _cf1 = false end
                  until true
                  if not _cf1 then
                    v1_19 = 0
                  end
                  v1_17.Text = string.format("<b><font color=\"#ffd700\">[Coin]</font></b> <font color=\"#ffffff\">[%dm]</font>", v1_19)
                  _ecells1[16][1].Enabled = true
                end
                _ecells1[15] = {_ecells1[15][1]}
                _ecells1[16] = {_ecells1[16][1]}
              else
                v83(_ecells1[12][1])
              end
            end
          end
        end
      end
      v1_8, v1_9, v1_10 = v0(pairs(v80.CoinHighlights))
      for _efor_v1, _efor_v2 in v1_8, v1_9, v1_10 do
        _ecells1[11][1] = _efor_v1
        _ecells1[12][1] = _efor_v2
        if not v1_7[_ecells1[11][1]] then
          v83(_ecells1[11][1])
        end
      end
    end
  else
    v1_6 = next(v80.CoinHighlights)
    if v1_6 or (next(v80.CoinBillboards)) then
      v83()
    end
  end
end
v85 = workspace.DescendantAdded:Connect(function(a1_1)
  local v1_1
  if a1_1.Name == "GunDrop" and not v44(a1_1) then
    v55 = a1_1
    v1_1 = v58(a1_1)
    if not v1_1 then
      v1_1 = a1_1
    end
    v56 = v1_1
  end
end)
v86 = v34.Conns
v87 = v34.Conns
v87 = #v87
v87 = (v87 + 1)
v86[v87] = v85
v86 = workspace.DescendantRemoving:Connect(function(a1_1)
  local v1_1
  v1_1 = v55
  if a1_1 == v1_1 or a1_1 == v56 then
    v55 = nil
    v56 = nil
    v82()
  end
end)
v87 = v34.Conns
v88 = v34.Conns
v88 = #v88
v88 = (v88 + 1)
v87[v88] = v86
v87 = v23.Heartbeat:Connect(function()
  pcall(v84)
end)
v88 = v34.Conns
v89 = v34.Conns
v89 = #v89
v89 = (v89 + 1)
v88[v89] = v87
v88 = v17.PlayerRemoving:Connect(function(a1_1)
  v81(a1_1)
end)
v89 = v34.Conns
v90 = v34.Conns
v90 = #v90
v90 = (v90 + 1)
v89[v90] = v88
v89 = {
  AntiFling = v36("Misc_AntiFling", false),
  WalkSpeed = v36("Misc_CustomWalkSpeed", false),
}
v90 = tonumber(v36("Misc_WalkSpeedVal", 16))
if not v90 then
  v90 = 16
end
v89.WalkSpeedVal = v90
v89.JumpPower = v36("Misc_CustomJumpPower", false)
v90 = tonumber(v36("Misc_JumpPowerVal", 50))
if not v90 then
  v90 = 50
end
v89.JumpPowerVal = v90
v89.FOV = v36("Misc_CustomFOV", false)
v90 = tonumber(v36("Misc_FOVVal", 70))
if not v90 then
  v90 = 70
end
v89.FOVVal = v90
v89.ForceField = v36("Misc_ForceField", false)

v90 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5
  if not a1_1 then
    return
  end
  v1_1, v1_2, v1_3 = v0(ipairs(a1_1:GetChildren()))
  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
    if v89.AntiFling and v1_5:IsA("BasePart") then
      v1_5.CanCollide = false
    end
  end
  a1_1.ChildAdded:Connect(function(a2_1)
    if v89.AntiFling and a2_1:IsA("BasePart") then
      a2_1.CanCollide = false
    end
  end)
end
v91, v92, v93 = v0(ipairs(v17:GetPlayers()))
for v94, v95 in v91, v92, v93 do
  if v95 ~= v19 then
    v98 = v90
    v95.CharacterAdded:Connect(v98)
    if v95.Character then
      v96 = v90
      v97 = v95.Character
      v96(v97)
    end
  end
end
v17.PlayerAdded:Connect(function(a1_1)
  if a1_1 ~= v19 then
    a1_1.CharacterAdded:Connect(v90)
  end
end)
v91 = v23.Stepped:Connect(function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9
  if v89.AntiFling then
    v1_0, v1_1, v1_2 = v0(ipairs(v17:GetPlayers()))
    for v1_3, v1_4 in v1_0, v1_1, v1_2 do
      if v1_4 ~= v19 and v1_4.Character then
        v1_5, v1_6, v1_7 = v0(ipairs(v1_4.Character:GetChildren()))
        for v1_8, v1_9 in v1_5, v1_6, v1_7 do
          if v1_9:IsA("BasePart") and v1_9.CanCollide then
            v1_9.CanCollide = false
          end
        end
      end
    end
  end
end)
v92 = v34.Conns
v93 = v34.Conns
v93 = #v93
v93 = (v93 + 1)
v92[v93] = v91

v92 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
  v1_0 = v19.Character
  if not v1_0 then
    return
  end
  v1_1 = v1_0:FindFirstChildOfClass("Humanoid")
  if v1_1 then
    if v89.WalkSpeed then
      v1_1.WalkSpeed = v89.WalkSpeedVal
    end
    if v89.JumpPower then
      v1_1.JumpPower = v89.JumpPowerVal
    end
  end
  if v89.FOV and workspace.CurrentCamera then
    v1_2 = workspace.CurrentCamera
    v1_2.FieldOfView = v89.FOVVal
  end
  if v89.ForceField then
    v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetDescendants()))
    for v1_5, v1_6 in v1_2, v1_3, v1_4 do
      if v1_6:IsA("BasePart") then
        v1_6.Material = Enum.Material.ForceField
      end
    end
  end
end
v93 = v23.Heartbeat:Connect(function()
  pcall(v92)
end)
v94 = v34.Conns
v95 = v34.Conns
v95 = #v95
v95 = (v95 + 1)
v94[v95] = v93
v94 = false
v95 = workspace.FallenPartsDestroyHeight

v96 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14
  local v1_15, v1_16, v1_17
  v1_1 = v19.Character
  if v1_1 then
    v1_4 = "Humanoid"
    v1_2 = v1_1:FindFirstChildOfClass(v1_4)
  else
    v1_2 = v1_1
  end
  if v1_2 then
    v1_3 = v1_2.RootPart
  else
    v1_3 = v1_2
  end
  if a1_1 then
    v1_4 = a1_1.Character
  else
    v1_4 = a1_1
  end
  if not v1_4 or not v1_3 then
    return
  end
  v1_5 = v1_4:FindFirstChildOfClass("Humanoid")
  if v1_5 then
    v1_6 = v1_5.RootPart
  else
    v1_6 = v1_5
  end
  v1_7 = v1_4:FindFirstChild("Head")
  if not v1_5 or v1_5.Sit then
    return
  end
  v1_8 = v1_3.CFrame
  workspace.FallenPartsDestroyHeight = (0 / 0)
  v1_9 = Instance.new("BodyVelocity")
  v1_9.Parent = v1_3
  v1_9.Velocity = Vector3.new()
  v1_9.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
  v1_12 = Enum.HumanoidStateType.Seated
  v1_2:SetStateEnabled(v1_12, false)

  v1_10 = function(a2_1, a2_2, a2_3)
    local v2_3, v2_4, v2_5
    v2_3 = v1_3
    v2_4 = CFrame.new(a2_1.Position)
    v2_4 = (v2_4 * a2_2)
    v2_3.CFrame = (v2_4 * a2_3)
    v2_3 = v1_1
    v2_5 = CFrame.new(a2_1.Position)
    v2_5 = (v2_5 * a2_2)
    v2_5 = (v2_5 * a2_3)
    v2_3:SetPrimaryPartCFrame(v2_5)
    v1_3.Velocity = Vector3.new(90000000, 900000000, 90000000)
    v1_3.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
  end
  v1_11 = tick()
  v1_12 = 0
  repeat
    if v1_3 and v1_5 and v1_6 then
      v1_12 = (v1_12 + 100)
      v1_15 = CFrame.new(0, 1.5, 0)
      v1_16 = v1_5.MoveDirection
      v1_17 = v1_6.Velocity.Magnitude
      v1_17 = (v1_17 / 1.25)
      v1_16 = (v1_16 * v1_17)
      v1_15 = (v1_15 + v1_16)
      v1_16 = CFrame.Angles
      v1_17 = math.rad(v1_12)
      v1_10(v1_6, v1_15, v1_16(v1_17, 0, 0))
      task.wait()
      v1_15 = CFrame.new(0, -1.5, 0)
      v1_16 = v1_5.MoveDirection
      v1_17 = v1_6.Velocity.Magnitude
      v1_17 = (v1_17 / 1.25)
      v1_16 = (v1_16 * v1_17)
      v1_15 = (v1_15 + v1_16)
      v1_16 = CFrame.Angles
      v1_17 = math.rad(v1_12)
      v1_10(v1_6, v1_15, v1_16(v1_17, 0, 0))
      task.wait()
    else
      task.wait()
    end
    v1_13 = tick()
    v1_13 = (v1_13 - v1_11)
    if not (2.5 >= v1_13) then break end
    v1_13 = v94
    if not (v1_13) then break end
    v1_13 = v1_4.Parent
  until (not v1_13)
  v1_9:Destroy()
  v1_15 = Enum.HumanoidStateType.Seated
  v1_2:SetStateEnabled(v1_15, true)
  repeat
    v1_13 = CFrame.new(0, 0.5, 0)
    v1_3.CFrame = (v1_8 * v1_13)
    v1_16 = 0
    v1_17 = 0.5
    v1_15 = CFrame.new(v1_16, v1_17, 0)
    v1_15 = (v1_8 * v1_15)
    v1_1:SetPrimaryPartCFrame(v1_15)
    v1_2:ChangeState("GettingUp")
    v1_13, v1_14, v1_15 = v0(ipairs(v1_1:GetChildren()))
    for v1_16, v1_17 in v1_13, v1_14, v1_15 do
      if v1_17:IsA("BasePart") then
        v1_17.Velocity = Vector3.new()
        v1_17.RotVelocity = Vector3.new()
      end
    end
    task.wait()
    v1_13 = v1_3.Position
    v1_14 = v1_8.Position
    v1_13 = (v1_13 - v1_14)
    v1_13 = v1_13.Magnitude
    if not (v1_13 >= 25) then break end
    v1_13 = v1_1.Parent
  until (not v1_13)
  workspace.FallenPartsDestroyHeight = v95
end
v97 = nil
v98 = "127118661424463"
v99 = false

v100 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
  v1_1 = v19.Character
  if v1_1 then
    v1_2 = v1_1:FindFirstChildOfClass("Humanoid")
  else
    v1_2 = v1_1
  end
  if not v1_2 then
    return
  end
  v1_3 = v1_2:FindFirstChildOfClass("Animator")
  if not v1_3 then
    v1_3 = Instance.new("Animator", v1_2)
  end
  if v97 then
    pcall(function()
      v97:Stop()
      v97:Destroy()
    end)
    v97 = nil
  end
  task.wait(0.05)
  v1_4 = Instance.new("Animation")
  v1_6 = tostring(a1_1)
  v1_5 = "rbxassetid://" .. v1_6
  v1_4.AnimationId = v1_5
  pcall(function()
    v97 = v1_3:LoadAnimation(v1_4)
    v97.Looped = true
    v97.Priority = Enum.AnimationPriority.Action
    v97:Play(0.1, 1, 1)
  end)
  v1_4:Destroy()
end

v101 = function()
  if v97 then
    pcall(function()
      v97:Stop()
      v97:Destroy()
    end)
    v97 = nil
  end
end
v102 = nil
v103 = nil
v104 = nil
v105 = tick()

v106 = function()
  local v1_0
  if v102 then
    v102:Disconnect()
    v102 = nil
  end
  if v103 then
    v103:Disconnect()
    v103 = nil
  end
  if v104 then
    task.cancel(v104)
    v104 = nil
  end
  v1_0 = game:GetService("VirtualUser")
  v105 = tick()
  v103 = userInputService.InputBegan:Connect(function()
    v105 = tick()
  end)
  v104 = task.spawn(function()
    local v2_0, v2_1
    while true do
      task.wait(10)
      v2_0 = tick()
      v2_1 = v105
      v2_0 = (v2_0 - v2_1)
      if not (1080 <= v2_0) then continue end
      pcall(function()
        local v3_0, v3_2
        v1_0:CaptureController()
        v3_0 = v1_0
        v3_2 = Vector2.new
        v3_0:ClickButton2(v3_2())
      end)
      v105 = tick()
    end
  end)
  v102 = v19.Idled:Connect(function()
    pcall(function()
      local v3_0, v3_2
      v1_0:CaptureController()
      v3_0 = v1_0
      v3_2 = Vector2.new
      v3_0:ClickButton2(v3_2())
    end)
    v105 = tick()
  end)
end

v107 = function()
  if v102 then
    v102:Disconnect()
    v102 = nil
  end
  if v103 then
    v103:Disconnect()
    v103 = nil
  end
  if v104 then
    task.cancel(v104)
    v104 = nil
  end
end

task.spawn(function()
  local v1_0, v1_1
  task.wait(1)
  v1_0, v1_1 = pcall(function()
    return v36("AA", true)
  end)
  if v1_0 and v1_1 then
    pcall(v106)
  end
end)

v108 = function()
  local v1_0, v1_1, v1_2
  v1_0 = v36("AE", true)
  v35.AutoExecute = v1_0
  if not v1_0 then
    if getgenv then
      v1_1 = getgenv()
      v1_1.RAILHUB_AUTOEXEC = nil
    end
    return
  end
  v1_1 = "local pid = game.PlaceId\nlocal nm = tostring(game.Name or \"\"):lower()\nlocal url\nif pid == 2809202155 or pid == 1016936714 or pid == 4826727027 or pid == 4920208771 or pid == 5249576828 or pid == 7500588806 or pid == 10214841961 or nm:find(\"bizarre adventure\", 1, true) then\n  url = \"https://raw.githubusercontent.com/jdasfbb-png/1/main/yba_deobf.lua\"\nelseif pid == 142823291 or pid == 66654135 or nm:find(\"murder mystery\", 1, true) then\n  url = \"https://raw.githubusercontent.com/jdasfbb-png/1/main/mm2_deobf.lua\"\nelseif pid == 18537079992 or pid == 6280758286 or nm:find(\"army rp\", 1, true) or nm:find(\"nebogorsk\", 1, true) or nm:find(\"army\", 1, true) then\n  url = \"https://raw.githubusercontent.com/jdasfbb-png/1/main/army_rp_deobf.lua\"\nend\nif url then\n  local ok, src = pcall(function()\n    return game:HttpGet(url)\n  end)\n  if ok and type(src) == \"string\" and #src > 500 then\n    local fn, err = loadstring(src)\n    if fn then\n      local ok2, err2 = pcall(fn)\n      if not ok2 then\n        warn(\"[era hub] \" .. tostring(err2))\n      end\n    else\n      warn(\"[era hub] loadstring: \" .. tostring(err))\n    end\n  else\n    warn(\"[era hub] download failed: \" .. tostring(src))\n  end\nend"
  if getgenv then
    v1_2 = getgenv()
    v1_2.RAILHUB_AUTOEXEC = v1_1
  end
  pcall(function()
    if writefile and type(writefile) == "function" then
      if makefolder and not isfolder("autoexec") then
        pcall(makefolder, "autoexec")
      end
      if isfolder and isfolder("autoexec") then
        writefile("autoexec/railhub.lua", v1_1)
      end
    end
  end)
  if queue_on_teleport and v1_1 then
    pcall(function()
      queue_on_teleport(v1_1)
    end)
  end
end

v109 = function()
  local v1_0
  v1_0 = v30.SavedFlags
  if v1_0.SS ~= nil then
    v35.SaveSettings = v1_0.SS
  end
  if v1_0.AE ~= nil then
    v35.AutoExecute = v1_0.AE
  end
  if v1_0.AR ~= nil then
    v35.AutoRetry = v1_0.AR
  end
  if not v35.SaveSettings then
    return
  end
  if v1_0.AA ~= nil then
    v35.AntiAfk = v1_0.AA
  end
end
v109()
v108()

v110 = function(a1_1)
  local _cf1
  local _ecells1 = {}
  _ecells1[11] = {nil}
  local v1_1, v1_2, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_12, v1_13, v1_14, v1_15, v1_16
  local v1_17, v1_18, v1_19, v1_20
  v1_1 = syn
  _cf1 = true
  repeat
    if not (v1_1) then _cf1 = false; break end
    v1_1 = syn.request
    if (not v1_1) then _cf1 = false end
  until true
  if not _cf1 then
    v1_1 = http_request
    if not v1_1 then
      v1_1 = request
      if not v1_1 then
        v1_1 = http
        if v1_1 then
          v1_1 = http.request
        end
      end
    end
  end
  if not v1_1 then
    v1_2 = {}
    return v1_2
  end
  v1_2 = {}
  v1_4 = ""
  v1_5 = 1
  v1_6 = math.ceil((a1_1 / 100))
  v1_7 = 1
  for v1_8 = v1_5, v1_6, v1_7 do
    v1_9 = "https://games.roproxy.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100"
    _ecells1[11][1] = game.PlaceId
    v1_9 = v1_9:format(_ecells1[11][1])
    if v1_4 ~= "" then
      v1_9 = v1_9 .. "&cursor=" .. v1_4
    end
    v1_10 = pcall
    _ecells1[11][1] = v1_1
    v1_12 = {Url = v1_9, Method = "GET"}
    v1_10, _ecells1[11][1] = v1_10(_ecells1[11][1], v1_12)
    if not v1_10 or not _ecells1[11][1] or _ecells1[11][1].StatusCode ~= 200 then
      v1_12 = "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100"
      v1_14 = game.PlaceId
      v1_9 = v1_12:format(v1_14)
      if v1_4 ~= "" then
        v1_9 = v1_9 .. "&cursor=" .. v1_4
      end
      v1_12 = pcall
      v1_13 = v1_1
      v1_14 = {Url = v1_9, Method = "GET"}
      v1_12, v1_13 = v1_12(v1_13, v1_14)
      _ecells1[11][1] = v1_13
      v1_10 = v1_12
    end
    if v1_10 then
      if _ecells1[11][1] and _ecells1[11][1].StatusCode == 200 then
        do
          local _eup0 = _ecells1[11]
          v1_12, v1_13 = pcall(function()
            local v2_0, v2_2
            v2_0 = v22
            v2_2 = _eup0[1].Body
            return v2_0:JSONDecode(v2_2)
          end)
        end
        if v1_12 then
          if v1_13 and v1_13.data then
            v1_14, v1_15, v1_16 = v0(ipairs(v1_13.data))
            for v1_17, v1_18 in v1_14, v1_15, v1_16 do
              v1_19 = v1_18.id
              v1_20 = game.JobId
              if v1_19 ~= v1_20 and v1_18.playing and v1_18.maxPlayers then
                v1_19 = v1_18.playing
                v1_20 = v1_18.maxPlayers
                if v1_19 < v1_20 then
                  table.insert(v1_2, v1_18)
                end
              end
            end
            if v1_13.nextPageCursor then
              v1_4 = v1_13.nextPageCursor
            else
              _ecells1[11] = {_ecells1[11][1]}
              break
            end
          end
        else
          _ecells1[11] = {_ecells1[11][1]}
          break
        end
      end
    else
      _ecells1[11] = {_ecells1[11][1]}
      break
    end
    _ecells1[11] = {_ecells1[11][1]}
  end
  v1_5 = {}
  v1_6 = 1
  v1_7 = #v1_2
  v1_8 = 1
  for v1_9 = v1_6, v1_7, v1_8 do
    table.insert(v1_5, v1_9)
  end
  v1_6 = #v1_5
  v1_7 = 2
  v1_8 = -1
  for v1_9 = v1_6, v1_7, v1_8 do
    v1_10 = math.random(1, v1_9)
    _ecells1[11][1] = v1_5[v1_10]
    v1_5[v1_10] = v1_5[v1_9]
    v1_5[v1_9] = _ecells1[11][1]
  end
  v1_6 = {}
  v1_7 = 1
  v1_8 = math.min
  v1_10 = #v1_5
  v1_8 = v1_8(a1_1, v1_10)
  v1_9 = 1
  for v1_10 = v1_7, v1_8, v1_9 do
    _ecells1[11][1] = table.insert
    v1_13 = v1_5[v1_10]
    v1_13 = v1_2[v1_13]
    _ecells1[11][1](v1_6, v1_13)
  end
  return v1_6
end

v111 = function()
  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10
  warn("[ServerHop] Finding new server...")
  v1_0 = v110(10)
  if v1_0 then
    v1_1 = #v1_0
    if 0 < v1_1 then
      v1_1 = game.JobId
      v1_2, v1_3, v1_4 = v0(ipairs(v1_0))
      for v1_5, v1_6 in v1_2, v1_3, v1_4 do
        if v1_6.id ~= v1_1 and v1_6.playing then
          v1_7 = v1_6.playing
          v1_8 = v1_6.maxPlayers
          if v1_7 < v1_8 then
            v1_7 = game:GetService("TeleportService")
            v1_9 = game.PlaceId
            v1_10 = v1_6.id
            v1_7:TeleportToPlaceInstance(v1_9, v1_10, v19)
            task.wait(5)
            return true
          end
        end
      end
    end
  end
  v1_1 = game:GetService("TeleportService")
  v1_3 = game.PlaceId
  v1_1:Teleport(v1_3, v19)
  task.wait(5)
  return true
end
if _G.__RAILHUB_MM2_TELEPORT_CONN then
  pcall(function()
    _G.__RAILHUB_MM2_TELEPORT_CONN:Disconnect()
  end)
  v112 = _G
  v112.__RAILHUB_MM2_TELEPORT_CONN = nil
end
v112 = nil
v113 = false
v114 = game:GetService("TeleportService").TeleportInitFailed
v112 = v114:Connect(function(a1_1, a1_2, a1_3)
  if a1_1 == v19 then
    pcall(function()
      game:GetService("GuiService"):ClearError()
    end)
    if v113 then
      return
    end
    v113 = true
    task.spawn(function()
      local v2_0, v2_1, v2_2
      v2_0 = 7
      v2_1 = a1_2
      v2_2 = Enum.TeleportResult.IsTeleporting
      if v2_1 == v2_2 then
        v2_0 = 10
      else
        v2_1 = a1_2
        v2_2 = Enum.TeleportResult.Failure
        if v2_1 == v2_2 then
          v2_0 = 8
        end
      end
      task.wait(v2_0)
      v113 = false
      v111()
    end)
  end
end)
v114 = _G
v114.__RAILHUB_MM2_TELEPORT_CONN = v112

v114 = function(a1_1)
  local v1_1, v1_2, v1_3, v1_4, v1_7
  if a1_1.Stopped then
    return
  end
  a1_1.Stopped = true
  v94 = false
  v81()
  v82()
  v83()
  v78()
  v66()
  v107()
  v1_1, v1_2, v1_3 = v0(ipairs(a1_1.Tasks))
  for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
    v1_4 = _efor_v1
    local v1_5
    v1_5 = _efor_v2
    if v1_5 then
      v1_7 = v1_5
      if coroutine.status(v1_7) ~= "dead" then
        do
          pcall(function()
            local v2_1
            v2_1 = v1_5
            task.cancel(v2_1)
          end)
        end
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(a1_1.Conns))
  for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
    v1_4 = _efor_v1
    local v1_5
    v1_5 = _efor_v2
    if v1_5 and v1_5.Disconnect then
      do
        pcall(function()
          v1_5:Disconnect()
        end)
      end
    end
  end
  v1_1, v1_2, v1_3 = v0(ipairs(a1_1.Guis))
  for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
    v1_4 = _efor_v1
    local v1_5
    v1_5 = _efor_v2
    if v1_5 and v1_5.Parent then
      do
        pcall(function()
          v1_5:Destroy()
        end)
      end
    end
  end
end
v34.Shutdown = v114
v114 = {}
v115 = gethui
if v115 then
  v115 = gethui()
  if not v115 then
    _cf = true
  else
    _cf = false
  end
else
  _cf = true
end
if _cf then
  v115 = game:GetService("CoreGui")
end
v114[1] = v115
if v19 and v19:FindFirstChildOfClass("PlayerGui") then
  v115 = table.insert
  v117 = v19.PlayerGui
  v115(v114, v117)
end
v115, v116, v117 = v0(ipairs(v114))
for v118, v119 in v115, v116, v117 do
  v120 = v0
  v121 = ipairs
  v120, v121, v122 = v120(v121(v119:GetChildren()))
  for v123, v124 in v120, v121, v122 do
    if v124:IsA("ScreenGui") then
      if v124.Name ~= "RAILhubToggle" then
        if v124.Name ~= "RAILhubWatermark" then
          if v124.Name == "RAILhub_MM2_ShootGui" then
            _cf = true
          else
            _cf = false
          end
        else
          _cf = true
        end
      else
        _cf = true
      end
      if _cf then
        v124:Destroy()
      end
    end
  end
end
v114 = "https://iili.io/qaO4Dox.png"
v117 = {
  Title = "RAIL|hub",
  Subtitle = "Murder Mystery 2",
  Image = v114,
  Size = UDim2.fromOffset(868, 650),
  DragStyle = 2,
  ShowUserInfo = true,
  Keybind = Enum.KeyCode.RightControl,
  AcrylicBlur = true,
}
v38 = v30:Window(v117)
v116 = v36
v118 = v38:GetRecommendedScale()
v116 = v116("MenuScale", v118)
if v36("MenuScale") == nil then
  v37("MenuScale", v116)
end
v38:SetScale(v116)
v117 = getgenv()
v117.RAILhubWindow = v38
v117 = _G
v117.RAILhubWindow = v38
local _eraDeobfAvatarAsset = nil
local _eraDeobfAvatarData = "/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAUDBAQEAwUEBAQFBQUGBwwIBwcHBw8LCwkMEQ8SEhEPERETFhwXExQaFRERGCEYGh0dHx8fExciJCIeJBweHx7/2wBDAQUFBQcGBw4ICA4eFBEUHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh7/wAARCACAAIADASIAAhEBAxEB/8QAHAAAAgMBAQEBAAAAAAAAAAAABQYCAwQHAQAI/8QANxAAAQMDAgUCBQIEBgMAAAAAAQIDBAAFESExBhITQVFhcQcUIjKBI6EVFkKxJCVSYtHwcpHB/8QAGgEAAwEBAQEAAAAAAAAAAAAAAQIEAwUABv/EACIRAAMAAgIDAAMBAQAAAAAAAAABAgMREiEEMUEFEyIyUf/aAAwDAQACEQMRAD8AQAwT2qwRj4om1Hz2xVyY4xXy/wCwq4goRtNq9EfHb9qK9E52r7onxRVnuOwYGPSvix6UUDHnSvegPNOrBwBJj+lffL+lF/l6ipjA1FMsgOHQGcj6HSszjI2xRtxrXaszrGa0ixNAdTArwx6KFhWdq86ON605g0CVseleBj0ompjJ2qPRx2oOz2gaWPSqlsmixaz2qtcf/bScw6GltvTNWhFWJTpViUZrmbKCpltJdSFglOdcb4qFsfTcvmAYiIi2zzMhBJDic4wcn7u+a1pQEqCvFWRrZLeYeDLeWgs/X3HiqcCVpr6U+Pjm98ihTbQHKplQProa8CGsatqz70/Wu1xogZiXthp55LIUlahkZO408eDRE26zc5UbPGUBjOmNPP8A9q5fjb1/pEzXb0c7tlpk3V/oQY5UsarUThKR5J7CqrxKZg3ViHAZYlREKS0+XEDLh2UoK3Gu3jFPN6CU2t6FYGFR1PnClNo0ScaZJ96RZVtfgx4rEtkocGuvcjUmhXivCveynAp4t17B0hsc6gBpkis6mq3qRrUC3pqKk56I+IPU36VWW/St6m6j06PMVyDy16VBTdES15FQU16U3MHEwpazXxZP4rcGsHavekazqgqUFkJq1KK8QNaauDLPFmJenXFtRjtkJQCrlSpXr5AqPDjrNaiTfQuMRnX3UtstrcUToEpJo9djMt8920MNdNlTDPPJUOVtLp01/A/amZV+gwVhpjpQkJ7NhIyP71Zc+KrUuEhLDAdcf+kjlBC0jck13/G8NYU9vbHnlPZ+an/iHxlwzxPMYmzAvorKfk3I6emvHbbmAI2IPrXb4F9VdYdvfgpX0bg0262F/egHsfbUVQzHlzJ0l1qKzIQ4SgKejglkKGwUdq5q/d3OE+JZFlWtwJiYKAvcA9xVN3taldoGLHSe6fTLvjJf+Kv59dssRN1atMdSWWmoSVo51YBUoqSNTk+abWH1y5NijXlb7qGopRL5DzLZdwNFeVYx+9Fm7ffLtwwGoct2I7cUCUpSkkYJGgPcZ00pfg3K9QJarbe40hC0gpSQ3ynmAxkHGoNJzm41S0M8bm3p7TNd4ssmCS9ylcRZ/TeA+kjsCex9KHdMGmOw8QKUpUd9LS46zyrQvXKR6eajfbU2z/jbeFKhL1IIyWiex9PBrmeR43Fco7RnUuWLimhUS0RW1SPAxUCmoUxTEpuolv0Fa1p9NagE06YjRm6WDpXobOa1cmtfBGulK2NovQCSEp3JwKcuLrwix2hi1R4qlLSAhvCOYKyNTjuc0nsEtONuYyUKCte+DWriG4qfvbjklhTqXmw6lKs8mD5/PirPxbmXX/TWp2Ti2ebeVMqCXkFZKSSU4bB3+kD+9PLfB7EeI05IUpaWWghCE6Dbv/f3qr4Wk3KO468GwEOYykfd6A+BRb4g8Qs2+KliM59Z05iMJA7keTXX7fYN6ejLMjWbh+wqlSnmWTyBweR7q71+c/iXxXHud7jyLDDROlsPpc63IVJ0/pJ70U+M3FD91kwLUpw9BSS4oZxz40A9qxcJXaKwUMlpAwdin/ulGsk4+gqat9DbwPxd8QLqkFmBEjchHO8+4cD8DWujM3hN4Qm1cUw4apAH6MtkaA/nUVz5F7ZjBbrBQkY2A0FJs34godu7bLPVeUXkpSsEYznt3xUeTy7t6hbX06E+FERvJWn8OsXDhhuPHfuKVh2OnJHNqWlDYg7nXsaz2y5Nqc+Q6y8vtls8yilO3bI3z2qrhHiV9qebfJSkNuEpdQ8k8xzSazNbY4vkNRVrPRlnkKFFYwDtg960h8p0znZFpjHycv0kEY01qCwK1S/qkOq5eXKyceKyrrgenoQrUM1CpqqBphX7PseKmgV4mrUjakpjCdwXxK3PabWovGLnkWSM8h7a10XiKLHm8O20tkiSk8qCO4z39K4TbbXIivpEJ2U1DdWFKSCCgZ8muoQpbsFhEN17qLQsLbydcHsK7+Tx5i+cm2F76Z1bhVcezWVIixnv8SedWvMoqAxp4FI3Hsl12UuW9ISlzJSlGNUj0zRy33qSbf0wpgFolTaVA5I9q59xZxIx82tue0lp9fdKicj87VfMS1snptMQ+M7c9cJTMxp5ZUgarXQp1cu2PIS+2CVJyFJ2NNip8ZxtSmm1qB251bUEkNPSZACFrDedANgfTxSZImgxlcvYDuF+kuR3W23CCtPLjNVcKwnJFyakPI5UNrC8E6rI2GlHF2NJcU4tKQSe6cZolAYZgo6j7yGkgd9/+azjHMD5c9ZGmxqRdQlaHigl5IAOV5x67UL4ebeFwUpKigB0qU8f6snOKC/xlUy4ojNnDJ2V3I9aLN3ANyGIiPvCgTipPItSnxGxS79nQ1qK09QqJKtazrNTSf0Ef+NUrOtcNdvbM2+yKzrio18T3rzIpxGSBq5HaqKtBOMVlQ6OS8J8VyFz0xJrAcjqwSW0ZVgdvanl6X/FbuVRYDSWy2Oi80dVHwfBrndk4akxnFusMzSGFaSWmup9ePsKdDj1Gai1PvEa7IlMLcYbSoFaQCAg+1fWUj0U9dnZHH5qERXyktZQUEAZIUOxpS4xmQXi43JZSsgZPKcH9q0scVMSVLiOTeeI00VOrUr6lObaDtrWC8tRp8RbUZsoIb+kgb+KW9x2vTHbVrX0Vmp9piaRWnUIJzhZr1ziNLSClhtOcjXwKXOJFCFMLBO4BoYiSeYaivLk+yZvT0ObvEsp4cgSgd9qEyZj8pZU4TjO2dBWCC4VuAjGTsKK/IutLy4k9NWOYgfae1JY0dhDhtgrnAJCTocg0w8HWxdy42YiKBSM5URqABWThZuKyHn3l82U8o7EV0D4X2+PJXLnuL6bmcNaa4FJGBZKSfo1/ZqXoeHOEXNenJaV9P0pKtaA3GxzobZccQCgbqzRUhb8rnRMWHUaAAYBqDt3kR5KotzhqcY0wRqB6mnzfisOv4JldfRVWSDrUQqjV5RbZchJjrU3keKqa4elu8y2VoU2kZyTXHyeHll6S2OmDEqNWhY861Q+hbDpQvcHFQLlRVPY6YqQ50FVsVHVxZKUmZ+jHU2ttlbKduVQA+oY2INU3y33e2JjORnItwt7GW1uPAIdJCTyrUe4/wC470Ul/Dh922dRXCUeHMSsOYtrpdKgd1fWcJ9htvXNrnd5divi0W5u5wFKUoLZmAKOfI7HOK+uctfBtorvb0J+WtSo86NLWnTqOJHUB/qzjBp4+GcqLbYbzN2nIkF1zlYaSoLUCO5OftJpe4OncN3i9KcvtpbVKWCOcH9HXuUHQH20rbeODoEtTqOG33A80SSlwEDl9fH4yPWlcqloEtp8tGDj42lu7KQu3pccwFJKlEb69tKSpkd5TynGI4CCcpS2DoPamKSL3bG1NXCMtTSNFpfR1UDHg7gVdBVAuB6sXl63LzFhoajHjOw75oz0tGd/29gS2W+5qkR0qjuIS4sAKIxp3NdAu8T/AClx9SyhATn1IFBmHrg9JjNxIpiRyoBxxz6idcfcdhWydxHHcsU1tlhTiWXOkVE5Ct9cVjlVOlpdGmOZmXtmG1OreHVSD0zsPNdCtt+Qxb2gwQw4Byq1pP4YukCQiDGXHSDIQsgI3Ry+ay8SIfYhJusaXHeiqOU9NRKgM4yRimxU5fo846OpW7iBCmitx0KdBzqrajCOK2XuVUloKTsSkb1wGFxM51AVHnA00ogOJFuKGHOmE7J81VOVMxctHdpku2Xa1Oothabf7HGtYol5es7CWZpTnYqznNcmtnE74dAbSUKzryd6cBf47rLTcvpupO4OuaLra69A0Ns6K1dUmTDktqJGeQHWl+UhyO4UObjeqH5Xy6hMs8lttGy0DtRaz3iFcmTEnBrrq+1RTj965Xkfj1f9QHevZWfiZaZMQNS7zDYYLZ/TU30ztjTkGufx5oFNkcGXWFJjvSbc8SjqsrkS0qXygbJRnU+BzA4pBFlt1zjG4wW1xo6CMwUSgtST3ySCUg+dtvNB3uELiuUQhCEJKiVJUoZQnt7/ANq6X7l9HcP4ari7wN1FriLuSHQ0fsHTQF/6Rkk4oREeuqI6HWJ0gR0q5kKycJPv5o0/wlY2ek09fQzIcSkcpIAJOxye1b5Vpm8KvMsWq4ourqsOuIbVnlxpylIJGO+utZOk+wqH9Ntpu91k/LN31bvyjmUuSigqKQANFJ0HIcjXNarzZ7Fc1BUOS0iS4rlJZUkY/wB2Qdj2HpSrI4jfZiuMPtuNLWnHJlWFA6YUlRxj2pfW/FwNXivseUBKfbBzvTS+tMFNDezY+IUOORG5jExlpWQ0pZPUPYYxvr50qq0/KsPJauLSra80rJbeH0rVtnGM49QTQy28aTo0cRnHX1JAI5tOY+5I1FS/myRLdLt1jomR04CGywOQEbHI70Gn8CnAfhWhmReA7aHyXkNOBf0hKG1qB0GMHl7fmr+HMhxixXFj+HONuKUytxwlDgO6eYb/APNAH+KYikpRHQu1uAHC40dOc5874ph4b4wlqdbcW5bLghvKnEvjprSO+Qd/xmmXfbA6SekWXjhuwOywuY58q64opZejJwh0jyDufatEfhLhaXHLZuctqSE/SpUflbUr/SDnU1qd45gvBLLbLTBH1NLeaDxb3+3OBy6kaa1Jm7WyZADyUIfeS5ypU2ClSCBqkDOo7hQFBpNjppGmy/C+WmN1m7tCUp04ZCnQOal7iTh25WeeWZQSXAM4Q4FAjzpVd9RPtS13G2uvRVoJ6KwouB0b6pO3vWfh3j9Sbkk3y2RnkuH9Zwggq96Ok10JSSfZ4xeVxQGVsFJTvjvRH+JKkIQ8whbZAwVGtHFCrVc5TDloctcZDgyB8xkk+oO1Y3InQirbduEVTeASGnMn/wBd/wAUy3LBo//Z"
local function _eraDeobfBase64Decode(aData)
    local aAlphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local aResult = {}
    local aBuffer = 0
    local aBits = 0
    for aIndex = 1, #aData do
        local aChar = string.sub(aData, aIndex, aIndex)
        if aChar == "=" then
            break
        end
        local aValue = string.find(aAlphabet, aChar, 1, true)
        if aValue then
            aBuffer = aBuffer * 64 + (aValue - 1)
            aBits = aBits + 6
            if aBits >= 8 then
                aBits = aBits - 8
                local aDivisor = 2 ^ aBits
                local aByte = math.floor(aBuffer / aDivisor)
                aResult[#aResult + 1] = string.char(aByte % 256)
                aBuffer = aBuffer % aDivisor
            end
        end
    end
    return table.concat(aResult)
end
local function _eraDeobfResolveAvatar()
    if _eraDeobfAvatarAsset then
        return _eraDeobfAvatarAsset
    end
    local aOk, aAsset = pcall(function()
        if type(writefile) ~= "function" then
            return nil
        end
        local aPath = "era_hub_avatar.jpg"
        writefile(aPath, _eraDeobfBase64Decode(_eraDeobfAvatarData))
        if type(getcustomasset) == "function" then
            return getcustomasset(aPath)
        elseif type(getsynasset) == "function" then
            return getsynasset(aPath)
        elseif type(syn) == "table" and type(syn.getcustomasset) == "function" then
            return syn.getcustomasset(aPath)
        elseif type(getgenv) == "function" then
            local aEnv = getgenv()
            if type(aEnv) == "table" then
                if type(aEnv.getcustomasset) == "function" then
                    return aEnv.getcustomasset(aPath)
                elseif type(aEnv.getsynasset) == "function" then
                    return aEnv.getsynasset(aPath)
                end
            end
        end
        return nil
    end)
    if aOk and type(aAsset) == "string" and #aAsset > 0 then
        _eraDeobfAvatarAsset = aAsset
        return aAsset
    end
    return nil
end
local function _eraDeobfApplyUserInfo(aWindow)
    local aGui = aWindow and aWindow.ScreenGui
    if not aGui then
        return
    end
    local aHeadshot = aGui:FindFirstChild("Headshot", true)
    local aDisplayName = aGui:FindFirstChild("DisplayName", true)
    local aUsername = aGui:FindFirstChild("Username", true)
    if aHeadshot then
        local aAsset = _eraDeobfResolveAvatar()
        if aAsset then
            aHeadshot.Image = aAsset
        end
    end
    if aDisplayName then
        aDisplayName.Text = "dyxmu - asfqwfgqw"
    end
    if aUsername then
        aUsername.Text = ""
        aUsername.Visible = false
    end
end
if v38 and type(v38.SetUserInfoState) == "function" then
    local _eraDeobfSetUserInfoState = v38.SetUserInfoState
    v38.SetUserInfoState = function(aSelf, aState, aMode)
        _eraDeobfSetUserInfoState(aSelf, aState, aMode)
        if aState and aMode ~= "hide" and aMode ~= "visibility" then
            _eraDeobfApplyUserInfo(aSelf)
        end
    end
end
_eraDeobfApplyUserInfo(v38)
v119 = {
  Name = "RAILhubToggle",
  Image = v114,
  Position = UDim2.new(0.15, 0, 0.15, 0),
}
v117 = v38:CreateToggleButton(v119)
v118 = v34.Guis
v119 = v34.Guis
v119 = #v119
v119 = (v119 + 1)
v118[v119] = v117.Gui
v120 = {
  Name = "RAILhubWatermark",
  Title = "RAIL|hub",
  Enabled = true,
  Position = UDim2.new(0, 15, 0, 60),
}
v118 = v38:Watermark(v120)
v119 = v34.Guis
v120 = v34.Guis
v120 = #v120
v120 = (v120 + 1)
v119[v120] = v118.Gui
v119 = _G
v119.CustomWatermark = v118.Gui
v119 = {}
v122 = {Name = "UI Transparency", Default = false}

v123 = function(a1_1)
  v38:SetAcrylicBlurState(a1_1)
end
v122.Callback = v123
v119.UIBlurToggle = v38:GlobalSetting(v122)
v122 = {Name = "User Info", Default = true}

v123 = function(a1_1)
  v38:SetUserInfoState(a1_1)
end
v122.Callback = v123
v119.ShowUserInfo = v38:GlobalSetting(v122)
v122 = {Name = "Watermark", Default = true}

v123 = function(a1_1)
  v118:SetState(a1_1)
end
v122.Callback = v123
v119.Watermark = v38:GlobalSetting(v122)
if _G.allvars and _G.allvars._rt then
  v120 = _G.allvars._rt
  v120.globalSettings = v119
end
TabGroup = v38:TabGroup()
v120 = TabGroup
v122 = {Name = "Information", Image = "rbxassetid://80780628588275"}
Info = v120:Tab(v122)
infoLeft = Info:Section({Side = "Left", Name = "Updates"})
infoRight = Info:Section({Side = "Right", Name = "Links"})
infoLeft:Header({Text = "Version: 0.0.1", AutoLocalize = false})
infoLeft:Header({Text = "Last update: 18.08.2026", AutoLocalize = false})
infoRight:Header({Text = "Community", AutoLocalize = false})
infoRight:Button({
  Name = "Discord Link",
  Callback = function()
    v42("https://discord.gg/67UTqK8su5")
  end,
})
v120 = TabGroup
v122 = {Name = "Main", Image = "rbxassetid://117391655140076"}
MainTab = v120:Tab(v122)
murderSec = MainTab:Section({Side = "Left", Name = "Murderer Functions"})
murderSec:Header({Text = "Murder", AutoLocalize = false})
murderSec:Button({
  Name = "Kill All Innocents",
  Callback = function()
    v61()
  end,
})

murderSec:Toggle({
  Name = "Auto Kill All",
  Default = v60.AutoKillAll,
  Callback = function(enabled)
    v60.AutoKillAll = enabled
    v37("Combat_AutoKillAll", enabled)
  end,
})
sheriffSec = MainTab:Section({Side = "Right", Name = "Sheriff & Hero"})
v121 = sheriffSec
v120 = v121.Header
v122 = {}
v122["Text"] = "Sheriff"
v122.AutoLocalize = false
v120(v121, v122)
sheriffSec:Button({
  Name = "Shoot Murderer",
  Callback = function()
    if not v63() then
      v39("Gun", "Could not shoot Murderer!")
    end
  end,
})

sheriffSec:Toggle({
  Name = "Auto Shoot Murderer",
  Default = v60.AutoShootMurderer,
  Callback = function(enabled)
    v60.AutoShootMurderer = enabled
    v37("Combat_AutoShootMurderer", enabled)
  end,
})

sheriffSec:Toggle({
  Name = "Magic Bullet (Instant Hit)",
  Default = v60.MagicBullet,
  Callback = function(enabled)
    v60.MagicBullet = enabled
    v37("Combat_MagicBullet", enabled)
  end,
})

sheriffSec:Toggle({
  Name = "Screen Shoot Button",
  Default = v60.ShootButtonActive,
  Callback = function(enabled)
    v60.ShootButtonActive = enabled
    v37("Combat_ShootButtonActive", enabled)
    if enabled then
      v65()
    else
      v66()
    end
  end,
})

sheriffSec:Toggle({
  Name = "Auto Grab Dropped Gun",
  Default = v60.AutoGrabGun,
  Callback = function(enabled)
    v60.AutoGrabGun = enabled
    v37("Combat_AutoGrabGun", enabled)
  end,
})
v120 = TabGroup
v122 = {Name = "Auto Farm", Image = "rbxassetid://8517323790"}
FarmTab = v120:Tab(v122)
coinFarmSec = FarmTab:Section({Side = "Left", Name = "Coin Farm"})
coinFarmSec:Header({Text = "Farm", AutoLocalize = false})
coinFarmSec:Toggle({
  Name = "Auto Farm Coins",
  Default = v71.Enabled,
  Callback = function(enabled)
    v71.Enabled = enabled
    v37("Farm_AutoFarmCoins", enabled)
    if not enabled then
      v78()
    end
  end,
})

coinFarmSec:Slider({
  Name = "Farm Speed",
  Default = v71.TweenSpeed,
  Minimum = 12,
  Maximum = 35,
  Precision = 0,
  DisplayMethod = "Value",
  Callback = function(value)
    local v1_1
    v1_1 = tonumber(value)
    v71.TweenSpeed = v1_1
    v37("Farm_Speed", v1_1)
  end,
})
v120 = TabGroup
v122 = {Name = "Visuals", Image = "rbxassetid://6523858394"}
VisualsTab = v120:Tab(v122)
espLeft = VisualsTab:Section({Side = "Left", Name = "Player ESP"})
espLeft:Header({Text = "Settings", AutoLocalize = false})
espLeft:Toggle({
  Name = "Enable ESP",
  Default = v80.Enabled,
  Callback = function(enabled)
    v80.Enabled = enabled
    v37("ESP_Enabled", enabled)
    if not enabled then
      v81()
      v82()
      v83()
    end
  end,
})

espLeft:Toggle({
  Name = "Chams / Highlight",
  Default = v80.Chams,
  Callback = function(enabled)
    v80.Chams = enabled
    v37("ESP_Chams", enabled)
  end,
})

espLeft:Toggle({
  Name = "Show Roles (Murder/Sheriff)",
  Default = v80.Roles,
  Callback = function(enabled)
    v80.Roles = enabled
    v37("ESP_Roles", enabled)
  end,
})

espLeft:Toggle({
  Name = "Show Names",
  Default = v80.Names,
  Callback = function(enabled)
    v80.Names = enabled
    v37("ESP_Names", enabled)
  end,
})

espLeft:Toggle({
  Name = "Show Distance",
  Default = v80.Distance,
  Callback = function(enabled)
    v80.Distance = enabled
    v37("ESP_Distance", enabled)
  end,
})

espLeft:Toggle({
  Name = "Show Innocents",
  Default = v80.ShowInnocents,
  Callback = function(enabled)
    v80.ShowInnocents = enabled
    v37("ESP_ShowInnocents", enabled)
    if not enabled then
      v81()
    end
  end,
})
v121 = espLeft
v120 = v121.Slider
v122 = {Name = "Max Distance"}
v123 = tonumber
v124 = string.format
v125 = "%.0f"
v126 = v36("ESP_MaxDistance")
if not v126 then
  v126 = 1500
end
v122.Default = v123(v124(v125, v126))
v122.Minimum = 100
v122.Maximum = 3000
v122.Precision = 0
v122.DisplayMethod = "Value"

v123 = function(a1_1)
  local v1_1
  v1_1 = tonumber(a1_1)
  v80.MaxDistance = v1_1
  v37("ESP_MaxDistance", v1_1)
end
v122.Callback = v123
v120(v121, v122)
espRight = VisualsTab:Section({Side = "Right", Name = "World ESP"})
espRight:Header({Text = "Items", AutoLocalize = false})
espRight:Toggle({
  Name = "Dropped Gun ESP",
  Default = v80.GunDrop,
  Callback = function(enabled)
    v80.GunDrop = enabled
    v37("ESP_GunDrop", enabled)
    if not enabled then
      v82()
    end
  end,
})

espRight:Toggle({
  Name = "Coins ESP",
  Default = v80.Coins,
  Callback = function(enabled)
    v80.Coins = enabled
    v37("ESP_Coins", enabled)
    if not enabled then
      v83()
    end
  end,
})
v120 = TabGroup
v122 = {Name = "Misc", Image = "rbxassetid://105383580312910"}
MiscTab = v120:Tab(v122)
charSec = MiscTab:Section({Side = "Left", Name = "Character Modifiers"})
charSec:Header({Text = "Modifiers", AutoLocalize = false})
charSec:Toggle({
  Name = "Anti-Fling",
  Default = v89.AntiFling,
  Callback = function(enabled)
    v89.AntiFling = enabled
    v37("Misc_AntiFling", enabled)
  end,
})

charSec:Toggle({
  Name = "Custom WalkSpeed",
  Default = v89.WalkSpeed,
  Callback = function(enabled)
    local v1_1
    v89.WalkSpeed = enabled
    v37("Misc_CustomWalkSpeed", enabled)
    if not enabled and v19.Character and v19.Character:FindFirstChildOfClass("Humanoid") then
      v1_1 = v19.Character:FindFirstChildOfClass("Humanoid")
      v1_1.WalkSpeed = 16
    end
  end,
})

charSec:Slider({
  Name = "WalkSpeed Value",
  Default = v89.WalkSpeedVal,
  Minimum = 16,
  Maximum = 200,
  Precision = 0,
  DisplayMethod = "Value",
  Callback = function(value)
    local v1_1
    v1_1 = tonumber(value)
    v89.WalkSpeedVal = v1_1
    v37("Misc_WalkSpeedVal", v1_1)
  end,
})

charSec:Toggle({
  Name = "Custom JumpPower",
  Default = v89.JumpPower,
  Callback = function(enabled)
    local v1_1
    v89.JumpPower = enabled
    v37("Misc_CustomJumpPower", enabled)
    if not enabled and v19.Character and v19.Character:FindFirstChildOfClass("Humanoid") then
      v1_1 = v19.Character:FindFirstChildOfClass("Humanoid")
      v1_1.JumpPower = 50
    end
  end,
})

charSec:Slider({
  Name = "JumpPower Value",
  Default = v89.JumpPowerVal,
  Minimum = 50,
  Maximum = 200,
  Precision = 0,
  DisplayMethod = "Value",
  Callback = function(value)
    local v1_1
    v1_1 = tonumber(value)
    v89.JumpPowerVal = v1_1
    v37("Misc_JumpPowerVal", v1_1)
  end,
})

charSec:Toggle({
  Name = "Custom FOV",
  Default = v89.FOV,
  Callback = function(enabled)
    local v1_1
    v89.FOV = enabled
    v37("Misc_CustomFOV", enabled)
    if not enabled and workspace.CurrentCamera then
      v1_1 = workspace.CurrentCamera
      v1_1.FieldOfView = 70
    end
  end,
})

charSec:Slider({
  Name = "FOV Value",
  Default = v89.FOVVal,
  Minimum = 70,
  Maximum = 120,
  Precision = 0,
  DisplayMethod = "Value",
  Callback = function(value)
    local v1_1
    v1_1 = tonumber(value)
    v89.FOVVal = v1_1
    v37("Misc_FOVVal", v1_1)
  end,
})

charSec:Toggle({
  Name = "ForceField Skin",
  Default = v89.ForceField,
  Callback = function(enabled)
    local v1_1, v1_2, v1_3, v1_4, v1_5
    v89.ForceField = enabled
    v37("Misc_ForceField", enabled)
    if not enabled and v19.Character then
      v1_1, v1_2, v1_3 = v0(ipairs(v19.Character:GetDescendants()))
      for v1_4, v1_5 in v1_1, v1_2, v1_3 do
        if v1_5:IsA("BasePart") then
          v1_5.Material = Enum.Material.Plastic
        end
      end
    end
  end,
})
trollSec = MiscTab:Section({Side = "Right", Name = "Troll / Fling"})
trollSec:Header({Text = "Fling Players", AutoLocalize = false})
trollSec:Button({
  Name = "Fling Murderer",
  Callback = function()
    local v1_0, v1_1, v1_3, v1_4
    if v94 then
      return
    end
    v1_0 = v51()
    if v1_0 then
      v94 = true
      v1_1 = v39
      v1_4 = v1_0.DisplayName
      v1_3 = "Flinging Murderer: " .. v1_4
      v1_1("Fling", v1_3)
      task.spawn(function()
        v96(v1_0)
        v94 = false
      end)
    else
      v39("Fling", "Murderer not found!")
    end
  end,
})

trollSec:Button({
  Name = "Fling Sheriff",
  Callback = function()
    local v1_0, v1_1, v1_3, v1_4
    if v94 then
      return
    end
    v1_0 = v52()
    if v1_0 then
      v94 = true
      v1_1 = v39
      v1_4 = v1_0.DisplayName
      v1_3 = "Flinging Sheriff: " .. v1_4
      v1_1("Fling", v1_3)
      task.spawn(function()
        v96(v1_0)
        v94 = false
      end)
    else
      v39("Fling", "Sheriff not found!")
    end
  end,
})

trollSec:Button({
  Name = "Stop Fling",
  Callback = function()
    v94 = false
  end,
})
v120 = TabGroup
v122 = {Name = "Teleports", Image = "rbxassetid://6723742952"}
TpTab = v120:Tab(v122)
mapTpSec = TpTab:Section({Side = "Left", Name = "Map Teleports"})
mapTpSec:Header({Text = "World", AutoLocalize = false})
mapTpSec:Button({
  Name = "Teleport to Map",
  Callback = function()
    local v1_0, v1_1, v1_2
    v1_0 = v19.Character
    if v1_0 then
      v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    else
      v1_1 = v1_0
    end
    if not v1_1 then
      return
    end
    v1_2 = v53()
    if v1_2 then
      v1_1.CFrame = v1_2
      v39("Teleport", "Teleported to Map!")
    else
      v39("Teleport", "Active round map not found!")
    end
  end,
})

mapTpSec:Button({
  Name = "Teleport to Lobby",
  Callback = function()
    local v1_0, v1_1, v1_2
    v1_0 = v19.Character
    if v1_0 then
      v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    else
      v1_1 = v1_0
    end
    if not v1_1 then
      return
    end
    v1_2 = v54()
    if v1_2 then
      v1_1.CFrame = v1_2
      v39("Teleport", "Teleported to Lobby!")
    else
      v39("Teleport", "Lobby spawns not found!")
    end
  end,
})

mapTpSec:Button({
  Name = "Teleport to Dropped Gun",
  Callback = function()
    local _cf1
    local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
    v1_0 = v19.Character
    if v1_0 then
      v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    else
      v1_1 = v1_0
    end
    v1_2, v1_3 = v59()
    if v1_1 and v1_2 then
      _cf1 = true
      repeat
        if not (v1_3) then _cf1 = false; break end
        v1_4 = v1_3:IsA("BasePart")
        if not (v1_4) then _cf1 = false; break end
        if (not v1_3) then _cf1 = false end
      until true
      if not _cf1 then
        v1_4 = v1_2:IsA("BasePart")
        if not v1_4 or not v1_2 then
          v1_4 = v1_2:FindFirstChildWhichIsA("BasePart", true)
        else
          v1_4 = v1_2
        end
      else
        v1_4 = v1_3
      end
      if v1_4 then
        v1_5 = v1_4.CFrame
        v1_6 = Vector3.new(0, 3, 0)
        v1_1.CFrame = (v1_5 + v1_6)
        v39("Teleport", "Teleported to Dropped Gun!")
        return
      end
    end
    v39("Teleport", "Dropped gun not found!")
  end,
})
playerTpSec = TpTab:Section({Side = "Right", Name = "Player Teleports"})
v121 = playerTpSec
v120 = v121.Header
v122 = {}
v122["Text"] = "Roles"
v122.AutoLocalize = false
v120(v121, v122)
playerTpSec:Button({
  Name = "Teleport to Murderer",
  Callback = function()
    local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
    v1_0 = v19.Character
    if v1_0 then
      v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    else
      v1_1 = v1_0
    end
    v1_2 = v51()
    if v1_1 then
      if v1_2 and v1_2.Character and v1_2.Character:FindFirstChild("HumanoidRootPart") then
        v1_3 = v1_2.Character.HumanoidRootPart.CFrame
        v1_4 = Vector3.new(0, 3, 0)
        v1_1.CFrame = (v1_3 + v1_4)
        v1_3 = v39
        v1_6 = v1_2.DisplayName
        v1_5 = "Teleported to Murderer: " .. v1_6
        v1_3("Teleport", v1_5)
      end
    else
      v39("Teleport", "Murderer not found!")
    end
  end,
})

playerTpSec:Button({
  Name = "Teleport to Sheriff",
  Callback = function()
    local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
    v1_0 = v19.Character
    if v1_0 then
      v1_1 = v1_0:FindFirstChild("HumanoidRootPart")
    else
      v1_1 = v1_0
    end
    v1_2 = v52()
    if v1_1 then
      if v1_2 and v1_2.Character and v1_2.Character:FindFirstChild("HumanoidRootPart") then
        v1_3 = v1_2.Character.HumanoidRootPart.CFrame
        v1_4 = Vector3.new(0, 3, 0)
        v1_1.CFrame = (v1_3 + v1_4)
        v1_3 = v39
        v1_6 = v1_2.DisplayName
        v1_5 = "Teleported to Sheriff: " .. v1_6
        v1_3("Teleport", v1_5)
      end
    else
      v39("Teleport", "Sheriff not found!")
    end
  end,
})
v120 = TabGroup
v122 = {Name = "Settings", Image = "rbxassetid://7734053495"}
SettingsTab = v120:Tab(v122)
settingsSec = SettingsTab:Section({Side = "Left", Name = "Script Settings"})
settingsSec:Header({Text = "Preferences", AutoLocalize = false})
settingsSec:Toggle({
  Name = "Save Settings",
  Default = v36("SS", true),
  Callback = function(enabled)
    v35.SaveSettings = enabled
    v37("SS", enabled)
  end,
})

settingsSec:Toggle({
  Name = "Auto Execute",
  Default = v36("AE", true),
  Callback = function(enabled)
    local v1_1
    v35.AutoExecute = enabled
    v37("AE", enabled)
    if enabled then
      v108()
    elseif getgenv then
      v1_1 = getgenv()
      v1_1.RAILHUB_AUTOEXEC = nil
    end
  end,
})

settingsSec:Toggle({
  Name = "Anti-AFK",
  Default = v36("AA", true),
  Callback = function(enabled)
    v35.AntiAfk = enabled
    v37("AA", enabled)
    if enabled then
      v106()
    else
      v107()
    end
  end,
})
v121 = settingsSec
v120 = v121.Slider
v122 = {Name = "Menu Scale"}
v123 = tonumber
v124 = string.format
v125 = "%.1f"
v126 = v36("MenuScale")
if not v126 then
  v126 = 1
end
v122.Default = v123(v124(v125, v126))
v122.Minimum = 0.5
v122.Maximum = 1
v122.Precision = 1
v122.DisplayMethod = "Value"

v123 = function(a1_1)
  local v1_1
  v1_1 = tonumber(string.format("%.1f", a1_1))
  v37("MenuScale", v1_1)
  if v38 then
    v38:SetScale(v1_1)
  end
end
v122.Callback = v123
v120(v121, v122)
reconnectSec = SettingsTab:Section({Side = "Right", Name = "Server"})
reconnectSec:Header({Text = "Server Actions", AutoLocalize = false})
v120 = v36("AutoRejoin", false)

v121 = function()
  if v120 then
    pcall(function()
      local v2_0, v2_2
      v2_0 = game:GetService("TeleportService")
      v2_2 = game.PlaceId
      v2_0:Teleport(v2_2)
    end)
  end
end
v122 = game:GetService("GuiService")["ErrorMessageChanged"]
v122:Connect(v121)
v122 = gethui
if v122 then
  v122 = gethui()
  if not v122 then
    _cf = true
  else
    _cf = false
  end
else
  _cf = true
end
if _cf then
  v122 = game:GetService("CoreGui")
end
v124 = v122
v123 = v124.FindFirstChild(v124, "RobloxPromptGui")
if v123 then
  v123.DescendantAdded:Connect(function(a1_1)
    local _cf1
    local v1_1, v1_2
    if a1_1:IsA("TextLabel") then
      v1_1 = string.find
      v1_2 = string.lower(a1_1.Text)
      v1_1 = v1_1(v1_2, "kicked")
      _cf1 = true
      repeat
        if not (not v1_1) then _cf1 = false; break end
        v1_1 = string.find
        v1_2 = string.lower(a1_1.Text)
        v1_1 = v1_1(v1_2, "error")
        if not (not v1_1) then _cf1 = false; break end
        v1_1 = string.find
        v1_2 = string.lower(a1_1.Text)
        if (v1_1(v1_2, "disconnected")) then _cf1 = false end
      until true
      if not _cf1 then
        v121()
      end
    end
  end)
end
reconnectSec:Toggle({
  Name = "Auto Rejoin (Kick/Error)",
  Default = v120,
  Callback = function(enabled)
    v120 = enabled
    v37("AutoRejoin", enabled)
  end,
})

reconnectSec:Button({
  Name = "Reconnect",
  Callback = function()
    local v1_0, v1_1, v1_3
    v39("Settings", "Reconnecting to server...")
    task.wait(0.5)
    v1_0 = game.JobId
    if v1_0 then
      if v1_0 ~= "" then
        v1_1 = game:GetService("TeleportService")
        v1_3 = game.PlaceId
        v1_1:TeleportToPlaceInstance(v1_3, v1_0, v19)
      end
    else
      v1_1 = game:GetService("TeleportService")
      v1_3 = game.PlaceId
      v1_1:Teleport(v1_3, v19)
    end
  end,
})

reconnectSec:Button({
  Name = "Server Hop",
  Callback = function()
    v111()
  end,
})
v39("MM2 Script", "RAILhub Murder Mystery 2 loaded!")
warn("[MM2] Script execution completed successfully.")
return
