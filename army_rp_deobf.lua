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
local _ecells = {}
_ecells[35] = {}
_ecells[36] = {}
_ecells[37] = {}
_ecells[39] = {}
_ecells[40] = {}
_ecells[47] = {}
_ecells[48] = {}
local v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
local v20, v21, v22, v23, userInputService, tweenService, v28, replicatedStorage, collectionService
local v32, v33, v34, v38, v42, v49, v50, v62, v63, v64, v66
local v79, v80, v81, v84, v86, v89, v91, v92, v93, v94, v95, v104, v106, v121, v122, v123, v124, v132
local v183, v184
local v185, v193, v194, v197, v200, v201, v202, v203, v204
local v41, v51, v52, v53, v54, v55
do
  local v46
  do
    local v43, v44, v45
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
    v1 = "d408c16a9dc46017"
    v2 = "free"
    v3 = "13a0c620e05893bfa8c2fe9c5de7ba9eb0ba68b0d69bbccd6aa1bd24feb14fce"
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
      v17 = type(v6.data)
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
    v18 = game:GetService("Players").LocalPlayer
    v19 = v18
    v21 = v18:WaitForChild("PlayerGui")
    v22 = game:GetService("HttpService")
    v23 = game:GetService("RunService")
    userInputService = game:GetService("UserInputService")
    tweenService = game:GetService("TweenService")
    v28 = game:GetService("Workspace").CurrentCamera
    replicatedStorage = game:GetService("ReplicatedStorage")
    collectionService = game:GetService("CollectionService")
    v32 = replicatedStorage
    v33 = game:GetService("StarterPlayer"):FindFirstChild("StarterPlayerScripts")
    v34 = v32:FindFirstChild("Remotes")
    if v34 then
      _ecells[35][1] = {
        TellRegulator = true,
        ConfirmRegulator = true,
        GetRegulator = true,
      }
      _ecells[36][1] = v0
      _ecells[37][1] = ipairs
      _ecells[36][1], _ecells[37][1], v38 = _ecells[36][1](_ecells[37][1](v34:GetChildren()))
      for _efor_v39, _efor_v40 in _ecells[36][1], _ecells[37][1], v38 do
        _ecells[39][1] = _efor_v39
        _ecells[40][1] = _efor_v40
        v41 = _ecells[40][1].Name
        if _ecells[35][1][v41] then
          if not _ecells[40][1]:IsA("RemoteEvent") then
            if _ecells[40][1]:IsA("RemoteFunction") then
              _cf = true
            else
              _cf = false
            end
          else
            _cf = true
          end
          if _cf then
            do
              local _eup0 = _ecells[40]
              pcall(function()
                _eup0[1]:Destroy()
              end)
            end
          end
        end
        _ecells[40] = {_ecells[40][1]}
      end
      _ecells[36][1] = v34.ChildAdded
      v38 = (function(_eup0)
        return function(a1_1)
          local v1_1, v1_2
          v1_1 = _eup0[1]
          v1_2 = a1_1.Name
          if v1_1[v1_2] then
            task.defer(function()
              pcall(function()
                a1_1:Destroy()
              end)
            end)
          end
        end
      end)(_ecells[35])
      _ecells[36][1]:Connect(v38)
      _ecells[35] = {_ecells[35][1]}
    end
    if v33 then
      _ecells[35][1] = v0
      _ecells[36][1] = ipairs
      _ecells[35][1], _ecells[36][1], _ecells[37][1] = _ecells[35][1](_ecells[36][1](v33:GetDescendants()))
      for v38, _efor_v39 in _ecells[35][1], _ecells[36][1], _ecells[37][1] do
        _ecells[39][1] = _efor_v39
        if _ecells[39][1]:IsA("LocalScript") and _ecells[39][1].Name == "Character" and _ecells[39][1].Parent:IsA("Actor") then
          do
            local _eup0 = _ecells[39]
            pcall(function()
              _eup0[1].Parent:Destroy()
            end)
          end
        end
        _ecells[39] = {_ecells[39][1]}
      end
    end
    _ecells[35][1] = function(a1_1)
      pcall(function()
        local v2_0
        if not v19:HasTag("Trusted") then
          collectionService:AddTag(v19, "Trusted")
        end
        if a1_1 and not a1_1:HasTag("Trusted") then
          collectionService:AddTag(a1_1, "Trusted")
        end
        if a1_1 and not a1_1:FindFirstChild("ADONISINVIS") then
          v2_0 = Instance.new("StringValue")
          v2_0.Name = "ADONISINVIS"
          v2_0.Parent = a1_1
        end
      end)
    end
    _ecells[36][1] = _ecells[35][1]
    _ecells[37][1] = v19.Character
    _ecells[36][1](_ecells[37][1])
    v38 = _ecells[35][1]
    v19.CharacterAdded:Connect(v38)
    if hookfunction then
      _ecells[36][1] = {
        BodyVelocity = true,
        BodyAngularVelocity = true,
        BodyGyro = true,
        LinearVelocity = true,
        AngularVelocity = true,
      }
      _ecells[37][1] = nil
      v38 = hookfunction
      _ecells[39][1] = Instance.new
      do
        local _eup0, _eup1 = _ecells[37], _ecells[36]
        _ecells[37][1] = v38(_ecells[39][1], function(a1_1, a1_2)
          local v1_2
          v1_2 = _eup0[1](a1_1, a1_2)
          if _eup1[1][a1_1] then
            pcall(function()
              collectionService:AddTag(v1_2, "Trusted")
            end)
          end
          return v1_2
        end)
      end
      _ecells[36] = {_ecells[36][1]}
      _ecells[37] = {_ecells[37][1]}
    end
    _ecells[36][1] = rawget
    _ecells[37][1] = shared
    if _ecells[36][1](_ecells[37][1], "AntiWallshot") then
      _ecells[36][1] = shared
      _ecells[37][1] = function(a1_1, a1_2)
        return a1_1
      end
      _ecells[36][1].AntiWallshot = _ecells[37][1]
    end
    _ecells[36][1] = 600
    _ecells[37][1] = 0.1
    v38 = 2.5
    _ecells[39][1] = function(a1_1)
      if not a1_1 then
        return false
      end
      pcall(function()
        if firesignal then
          firesignal(a1_1)
        elseif a1_1.Fire then
          a1_1:Fire()
        end
      end)
      return true
    end
    _ecells[40][1] = function(a1_1)
      local v1_1, v1_2
      if not a1_1 then
        v1_1 = {}
        return v1_1
      end
      v1_1 = {}
      v1_2 = pcall
      v1_2(function()
        if getconnections then
          v1_1 = getconnections(a1_1)
        elseif a1_1.GetConnections then
          v1_1 = a1_1:GetConnections()
        end
      end)
      if not v1_1 then
        v1_2 = {}
      else
        v1_2 = v1_1
      end
      return v1_2
    end
    v41 = (function(_eup0)
      return function(a1_1)
        if a1_1 and a1_1:IsA("GuiButton") then
          do
            local _eup0 = _eup0
            pcall(function()
              local v2_0, v2_1, v2_2, v2_3
              v2_0, v2_1, v2_2 = v0(pairs(_eup0[1](a1_1.MouseButton1Click)))
              for _efor_v1, _efor_v2 in v2_0, v2_1, v2_2 do
                v2_3 = _efor_v1
                local v2_4
                v2_4 = _efor_v2
                do
                  pcall(function()
                    v2_4:Fire()
                  end)
                end
              end
              v2_0, v2_1, v2_2 = v0(pairs(_eup0[1](a1_1.Activated)))
              for _efor_v1, _efor_v2 in v2_0, v2_1, v2_2 do
                v2_3 = _efor_v1
                local v2_4
                v2_4 = _efor_v2
                do
                  pcall(function()
                    v2_4:Fire()
                  end)
                end
              end
            end)
          end
        end
      end
    end)(_ecells[40])

    v42 = function()
      local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
      local v1_14
      v1_0 = string.char
      v1_1 = v1_0(86, 105, 114, 116, 117, 97, 108, 85, 115, 101, 114)
      v1_2 = v1_0(86, 105, 114, 116, 117, 97, 108, 73, 110, 112, 117, 116, 77, 97, 110, 97, 103, 101, 114)
      v1_3 = v1_0(67, 97, 112, 116, 117, 114, 101, 67, 111, 110, 116, 114, 111, 108, 108, 101, 114)
      v1_4 = v1_0(67, 108, 105, 99, 107, 66, 117, 116, 116, 111, 110, 50)
      v1_5 = v1_0(83, 101, 110, 100, 75, 101, 121, 69, 118, 101, 110, 116)
      v1_6 = v1_0(83, 101, 110, 100, 77, 111, 117, 115, 101, 66, 117, 116, 116, 111, 110, 69, 118, 101, 110, 116)
      v1_7 = v1_0(83, 101, 110, 100, 77, 111, 117, 115, 101, 77, 111, 118, 101, 69, 118, 101, 110, 116)

      v1_8 = function(a2_1)
        local v2_1
        pcall(function()
          if cloneref then
            v2_1 = cloneref(game:GetService(a2_1))
          else
            v2_1 = game:GetService(a2_1)
          end
        end)
        if not v2_1 then
          pcall(function()
            v2_1 = game:FindService(a2_1)
          end)
        end
        return v2_1
      end
      v1_9 = nil
      v1_10 = nil

      v1_11 = function()
        if not v1_9 then
          v1_9 = v1_8(v1_1)
        end
        return v1_9
      end

      v1_12 = function()
        if not v1_10 then
          v1_10 = v1_8(v1_2)
        end
        return v1_10
      end
      v1_13 = {}

      v1_14 = function()
        return true
      end
      v1_13.antiAfkAction = v1_14

      v1_14 = function(a2_1, a2_2, a2_3, a2_4)
        local v2_4
        v2_4 = v1_12()
        if v2_4 then
          return pcall(function()
            local v3_0, v3_1, v3_2, v3_3, v3_4, v3_5
            v3_0 = v2_4
            v3_1 = v1_5
            v3_0 = v3_0[v3_1]
            v3_1 = v2_4
            v3_2 = a2_1
            v3_3 = a2_2
            v3_4 = a2_3
            if not v3_4 then
              v3_4 = false
            end
            v3_5 = a2_4
            if not v3_5 then
              v3_5 = game
            end
            v3_0(v3_1, v3_2, v3_3, v3_4, v3_5)
          end)
        end
        return false
      end
      v1_13.sendKey = v1_14

      v1_14 = function(a2_1, a2_2, a2_3, a2_4, a2_5, a2_6)
        local v2_6
        v2_6 = v1_12()
        if v2_6 then
          return pcall(function()
            local v3_0, v3_1, v3_2, v3_3, v3_4, v3_5, v3_6, v3_7
            v3_0 = v2_6
            v3_1 = v1_6
            v3_0 = v3_0[v3_1]
            v3_1 = v2_6
            v3_2 = a2_1
            if not v3_2 then
              v3_2 = 0
            end
            v3_3 = a2_2
            if not v3_3 then
              v3_3 = 0
            end
            v3_4 = a2_3
            if not v3_4 then
              v3_4 = 0
            end
            v3_5 = a2_4
            v3_6 = a2_5
            if not v3_6 then
              v3_6 = game
            end
            v3_7 = a2_6
            if not v3_7 then
              v3_7 = 1
            end
            v3_0(v3_1, v3_2, v3_3, v3_4, v3_5, v3_6, v3_7)
          end)
        end
        return false
      end
      v1_13.sendMouseButton = v1_14

      v1_14 = function(a2_1, a2_2, a2_3)
        local v2_3
        v2_3 = v1_12()
        if v2_3 then
          return pcall(function()
            local v3_0, v3_1, v3_2, v3_3, v3_4
            v3_0 = v2_3
            v3_1 = v1_7
            v3_0 = v3_0[v3_1]
            v3_1 = v2_3
            v3_2 = a2_1
            if not v3_2 then
              v3_2 = 0
            end
            v3_3 = a2_2
            if not v3_3 then
              v3_3 = 0
            end
            v3_4 = a2_3
            if not v3_4 then
              v3_4 = game
            end
            v3_0(v3_1, v3_2, v3_3, v3_4)
          end)
        end
        return false
      end
      v1_13.sendMouseMove = v1_14
      return v1_13
    end
    v42 = v42()
    v43 = function(a1_1)
      local v1_1, v1_2, v1_3
      v1_1, v1_2 = pcall(function()
        local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5
        v2_0 = v21
        v2_1, v2_2, v2_3 = v0(ipairs(a1_1))
        for v2_4, v2_5 in v2_1, v2_2, v2_3 do
          v2_0 = v2_0:FindFirstChild(v2_5)
          if not v2_0 then
            return nil
          end
        end
        return v2_0
      end)
      if not v1_1 or not v1_2 then
        v1_3 = nil
      else
        v1_3 = v1_2
      end
      return v1_3
    end

    v44 = function(a1_1)
      local v1_1, v1_2, v1_3, v1_4
      if not a1_1 then
        return false
      end
      v1_1 = a1_1.Visible
      v1_2 = true
      if a1_1:IsA("GuiButton") then
        v1_3 = a1_1.Active
        if not v1_3 then
          v1_3 = a1_1:GetAttribute("Disabled")
          v1_2 = not (v1_3)
        else
          v1_2 = v1_3
        end
      end
      v1_3 = a1_1.Parent
      while v1_3 do
        v1_4 = v21
        if (v1_3 == v1_4) then break end
        v1_4 = v1_3:IsA("GuiObject")
        if v1_4 then
          v1_4 = v1_3.Visible
          if not v1_4 then
            return false
          end
        end
        v1_3 = v1_3.Parent
      end
      if v1_1 then
        v1_4 = v1_2
      else
        v1_4 = v1_1
      end
      return v1_4
    end
    do
      task.spawn(function()
        local _cf1
        local v1_0, v1_1, v1_2, v1_3, v1_4
        v1_0 = tick()
        v1_1 = 0
        while true do
          v1_2 = tick()
          if not ((v1_2 - v1_0) < 120) then
            break
          end
          task.wait(0.03)
          v1_2 = v43
          v1_3 = {
            "LoadingScreen",
            "Frames",
            "Gamemodes",
            "MainGame",
            "Play",
          }
          v1_2 = v1_2(v1_3)
          v1_3 = v43
          v1_4 = {
            "LoadingScreen",
            "Frames",
            "Main",
            "Play",
          }
          v1_3 = v1_3(v1_4)
          if v1_2 then
            if not v44(v1_2) then
              _cf1 = true
            else
              _cf1 = false
            end
          else
            _cf1 = true
          end
          if _cf1 then
            if v1_3 then
              if v44(v1_3) then
                v1_4 = tick()
                v1_4 = (v1_4 - v1_1)
                if 0.05 <= v1_4 then
                  if v1_2 and v44(v1_2) then
                    v41(v1_2)
                  end
                  if v1_3 and v44(v1_3) then
                    v41(v1_3)
                  end
                  v1_1 = tick()
                end
              elseif not v1_2 and not v1_3 then
                v1_4 = tick()
                v1_4 = (v1_4 - v1_0)
                if 3 < v1_4 then
                  break
                end
              end
            else
              if not v1_2 and not v1_3 then
                v1_4 = tick()
                v1_4 = (v1_4 - v1_0)
                if 3 < v1_4 then
                  break
                end
              end
            end
          else
            v1_4 = tick()
            v1_4 = (v1_4 - v1_1)
            if 0.05 <= v1_4 then
              if v1_2 and v44(v1_2) then
                v41(v1_2)
              end
              if v1_3 and v44(v1_3) then
                v41(v1_3)
              end
              v1_1 = tick()
            end
          end
        end
      end)
    end
    v45 = {}
    v46 = isfolder
    if not v46 then
      v46 = function()
        return false
      end
    end
    v45.isfolder = v46
    v46 = makefolder
    if not v46 then
      v46 = function()
        return false
      end
    end
    v45.makefolder = v46
    v46 = isfile
    if not v46 then
      v46 = function()
        return false
      end
    end
    v45.isfile = v46
    v46 = writefile
    if not v46 then
      v46 = function()
        return false
      end
    end
    v45.writefile = v46
    v46 = readfile
    if not v46 then
      v46 = function()
        return ""
      end
    end
    v45.readfile = v46
    v46 = listfiles
    if not v46 then
      v46 = function()
        local v1_0
        v1_0 = {}
        return v1_0
      end
    end
    v45.listfiles = v46
    v46 = delfile
    if not v46 then
      v46 = function()
        return false
      end
    end
    v45.delfile = v46
    v46 = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.isfolder then
        return false
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.isfolder, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = false
      else
        v1_3 = v1_2
      end
      return v1_3
    end
    _ecells[47][1] = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.makefolder then
        return false
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.makefolder, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = false
      else
        v1_3 = v1_2
      end
      return v1_3
    end
    _ecells[48][1] = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.isfile then
        return false
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.isfile, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = false
      else
        v1_3 = v1_2
      end
      return v1_3
    end

    v49 = function(a1_1, a1_2)
      local v1_2, v1_3
      if not v45.writefile then
        return false
      end
      v1_2, v1_3 = pcall(v45.writefile, a1_1, a1_2)
      return v1_2, v1_3
    end

    v50 = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.readfile then
        return ""
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.readfile, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = ""
      else
        v1_3 = v1_2
      end
      return v1_3
    end

    v51 = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.listfiles then
        v1_1 = {}
        return v1_1
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.listfiles, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = {}
      else
        v1_3 = v1_2
      end
      return v1_3
    end

    v52 = function(a1_1)
      local v1_1, v1_2, v1_3
      if not v45.delfile then
        return false
      end
      v1_3 = a1_1
      v1_1, v1_2 = pcall(v45.delfile, v1_3)
      if not v1_1 or not v1_2 then
        v1_3 = false
      else
        v1_3 = v1_2
      end
      return v1_3
    end
    v53 = _G
    v54 = {
      isfolder = v46,
      makefolder = _ecells[47][1],
      isfile = _ecells[48][1],
      writefile = v49,
      readfile = v50,
      listfiles = v51,
      delfile = v52,
    }
    v55 = v45.isfolder
    if v55 ~= nil then
      v55 = v45.makefolder
      if v55 == nil then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v55 = false
    else
      v55 = true
    end
    v54.available = v55
    v53.RAIL_SAFE_FS = v54
    if _G.RAIL_SAFE_FS.available then
      isfolder = v46
      makefolder = _ecells[47][1]
      isfile = _ecells[48][1]
      writefile = v49
      readfile = v50
      listfiles = v51
      delfile = v52
    end

    task.spawn(function()
      local _ecells1 = {}
      _ecells1[0] = {nil}
      local v1_1
      if isfile and writefile and not isfile("RAILhub_AutoFarm.lua") then
        _ecells1[0][1] = nil
        do
          local _eup0 = _ecells1[0]
          pcall(function()
            _eup0[1] = script.Source
          end)
        end
        if _ecells1[0][1] then
          v1_1 = #_ecells1[0][1]
          if 100 < v1_1 then
            writefile("RAILhub_AutoFarm.lua", _ecells1[0][1])
          end
        end
        _ecells1[0] = {_ecells1[0][1]}
      end
    end)
  end
  do
    local v45_2
    v45_2 = pcall(function()
      return game:GetService("TeleportService")
    end)
    if v45_2 then
      v45_2 = game:GetService("TeleportService")
      if not v45_2 then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v45_2 = nil
    end
    v46 = pcall(function()
      return game:GetService("Players")
    end)
    if v46 then
      v46 = game:GetService("Players")
      if not v46 then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v46 = nil
    end
    if v45_2 and v46 then
      _ecells[47][1] = _G
      _ecells[48][1] = {
        PlaceId = game.PlaceId,
        JobId = game.JobId,
        LastReconnect = nil,
        ReconnectCount = 0,
        MaxReconnectAttempts = 20,
      }
      _ecells[47][1].CurrentServerInfo = _ecells[48][1]
      _ecells[47][1] = (function(_eup2)
        return function()
          local v1_0, v1_1, v1_4
          if not _G.CurrentServerInfo then
            return
          end
          v1_0 = _G.CurrentServerInfo
          v1_1 = _G.CurrentServerInfo.ReconnectCount
          v1_0.ReconnectCount = (v1_1 + 1)
          v1_0 = _G.CurrentServerInfo.ReconnectCount
          if _G.CurrentServerInfo.MaxReconnectAttempts < v1_0 then
            return
          end
          do
            v1_0, v1_1 = pcall(function()
              local v2_0, v2_2, v2_3, v2_4
              if _G.CurrentServerInfo.JobId then
                if _G.CurrentServerInfo.JobId ~= "" then
                  v2_0 = v45_2
                  v2_2 = _G.CurrentServerInfo.PlaceId
                  v2_3 = _G.CurrentServerInfo.JobId
                  v2_4 = v46.LocalPlayer
                  v2_0:TeleportToPlaceInstance(v2_2, v2_3, v2_4)
                end
              else
                v2_0 = v45_2
                v2_2 = _G.CurrentServerInfo.PlaceId
                v2_3 = v46.LocalPlayer
                v2_0:Teleport(v2_2, v2_3)
              end
            end)
          end
          if not v1_0 then
            v1_4 = _eup2[1]
            task.delay(0.1, v1_4)
          end
        end
      end)(_ecells[47])
      _ecells[48][1] = (function(_eup0)
        return function()
          local _cf1
          local v1_0, v1_1
          v1_0 = tick()
          v1_1 = _G.CurrentServerInfo.LastReconnect
          _cf1 = true
          repeat
            if not (v1_1) then _cf1 = false; break end
            v1_1 = _G.CurrentServerInfo.LastReconnect
            v1_1 = (v1_0 - v1_1)
            if (0.2 < v1_1) then _cf1 = false end
          until true
          if not _cf1 then
            v1_1 = _G.CurrentServerInfo
            v1_1.LastReconnect = v1_0
            _eup0[1]()
          end
        end
      end)(_ecells[47])
      do
        local _eup0 = _ecells[48]
        pcall(function()
          local v1_0
          v1_0 = game:GetService("CoreGui").RobloxPromptGui
          v1_0 = v1_0.promptOverlay.ChildAdded
          do
            local _eup0 = _eup0
            v1_0:Connect(function(a2_1)
              if a2_1.Name == "ErrorPrompt" then
                _eup0[1]()
              end
            end)
          end
        end)
      end
      do
        local _eup0 = _ecells[48]
        pcall(function()
          local v1_0
          v1_0 = game:GetService("NetworkClient").ConnectionFailed
          do
            local _eup0 = _eup0
            v1_0:Connect(function()
              _eup0[1]()
            end)
          end
        end)
      end
      do
        local _eup0 = _ecells[48]
        pcall(function()
          do
            local _eup0 = _eup0
            game.Close:Connect(function()
              _eup0[1]()
            end)
          end
        end)
      end
      _ecells[47] = {_ecells[47][1]}
      _ecells[48] = {_ecells[48][1]}
    end
  end
end
do
  local v56, v59, v60, v61, v96, v98, v133_5, v138_4, v145_4, v151_3, v154_3, v160_2
  do
    local v45_3, v78
    do
      local v46_2, v57, v58, v65, v67, v68, v69, v70, v71, v72, v73, v74
      local v75, v76, v77
      v45_3 = getgenv().RAILhub_ArmyRP_Loaded
      if v45_3 then
        warn("[RAILhub] Script already running.")
        return
      end
      v45_3 = getgenv()
      v45_3.RAILhub_ArmyRP_Loaded = true
      v45_3 = nil
      v46_2 = function()
        local v1_0, v1_1, v1_2, v1_3, v1_4, v1_6, v1_7, v1_8
        v1_0 = {
          "https://raw.githubusercontent.com/jdasfbb-png/1/main/maclib.lua",
          "https://cdn.jsdelivr.net/gh/jdasfbb-png/1@main/maclib.lua",
        }
        v1_1, v1_2, v1_3 = v0(ipairs(v1_0))
        for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
          v1_4 = _efor_v1
          local v1_5
          v1_5 = _efor_v2
          do
            v1_6, v1_7 = pcall(function()
              return game:HttpGet(v1_5)
            end)
          end
          if v1_6 and type(v1_7) == "string" then
            v1_8 = #v1_7
            if 1000 < v1_8 then
              return v1_7
            end
          end
        end
        return nil
      end
      _ecells[47][1] = v46_2()
      if not _ecells[47][1] then
        _ecells[48][1] = getgenv()
        _ecells[48][1].RAILhub_ArmyRP_Loaded = nil
        warn("[RAILhub] Failed to download MacLib from GitHub / CDN!")
        return
      end
      _ecells[47][1] = _ecells[47][1]:gsub("globe%s*=%s*\"rbxassetid://%d+\"", "globe = \"rbxassetid://4677859281\"")
      _ecells[47][1] = _ecells[47][1]:gsub("globe%s*=%s*\"%d+\"", "globe = \"rbxassetid://4677859281\"")
      v45_3 = loadstring(_ecells[47][1])()
      if getgenv then
        if not getgenv() then
          _cf = true
        else
          _cf = false
        end
      else
        _cf = true
      end
      if _cf then
        v46_2 = _G
      end
      _ecells[47][1] = getgenv
      if _ecells[47][1] then
        _ecells[47][1] = getgenv()
        if not _ecells[47][1] then
          _cf = true
        else
          _cf = false
        end
      else
        _cf = true
      end
      if _cf then
        _ecells[47][1] = _G
      end
      _ecells[48][1] = "__ARMYRP_RUNTIME"
      v49 = _ecells[47][1][_ecells[48][1]]
      if type(v49) == "table" and type(v49.Shutdown) == "function" then
        v49:Shutdown()
      end
      v50 = {Stopped = false}
      v51 = {}
      v50.Guis = v51
      _ecells[47][1][_ecells[48][1]] = v50
      v51 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5
        if a1_1.Stopped then
          return
        end
        a1_1.Stopped = true
        v1_1, v1_2, v1_3 = v0(ipairs(a1_1.Guis))
        for v1_4, v1_5 in v1_1, v1_2, v1_3 do
          if v1_5 and v1_5.Parent then
            v1_5:Destroy()
          end
        end
      end
      v50.Shutdown = v51
      v51 = nil
      v52 = function(a1_1, a1_2)
        local v1_2, v1_3, v1_5, v1_6, v1_7
        if v51 and type(v51.Notify) == "function" then
          do
            pcall(function()
              local v2_0, v2_2, v2_3, v2_4
              v2_0 = v51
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
              v2_0:Notify(v2_2, v2_3, 5)
            end)
          end
        end
        v1_2 = warn
        v1_3 = "[Army RP] %s — %s"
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
      v45_3:InitFlags("RAILhubArmyRP", "custom_flags.json")
      v53 = {
        AutoExecute = true,
        SaveSettings = true,
        AutoRetry = true,
        AntiAfk = true,
      }
      v54 = function(a1_1, a1_2)
        local _cf1
        local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
        if typeof(a1_1) == "Color3" then
          return a1_1
        end
        if type(a1_1) == "string" then
          v1_2 = a1_1:gsub("#", ""):gsub("%s+", "")
          v1_3 = #v1_2
          if v1_3 == 6 and v1_2:match("^[0-9a-fA-F]+$") then
            v1_3 = tonumber
            v1_4 = v1_2:sub(1, 2)
            v1_3 = v1_3(v1_4, 16)
            if not v1_3 then
              v1_3 = 255
            end
            v1_4 = tonumber
            v1_5 = v1_2:sub(3, 4)
            v1_4 = v1_4(v1_5, 16)
            if not v1_4 then
              v1_4 = 255
            end
            v1_5 = tonumber
            v1_6 = v1_2:sub(5, 6)
            v1_5 = v1_5(v1_6, 16)
            if not v1_5 then
              v1_5 = 255
            end
            return Color3.fromRGB(v1_3, v1_4, v1_5)
          end
          v1_3, v1_4, v1_5 = a1_1:match("(%d+%.?%d*)%s*,%s*(%d+%.?%d*)%s*,%s*(%d+%.?%d*)")
          if v1_3 and v1_4 and v1_5 then
            v1_6 = tonumber(v1_3)
            v1_7 = tonumber(v1_4)
            v1_8 = tonumber(v1_5)
            if 1 >= v1_6 then
              if 1 >= v1_7 then
                if 1 < v1_8 then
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
              v1_9 = Color3.fromRGB
              v1_10 = math.clamp
              v1_11 = math.floor(v1_6)
              v1_10 = v1_10(v1_11, 0, 255)
              v1_11 = math.clamp
              v1_12 = math.floor(v1_7)
              v1_11 = v1_11(v1_12, 0, 255)
              v1_12 = math.clamp
              v1_13 = math.floor(v1_8)
              return v1_9(v1_10, v1_11, v1_12(v1_13, 0, 255))
            end
            return Color3.new(v1_6, v1_7, v1_8)
          end
        end
        if type(a1_1) == "table" then
          if a1_1.R ~= nil and a1_1.G ~= nil and a1_1.B ~= nil then
            v1_2 = tonumber(a1_1.R)
            if not v1_2 then
              v1_2 = 1
            end
            v1_3 = tonumber(a1_1.G)
            if not v1_3 then
              v1_3 = 1
            end
            v1_4 = tonumber(a1_1.B)
            if not v1_4 then
              v1_4 = 1
            end
            if 1 >= v1_2 then
              if 1 >= v1_3 then
                if 1 < v1_4 then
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
              v1_5 = Color3.fromRGB
              v1_6 = math.clamp
              v1_7 = math.floor(v1_2)
              v1_6 = v1_6(v1_7, 0, 255)
              v1_7 = math.clamp
              v1_8 = math.floor(v1_3)
              v1_7 = v1_7(v1_8, 0, 255)
              v1_8 = math.clamp
              v1_9 = math.floor(v1_4)
              return v1_5(v1_6, v1_7, v1_8(v1_9, 0, 255))
            end
            return Color3.new(v1_2, v1_3, v1_4)
          end
          if a1_1.r ~= nil and a1_1.g ~= nil and a1_1.b ~= nil then
            v1_2 = tonumber(a1_1.r)
            if not v1_2 then
              v1_2 = 1
            end
            v1_3 = tonumber(a1_1.g)
            if not v1_3 then
              v1_3 = 1
            end
            v1_4 = tonumber(a1_1.b)
            if not v1_4 then
              v1_4 = 1
            end
            if 1 >= v1_2 then
              if 1 >= v1_3 then
                if 1 < v1_4 then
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
              v1_5 = Color3.fromRGB
              v1_6 = math.clamp
              v1_7 = math.floor(v1_2)
              v1_6 = v1_6(v1_7, 0, 255)
              v1_7 = math.clamp
              v1_8 = math.floor(v1_3)
              v1_7 = v1_7(v1_8, 0, 255)
              v1_8 = math.clamp
              v1_9 = math.floor(v1_4)
              return v1_5(v1_6, v1_7, v1_8(v1_9, 0, 255))
            end
            return Color3.new(v1_2, v1_3, v1_4)
          end
          v1_2 = #a1_1
          if 3 <= v1_2 then
            v1_2 = tonumber(a1_1[1])
            if not v1_2 then
              v1_2 = 1
            end
            v1_3 = tonumber(a1_1[2])
            if not v1_3 then
              v1_3 = 1
            end
            v1_4 = tonumber(a1_1[3])
            if not v1_4 then
              v1_4 = 1
            end
            if 1 >= v1_2 then
              if 1 >= v1_3 then
                if 1 < v1_4 then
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
              v1_5 = Color3.fromRGB
              v1_6 = math.clamp
              v1_7 = math.floor(v1_2)
              v1_6 = v1_6(v1_7, 0, 255)
              v1_7 = math.clamp
              v1_8 = math.floor(v1_3)
              v1_7 = v1_7(v1_8, 0, 255)
              v1_8 = math.clamp
              v1_9 = math.floor(v1_4)
              return v1_5(v1_6, v1_7, v1_8(v1_9, 0, 255))
            end
            return Color3.new(v1_2, v1_3, v1_4)
          end
        end
        if typeof(a1_2) == "Color3" then
          return a1_2
        end
        return Color3.fromRGB(255, 255, 255)
      end

      v55 = function(a1_1, a1_2)
        local v1_2, v1_3, v1_4
        v1_2 = v45_3:GetFlag(a1_1, a1_2)
        if v1_2 == nil then
          return a1_2
        end
        if typeof(a1_2) == "Color3" then
          return v54(v1_2, a1_2)
        end
        if type(a1_2) == "number" then
          v1_4 = v1_2
          v1_3 = tonumber(v1_4)
          if v1_3 == nil or not v1_3 then
            v1_4 = a1_2
          else
            v1_4 = v1_3
          end
          return v1_4
        end
        if type(a1_2) == "boolean" then
          if type(v1_2) == "boolean" then
            return v1_2
          end
          if type(v1_2) == "string" then
            if v1_2:lower() == "true" then
              return true
            end
            if v1_2:lower() == "false" then
              return false
            end
          end
          return a1_2
        end
        if type(a1_2) == "string" then
          if type(v1_2) == "string" then
            return v1_2
          end
          if type(v1_2) == "table" and type(v1_2[1]) == "string" then
            return v1_2[1]
          end
          return tostring(v1_2)
        end
        return v1_2
      end

      v56 = function(a1_1, a1_2)
        local v1_2, v1_3, v1_4, v1_5, v1_7
        v1_2 = v53.SaveSettings
        if not v1_2 then
          if a1_1 ~= "SS" then
            if a1_1 ~= "AE" and a1_1 ~= "AR" and a1_1 ~= "AA" and a1_1 ~= "AutoRejoin" and a1_1 ~= "MenuScale" then
              v1_2 = false
            end
          else
            v1_2 = true
          end
        end
        v45_3:SetFlag(a1_1, a1_2, v1_2)
        v1_3 = warn
        v1_5 = tostring(a1_1)
        v1_7 = tostring(a1_2)
        v1_4 = "[Army RP] Saved flag: " .. v1_5 .. " = " .. v1_7
        v1_3(v1_4)
      end
      v57 = nil
      v58 = function()
        local v1_0, v1_1, v1_2, v1_3, v1_4
        if getconnections then
          v1_0 = v0
          v1_1 = pairs
          v1_2 = getconnections
          v1_3 = v19.Idled
          v1_0, v1_1, v1_2 = v1_0(v1_1(v1_2(v1_3)))
          for v1_3, v1_4 in v1_0, v1_1, v1_2 do
            if v1_4.Disable then
              v1_4:Disable()
            elseif v1_4.Disconnect then
              v1_4:Disconnect()
            end
          end
        end
      end

      v59 = function()
        local v1_0
        if v57 then
          v57:Disconnect()
          v57 = nil
        end
        v58()
        v1_0 = v19.Idled
        v57 = v1_0:Connect(function()
          v58()
        end)
      end

      v60 = function()
        if v57 then
          v57:Disconnect()
          v57 = nil
        end
      end
      do
        task.spawn(function()
          local v1_0, v1_1
          task.wait(1)
          do
            v1_0, v1_1 = pcall(function()
              return v55("AA", true)
            end)
          end
          if v1_0 and v1_1 and type(v59) == "function" then
            pcall(v59)
          end
        end)
      end

      v61 = function()
        local v1_0, v1_1, v1_2, v1_3
        v1_0 = v55("AE", true)
        v53.AutoExecute = v1_0
        v1_1 = warn
        v1_3 = tostring(v1_0)
        v1_2 = "[Army RP] AutoReload: enabled=" .. v1_3
        v1_1(v1_2)
        if not v1_0 then
          if getgenv then
            v1_1 = getgenv()
            v1_1.RAILHUB_AUTOEXEC = nil
          end
          warn("[Army RP] AutoReload: disabled")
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
        warn("[Army RP] AutoReload: payload set")
        if queue_on_teleport then
          if v1_1 then
            pcall(function()
              queue_on_teleport(v1_1)
            end)
            warn("[Army RP] AutoReload: queued for teleport")
          end
        else
          warn("[Army RP] AutoReload: queue_on_teleport NOT AVAILABLE - executor doesn't support it")
        end
      end

      v62 = function()
        local v1_0
        v1_0 = v45_3.SavedFlags
        if v1_0.SS ~= nil then
          v53.SaveSettings = v1_0.SS
        end
        if v1_0.AE ~= nil then
          v53.AutoExecute = v1_0.AE
        end
        if v1_0.AR ~= nil then
          v53.AutoRetry = v1_0.AR
        end
        if v1_0.AutoRejoin ~= nil then
          v53.AutoRetry = v1_0.AutoRejoin
        end
        if not v53.SaveSettings then
          return
        end
        if v1_0.AA ~= nil then
          v53.AntiAfk = v1_0.AA
        end
        warn("[Army RP] All settings applied from file")
      end
      v62()
      v61()
      v63 = game:GetService("Players")
      v64 = game:GetService("RunService")
      v65 = v63.LocalPlayer
      v66 = "RAIL|hub"
      v67 = _G.__RAIL_PRIVACY
      if type(v67) ~= "table" then
        v68 = {}
        v67 = v68
        v68 = _G
        v68.__RAIL_PRIVACY = v67
      end
      v67.enabled = v55("Misc_HideName", false)
      v68 = v67.originalText
      if not v68 then
        v68 = setmetatable
        v69 = {}
        v70 = {__mode = "k"}
        v68 = v68(v69, v70)
      end
      v67.originalText = v68
      v68 = v67.connections
      if not v68 then
        v68 = {}
      end
      v67.connections = v68
      v68 = v67.textConns
      if not v68 then
        v68 = setmetatable
        v69 = {}
        v70 = {__mode = "k"}
        v68 = v68(v69, v70)
      end
      v67.textConns = v68
      v68 = v67.setting
      if not v68 then
        v68 = setmetatable
        v69 = {}
        v70 = {__mode = "k"}
        v68 = v68(v69, v70)
      end
      v67.setting = v68
      v67.placeholder = v66
      v68 = function(a1_1)
        local v1_1, v1_2, v1_3
        v1_1, v1_2 = pcall(function()
          return a1_1.Text
        end)
        if not v1_1 or not v1_2 then
          v1_3 = nil
        else
          v1_3 = v1_2
        end
        return v1_3
      end

      v69 = function(a1_1, a1_2)
        local v1_2
        v1_2 = v67.setting
        v1_2[a1_1] = true
        pcall(function()
          a1_1.Text = a1_2
        end)
        v1_2 = v67.setting
        v1_2[a1_1] = nil
      end

      v70 = function(a1_1)
        local v1_1, v1_2
        if v67.originalText[a1_1] == nil then
          v1_1 = v68(a1_1)
          v1_2 = v67.placeholder
          if v1_1 ~= v1_2 then
            v1_2 = v67.originalText
            v1_2[a1_1] = v1_1
          end
        end
      end

      v71 = function(a1_1, a1_2)
        local _cf1
        local v1_2, v1_3, v1_4
        if type(a1_1) ~= "string" then
          return false
        end
        v1_2 = v65
        _cf1 = true
        repeat
          if not (v1_2) then _cf1 = false; break end
          v1_2 = v65.Name
          if (not v1_2) then _cf1 = false end
        until true
        if not _cf1 then
          v1_2 = nil
        end
        v1_3 = v65
        _cf1 = true
        repeat
          if not (v1_3) then _cf1 = false; break end
          v1_3 = v65.DisplayName
          if (not v1_3) then _cf1 = false end
        until true
        if not _cf1 then
          v1_3 = nil
        end
        if not v1_2 then
          return false
        end
        _cf1 = true
        repeat
          if (a1_1 == v1_2) then _cf1 = false; break end
          v1_4 = "@" .. v1_2
          if (a1_1 == v1_4) then _cf1 = false end
        until true
        if not _cf1 then
          return true
        end
        if v1_3 then
          _cf1 = true
          repeat
            if (a1_1 == v1_3) then _cf1 = false; break end
            v1_4 = "@" .. v1_3
            if (a1_1 == v1_4) then _cf1 = false end
          until true
          if not _cf1 then
            return true
          end
        end
        if a1_2 then
          if a1_1:find(v1_2, 1, true) then
            return true
          end
          if v1_3 and a1_1:find(v1_3, 1, true) then
            return true
          end
        end
        return false
      end

      v72 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4
        if a1_1.Name ~= "Nickname" then
          return false
        end
        v1_1 = a1_1.Parent
        if not v1_1 or v1_1.Name ~= "VisibilityContainer" then
          return false
        end
        v1_2 = v1_1.Parent
        if not v1_2 or v1_2.Name ~= "Stats" then
          return false
        end
        v1_3 = v1_2.Parent
        if not v1_3 or v1_3.Name ~= "UI" then
          return false
        end
        v1_4 = v1_3.Parent
        if not v1_4 or (not v1_4:IsA("PlayerGui")) then
          return false
        end
        return true
      end

      v73 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5
        if a1_1.Name ~= "Username" then
          return false
        end
        v1_1 = a1_1.Parent
        if not v1_1 or v1_1.Name ~= "Overhead" then
          return false
        end
        v1_2 = v1_1.Parent
        if not v1_2 or v1_2.Name ~= "Head" then
          return false
        end
        v1_3 = v1_2.Parent
        if not v1_3 then
          return false
        end
        if v65 then
          v1_4 = v1_3.Name
          v1_5 = v65.Name
          if v1_4 == v1_5 then
            return true
          end
        end
        return false
      end

      v74 = function(a1_1)
        local v1_1, v1_2, v1_3
        if a1_1 then
          v1_1 = a1_1.Name
        else
          v1_1 = a1_1
        end
        if type(v1_1) == "string" then
          v1_2 = v1_1:lower()
          v1_3 = v1_2:find("name", 1, true)
          if v1_3 == nil then
            v1_3 = v1_2:find("user", 1, true)
            if v1_3 == nil then
              v1_3 = v1_2:find("nick", 1, true)
              if v1_3 == nil then
                v1_3 = v1_2:find("display", 1, true)
                if v1_3 == nil then
                  v1_3 = v1_2:find("title", 1, true)
                  if v1_3 == nil then
                    v1_3 = v1_2:find("text", 1, true)
                    if v1_3 == nil then
                      v1_3 = false
                    end
                  end
                end
              end
            end
          else
            v1_3 = true
          end
          return v1_3
        end
        return false
      end

      v75 = function(a1_1)
        local v1_1, v1_2
        if not a1_1 then
          return false
        end
        v1_1 = a1_1
        while v1_1 do
          v1_2 = game:GetService("CoreGui")
          if v1_1 == v1_2 then
            return true
          end
          v1_1 = v1_1.Parent
        end
        return false
      end

      v76 = function(a1_1)
        local _cf1
        local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
        if not v67.enabled then
          return
        end
        if not a1_1 then
          return
        end
        if not a1_1:IsA("TextLabel") and not a1_1:IsA("TextButton") and not a1_1:IsA("TextBox") then
          return
        end
        v1_1 = v75(a1_1)
        v1_2 = v74(a1_1)
        if not v1_2 then
          v1_2 = v1_1
        end
        v1_3 = v68(a1_1)
        v1_4 = v72(a1_1)
        _cf1 = true
        repeat
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v73(a1_1)
          if not (not v1_4) then _cf1 = false; break end
          if (v71(v1_3, v1_2)) then _cf1 = false end
        until true
        if not _cf1 then
          v70(a1_1)
          v1_4 = v69
          v1_5 = a1_1
          v1_6 = v67.placeholder
          v1_4(v1_5, v1_6)
          if not v67.textConns[a1_1] and a1_1.GetPropertyChangedSignal then
            do
              v1_4, v1_5 = pcall(function()
                local v2_0
                v2_0 = a1_1:GetPropertyChangedSignal("Text")
                do
                  return v2_0:Connect(function()
                    local _cf3
                    local v3_0, v3_1, v3_2, v3_3, v3_4
                    if not v67.enabled then
                      return
                    end
                    v3_0 = v67.setting
                    v3_1 = a1_1
                    if v3_0[v3_1] then
                      return
                    end
                    v3_0 = v74(a1_1)
                    if not v3_0 then
                      v3_0 = v1_1
                    end
                    v3_1 = v68(a1_1)
                    v3_2 = v72(a1_1)
                    _cf3 = true
                    repeat
                      if not (not v3_2) then _cf3 = false; break end
                      v3_2 = v73(a1_1)
                      if not (not v3_2) then _cf3 = false; break end
                      v3_2 = v71(v3_1, true)
                      if not (not v3_2) then _cf3 = false; break end
                      v3_2 = v71(v3_1, v3_0)
                      if not (not v3_2) then _cf3 = false; break end
                      v3_2 = v67.originalText
                      v3_3 = a1_1
                      if (v3_2[v3_3] ~= nil) then _cf3 = false end
                    until true
                    if not _cf3 then
                      v70(a1_1)
                      v3_2 = v67.placeholder
                      if v3_1 ~= v3_2 then
                        v3_2 = v69
                        v3_3 = a1_1
                        v3_4 = v67.placeholder
                        v3_2(v3_3, v3_4)
                      end
                    end
                  end)
                end
              end)
            end
            if v1_4 and v1_5 then
              v1_6 = v67.textConns
              v1_6[a1_1] = v1_5
              do
                pcall(function()
                  do
                    a1_1.Destroying:Once(function()
                      local v3_0, v3_1
                      v3_0 = v67.originalText
                      v3_1 = a1_1
                      v3_0[v3_1] = nil
                      v3_0 = v67.textConns
                      v3_1 = a1_1
                      v3_0[v3_1] = nil
                      pcall(function()
                        v1_5:Disconnect()
                      end)
                    end)
                  end
                end)
              end
            end
          end
        end
      end

      v77 = function()
        local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
        v1_0, v1_1, v1_2 = v0(pairs(v67.originalText))
        for v1_3, v1_4 in v1_0, v1_1, v1_2 do
          if v1_3 and v1_3.Parent and v1_4 ~= nil then
            v69(v1_3, v1_4)
          end
          v1_5 = v67.originalText
          v1_5[v1_3] = nil
        end
      end

      v78 = function(a1_1)
        do
          task.spawn(function()
            local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_8, v2_9, v2_10, v2_11, v2_12, v2_13
            v2_0 = {}
            do
              v2_1, v2_2 = pcall(function()
                local v3_0
                v3_0 = v65
                if v3_0 then
                  v3_0 = v65:FindFirstChildOfClass("PlayerGui")
                end
                return v3_0
              end)
            end
            if v2_1 and v2_2 then
              table.insert(v2_0, v2_2)
            end
            v2_3 = table.insert
            v2_5 = workspace
            v2_3(v2_0, v2_5)
            v2_3, v2_4, v2_5 = v0(ipairs(v2_0))
            for _efor_v1, _efor_v2 in v2_3, v2_4, v2_5 do
              v2_6 = _efor_v1
              local v2_7
              v2_7 = _efor_v2
              do
                v2_8, v2_9 = pcall(function()
                  return v2_7:GetDescendants()
                end)
              end
              if v2_8 and v2_9 then
                v2_10 = 1
                v2_11 = #v2_9
                v2_12 = 1
                for v2_13 = v2_10, v2_11, v2_12 do
                  if not a1_1.enabled then
                    break
                  else
                    v76(v2_9[v2_13])
                    if (v2_13 % 1500) == 0 then
                      task.wait()
                    end
                  end
                end
              end
              if not a1_1.enabled then
                break
              else
              end
            end
          end)
        end
      end
      v67.ApplyAll = v78
      v78 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_6
        v77()
        v1_1, v1_2, v1_3 = v0(pairs(a1_1.textConns))
        for _efor_v1, _efor_v2 in v1_1, v1_2, v1_3 do
          v1_4 = _efor_v1
          local v1_5
          v1_5 = _efor_v2
          do
            pcall(function()
              v1_5:Disconnect()
            end)
          end
          v1_6 = a1_1.textConns
          v1_6[v1_4] = nil
        end
      end
      v67.RestoreAll = v78
      v78 = function(a1_1, a1_2)
        local v1_2
        v1_2 = (a1_2 == true)
        a1_1.enabled = v1_2
        if a1_1.enabled then
          a1_1:ApplyAll()
        else
          a1_1:RestoreAll()
        end
      end
      v67.SetEnabled = v78
      v78 = function(a1_1)
        local _cf1
        local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
        if a1_1._inited then
          return
        end
        a1_1._inited = true
        do
          task.spawn(function()
            local _cf2
            local _ecells2 = {}
            _ecells2[5] = {nil}
            local v2_0, v2_1, v2_2, v2_3, v2_4, v2_6, v2_8
            while true do
              task.wait(5)
              if a1_1.enabled then
                v2_0 = 0
                v2_1, v2_2, v2_3 = v0(pairs(a1_1.originalText))
                for v2_4 in v2_1, v2_2, v2_3 do
                  if v2_4 then
                    if not v2_4.Parent then
                      _cf2 = true
                    else
                      _cf2 = false
                    end
                  else
                    _cf2 = true
                  end
                  if _cf2 then
                    _ecells2[5][1] = a1_1.originalText
                    _ecells2[5][1][v2_4] = nil
                    _ecells2[5][1] = a1_1.textConns[v2_4]
                    if _ecells2[5][1] then
                      do
                        local _eup0 = _ecells2[5]
                        pcall(function()
                          _eup0[1]:Disconnect()
                        end)
                      end
                      v2_6 = a1_1.textConns
                      v2_6[v2_4] = nil
                    end
                    _ecells2[5] = {_ecells2[5][1]}
                  else
                    _ecells2[5][1] = v68(v2_4)
                    v2_6 = a1_1.placeholder
                    if _ecells2[5][1] ~= v2_6 then
                      v2_6 = v69
                      v2_8 = a1_1.placeholder
                      v2_6(v2_4, v2_8)
                    end
                    v2_0 = (v2_0 + 1)
                    if 200 <= v2_0 then
                      task.wait()
                      v2_0 = 0
                    end
                  end
                end
              end
            end
          end)
        end
        v1_1, v1_2 = pcall(function()
          return game:GetService("CoreGui")
        end)
        if v1_1 and v1_2 then
          v1_3 = table.insert
          v1_4 = a1_1.connections
          v1_5 = v1_2.DescendantAdded
          do
            v1_3(v1_4, v1_5:Connect(function(a2_1)
              v76(a2_1)
            end))
          end
        end
        v1_3 = v65
        _cf1 = true
        repeat
          if not (v1_3) then _cf1 = false; break end
          v1_3 = v65:WaitForChild("PlayerGui", 10)
          if (not v1_3) then _cf1 = false end
        until true
        if not _cf1 then
          v1_3 = nil
        end
        if v1_3 then
          v1_4 = table.insert
          v1_5 = a1_1.connections
          v1_6 = v1_3.DescendantAdded
          do
            v1_4(v1_5, v1_6:Connect(function(a2_1)
              v76(a2_1)
            end))
          end
        end
        v1_4 = table.insert
        v1_5 = a1_1.connections
        v1_6 = workspace.DescendantAdded
        do
          v1_4(v1_5, v1_6:Connect(function(a2_1)
            v76(a2_1)
          end))
        end
      end
      v67.Init = v78
      v67:Init()
      v67:SetEnabled(v55("Misc_HideName", false))
    end
    do
      local v145_3, v147_2, v148_2, v149_2, v159, v160, v161, v162, v163, v164, v165
      do
        local v82, v83, v97, v101, v102, v109, v110, v113, v118, v129, v131, v135
        do
          local v65_2, v67_2, v68_2, v69_2, v70_2, v71_2, v72_2, v73_2, v74_2, v75_2, v76_2, v77_2
          local v85, v88, v90, v99, v100, v103, v105, v107, v108, v111, v112, v114
          local v115, v116, v117, v119, v120, v125, v126, v127, v128, v130, v133, v134
          local v136, v137, v138, v139, v140, v141, v142, v143, v144, v145
          v63 = "https://iili.io/qaO4Dox.png"
          v66 = {
            Title = "RAIL|hub",
            Subtitle = "Army RP",
            Image = v63,
            Size = UDim2.fromOffset(868, 650),
            DragStyle = 2,
            ShowUserInfo = true,
            Keybind = Enum.KeyCode.RightControl,
            AcrylicBlur = true,
          }
          v51 = v45_3:Window(v66)
          v64 = v51:GetRecommendedScale()
          v65_2 = v55("MenuScale", v64)
          if v55("MenuScale") == nil then
            v56("MenuScale", v65_2)
          end
          v51:SetScale(v65_2)
          v66 = getgenv()
          v66.RAILhubWindow = v51
          v66 = _G
          v66.RAILhubWindow = v51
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
          if v51 and type(v51.SetUserInfoState) == "function" then
              local _eraDeobfSetUserInfoState = v51.SetUserInfoState
              v51.SetUserInfoState = function(aSelf, aState, aMode)
                  _eraDeobfSetUserInfoState(aSelf, aState, aMode)
                  if aState and aMode ~= "hide" and aMode ~= "visibility" then
                      _eraDeobfApplyUserInfo(aSelf)
                  end
              end
          end
          _eraDeobfApplyUserInfo(v51)
          v68_2 = {
            Name = "RAILhubToggle",
            Image = v63,
            Position = UDim2.new(0.15, 0, 0.15, 0),
          }
          v66 = v51:CreateToggleButton(v68_2)
          v67_2 = v50.Guis
          v68_2 = v50.Guis
          v68_2 = #v68_2
          v68_2 = (v68_2 + 1)
          v67_2[v68_2] = v66.Gui
          v69_2 = {
            Name = "RAILhubWatermark",
            Title = "RAIL|hub",
            Enabled = true,
            Position = UDim2.new(0, 15, 0, 60),
          }
          v67_2 = v51:Watermark(v69_2)
          v68_2 = v50.Guis
          v69_2 = v50.Guis
          v69_2 = #v69_2
          v69_2 = (v69_2 + 1)
          v68_2[v69_2] = v67_2.Gui
          v68_2 = _G
          v68_2.CustomWatermark = v67_2.Gui
          v68_2 = {}
          v71_2 = {Name = "UI Transparency", Default = false}
          v72_2 = function(a1_1)
            v51:SetAcrylicBlurState(a1_1)
          end
          v71_2.Callback = v72_2
          v68_2.UIBlurToggle = v51:GlobalSetting(v71_2)
          v71_2 = {Name = "User Info", Default = true}
          v72_2 = function(a1_1)
            v51:SetUserInfoState(a1_1)
          end
          v71_2.Callback = v72_2
          v68_2.ShowUserInfo = v51:GlobalSetting(v71_2)
          v71_2 = {Name = "Watermark", Default = true}
          v72_2 = function(a1_1)
            v67_2:SetState(a1_1)
          end
          v71_2.Callback = v72_2
          v68_2.Watermark = v51:GlobalSetting(v71_2)
          if _G.allvars and _G.allvars._rt then
            v69_2 = _G.allvars._rt
            v69_2.globalSettings = v68_2
          end

          v69_2 = function(a1_1)
            local v1_1, v1_2, v1_3
            pcall(function()
              local v2_0, v2_1
              if type(getgenv) == "function" then
                v2_0 = getgenv()
                v2_1 = a1_1
                if v2_0[v2_1] ~= nil then
                  v2_0 = getgenv()
                  v2_1 = a1_1
                  v1_1 = v2_0[v2_1]
                end
              end
            end)
            if v1_1 ~= nil then
              return v1_1
            end
            if rawget(_G, a1_1) ~= nil then
              v1_2 = rawget
              v1_3 = _G
              return v1_2(v1_3, a1_1)
            end
            if type(shared) == "table" and rawget(shared, a1_1) ~= nil then
              v1_2 = rawget
              v1_3 = shared
              return v1_2(v1_3, a1_1)
            end
            pcall(function()
              local v2_0, v2_1
              v2_0 = getfenv()
              v2_1 = a1_1
              v1_1 = v2_0[v2_1]
            end)
            return v1_1
          end

          v70_2 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4
            if a1_1 <= 0 then
              return "Expired"
            end
            v1_1 = math.floor((a1_1 / 86400))
            v1_2 = math.floor
            v1_3 = (a1_1 % 86400)
            v1_2 = v1_2((v1_3 / 3600))
            v1_3 = math.floor
            v1_4 = (a1_1 % 3600)
            v1_3 = v1_3((v1_4 / 60))
            v1_4 = math.floor((a1_1 % 60))
            if 0 < v1_1 then
              return string.format("%dd %02dh %02dm %02ds", v1_1, v1_2, v1_3, v1_4)
            elseif 0 < v1_2 then
              return string.format("%02dh %02dm %02ds", v1_2, v1_3, v1_4)
            else
              return string.format("%02dm %02ds", v1_3, v1_4)
            end
          end

          v71_2 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11
            if a1_1 == nil or a1_1 == false then
              return nil
            end
            if type(a1_1) == "number" then
              if a1_1 <= 0 then
                return 0
              end
              if 100000000000 < a1_1 then
                v1_1 = math.floor
                v1_2 = (a1_1 / 1000)
                return v1_1(v1_2)
              elseif a1_1 < 100000000 then
                v1_1 = math.floor
                v1_2 = os.time()
                v1_2 = (v1_2 + a1_1)
                return v1_1(v1_2)
              else
                return math.floor(a1_1)
              end
            end
            if type(a1_1) == "string" then
              v1_1 = tonumber(a1_1)
              if v1_1 then
                if 100000000000 < v1_1 then
                  v1_2 = math.floor
                  v1_3 = (v1_1 / 1000)
                  return v1_2(v1_3)
                elseif v1_1 < 100000000 then
                  v1_2 = math.floor
                  v1_3 = os.time()
                  v1_3 = (v1_3 + v1_1)
                  return v1_2(v1_3)
                else
                  return math.floor(v1_1)
                end
              end
              v1_2, v1_3, v1_4, v1_5, v1_6, v1_7 = a1_1:match("(%d%d%d%d)%-(%d%d)%-(%d%d)[T%s]+(%d%d):(%d%d):?(%d*)")
              if v1_2 and v1_3 and v1_4 and v1_5 and v1_6 then
                v1_8 = tonumber(v1_7)
                if not v1_8 then
                  v1_8 = 0
                end
                v1_9 = {
                  year = tonumber(v1_2),
                  month = tonumber(v1_3),
                  day = tonumber(v1_4),
                  hour = tonumber(v1_5),
                  min = tonumber(v1_6),
                  sec = v1_8,
                  isdst = false,
                }
                v1_10, v1_11 = pcall(os.time, v1_9)
                if v1_10 and v1_11 then
                  return v1_11
                end
              end
            end
            return nil
          end

          v72_2 = function(a1_1, a1_2, a1_3)
            local v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14
            if type(a1_1) ~= "table" then
              return nil
            end
            if not a1_3 then
              a1_3 = 3
            end
            if a1_3 <= 0 then
              return nil
            end
            v1_3, v1_4, v1_5 = v0(ipairs(a1_2))
            for v1_6, v1_7 in v1_3, v1_4, v1_5 do
              if a1_1[v1_7] ~= nil then
                return a1_1[v1_7]
              end
              v1_8, v1_9, v1_10 = v0(pairs(a1_1))
              for v1_11, v1_12 in v1_8, v1_9, v1_10 do
                if type(v1_11) == "string" then
                  v1_13 = v1_11:lower()
                  v1_14 = v1_7:lower()
                  if v1_13 == v1_14 then
                    return v1_12
                  end
                end
              end
            end
            v1_3 = {}
            v1_7 = "info"
            v1_8 = "payload"
            v1_9 = "key_data"
            v1_10 = "keyData"
            v1_11 = "keyInfo"
            v1_12 = "key_info"
            v1_13 = "response"
            v1_3[1] = "key"
            v1_3[2] = "data"
            v1_3[3] = "result"
            v1_3[4] = v1_7
            v1_3[5] = v1_8
            v1_3[6] = v1_9
            v1_3[7] = v1_10
            v1_3[8] = v1_11
            v1_3[9] = v1_12
            v1_3[10] = v1_13
            v1_4, v1_5, v1_6 = v0(ipairs(v1_3))
            for v1_7, v1_8 in v1_4, v1_5, v1_6 do
              if type(a1_1[v1_8]) == "table" then
                v1_9 = v72_2
                v1_10 = a1_1[v1_8]
                v1_12 = (a1_3 - 1)
                v1_9 = v1_9(v1_10, a1_2, v1_12)
                if v1_9 ~= nil then
                  return v1_9
                end
              end
            end
            v1_4, v1_5, v1_6 = v0(pairs(a1_1))
            for v1_7, v1_8 in v1_4, v1_5, v1_6 do
              if type(v1_8) == "table" then
                v1_9 = v72_2
                v1_12 = (a1_3 - 1)
                v1_9 = v1_9(v1_8, a1_2, v1_12)
                if v1_9 ~= nil then
                  return v1_9
                end
              end
            end
            return nil
          end

          v73_2 = function()
            local _cf1
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
            local v1_14, v1_15, v1_16
            v1_0 = v69_2("JD_REASON")
            v1_1 = v69_2("JD_RAW_RESPONSE")
            if not v1_1 then
              v1_1 = v69_2("JD_KEY_DATA")
            end
            v1_2 = os.clock()
            if _G.__RAIL_KeyMetaCacheTime == nil then
              v1_3 = _G
              v1_3.__RAIL_KeyMetaCacheTime = 0
            end
            if _G.__RAIL_KeyMetaCache == nil then
              v1_3 = _G
              v1_4 = {}
              v1_3.__RAIL_KeyMetaCache = v1_4
            end
            v1_3 = _G.__RAIL_KeyMetaCacheTime
            v1_3 = (v1_2 - v1_3)
            if 60 < v1_3 then
              v1_3 = _G
              v1_3.__RAIL_KeyMetaCacheTime = v1_2
              pcall(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4
                v2_0 = "rbxcache/railhub_key_meta.json"
                if isfile and isfile(v2_0) then
                  v2_1 = game:GetService("HttpService")
                  v2_4 = readfile
                  v2_2 = v2_1:JSONDecode(v2_4(v2_0))
                  if type(v2_2) == "table" then
                    v2_3 = _G
                    v2_3.__RAIL_KeyMetaCache = v2_2
                  end
                end
              end)
            end
            v1_3 = _G.__RAIL_KeyMetaCache
            v1_4 = v69_2("JD_EXPIRES_AT")
            if not v1_4 and type(v1_1) == "table" then
              v1_5 = v72_2
              v1_6 = v1_1
              v1_7 = {
                "expires_at",
                "expiresAt",
                "expire_at",
                "expireAt",
                "expiration",
                "expires",
                "valid_until",
                "validUntil",
                "expiry",
                "expire_date",
                "expireDate",
                "expiration_date",
                "time_left",
                "timeLeft",
                "remaining",
                "duration",
                "remaining_seconds",
              }
              v1_4 = v1_5(v1_6, v1_7)
            end
            if not v1_4 and type(v1_3) == "table" and v1_3.expires_at then
              v1_4 = v1_3.expires_at
            end
            v1_5 = v71_2(v1_4)
            v1_7 = "JD_FOLDER_NAME"
            v1_6 = v69_2(v1_7)
            if not v1_6 then
              v1_7 = "JD_FOLDER"
              v1_6 = v69_2(v1_7)
              if not v1_6 then
                v1_7 = "JD_KEY_FOLDER"
                v1_6 = v69_2(v1_7)
                if not v1_6 then
                  v1_7 = "folder_name"
                  v1_6 = v69_2(v1_7)
                end
              end
            end
            if not v1_6 then
              v1_7 = type(v1_1)
              if v1_7 == "table" then
                v1_7 = v72_2
                v1_8 = v1_1
                v1_9 = {
                  "folder_name",
                  "folderName",
                  "folder",
                  "folder_title",
                  "folderTitle",
                  "folder_id",
                  "folderId",
                  "group",
                  "tier",
                }
                v1_7 = v1_7(v1_8, v1_9)
                v1_6 = v1_7
              end
            end
            if not v1_6 then
              v1_7 = type(v1_3)
              if v1_7 == "table" then
                v1_7 = v1_3.folder_name
                if v1_7 then
                  v1_6 = v1_3.folder_name
                end
              end
            end
            if v1_6 then
              v1_7 = tostring(v1_6):lower()
              if not v1_7 then
                _cf1 = true
              else
                _cf1 = false
              end
            else
              _cf1 = true
            end
            if _cf1 then
              v1_7 = ""
            end
            v1_8 = "free"
            if v1_7 ~= "paid" then
              if v1_7:find("paid", 1, true) then
                _cf1 = true
              else
                _cf1 = false
              end
            else
              _cf1 = true
            end
            if _cf1 then
              v1_8 = "paid"
            else
              if v1_7 ~= "giveaway" then
                if v1_7:find("giveaway", 1, true) then
                  _cf1 = true
                else
                  _cf1 = false
                end
              else
                _cf1 = true
              end
              if _cf1 then
                v1_8 = "giveaway"
              else
                if v1_7 ~= "premium" then
                  if v1_7:find("premium", 1, true) then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v1_8 = "paid"
                else
                  if v1_6 then
                    if tostring(v1_6) ~= "" then
                      v1_8 = tostring(v1_6):lower()
                      _cf1 = false
                    else
                      _cf1 = true
                    end
                  else
                    _cf1 = true
                  end
                  if _cf1 then
                    v1_8 = "free"
                  end
                end
              end
            end
            v1_9 = v69_2("JD_IS_PREMIUM")
            if v1_9 ~= true then
              if v1_8 ~= "paid" then
                v1_9 = false
                _cf1 = false
              else
                _cf1 = true
              end
            else
              _cf1 = true
            end
            if _cf1 then
              v1_9 = true
            end
            if not v1_9 and type(v1_1) == "table" then
              v1_10 = v72_2
              v1_11 = v1_1
              v1_12 = {
                "is_premium",
                "isPremium",
                "premium",
                "is_vip",
                "isVip",
                "vip",
              }
              if v1_10(v1_11, v1_12) == true then
                v1_9 = true
              end
            end
            v1_10 = v69_2("JD_DISCORD_USERNAME")
            if not v1_10 and type(v1_1) == "table" then
              v1_11 = v72_2
              v1_12 = v1_1
              v1_13 = {
                "discord_username",
                "discordUsername",
                "discord_name",
                "username",
                "discord",
              }
              v1_10 = v1_11(v1_12, v1_13)
            end
            v1_11 = v1_8:sub(1, 1):upper()
            v1_12 = v1_8:sub(2)
            v1_11 = v1_11 .. v1_12
            v1_12 = "Lifetime"
            v1_13 = "Active"
            v1_14 = false
            if v1_0 == "KEYLESS" then
              v1_12 = "Keyless (Free Access)"
              v1_13 = "Keyless"
            elseif v1_5 then
              v1_15 = math.floor
              v1_16 = os.time()
              v1_15 = v1_15((v1_5 - v1_16))
              if v1_15 <= 0 then
                v1_12 = "Expired"
                v1_13 = "Expired"
                v1_14 = true
              else
                v1_12 = v70_2(v1_15)
                v1_13 = "Active (" .. v1_11 .. ")"
              end
            elseif v1_0 == "KEY_VALID" then
              v1_12 = "Lifetime"
              v1_13 = "Active (" .. v1_11 .. " Lifetime)"
            else
              v1_12 = "Lifetime / Free"
              v1_13 = "Active (" .. v1_11 .. ")"
            end
            return v1_12, v1_13, v1_14, v1_10, v1_6, v1_8
          end

          v74_2 = function()
            return (v73_2())
          end
          v75_2 = _G
          v75_2.GetKeyExpirationText = v74_2
          v75_2 = _G
          v75_2.GetKeyExpirationDetails = v73_2
          v75_2 = nil
          v76_2 = nil
          v77_2 = function()
            local _cf1
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            if v75_2 and v76_2 and v75_2.Parent and v76_2.Parent then
              return true
            end
            v1_0 = gethui
            if v1_0 then
              v1_0 = gethui()
              if not v1_0 then
                _cf1 = true
              else
                _cf1 = false
              end
            else
              _cf1 = true
            end
            if _cf1 then
              v1_0 = game:GetService("CoreGui")
            end
            v1_1 = nil
            v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetChildren()))
            for v1_5, v1_6 in v1_2, v1_3, v1_4 do
              if v1_6:IsA("ScreenGui") then
                if v1_6.Name ~= "MacLib" then
                  if v1_6:FindFirstChild("Base", true) then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v1_7 = v1_6:FindFirstChild("UserAndDisplayFrame", true)
                  if v1_7 then
                    v1_1 = v1_7
                    break
                  end
                end
              end
            end
            if not v1_1 then
              v1_2, v1_3, v1_4 = v0(ipairs(v1_0:GetDescendants()))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_6:IsA("Frame") and v1_6.Name == "UserAndDisplayFrame" then
                  v1_1 = v1_6
                  break
                end
              end
            end
            if v1_1 then
              v1_2 = v1_1:FindFirstChild("DisplayName")
            else
              v1_2 = v1_1
            end
            if v1_1 then
              v1_3 = v1_1:FindFirstChild("Username")
            else
              v1_3 = v1_1
            end
            if not v1_2 and not v1_3 then
              return false
            end
            v1_4 = Enum.AutomaticSize.Y
            v1_1.AutomaticSize = v1_4
            v1_1.ClipsDescendants = false
            if v1_2 then
              v1_2.LayoutOrder = 1
            end
            if v1_3 then
              v1_3.Visible = false
              v1_3.TextTransparency = 1
              v1_3.Size = UDim2.fromScale(0, 0)
              v1_4 = v1_3:GetAttribute("HiddenByScript")
              if not v1_4 then
                v1_3:SetAttribute("HiddenByScript", true)
                v1_4 = v1_3:GetPropertyChangedSignal("Visible")
                v1_4:Connect(function()
                  if v1_3.Visible then
                    v1_3.Visible = false
                  end
                end)
              end
            end
            if not v1_2 then
              v1_4 = v1_3
            else
              v1_4 = v1_2
            end
            v1_5 = v1_1:FindFirstChild("KeyTypeLabel")
            if not v1_5 then
              v1_5 = Instance.new("TextLabel")
              v1_5.Name = "KeyTypeLabel"
              v1_5.LayoutOrder = 2
              v1_5.AutomaticSize = Enum.AutomaticSize.XY
              v1_5.BackgroundTransparency = 1
              v1_5.BorderSizePixel = 0
              v1_5.Size = UDim2.fromScale(1, 0)
              if v1_4 then
                v1_5.Font = v1_4.Font
                if v1_4.FontFace then
                  v1_5.FontFace = v1_4.FontFace
                end
              end
              v1_5.TextSize = 11
              v1_5.TextColor3 = Color3.fromRGB(175, 175, 175)
              v1_5.TextTransparency = 0.2
              v1_5.TextXAlignment = Enum.TextXAlignment.Left
              v1_5.TextYAlignment = Enum.TextYAlignment.Top
              v1_5.TextTruncate = Enum.TextTruncate.None
              v1_5.Text = "key type: free"
              v1_5.Parent = v1_1
            end
            v75_2 = v1_5
            v1_6 = v1_1:FindFirstChild("KeyTimeLabel")
            if not v1_6 then
              v1_6 = Instance.new("TextLabel")
              v1_6.Name = "KeyTimeLabel"
              v1_6.LayoutOrder = 3
              v1_6.AutomaticSize = Enum.AutomaticSize.XY
              v1_6.BackgroundTransparency = 1
              v1_6.BorderSizePixel = 0
              v1_6.Size = UDim2.fromScale(1, 0)
              if v1_4 then
                v1_6.Font = v1_4.Font
                if v1_4.FontFace then
                  v1_6.FontFace = v1_4.FontFace
                end
              end
              v1_6.TextSize = 11
              v1_6.TextColor3 = Color3.fromRGB(150, 150, 150)
              v1_6.TextTransparency = 0.4
              v1_6.TextXAlignment = Enum.TextXAlignment.Left
              v1_6.TextYAlignment = Enum.TextYAlignment.Top
              v1_6.TextTruncate = Enum.TextTruncate.None
              v1_6.Text = "time: calculating..."
              v1_6.Parent = v1_1
            end
            v76_2 = v1_6
            return true
          end

          v78 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            v1_0, v1_1, v1_2, v1_3, v1_4, v1_5 = v73_2()
            if not v1_5 then
              v1_5 = "free"
            end
            v77_2()
            v1_5 = "paid"
            v1_2 = true
            if v75_2 and v75_2.Parent then
              do
                pcall(function()
                  if v1_5 == "paid" then
                    v75_2.TextColor3 = Color3.fromRGB(120, 235, 150)
                    v75_2.Text = "key type: paid"
                  elseif v1_5 == "giveaway" then
                    v75_2.TextColor3 = Color3.fromRGB(160, 200, 255)
                    v75_2.Text = "key type: giveaway"
                  else
                    v75_2.TextColor3 = Color3.fromRGB(175, 175, 175)
                    v75_2.Text = "key type: free"
                  end
                end)
              end
            end
            if v76_2 and v76_2.Parent then
              do
                pcall(function()
                  local v2_0, v2_1, v2_2
                  if v1_2 then
                    v76_2.TextColor3 = Color3.fromRGB(250, 90, 90)
                    v76_2.Text = "time: expired"
                  else
                    v76_2.TextColor3 = Color3.fromRGB(155, 155, 155)
                    v2_0 = v76_2
                    v2_2 = tostring(v1_0)
                    v2_1 = "time: " .. v2_2
                    v2_0.Text = v2_1
                  end
                end)
              end
            end
          end
          do
            task.spawn(function()
              local v1_0, v1_1, v1_2, v1_3
              v1_0 = 1
              v1_1 = 40
              v1_2 = 1
              for v1_3 = v1_0, v1_1, v1_2 do
                if v77_2() then
                  break
                else
                  task.wait(0.2)
                end
              end
              v78()
              while true do
                v1_0 = task.wait(15)
                if not (v1_0) then break end
                v1_0 = pcall(v78)
                if not (not v1_0) then continue end
                break
              end
            end)
          end
          v79 = v51:TabGroup()
          v80 = {}
          v83 = {Name = "Information", Image = "rbxassetid://7733960981"}
          v80.Info = v79:Tab(v83)
          v81 = {}
          v82 = v80.Info
          v84 = {Side = "Left", Name = "Updates"}
          v81.InfoSection = v82:Section(v84)
          v82 = v80.Info
          v84 = {Side = "Right", Name = "Links"}
          v81.InfoSection2 = v82:Section(v84)
          v82 = v81.InfoSection
          v84 = {Text = "Last update: 27.09.2026"}
          v82:Header(v84)
          v82 = v81.InfoSection
          v84 = {Text = "Version: 0.8.3"}
          v82:Header(v84)
          v82 = v81.InfoSection2
          v84 = {Text = "Links"}
          v82:Header(v84)
          v82 = v81.InfoSection2
          v84 = {Name = "Discord Link"}
          v85 = function()
            setclipboard("https://discord.gg/67UTqK8su5")
          end
          v84.Callback = v85
          v82:Button(v84)
          v82 = game:GetService("Players")
          v83 = game:GetService("RunService")
          v84 = game:GetService("Lighting")
          v85 = function(a1_1, a1_2)
            local _ecells1 = {}
            _ecells1[5] = {nil}
            local v1_2, v1_3, v1_4, v1_7
            if not a1_1 then
              return
            end
            if a1_2 then
              if not _G.OriginalCollisionSettings then
                v1_2 = _G
                v1_3 = {}
                v1_2.OriginalCollisionSettings = v1_3
              end
              v1_2, v1_3, v1_4 = v0(pairs(a1_1:GetDescendants()))
              for _efor_v1, _efor_v2 in v1_2, v1_3, v1_4 do
                _ecells1[5][1] = _efor_v1
                local v1_6
                v1_6 = _efor_v2
                if v1_6:IsA("BasePart") and v1_6.CanCollide then
                  if not _G.OriginalCollisionSettings[v1_6] then
                    v1_7 = _G.OriginalCollisionSettings
                    v1_7[v1_6] = v1_6.CanCollide
                  end
                  do
                    task.spawn(function()
                      v1_6.CanCollide = false
                    end)
                  end
                end
              end
            else
              if _G.OriginalCollisionSettings then
                v1_2, v1_3, v1_4 = v0(pairs(_G.OriginalCollisionSettings))
                for _efor_v1, _efor_v2 in v1_2, v1_3, v1_4 do
                  _ecells1[5][1] = _efor_v1
                  local v1_6
                  v1_6 = _efor_v2
                  if _ecells1[5][1] and _ecells1[5][1]:IsA("BasePart") and _ecells1[5][1].Parent then
                    do
                      local _eup0 = _ecells1[5]
                      task.spawn(function()
                        _eup0[1].CanCollide = v1_6
                      end)
                    end
                  end
                  _ecells1[5] = {_ecells1[5][1]}
                end
                v1_2 = _G
                v1_3 = {}
                v1_2.OriginalCollisionSettings = v1_3
              end
            end
          end

          v86 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_12, v1_13, v1_14, v1_15
            local v1_16, v1_17
            v1_1 = v82.LocalPlayer
            if v1_1 then
              v1_2 = v1_1.Character
            else
              v1_2 = v1_1
            end
            if not v1_2 then
              return
            end
            v1_3 = v1_2:FindFirstChild("HumanoidRootPart")
            v1_4 = v1_2:FindFirstChildOfClass("Humanoid")
            if not v1_3 or not v1_4 then
              return
            end
            v1_5 = nil
            if typeof(a1_1) == "CFrame" then
              v1_5 = a1_1
            elseif typeof(a1_1) == "Vector3" then
              v1_5 = CFrame.new(a1_1)
            else
              return
            end
            v1_6 = v1_5.Position
            v85(v1_2, true)
            v1_7 = workspace.Gravity
            v1_8 = v1_4.WalkSpeed
            v1_9 = v1_4.PlatformStand
            v1_10 = workspace
            v1_10.Gravity = 0
            v1_4.WalkSpeed = 0
            v1_4.PlatformStand = true
            v1_3.Velocity = Vector3.new(0, 0, 0)
            v1_3.RotVelocity = Vector3.new(0, 0, 0)
            v1_10 = v1_3.Position
            v1_12 = Vector3.new
            v1_13 = v1_10.X
            v1_14 = v1_10.Y
            v1_14 = (v1_14 + 10000)
            v1_15 = v1_10.Z
            v1_12 = v1_12(v1_13, v1_14, v1_15)
            v1_3.CFrame = CFrame.new(v1_12)
            task.wait(0.1)
            v1_13 = Vector3.new
            v1_14 = v1_6.X
            v1_15 = v1_12.Y
            v1_16 = v1_6.Z
            v1_13 = v1_13(v1_14, v1_15, v1_16)
            v1_14 = (v1_13 - v1_12)
            v1_14 = v1_14.Magnitude
            v1_15 = 150
            while v1_15 < v1_14 do
              if not (v1_2) then break end
              v1_16 = v1_2.Parent
              if not (v1_16) then break end
              if not (v1_3) then break end
              if not v1_3.Parent then
                break
              else
                v1_16 = (v1_13 - v1_12)
                v1_16 = v1_16.Unit
                v1_17 = (v1_16 * v1_15)
                v1_12 = (v1_12 + v1_17)
                v1_3.CFrame = CFrame.new(v1_12)
                v1_3.Velocity = Vector3.new(0, 0, 0)
                v1_3.RotVelocity = Vector3.new(0, 0, 0)
                v1_17 = (v1_13 - v1_12)
                v1_14 = v1_17.Magnitude
                v83.Heartbeat:Wait()
              end
            end
            v1_3.CFrame = CFrame.new(v1_13)
            task.wait(0.05)
            v1_3.CFrame = v1_5
            do
              task.delay(0.2, function()
                do
                  pcall(function()
                    local v3_0
                    v3_0 = workspace
                    v3_0.Gravity = v1_7
                    if v1_4 and v1_4.Parent then
                      v1_4.WalkSpeed = v1_8
                      v1_4.PlatformStand = v1_9
                    end
                    v85(v1_2, false)
                  end)
                end
              end)
            end
          end
          v88 = v86
          v91 = {Name = "Teleport", Image = "rbxassetid://6035190846"}
          v89 = v79:Tab(v91)
          v92 = {Side = "Left", Name = "Points of Interest"}
          v90 = v89:Section(v92)
          v93 = {Text = "Points of Interest"}
          v90:Header(v93)
          v91 = function(a1_1, a1_2)
            local v1_2, v1_4, v1_5
            v1_2 = v90
            v1_4 = {Name = a1_1}
            v1_5 = function()
              do
                task.spawn(function()
                  local _cf3
                  local v3_0
                  v3_0 = typeof(a1_2)
                  _cf3 = true
                  repeat
                    if not (v3_0 == "CFrame") then _cf3 = false; break end
                    v3_0 = a1_2.Position
                    if (not v3_0) then _cf3 = false end
                  until true
                  if not _cf3 then
                    v3_0 = a1_2
                  end
                  v88(v3_0)
                end)
              end
            end
            v1_4.Callback = v1_5
            v1_2:Button(v1_4)
          end
          v92 = {}
          v93 = {
            name = "Spawn",
            pos = CFrame.new(975.562927, 4.6729641, -419.167023),
          }
          v94 = {
            name = "Oil Rig",
            pos = CFrame.new(-60.7655449, 78.2429886, -1342.72253),
          }
          v95 = {
            name = "Port",
            pos = CFrame.new(-357.536133, 3.35004902, -435.587311),
          }
          v96 = {
            name = "Prosecutor's Office",
            pos = CFrame.new(2622.43433, 4.48919296, -1043.12915),
          }
          v97 = {
            name = "Storm Base",
            pos = CFrame.new(417.74646, 13.2848835, 1041.27344),
          }
          v98 = {name = "Castle", pos = CFrame.new(717.227051, 37, 884.159424)}
          v99 = {
            name = "Miller",
            pos = CFrame.new(1426.5686, 3.05000019, -29.6930809),
          }
          v100 = {
            name = "Police Post",
            pos = CFrame.new(1889.70764, 3.0500021, -35.8011742),
          }
          v101 = {
            name = "Gas Station",
            pos = CFrame.new(1645.14392, 4.98137569, 180.419907),
          }
          v102 = {
            name = "FSB Post",
            pos = CFrame.new(2190.22168, 1, -629.875671),
          }
          v103 = {
            name = "Checkpoint-1",
            pos = CFrame.new(365.4758, 2.98437548, 12.7383404),
          }
          v104 = {
            name = "Checkpoint-2",
            pos = CFrame.new(1073.22119, 27.9649715, -44.5014572),
          }
          v105 = {
            name = "Village",
            pos = CFrame.new(2064.0835, 2.48919582, -550.566711),
          }
          v106 = {name = "Parade Ground", pos = CFrame.new(33.97, 3.1, -13.47)}
          v107 = {name = "Airborne", pos = CFrame.new(214.97, 2.97, -79.29)}
          v108 = {
            name = "Military Unit Headquarters",
            pos = CFrame.new(-365.19, 3.07, 67.88),
          }
          v109 = {
            name = "Military Police",
            pos = CFrame.new(-397.53, 3.07, 334.06),
          }
          v110 = {name = "Canteen", pos = CFrame.new(86.89, 4.24, 235.58)}
          v111 = {
            name = "Smugglers Base",
            pos = CFrame.new(818.800476, 14.4767675, -930.084534),
          }
          v112 = {
            name = "Mercenaries Base",
            pos = CFrame.new(1657.96558, 2.98437548, 773.985962),
          }
          v113 = {
            name = "Broker Base",
            pos = CFrame.new(1663.45361, 25, -2009.21594),
          }
          v114 = {
            name = "Tunnel",
            pos = CFrame.new(2660.55005, 3.0499897, 27.8213348),
          }
          v92[1] = v93
          v92[2] = v94
          v92[3] = v95
          v92[4] = v96
          v92[5] = v97
          v92[6] = v98
          v92[7] = v99
          v92[8] = v100
          v92[9] = v101
          v92[10] = v102
          v92[11] = v103
          v92[12] = v104
          v92[13] = v105
          v92[14] = v106
          v92[15] = v107
          v92[16] = v108
          v92[17] = v109
          v92[18] = v110
          v92[19] = v111
          v92[20] = v112
          v92[21] = v113
          v92[22] = v114
          v93, v94, v95 = v0(ipairs(v92))
          for _efor_v96, _efor_v97 in v93, v94, v95 do
            v96 = _efor_v96
            v97 = _efor_v97
            v99 = v97.name
            v100 = v97.pos
            v91(v99, v100)
          end
          v93 = game:GetService("Workspace")

          v94 = function(a1_1)
            local v1_1, v1_2
            if not a1_1 then
              return nil
            end
            v1_1 = a1_1:FindFirstChild("Scriptable")
            if v1_1 then
              v1_2 = v1_1:FindFirstChild("Gifts")
            else
              v1_2 = v1_1
            end
            if v1_2 then
              return v1_2
            end
            v1_2 = a1_1:FindFirstChild("Gifts")
            if v1_2 then
              return v1_2
            end
            return nil
          end
          v97 = {Name = "PvP", Image = "rbxassetid://4483345998"}
          v95 = v79:Tab(v97)
          v96 = v82.LocalPlayer
          v97 = workspace.CurrentCamera
          v98 = game:GetService("Workspace")
          v99 = game:GetService("UserInputService")
          v100 = v99
          v101 = function(a1_1)
            local v1_1, v1_2, v1_4
            if not a1_1 then
              return nil
            end
            if a1_1.Character and a1_1.Character.Parent then
              return a1_1.Character
            end
            v1_1 = v98:FindFirstChild("Player")
            if not v1_1 then
              v1_1 = v98:FindFirstChild("Players")
              if not v1_1 then
                v1_1 = v98:FindFirstChild("Characters")
              end
            end
            if v1_1 then
              v1_4 = a1_1.Name
              v1_2 = v1_1:FindFirstChild(v1_4)
              if v1_2 and v1_2:IsA("Model") then
                return v1_2
              end
            end
            v1_2 = v98
            v1_4 = a1_1.Name
            v1_2 = v1_2:FindFirstChild(v1_4)
            if v1_2 and v1_2:IsA("Model") then
              return v1_2
            end
            return nil
          end

          v102 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            v1_0 = workspace
            v1_2 = v96.Name
            v1_0 = v1_0:FindFirstChild(v1_2)
            if not v1_0 then
              v1_0 = v96.Character
            end
            if not v1_0 then
              return
            end
            v1_1, v1_2, v1_3 = v0(ipairs(v1_0:GetChildren()))
            for v1_4, v1_5 in v1_1, v1_2, v1_3 do
              if v1_5:IsA("Tool") then
                v1_6 = v1_5:FindFirstChild("GunScript_Local")
                if v1_6 or (v1_5:FindFirstChild("Setting")) then
                  return v1_5
                end
              end
            end
            v1_1, v1_2, v1_3 = v0(ipairs(v1_0:GetDescendants()))
            for v1_4, v1_5 in v1_1, v1_2, v1_3 do
              if v1_5:IsA("LocalScript") and v1_5.Name == "GunScript_Local" then
                v1_6 = v1_5
                while v1_6 do
                  v1_7 = v1_6:IsA("Tool")
                  if not (not v1_7) then break end
                  v1_6 = v1_6.Parent
                end
                return v1_6
              end
            end
          end

          v103 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4
            if not a1_1 then
              return false
            end
            v1_1 = v96.Character
            if v1_1 then
              v1_2 = a1_1.Parent
              if v1_2 == v1_1 or (a1_1:IsDescendantOf(v1_1)) then
                return true
              end
            end
            if v96.Backpack then
              v1_2 = a1_1.Parent
              v1_3 = v96.Backpack
              _cf1 = true
              repeat
                if (v1_2 == v1_3) then _cf1 = false; break end
                v1_4 = v96.Backpack
                if (a1_1:IsDescendantOf(v1_4)) then _cf1 = false end
              until true
              if not _cf1 then
                return true
              end
            end
            return false
          end

          v104 = function(a1_1)
            local v1_1, v1_2, v1_3
            if not a1_1 then
              a1_1 = v102()
            end
            if not a1_1 then
              return
            end
            v1_1 = a1_1:FindFirstChild("GunScript_Local")
            if not v1_1 then
              v1_1 = a1_1:FindFirstChildOfClass("LocalScript")
            end
            if not v1_1 or not getsenv then
              return
            end
            v1_2, v1_3 = pcall(getsenv, v1_1)
            if v1_2 and type(v1_3) == "table" then
              return v1_3
            end
          end
          v105 = {}
          v106 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            if not a1_2 or not a1_1 then
              return nil
            end
            if not v105[a1_2] then
              v1_2 = v105
              v1_3 = {}
              v1_2[a1_2] = v1_3
              v1_2, v1_3, v1_4 = v0(pairs(a1_1))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                v1_7 = v105[a1_2]
                v1_7[v1_5] = v1_6
              end
            end
            return v105[a1_2]
          end
          v107 = {
            RapidFire = v55("Pvp_RapidFire_Enabled", false),
            RF_ms = v55("Pvp_RapidFire_Rate", 5),
            BottomlessMag = true,
            AutoReload = true,
            FastReload = false,
            MultiShot = v55("Pvp_MultiShot_Enabled", false),
          }
          v109 = math.clamp
          v110 = v55("Pvp_MultiShot_Count", 5)
          v107.MultiCount = v109(v110, 1, 100)
          v107.InfiniteMag = v55("Pvp_InfAmmo_Enabled", false)
          v107.MagOverride = v55("Pvp_InfAmmo_Mag", 999)
          v108 = {
            NoRecoil = v55("Pvp_GH_NoRecoil", false),
            NoSway = v55("Pvp_GH_NoSway", false),
            NoSpread = v55("Pvp_GH_NoSpread", false),
          }
          v109 = {
            Enabled = v55("Pvp_BT_Enabled", false),
            InstantHit = v55("Pvp_BT_InstantHit", false),
            ZeroGravity = v55("Pvp_BT_ZeroGravity", false),
            ExplosiveBullets = v55("Pvp_BT_Explosive", false),
            ExplosionRadius = 15,
          }
          v110 = _G
          v111 = "RFCore"
          v112 = _G.RFCore
          if not v112 then
            v112 = {}
          end
          v110[v111] = v112
          v110 = _G.RFCore
          v111 = "Services"
          v112 = v110.Services
          if not v112 then
            v112 = {
              Players = v82,
              ReplicatedStorage = game:GetService("ReplicatedStorage"),
              RunService = v83,
              Camera = v97,
            }
          end
          v110[v111] = v112
          v111 = "Shared"
          v112 = v110.Shared
          if not v112 then
            v112 = {currentTarget = nil}
          end
          v110[v111] = v112
          v111 = "_dirProviders"
          v112 = v110._dirProviders
          if not v112 then
            v112 = {}
          end
          v110[v111] = v112
          v111 = "_projectileMutators"
          v112 = v110._projectileMutators
          if not v112 then
            v112 = {}
          end
          v110[v111] = v112
          v111 = "_postFire"
          v112 = v110._postFire
          if not v112 then
            v112 = {}
          end
          v110[v111] = v112
          v111 = "AddDirProvider"
          v112 = function(a1_1)
            table.insert(v110._dirProviders, a1_1)
            return a1_1
          end
          v110[v111] = v112
          v111 = "AddProjectileMutator"
          v112 = function(a1_1)
            table.insert(v110._projectileMutators, a1_1)
            return a1_1
          end
          v110[v111] = v112
          v111 = "AddPostFire"
          v112 = function(a1_1)
            table.insert(v110._postFire, a1_1)
            return a1_1
          end
          v110[v111] = v112
          v111 = "GetMuzzlePos"
          v112 = function(a1_1, a1_2)
            local v1_2
            if a1_2 and a1_2:IsA("Attachment") then
              return a1_2.WorldPosition
            end
            if a1_1 then
              v1_2 = a1_1:FindFirstChild("GunFirePoint")
              if v1_2 and v1_2:IsA("Attachment") then
                return v1_2.WorldPosition
              end
              if a1_1:IsA("BasePart") then
                return a1_1.Position
              end
            end
            return nil
          end
          v110[v111] = v112
          v111 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            if type(a1_1) ~= "table" then
              return a1_1
            end
            v1_1 = {}
            v1_2, v1_3, v1_4 = v0(pairs(a1_1))
            for v1_5, v1_6 in v1_2, v1_3, v1_4 do
              v1_7 = type(v1_6)
              _cf1 = true
              repeat
                if not (v1_7 == "table") then _cf1 = false; break end
                v1_7 = v111(v1_6)
                if (not v1_7) then _cf1 = false end
              until true
              if not _cf1 then
                v1_7 = v1_6
              end
              v1_1[v1_5] = v1_7
            end
            return v1_1
          end

          v112 = function()
            do
              pcall(function()
                local _ecells2 = {}
                _ecells2[4] = {}
                _ecells2[5] = {}
                _ecells2[6] = {}
                local v2_0, v2_1, v2_2, v2_3, v2_7
                v2_0 = game:GetService("ReplicatedStorage"):WaitForChild("Modules", 5)
                if not v2_0 then
                  return
                end
                v2_1 = v2_0:FindFirstChild("WeaponRecoil")
                if v2_1 then
                  v2_2, v2_3 = pcall(require, v2_1)
                  if v2_2 and type(v2_3) == "table" and not v2_3.__hooked then
                    v2_3.__hooked = true
                    _ecells2[4][1] = v2_3.shoot
                    _ecells2[5][1] = v2_3.update
                    _ecells2[6][1] = v2_3.roll
                    v2_7 = (function(_eup1)
                      return function(a3_1, ...)
                        if v108.NoRecoil then
                          return
                        end
                        return _eup1[1](a3_1, ...)
                      end
                    end)(_ecells2[4])
                    v2_3.shoot = v2_7
                    v2_7 = (function(_eup1)
                      return function(a3_1, a3_2, ...)
                        if v108.NoRecoil then
                          pcall(function()
                            local v4_0
                            if a3_1.climb then
                              v4_0 = a3_1.climb
                              v4_0.t = Vector3.zero
                              v4_0 = a3_1.climb
                              v4_0.x = Vector3.zero
                              v4_0 = a3_1.climb
                              v4_0.v = Vector3.zero
                            end
                            if a3_1.punch then
                              v4_0 = a3_1.punch
                              v4_0.t = Vector3.zero
                              v4_0 = a3_1.punch
                              v4_0.x = Vector3.zero
                              v4_0 = a3_1.punch
                              v4_0.v = Vector3.zero
                            end
                            if a3_1.shake then
                              v4_0 = a3_1.shake
                              v4_0.t = Vector3.zero
                              v4_0 = a3_1.shake
                              v4_0.x = Vector3.zero
                              v4_0 = a3_1.shake
                              v4_0.v = Vector3.zero
                            end
                            a3_1.out = Vector3.zero
                            a3_1.shots = 0
                          end)
                          return Vector3.zero
                        end
                        return _eup1[1](a3_1, a3_2, ...)
                      end
                    end)(_ecells2[5])
                    v2_3.update = v2_7
                    v2_7 = (function(_eup1)
                      return function(a3_1, ...)
                        if v108.NoRecoil then
                          return 0
                        end
                        return _eup1[1](a3_1, ...)
                      end
                    end)(_ecells2[6])
                    v2_3.roll = v2_7
                    _ecells2[4] = {_ecells2[4][1]}
                    _ecells2[5] = {_ecells2[5][1]}
                    _ecells2[6] = {_ecells2[6][1]}
                  end
                end
                v2_2 = v2_0:FindFirstChild("CameraLayers")
                if v2_2 then
                  v2_3, _ecells2[4][1] = pcall(require, v2_2)
                  if v2_3 and type(_ecells2[4][1]) == "table" and _ecells2[4][1].add and not _ecells2[4][1].__hooked then
                    _ecells2[4][1].__hooked = true
                    _ecells2[5][1] = _ecells2[4][1].add
                    _ecells2[6][1] = (function(_eup1)
                      return function(a3_1, a3_2, a3_3, ...)
                        if v108.NoRecoil and type(a3_1) == "string" and a3_1:find("GunRecoil_") then
                          return
                        end
                        return _eup1[1](a3_1, a3_2, a3_3, ...)
                      end
                    end)(_ecells2[5])
                    _ecells2[4][1].add = _ecells2[6][1]
                    _ecells2[5] = {_ecells2[5][1]}
                  end
                end
              end)
            end
          end
          pcall(v112)
          v113 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            if v110.__hooked then
              return
            end
            v1_0 = game:GetService("ReplicatedStorage"):WaitForChild("Modules", 5)
            if not v1_0 then
              return
            end
            v1_1 = v1_0:FindFirstChild("ProjectileHandler")
            if not v1_1 then
              v1_1 = v1_0:WaitForChild("ProjectileHandler", 3)
            end
            if not v1_1 then
              return
            end
            v1_2, v1_3 = pcall(require, v1_1)
            if not v1_2 or (type(v1_3) ~= "table") then
              return
            end
            v110.PH = v1_3
            v1_4 = v1_3.SimulateProjectile
            if not v1_4 then
              v1_4 = v1_3.simulateProjectile
            end
            if type(v1_4) ~= "function" then
              return
            end

            v1_5 = function(a2_1, a2_2, a2_3, a2_4, a2_5, ...)
              local _cf2
              local v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12, v2_13, v2_14, v2_15, v2_16, v2_17
              local v2_18, v2_19, v2_20, v2_21, v2_22, v2_23, v2_24, v2_25
              local v2_27
              if not v103(a2_2) then
                return v1_4(a2_1, a2_2, a2_3, a2_4, a2_5, ...)
              end
              if a2_2 and a2_2:IsA("Instance") then
                do
                  pcall(function()
                    if v107.RapidFire then
                      a2_2:SetAttribute("fr", 0.0001)
                      a2_2:SetAttribute("LastShot", 0)
                    end
                  end)
                end
              end
              v2_6 = a2_4
              v2_7, v2_8, v2_9 = v0(ipairs(v110._dirProviders))
              for v2_10, v2_11 in v2_7, v2_8, v2_9 do
                v2_16 = v2_6
                v2_12, v2_13 = pcall(v2_11, a2_2, a2_3, v2_16, a2_5)
                if v2_12 and v2_13 ~= nil then
                  v2_6 = v2_13
                end
              end
              v2_7 = math.clamp
              v2_8 = v107.MultiCount
              if not v2_8 then
                v2_8 = 5
              end
              v2_10 = 100
              v2_7 = v2_7(v2_8, 1, v2_10)
              v2_8 = v110.KillAllConfig
              v2_9 = v110.KillAllState
              if v2_8 then
                v2_10 = v2_8.Loop
                if not v2_10 then
                  v2_10 = v2_8.AttackOnShoot
                  if not v2_10 then
                    if v2_9 then
                      v2_10 = v2_9.Running
                    else
                      v2_10 = v2_9
                    end
                  end
                end
              else
                v2_10 = v2_8
              end
              if not v2_10 and v107.MultiShot and typeof(v2_6) == "table" then
                v2_11 = #v2_6
                if 0 < v2_11 then
                  v2_11 = #v2_6
                  if v2_11 ~= v2_7 then
                    v2_11 = v2_6[1]
                    v2_12 = {}
                    v2_13 = 1
                    v2_14 = v2_7
                    v2_15 = 1
                    for v2_16 = v2_13, v2_14, v2_15 do
                      v2_17 = v108.NoSpread
                      if v2_17 then
                        v2_17 = table.insert
                        v2_17(v2_12, v2_11)
                      else
                        _cf2 = true
                        repeat
                          if (v2_16 ~= 1) then _cf2 = false; break end
                          v2_17 = Vector3.zero
                          if (not v2_17) then _cf2 = false end
                        until true
                        if not _cf2 then
                          v2_17 = Vector3.new
                          v2_18 = math.random()
                          v2_18 = (v2_18 - 0.5)
                          v2_18 = (v2_18 * 0.03)
                          v2_19 = math.random()
                          v2_19 = (v2_19 - 0.5)
                          v2_19 = (v2_19 * 0.03)
                          v2_20 = math.random()
                          v2_20 = (v2_20 - 0.5)
                          v2_20 = (v2_20 * 0.03)
                          v2_17 = v2_17(v2_18, v2_19, v2_20)
                        end
                        v2_18 = table.insert
                        v2_20 = (v2_11 + v2_17)
                        v2_20 = v2_20.Unit
                        v2_18(v2_12, v2_20)
                      end
                    end
                    v2_6 = v2_12
                  end
                end
              end
              v2_11 = select("#", ...)
              v2_12 = {(...)}
              v2_13 = v2_12[1]
              v2_14 = v2_12[2]
              v2_15 = v2_12[3]
              v2_16 = v2_12[4]
              v2_17 = v2_12[5]
              v2_18 = v2_12[6]
              v2_19 = v2_12[7]
              v2_20 = v107.MultiShot
              _cf2 = true
              repeat
                if not (not v2_20) then _cf2 = false; break end
                v2_20 = v107.RapidFire
                if not (not v2_20) then _cf2 = false; break end
                if (v2_10) then _cf2 = false end
              until true
              if not _cf2 then
                if type(v2_15) == "table" then
                  v2_15[1] = false
                end
                if type(v2_16) == "table" then
                  v2_20 = v109.Enabled
                  if not v2_20 or not v109.ExplosiveBullets then
                    v2_16[1] = false
                  end
                  v2_16[12] = false
                end
                if type(v2_18) == "table" then
                  v2_18[1] = false
                end
                if type(v2_17) == "table" then
                  v2_17[11] = false
                  v2_17[12] = false
                end
              end
              if v2_10 and v2_8 and v2_8.NoEffects ~= false then
                if type(v2_13) == "table" then
                  v2_13[1] = false
                  v2_20 = {}
                  v2_13[2] = v2_20
                  v2_13[5] = 0
                  v2_13[6] = nil
                  v2_13[7] = nil
                end
                if type(v2_14) == "table" then
                  v2_14[1] = false
                  v2_20 = {}
                  v2_14[2] = v2_20
                  v2_14[5] = 0
                  v2_14[6] = nil
                end
                if type(v2_15) == "table" then
                  v2_15[1] = false
                end
                if type(v2_16) == "table" then
                  v2_16[1] = false
                  v2_16[3] = false
                  v2_20 = {}
                  v2_16[4] = v2_20
                  v2_16[7] = 0
                  v2_16[9] = nil
                  v2_16[10] = false
                  v2_16[12] = false
                end
                if type(v2_17) == "table" then
                  v2_17[2] = 0
                  v2_17[3] = 0
                  v2_17[4] = 0
                  v2_17[5] = 50000
                  v2_17[6] = 20000
                  v2_17[7] = 0
                  v2_17[8] = 0
                  v2_17[9] = 0
                  v2_17[10] = false
                  v2_17[11] = false
                  v2_17[12] = false
                end
                if type(v2_18) == "table" then
                  v2_18[1] = false
                  v2_18[6] = 0
                end
                if type(v2_19) == "table" and type(v2_19[4]) == "table" then
                  v2_20 = v2_19[4]
                  v2_20[1] = false
                  v2_20 = v2_19[4]
                  v2_21 = {}
                  v2_20[2] = v2_21
                  v2_20 = v2_19[4]
                  v2_20[5] = 0
                  v2_20 = v2_19[4]
                  v2_20[6] = nil
                end
                pcall(function()
                  local v3_0, v3_1, v3_2, v3_3, v3_4, v3_5
                  v3_0 = a2_3
                  if not v3_0 then
                    v3_0 = a2_2
                    if v3_0 then
                      v3_0 = a2_2:FindFirstChild("Handle")
                    end
                  end
                  if v3_0 and v3_0:FindFirstChild("FireSounds") then
                    v3_1, v3_2, v3_3 = v0(ipairs(v3_0.FireSounds:GetChildren()))
                    for v3_4, v3_5 in v3_1, v3_2, v3_3 do
                      if v3_5:IsA("Sound") then
                        v3_5.Volume = 0
                      end
                    end
                  end
                  v3_1 = a2_2
                  if v3_1 then
                    v3_1 = a2_2:FindFirstChild("Setting")
                  end
                  if v3_1 and v3_1:IsA("ModuleScript") then
                    v3_2 = require(v3_1)
                    if type(v3_2) == "table" then
                      v3_2.MuzzleFlashEnabled = false
                      v3_2.MuzzleLightEnabled = false
                    end
                  end
                end)
              end
              if type(v2_17) == "table" then
                if v109.Enabled then
                  if v109.InstantHit then
                    v2_17[5] = 50000
                    v2_17[6] = 20000
                    v2_17[7] = 0
                  end
                  if v109.ZeroGravity then
                    v2_17[7] = 0
                  end
                end
                v2_20, v2_21, v2_22 = v0(ipairs(v110._projectileMutators))
                for v2_23, v2_24 in v2_20, v2_21, v2_22 do
                  v2_25 = pcall
                  v2_25(v2_24, a2_2, v2_17)
                end
              end
              v2_20 = {
                tool = a2_2,
                handle = a2_3,
                muzzle = a2_5,
                directions = v2_6,
                projectile = v2_17,
              }
              v2_21, v2_22, v2_23 = v0(ipairs(v110._postFire))
              for v2_24, v2_25 in v2_21, v2_22, v2_23 do
                pcall(v2_25, v2_20)
              end
              v2_21 = v1_4
              v2_23 = a2_2
              v2_24 = a2_3
              v2_27 = table.unpack
              return v2_21(a2_1, v2_23, v2_24, v2_6, a2_5, v2_27(v2_12, 1, v2_11))
            end
            if v1_3.SimulateProjectile then
              v1_3.SimulateProjectile = v1_5
            else
              v1_3.simulateProjectile = v1_5
            end
            v110.__hooked = true
          end
          pcall(v113)
          v114 = function()
          end
          v115 = {}
          v116 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5
            if not a1_1 or (not a1_1:IsA("Tool")) then
              return false
            end
            v1_1 = a1_1:FindFirstChild("GunScript_Local")
            _cf1 = true
            repeat
              if not (not v1_1) then _cf1 = false; break end
              v1_1 = a1_1:FindFirstChild("Setting")
              if not (not v1_1) then _cf1 = false; break end
              if (a1_1:FindFirstChild("GunGUI")) then _cf1 = false end
            until true
            if not _cf1 then
              return true
            end
            v1_1, v1_2, v1_3 = v0(ipairs(a1_1:GetChildren()))
            for v1_4, v1_5 in v1_1, v1_2, v1_3 do
              if v1_5:IsA("ModuleScript") and v1_5.Name:lower():find("setting") then
                return true
              end
            end
            return false
          end

          v117 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
            v1_1 = v116
            v1_2 = a1_1
            if not v1_1(v1_2) then
              return
            end
            v113()
            v112()
            if v107.RapidFire then
              v1_1 = pcall

              v1_2 = function()
                a1_1:SetAttribute("fr", 0.0001)
                a1_1:SetAttribute("LastShot", 0)
              end
              v1_1(v1_2)
            end
            v1_1 = a1_1:FindFirstChild("GunScript_Local")
            if not v1_1 then
              v1_1 = a1_1:FindFirstChildOfClass("LocalScript")
            end
            if v1_1 then
              v1_2 = getsenv
              if v1_2 then
                v1_2 = getsenv(v1_1)
              end
            else
              v1_2 = v1_1
            end
            if v1_2 then
              if v108.NoRecoil then
                if v1_2.RecoilCamera then
                  v1_4 = v114
                  if v1_2.RecoilCamera ~= v1_4 then
                    v1_2.RecoilCamera = v114
                  end
                end
                v1_3 = _G
                v1_3.viewmodelRecoil = v114
                if rawget(v1_2, "u27") then
                  v1_3 = type
                  v1_4 = v1_2.u27
                  if v1_3(v1_4) == "table" then
                    do
                      pcall(function()
                        local v2_0, v2_1
                        v2_0 = v1_2.u27
                        v2_0.scale = 0
                        v2_0 = v1_2.u27
                        v2_0.shoot = v114
                        v2_0 = v1_2.u27

                        v2_1 = function()
                          return Vector3.zero
                        end
                        v2_0.update = v2_1
                      end)
                    end
                  end
                end
                if rawget(v1_2, "u26") then
                  v1_3 = type
                  v1_4 = v1_2.u26
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.u26
                      v2_0.s = 0
                      v2_0 = v1_2.u26
                      v2_0.d = 1000000000
                      v2_0 = v1_2.u26
                      v2_0.t = Vector3.zero
                    end)
                  end
                end
                if rawget(v1_2, "u30") then
                  v1_3 = type
                  v1_4 = v1_2.u30
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.u30
                      v2_0.s = 0
                      v2_0 = v1_2.u30
                      v2_0.d = 1000000000
                    end)
                  end
                end
                if rawget(v1_2, "u31") then
                  v1_3 = type
                  v1_4 = v1_2.u31
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.u31
                      v2_0.s = 0
                      v2_0 = v1_2.u31
                      v2_0.d = 1000000000
                    end)
                  end
                end
                if rawget(v1_2, "v_u_66") then
                  v1_3 = type
                  v1_4 = v1_2.v_u_66
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.v_u_66
                      v2_0.s = 0
                      v2_0 = v1_2.v_u_66
                      v2_0.d = 1000000000
                    end)
                  end
                end
                if rawget(v1_2, "v_u_65") then
                  v1_3 = type
                  v1_4 = v1_2.v_u_65
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.v_u_65
                      v2_0.s = 0
                      v2_0 = v1_2.v_u_65
                      v2_0.d = 1000000000
                      if v1_2.v_u_65.t then
                        v2_0 = v1_2.v_u_65
                        v2_0.t = Vector3.zero
                      end
                    end)
                  end
                end
                if rawget(v1_2, "u51") then
                  v1_3 = type
                  v1_4 = v1_2.u51
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.u51
                      v2_0.s = 0
                      v2_0 = v1_2.u51
                      v2_0.d = 1000000000
                      if v1_2.u51.t then
                        v2_0 = v1_2.u51
                        v2_0.t = Vector3.zero
                      end
                    end)
                  end
                end
              end
              if v108.NoSway then
                if rawget(v1_2, "u25") then
                  v1_3 = type
                  v1_4 = v1_2.u25
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.u25
                      v2_0.s = 0
                      v2_0 = v1_2.u25
                      v2_0.d = 1000000000
                    end)
                  end
                end
                if rawget(v1_2, "v_u_64") then
                  v1_3 = type
                  v1_4 = v1_2.v_u_64
                  if v1_3(v1_4) == "table" then
                    pcall(function()
                      local v2_0
                      v2_0 = v1_2.v_u_64
                      v2_0.s = 0
                      v2_0 = v1_2.v_u_64
                      v2_0.d = 1000000000
                    end)
                  end
                end
              end
              if v107.InfiniteMag then
                v1_3 = type
                v1_4 = v1_2.UpdateGUI
                if v1_3(v1_4) == "function" then
                  v1_3 = pcall
                  v1_4 = debug.getupvalues
                  v1_5 = v1_2.UpdateGUI
                  v1_3, v1_4 = v1_3(v1_4, v1_5)
                  if v1_3 and type(v1_4) == "table" then
                    v1_5 = v107.MagOverride
                    if not v1_5 then
                      v1_5 = 999
                    end
                    v1_6 = 1
                    v1_7 = #v1_4
                    v1_8 = 1
                    for v1_9 = v1_6, v1_7, v1_8 do
                      if type(v1_4[v1_9]) == "number" and 2 <= v1_9 and v1_9 <= 4 then
                        v1_10 = pcall
                        v1_11 = debug.setupvalue
                        v1_12 = v1_2.UpdateGUI
                        v1_10(v1_11, v1_12, v1_9, v1_5)
                      end
                    end
                    pcall(v1_2.UpdateGUI)
                  end
                end
              end
              v1_3 = v107.RapidFire
              if (v1_3 or v107.AutoReload) and not v107.InfiniteMag then
                v1_3 = type
                v1_4 = v1_2.Reload
                if v1_3(v1_4) == "function" then
                  v1_3 = type
                  v1_4 = v1_2.UpdateGUI
                  if v1_3(v1_4) == "function" then
                    v1_3 = pcall
                    v1_4 = debug.getupvalues
                    v1_5 = v1_2.UpdateGUI
                    v1_3, v1_4 = v1_3(v1_4, v1_5)
                    if v1_3 and type(v1_4) == "table" then
                      v1_5 = v1_4[3]
                      if not v1_5 then
                        v1_5 = v1_4[2]
                      end
                      if type(v1_5) == "number" and v1_5 <= 0 then
                        v1_6 = pcall
                        v1_7 = debug.getupvalues
                        v1_8 = v1_2.Reload
                        v1_6, v1_7 = v1_6(v1_7, v1_8)
                        if v1_6 and type(v1_7) == "table" and not v1_7[4] then
                          v1_8 = v1_7[8]
                          _cf1 = true
                          repeat
                            if not (v1_8) then _cf1 = false; break end
                            v1_8 = v1_7[8]
                            if (0 >= v1_8) then _cf1 = false end
                          until true
                          if not _cf1 and v1_7[2] then
                            v1_8 = v1_7[2]
                            if 0 < v1_8 then
                            end
                          end
                          task.spawn(v1_2.Reload)
                        end
                      end
                    end
                  end
                end
              end
            end
            if debug and debug.getupvalues and debug.setupvalue then
              v1_3 = function(a2_1)
                local _cf2
                local v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12
                local v2_13, v2_14
                if a2_1 then
                  if type(a2_1) ~= "function" then
                    _cf2 = true
                  else
                    _cf2 = false
                  end
                else
                  _cf2 = true
                end
                if _cf2 then
                  return
                end
                v2_1, v2_2 = pcall(debug.getupvalues, a2_1)
                if v2_1 then
                  if type(v2_2) == "table" then
                    v2_3 = #v2_2
                    if v2_3 < 15 then
                      _cf2 = true
                    else
                      _cf2 = false
                    end
                  else
                    _cf2 = true
                  end
                else
                  _cf2 = true
                end
                if _cf2 then
                  return
                end
                v2_3 = nil
                v2_4 = nil
                v2_5 = nil
                v2_6 = nil
                v2_7 = nil
                v2_8, v2_9, v2_10 = v0(ipairs(v2_2))
                for v2_11, v2_12 in v2_8, v2_9, v2_10 do
                  if type(v2_12) == "table" then
                    if v2_12.FireRate == nil then
                      if v2_12.BulletSpeed ~= nil then
                        _cf2 = true
                      else
                        _cf2 = false
                      end
                    else
                      _cf2 = true
                    end
                    if _cf2 then
                      v2_3 = v2_12
                      break
                    end
                  end
                end
                if not v2_3 then
                  return
                end
                v2_8, v2_9, v2_10 = v0(ipairs(v2_2))
                for v2_11, v2_12 in v2_8, v2_9, v2_10 do
                  if type(v2_12) == "number" and v2_3 then
                    v2_13 = math.abs
                    v2_14 = v2_3.FireRate
                    if not v2_14 then
                      v2_14 = 0
                    end
                    if v2_13((v2_12 - v2_14)) < 0.0001 then
                      v2_4 = v2_11
                      break
                    end
                  end
                end
                if not v2_4 then
                  if type(v2_2[37]) == "number" then
                    if type(v2_2[38]) == "boolean" then
                      v2_4 = 37
                      v2_5 = 38
                      _cf2 = false
                    else
                      _cf2 = true
                    end
                  else
                    _cf2 = true
                  end
                  if _cf2 and type(v2_2[35]) == "number" and type(v2_2[36]) == "boolean" then
                    v2_4 = 35
                    v2_5 = 36
                  end
                else
                  v2_8 = type
                  v2_9 = (v2_4 + 1)
                  if v2_8(v2_2[v2_9]) == "boolean" then
                    v2_5 = (v2_4 + 1)
                  end
                end
                v2_8, v2_9, v2_10 = v0(ipairs(v2_2))
                for v2_11, v2_12 in v2_8, v2_9, v2_10 do
                  if type(v2_12) == "number" then
                    if v2_11 == 10 then
                      v2_6 = v2_11
                    end
                    if v2_11 ~= 30 then
                      if v2_11 == 32 then
                        _cf2 = true
                      else
                        _cf2 = false
                      end
                    else
                      _cf2 = true
                    end
                    if _cf2 then
                      v2_7 = v2_11
                    end
                  end
                end
                if v2_4 and v2_5 then
                  if not v115[a2_1] then
                    v2_8 = v115
                    v2_9 = {fireRate = v2_2[v2_4], auto = v2_2[v2_5]}
                    v2_8[a2_1] = v2_9
                  end
                  v2_8 = v107.MagOverride
                  if not v2_8 then
                    v2_8 = 999
                  end
                  if v107.RapidFire then
                    v2_9 = math.max
                    v2_10 = 0.001
                    v2_11 = v107.RF_ms
                    if not v2_11 then
                      v2_11 = 5
                    end
                    v2_11 = (v2_11 / 1000)
                    v2_9 = v2_9(v2_10, v2_11)
                    if v2_2[v2_4] ~= v2_9 then
                      pcall(debug.setupvalue, a2_1, v2_4, v2_9)
                    end
                    if v2_2[v2_5] ~= true then
                      pcall(debug.setupvalue, a2_1, v2_5, true)
                    end
                  else
                    v2_9 = v115[a2_1]
                    if v2_9 then
                      if v2_9.fireRate then
                        v2_10 = v2_2[v2_4]
                        v2_11 = v2_9.fireRate
                        if v2_10 ~= v2_11 then
                          v2_10 = pcall
                          v2_11 = debug.setupvalue
                          v2_14 = v2_9.fireRate
                          v2_10(v2_11, a2_1, v2_4, v2_14)
                        end
                      end
                      if v2_9.auto ~= nil then
                        v2_10 = v2_2[v2_5]
                        v2_11 = v2_9.auto
                        if v2_10 ~= v2_11 then
                          v2_10 = pcall
                          v2_11 = debug.setupvalue
                          v2_14 = v2_9.auto
                          v2_10(v2_11, a2_1, v2_5, v2_14)
                        end
                      end
                    end
                  end
                  if v107.InfiniteMag then
                    if v2_6 and v2_2[v2_6] ~= v2_8 then
                      pcall(debug.setupvalue, a2_1, v2_6, v2_8)
                    end
                    if v2_7 and v2_2[v2_7] ~= v2_8 then
                      pcall(debug.setupvalue, a2_1, v2_7, v2_8)
                    end
                  end
                end
              end
              do
                pcall(function()
                  local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6
                  if getconnections and v100 then
                    v2_0 = v0
                    v2_1 = ipairs
                    v2_2 = getconnections
                    v2_3 = v100.InputBegan
                    v2_2 = v2_2(v2_3)
                    if not v2_2 then
                      v2_2 = {}
                    end
                    v2_0, v2_1, v2_2 = v2_0(v2_1(v2_2))
                    for v2_3, v2_4 in v2_0, v2_1, v2_2 do
                      if v2_4.Function then
                        v2_5 = v1_3
                        v2_6 = v2_4.Function
                        v2_5(v2_6)
                      end
                    end
                  end
                  v2_0 = v96.PlayerGui:FindFirstChild("GunGUI")
                  if not v2_0 then
                    v2_0 = a1_1
                    if v2_0 then
                      v2_0 = a1_1:FindFirstChild("GunGUI")
                    end
                  end
                  if v2_0 and getconnections then
                    v2_1 = v2_0:FindFirstChild("MobileButtons")
                    if v2_1 then
                      v2_1 = v2_0.MobileButtons:FindFirstChild("FireButton")
                    end
                    if v2_1 then
                      v2_2 = v0
                      v2_3 = ipairs
                      v2_4 = getconnections
                      v2_5 = v2_1.MouseButton1Down
                      v2_4 = v2_4(v2_5)
                      if not v2_4 then
                        v2_4 = {}
                      end
                      v2_2, v2_3, v2_4 = v2_2(v2_3(v2_4))
                      for v2_5, v2_6 in v2_2, v2_3, v2_4 do
                        if v2_6.Function then
                          v1_3(v2_6.Function)
                        end
                      end
                    end
                  end
                end)
              end
            end
          end

          v118 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            v1_0 = v96.Character
            if v1_0 then
              v1_1, v1_2, v1_3 = v0(ipairs(v1_0:GetChildren()))
              for v1_4, v1_5 in v1_1, v1_2, v1_3 do
                if v1_5:IsA("Tool") then
                  v117(v1_5)
                end
              end
            end
            if v96.Backpack then
              v1_1, v1_2, v1_3 = v0(ipairs(v96.Backpack:GetChildren()))
              for v1_4, v1_5 in v1_1, v1_2, v1_3 do
                if v1_5:IsA("Tool") then
                  v117(v1_5)
                end
              end
            end
          end

          v119 = function()
            local v1_0
            v1_0 = v96.Character
            if not v1_0 then
              return
            end
            do
              v1_0.ChildAdded:Connect(function(a2_1)
                if a2_1:IsA("Tool") then
                  task.wait(0.05)
                  v117(a2_1)
                end
              end)
            end
          end
          do
            v96.CharacterAdded:Connect(function()
              task.wait(0.5)
              v119()
              v118()
            end)
          end
          v119()
          v120 = 0
          do
            v83.Heartbeat:Connect(function()
              local v1_0, v1_1
              v1_0 = os.clock()
              v1_1 = v120
              v1_1 = (v1_0 - v1_1)
              if 1 <= v1_1 then
                v120 = v1_0
                v1_1 = v102()
                if v1_1 then
                  v117(v1_1)
                end
              end
            end)
          end
          v123 = {Side = "Left", Name = "Rapid Fire"}
          v121 = v95:Section(v123)
          v124 = {Text = "Rapid Fire"}
          v121:Header(v124)
          v123 = v121
          v122 = v123.Toggle
          v124 = {Name = "Enable"}
          v125 = v55
          v127 = v107.RapidFire
          v124.Default = v125("Pvp_RapidFire_Enabled", v127)
          v125 = function(a1_1)
            v107.RapidFire = a1_1
            v56("Pvp_RapidFire_Enabled", a1_1)
            v118()
          end
          v124.Callback = v125
          v122(v123, v124, "Pvp_RapidFire_Enabled")
          v123 = v121
          v122 = v123.Slider
          v124 = {Name = "FireRate"}
          v125 = v55
          v127 = v107.RF_ms
          v124.Default = v125("Pvp_RapidFire_Rate", v127)
          v124.Minimum = 0
          v124.Maximum = 100
          v124.Precision = 0
          v124.Suffix = " ms"
          v125 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 0
            end
            v1_1 = v1_1(v1_2)
            v107.RF_ms = v1_1
            v56("Pvp_RapidFire_Rate", v1_1)
            if v107.RapidFire then
              v118()
            end
          end
          v124.Callback = v125
          v122(v123, v124, "Pvp_RapidFire_Rate")
          v124 = {Side = "Left", Name = "Multi Shot"}
          v122 = v95:Section(v124)
          v125 = {Text = "Multi Shot"}
          v122:Header(v125)
          v124 = v122
          v123 = v124.Toggle
          v125 = {Name = "Enable"}
          v126 = v55
          v128 = v107.MultiShot
          v125.Default = v126("Pvp_MultiShot_Enabled", v128)
          v126 = function(a1_1)
            v107.MultiShot = a1_1
            v56("Pvp_MultiShot_Enabled", a1_1)
            v113()
            v118()
          end
          v125.Callback = v126
          v123(v124, v125, "Pvp_MultiShot_Enabled")
          v124 = v122
          v123 = v124.Slider
          v125 = {Name = "bullets per 1 shot"}
          v126 = math.clamp
          v127 = v55
          v129 = v107.MultiCount
          v127 = v127("Pvp_MultiShot_Count", v129)
          v125.Default = v126(v127, 1, 100)
          v125.Minimum = 1
          v125.Maximum = 100
          v125.Precision = 0
          v125.Suffix = " x"
          v126 = function(a1_1)
            local v1_1, v1_2, v1_3
            v1_1 = math.clamp
            v1_2 = math.floor
            v1_3 = tonumber(a1_1)
            if not v1_3 then
              v1_3 = 5
            end
            v1_2 = v1_2(v1_3)
            v1_1 = v1_1(v1_2, 1, 100)
            v107.MultiCount = v1_1
            v56("Pvp_MultiShot_Count", v1_1)
            if v107.MultiShot then
              v118()
            end
          end
          v125.Callback = v126
          v123(v124, v125, "Pvp_MultiShot_Count")
          v125 = {Side = "Right", Name = "Ammo"}
          v123 = v95:Section(v125)
          v126 = {Text = "Infinite ammo"}
          v123:Header(v126)
          v125 = v123
          v124 = v125.Toggle
          v126 = {Name = "Enable"}
          v127 = v55
          v129 = v107.InfiniteMag
          v126.Default = v127("Pvp_InfAmmo_Enabled", v129)
          v127 = function(a1_1)
            v107.InfiniteMag = a1_1
            v56("Pvp_InfAmmo_Enabled", a1_1)
            v118()
          end
          v126.Callback = v127
          v124(v125, v126, "Pvp_InfAmmo_Enabled")
          v125 = v123
          v124 = v125.Slider
          v126 = {Name = "Mag Override"}
          v127 = v55
          v129 = v107.MagOverride
          v126.Default = v127("Pvp_InfAmmo_Mag", v129)
          v126.Minimum = 1
          v126.Maximum = 99999
          v126.Precision = 0
          v126.Suffix = " rnd"
          v127 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 0
            end
            v1_1 = v1_1(v1_2)
            v107.MagOverride = v1_1
            v56("Pvp_InfAmmo_Mag", v1_1)
            if v107.InfiniteMag then
              v118()
            end
          end
          v126.Callback = v127
          v124(v125, v126, "Pvp_InfAmmo_Mag")
          v126 = {Side = "Left", Name = "Bullet Tweaks"}
          v124 = v95:Section(v126)
          v127 = {Text = "Bullet Tweaks"}
          v124:Header(v127)
          v126 = v124
          v125 = v126.Toggle
          v127 = {Name = "Enable Mods"}
          v128 = v55
          v130 = v109.Enabled
          v127.Default = v128("Pvp_BT_Enabled", v130)
          v128 = function(a1_1)
            v109.Enabled = a1_1
            v56("Pvp_BT_Enabled", a1_1)
            v113()
          end
          v127.Callback = v128
          v125(v126, v127, "Pvp_BT_Enabled")
          v126 = v124
          v125 = v126.Toggle
          v127 = {Name = "Explosive Bullets (visual)"}
          v128 = v55
          v130 = v109.ExplosiveBullets
          v127.Default = v128("Pvp_BT_Explosive", v130)
          v128 = function(a1_1)
            v109.ExplosiveBullets = a1_1
            v56("Pvp_BT_Explosive", a1_1)
            v113()
          end
          v127.Callback = v128
          v125(v126, v127, "Pvp_BT_Explosive")
          v126 = v124
          v125 = v126.Toggle
          v127 = {Name = "Instant Hit"}
          v128 = v55
          v130 = v109.InstantHit
          v127.Default = v128("Pvp_BT_InstantHit", v130)
          v128 = function(a1_1)
            v109.InstantHit = a1_1
            v56("Pvp_BT_InstantHit", a1_1)
            v113()
          end
          v127.Callback = v128
          v125(v126, v127, "Pvp_BT_InstantHit")
          v126 = v124
          v125 = v126.Toggle
          v127 = {Name = "Zero Gravity"}
          v128 = v55
          v130 = v109.ZeroGravity
          v127.Default = v128("Pvp_BT_ZeroGravity", v130)
          v128 = function(a1_1)
            v109.ZeroGravity = a1_1
            v56("Pvp_BT_ZeroGravity", a1_1)
            v113()
          end
          v127.Callback = v128
          v125(v126, v127, "Pvp_BT_ZeroGravity")
          v125 = nil
          do
            pcall(function()
              local v1_0, v1_1
              v1_0 = require
              v1_1 = replicatedStorage:WaitForChild("Modules", 2)
              v125 = v1_0(v1_1:WaitForChild("Parabola", 2))
            end)
          end
          v126 = nil
          do
            pcall(function()
              local v1_0, v1_1
              v1_0 = require
              v1_1 = replicatedStorage:WaitForChild("Modules", 2)
              v126 = v1_0(v1_1:WaitForChild("Roblox", 2))
            end)
          end
          v127 = type
          v128 = shared.AntiWallshot
          v127 = v127(v128)
          if v127 == "function" then
            v127 = shared.AntiWallshot
            if not v127 then
              _cf = true
            else
              _cf = false
            end
          else
            _cf = true
          end
          if _cf then
            v127 = nil
          end
          if v125 then
            v128 = v125._penetrateCast
            if not v128 then
              _cf = true
            else
              _cf = false
            end
          else
            _cf = true
          end
          if _cf then
            v128 = nil
          end
          v129 = v55("Pvp_BT_Wallbang", false)
          v130 = function(a1_1, a1_2, a1_3, a1_4)
            local _cf1
            local v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
            v1_4 = a1_2.Origin
            v1_5 = a1_2.Direction
            v1_4 = (v1_4 + v1_5)
            v1_5 = Enum.Material.Air
            v1_6 = 0
            v1_7 = nil
            v1_8 = Vector3.new(0, 1, 0)
            while v1_6 < 80 do
              v1_6 = (v1_6 + 1)
              v1_9, v1_10, v1_11, v1_12 = workspace:FindPartOnRayWithIgnoreList(a1_2, a1_3, false, true)
              v1_5 = v1_12
              v1_8 = v1_11
              v1_4 = v1_10
              v1_7 = v1_9
              if v1_7 == nil then
                break
              else
                v1_9 = v126
                _cf1 = true
                repeat
                  if not (v1_9) then _cf1 = false; break end
                  v1_9 = v126.getHitHumanoid(v1_7)
                  if (not v1_9) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_9 = v1_7.Parent
                  if v1_9 then
                    v1_9 = v1_7.Parent:FindFirstChildOfClass("Humanoid")
                  end
                end
                if v1_9 then
                  v1_10 = v1_9.Health
                  if 0 < v1_10 then
                    return v1_7, v1_4, v1_8, v1_5
                  end
                end
                if v1_7:HasTag("ShootingRangeTarget") and v1_7.Transparency == 0 then
                  v1_7.Transparency = 1
                  pcall(function()
                    game.ReplicatedStorage.Network.Shooting:Fire()
                  end)
                  return v1_7, v1_4, v1_8, v1_5
                end
                table.insert(a1_3, v1_7)
              end
            end
            return v1_7, v1_4, v1_8, v1_5
          end

          v131 = function(a1_1)
            local v1_1, v1_2
            v129 = a1_1
            if not v125 then
              do
                pcall(function()
                  local v2_0, v2_1
                  v2_0 = require
                  v2_1 = replicatedStorage:WaitForChild("Modules", 2)
                  v125 = v2_0(v2_1:WaitForChild("Parabola", 2))
                end)
              end
              if v125 and not v128 then
                v128 = v125._penetrateCast
              end
            end
            if not v126 then
              do
                pcall(function()
                  local v2_0, v2_1
                  v2_0 = require
                  v2_1 = replicatedStorage:WaitForChild("Modules", 2)
                  v126 = v2_0(v2_1:WaitForChild("Roblox", 2))
                end)
              end
            end
            if a1_1 then
              if not v127 and type(shared.AntiWallshot) == "function" then
                v127 = shared.AntiWallshot
              end
              v1_1 = shared

              v1_2 = function(a2_1, a2_2)
                return a2_1
              end
              v1_1.AntiWallshot = v1_2
              if v125 then
                if not v128 then
                  v128 = v125._penetrateCast
                end
                v125._penetrateCast = v130
              end
            else
              if v127 then
                v1_1 = shared
                v1_1.AntiWallshot = v127
              end
              if v125 and v128 then
                v125._penetrateCast = v128
              end
            end
          end
          if v129 then
            v131(true)
          end
          v133 = v124
          v132 = v133.Toggle
          v134 = {Name = "Wallbang (Shoot Through Walls)", Default = v129}
          v135 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3
            v1_3 = a1_1
            v56("Pvp_BT_Wallbang", v1_3)
            v131(a1_1)
            v1_1 = v52
            v1_2 = "Combat"
            _cf1 = true
            repeat
              if not (a1_1) then _cf1 = false; break end
              v1_3 = "Wallbang ENABLED — bullets penetrate all walls!"
              if (not v1_3) then _cf1 = false end
            until true
            if not _cf1 then
              v1_3 = "Wallbang DISABLED"
            end
            v1_1(v1_2, v1_3)
          end
          v134.Callback = v135
          v132(v133, v134, "Pvp_BT_Wallbang")
          v134 = {Side = "Right", Name = "Gun Handling"}
          v132 = v95:Section(v134)
          v135 = {Text = "Gun Handling"}
          v132:Header(v135)
          v134 = v132
          v133 = v134.Toggle
          v135 = {Name = "No Recoil"}
          v136 = v55
          v138 = v108.NoRecoil
          v135.Default = v136("Pvp_GH_NoRecoil", v138)
          v136 = function(a1_1)
            v108.NoRecoil = a1_1
            v56("Pvp_GH_NoRecoil", a1_1)
            v118()
          end
          v135.Callback = v136
          v133(v134, v135, "Pvp_GH_NoRecoil")
          v134 = v132
          v133 = v134.Toggle
          v135 = {Name = "No Sway"}
          v136 = v55
          v138 = v108.NoSway
          v135.Default = v136("Pvp_GH_NoSway", v138)
          v136 = function(a1_1)
            v108.NoSway = a1_1
            v56("Pvp_GH_NoSway", a1_1)
            v118()
          end
          v135.Callback = v136
          v133(v134, v135, "Pvp_GH_NoSway")
          v134 = v132
          v133 = v134.Toggle
          v135 = {Name = "No Spread"}
          v136 = v55
          v138 = v108.NoSpread
          v135.Default = v136("Pvp_GH_NoSpread", v138)
          v136 = function(a1_1)
            v108.NoSpread = a1_1
            v56("Pvp_GH_NoSpread", a1_1)
            if a1_1 then
              v113()
            end
            v118()
          end
          v135.Callback = v136
          v133(v134, v135, "Pvp_GH_NoSpread")
          do
            v110.AddDirProvider(function(a1_1, a1_2, a1_3, a1_4)
              local _cf1
              local v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14, v1_15
              if not v108.NoSpread then
                return nil
              end
              v1_4 = v96.Character
              v1_5 = v96.CameraMode
              v1_6 = Enum.CameraMode.LockFirstPerson
              v1_5 = (v1_5 == v1_6)
              if not v1_5 and v1_4 then
                v1_6 = v1_4:FindFirstChild("Head")
                if v1_6 then
                  v1_6 = v97.CFrame.Position
                  v1_7 = v1_4.Head.Position
                  v1_6 = (v1_6 - v1_7)
                  v1_6 = v1_6.Magnitude
                  v1_5 = not (v1_6 >= 1.6)
                end
              end
              _cf1 = true
              repeat
                if not (v1_5) then _cf1 = false; break end
                v1_6 = v97.CFrame.Position
                if (not v1_6) then _cf1 = false end
              until true
              if not _cf1 then
                v1_6 = v110.GetMuzzlePos(a1_2, a1_4)
                if not v1_6 then
                  v1_6 = v97.CFrame.Position
                end
              end
              v1_7 = v99.TouchEnabled
              _cf1 = true
              repeat
                if not (v1_7) then _cf1 = false; break end
                v1_7 = v99.MouseEnabled
                if not (not v1_7) then _cf1 = false; break end
                v1_7 = Vector2.new
                v1_8 = v97.ViewportSize.X
                v1_8 = (v1_8 * 0.5)
                v1_9 = v97.ViewportSize.Y
                v1_9 = (v1_9 * 0.5)
                v1_7 = v1_7(v1_8, v1_9)
                if (not v1_7) then _cf1 = false end
              until true
              if not _cf1 then
                v1_7 = v99:GetMouseLocation()
              end
              v1_8 = v97
              v1_10 = v1_7.X
              v1_11 = v1_7.Y
              v1_8 = v1_8:ViewportPointToRay(v1_10, v1_11)
              v1_9 = RaycastParams.new()
              v1_9.FilterType = Enum.RaycastFilterType.Exclude
              if v1_4 then
                v1_10 = {}
                v1_11 = v1_4
                v1_10[1] = v1_11
                v1_9.FilterDescendantsInstances = v1_10
              end
              v1_10 = workspace
              v1_12 = v1_8.Origin
              v1_13 = v1_8.Direction
              v1_13 = (v1_13 * 2500)
              v1_10 = v1_10:Raycast(v1_12, v1_13, v1_9)
              _cf1 = true
              repeat
                if not (v1_10) then _cf1 = false; break end
                v1_11 = v1_10.Position
                if (not v1_11) then _cf1 = false end
              until true
              if not _cf1 then
                v1_11 = v1_8.Origin
                v1_12 = v1_8.Direction
                v1_12 = (v1_12 * 2500)
                v1_11 = (v1_11 + v1_12)
              end
              v1_12 = (v1_11 - v1_6)
              v1_12 = v1_12.Unit
              v1_13 = typeof(a1_3)
              _cf1 = true
              repeat
                if not (v1_13 == "table") then _cf1 = false; break end
                v1_13 = #a1_3
                if not (0 < v1_13) then _cf1 = false; break end
                v1_13 = #a1_3
                if (not v1_13) then _cf1 = false end
              until true
              if not _cf1 then
                v1_13 = 1
              end
              if v107.MultiShot then
                v1_14 = math.clamp
                v1_15 = v107.MultiCount
                if not v1_15 then
                  v1_15 = 5
                end
                v1_13 = v1_14(v1_15, 1, 100)
              end
              return table.create(v1_13, v1_12)
            end)
          end
          v133 = game:GetService("UserInputService")
          v134 = {
            Enabled = v55("Pvp_SA_Enabled", false),
            FOV = v55("Pvp_SA_FOV", 220),
            AimPart = v55("Pvp_SA_AimPart", "Head"),
            TeamCheck = v55("Pvp_SA_TeamCheck", true),
            VisibleCheck = v55("Pvp_SA_VisibleCheck", false),
            Prediction = v55("Pvp_SA_Prediction", false),
            PredictionMultiplier = v55("Pvp_SA_PredMult", 1),
            ShowFOV = v55("Pvp_SA_ShowFOV", false),
          }
          v136 = v55
          v138 = Color3.fromRGB
          v134.FOVColor = v136("Pvp_SA_FOVColor", v138(255, 255, 255))
          v134.TrackerEnabled = v55("Pvp_SA_Tracker", false)
          v136 = v55
          v138 = Color3.fromRGB
          v134.TrackerColor = v136("Pvp_SA_TrackerColor", v138(255, 255, 255))
          v137 = {Side = "Left", Name = "Silent Aim"}
          v135 = v95:Section(v137)
          v138 = {Text = "Silent Aim"}
          v135:Header(v138)
          v137 = v135
          v136 = v137.Toggle
          v138 = {Name = "Enabled"}
          v139 = v55
          v141 = v134.Enabled
          v138.Default = v139("Pvp_SA_Enabled", v141)
          v139 = function(a1_1)
            v134.Enabled = a1_1
            v56("Pvp_SA_Enabled", a1_1)
            if a1_1 then
              v113()
            end
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_Enabled")
          v137 = v135
          v136 = v137.Toggle
          v138 = {Name = "Show FOV (Aim)"}
          v139 = v55
          v141 = v134.ShowFOV
          v138.Default = v139("Pvp_SA_ShowFOV", v141)
          v139 = function(a1_1)
            v134.ShowFOV = a1_1
            v56("Pvp_SA_ShowFOV", a1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_ShowFOV")
          v137 = v135
          v136 = v137.Colorpicker
          v138 = {Name = "FOV Color"}
          v139 = v55
          v141 = v134.FOVColor
          v138.Default = v139("Pvp_SA_FOVColor", v141)
          v139 = function(a1_1)
            local v1_1
            v134.FOVColor = a1_1
            v56("Pvp_SA_FOVColor", a1_1)
            if FOVCircle then
              v1_1 = FOVCircle
              v1_1.Color = a1_1
            end
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_FOVColor")
          v137 = v135
          v136 = v137.Slider
          v138 = {Name = "FOV"}
          v139 = v55
          v141 = v134.FOV
          v138.Default = v139("Pvp_SA_FOV", v141)
          v138.Minimum = 20
          v138.Maximum = 600
          v138.Precision = 0
          v139 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 0
            end
            v1_1 = v1_1(v1_2)
            v134.FOV = v1_1
            v56("Pvp_SA_FOV", v1_1)
            if FOVCircle then
              v1_2 = FOVCircle
              v1_2.Radius = v134.FOV
            end
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_FOV")
          v137 = v135
          v136 = v137.Dropdown
          v138 = {Name = "Aim Part"}
          v140 = {"Head", "HumanoidRootPart", "Random"}
          v138.Options = v140
          v139 = v55
          v141 = v134.AimPart
          v138.Default = v139("Pvp_SA_AimPart", v141)
          v139 = function(a1_1)
            local _cf1
            local v1_1
            v1_1 = type(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            v134.AimPart = v1_1
            v56("Pvp_SA_AimPart", v1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_AimPart")
          v137 = v135
          v136 = v137.Toggle
          v138 = {Name = "Team Check"}
          v139 = v55
          v141 = v134.TeamCheck
          v138.Default = v139("Pvp_SA_TeamCheck", v141)
          v139 = function(a1_1)
            v134.TeamCheck = a1_1
            v56("Pvp_SA_TeamCheck", a1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_TeamCheck")
          v137 = v135
          v136 = v137.Toggle
          v138 = {Name = "Visible Check"}
          v139 = v55
          v141 = v134.VisibleCheck
          v138.Default = v139("Pvp_SA_VisibleCheck", v141)
          v139 = function(a1_1)
            v134.VisibleCheck = a1_1
            v56("Pvp_SA_VisibleCheck", a1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_VisibleCheck")
          v137 = v135
          v136 = v137.Toggle
          v138 = {Name = "Prediction"}
          v139 = v55
          v141 = v134.Prediction
          v138.Default = v139("Pvp_SA_Prediction", v141)
          v139 = function(a1_1)
            v134.Prediction = a1_1
            v56("Pvp_SA_Prediction", a1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_Prediction")
          v137 = v135
          v136 = v137.Slider
          v138 = {Name = "Prediction Mult"}
          v139 = v55
          v141 = v134.PredictionMultiplier
          v138.Default = v139("Pvp_SA_PredMult", v141)
          v138.Minimum = 0
          v138.Maximum = 2
          v138.Precision = 2
          v139 = function(a1_1)
            local v1_1
            v1_1 = tonumber(a1_1)
            if not v1_1 then
              v1_1 = 1
            end
            v134.PredictionMultiplier = v1_1
            v56("Pvp_SA_PredMult", v1_1)
          end
          v138.Callback = v139
          v136(v137, v138, "Pvp_SA_PredMult")
          v136 = {Enabled = v55("Pvp_SA_TriggerBot", false)}
          v138 = v135
          v137 = v138.Toggle
          v139 = {Name = "TriggerBot"}
          v140 = v55
          v142 = v136.Enabled
          v139.Default = v140("Pvp_SA_TriggerBot", v142)
          v140 = function(a1_1)
            v136.Enabled = a1_1
            v56("Pvp_SA_TriggerBot", a1_1)
          end
          v139.Callback = v140
          v137(v138, v139, "Pvp_SA_TriggerBot")
          v138 = v135
          v137 = v138.Toggle
          v139 = {Name = "Target Tracker"}
          v140 = v55
          v142 = v134.TrackerEnabled
          v139.Default = v140("Pvp_SA_Tracker", v142)
          v140 = function(a1_1)
            v134.TrackerEnabled = a1_1
            v56("Pvp_SA_Tracker", a1_1)
          end
          v139.Callback = v140
          v137(v138, v139, "Pvp_SA_Tracker")
          v138 = v135
          v137 = v138.Colorpicker
          v139 = {Name = "Tracker Color"}
          v140 = v55
          v142 = v134.TrackerColor
          v139.Default = v140("Pvp_SA_TrackerColor", v142)
          v140 = function(a1_1)
            local v1_1
            v134.TrackerColor = a1_1
            v56("Pvp_SA_TrackerColor", a1_1)
            if TrackerLine then
              v1_1 = TrackerLine
              v1_1.Color = a1_1
            end
          end
          v139.Callback = v140
          v137(v138, v139, "Pvp_SA_TrackerColor")
          if v134.Enabled then
            task.spawn(v113)
          end
          v137 = nil
          v138 = nil
          do
            pcall(function()
              local v1_0, v1_1
              v137 = Drawing.new("Circle")
              v137.Thickness = 1.5
              v137.Filled = false
              v137.NumSides = 64
              v137.Radius = v134.FOV
              v1_0 = v137
              v1_1 = v134.FOVColor
              if not v1_1 then
                v1_1 = Color3.fromRGB(255, 255, 255)
              end
              v1_0.Color = v1_1
              v137.Visible = false
              v138 = Drawing.new("Line")
              v138.Thickness = 1.5
              v1_0 = v138
              v1_1 = v134.TrackerColor
              if not v1_1 then
                v1_1 = Color3.fromRGB(255, 255, 255)
              end
              v1_0.Color = v1_1
              v138.Visible = false
            end)
          end

          v139 = function(a1_1)
            local v1_1, v1_2, v1_3
            if not a1_1 then
              return false
            end
            v1_1 = v82.LocalPlayer
            if not v1_1 then
              return false
            end
            if v1_1.Team and a1_1.Team then
              v1_2 = v1_1.Team
              v1_3 = a1_1.Team
              v1_2 = (v1_2 == v1_3)
              return v1_2
            end
            if v1_1.TeamColor and a1_1.TeamColor then
              v1_2 = v1_1.TeamColor
              v1_3 = a1_1.TeamColor
              if v1_2 == v1_3 and v1_1.TeamColor.Name ~= "White" then
                return true
              end
            end
            return false
          end
          v140 = {}
          v141 = 0.05
          v142 = function(a1_1, a1_2)
            local _cf1
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14, v1_15
            if not v134.VisibleCheck then
              return true
            end
            if not a1_1 then
              return false
            end
            v1_2 = tick()
            v1_3 = tostring(a1_1)
            v1_4 = v140[v1_3]
            if v1_4 then
              v1_5 = v1_4.time
              v1_6 = v141
              if (v1_2 - v1_5) < v1_6 then
                return v1_4.result
              end
            end
            v1_5 = v97.CFrame.Position
            v1_6 = (a1_1 - v1_5)
            v1_7 = RaycastParams.new()
            v1_7.FilterType = Enum.RaycastFilterType.Exclude
            v1_8 = {}
            v1_9 = v82.LocalPlayer.Character
            v1_10 = v97
            v1_8[1] = v1_9
            v1_8[2] = v1_10
            v1_7.FilterDescendantsInstances = v1_8
            v1_8 = workspace:Raycast(v1_5, v1_6, v1_7)
            if v1_8 then
              if a1_2 then
                v1_9 = v1_8.Instance:IsDescendantOf(a1_2)
                if not v1_9 then
                  v1_9 = v1_8.Position
                  v1_9 = (v1_9 - a1_1)
                  v1_9 = v1_9.Magnitude
                  if v1_9 > 4 then
                    v1_9 = false
                    _cf1 = false
                  else
                    _cf1 = true
                  end
                else
                  _cf1 = false
                end
              else
                v1_9 = v1_8.Position
                v1_9 = (v1_9 - a1_1)
                v1_9 = v1_9.Magnitude
                if v1_9 > 4 then
                  v1_9 = false
                  _cf1 = false
                else
                  _cf1 = true
                end
              end
            else
              _cf1 = true
            end
            if _cf1 then
              v1_9 = true
            end
            v1_10 = v140
            v1_11 = {result = v1_9, time = v1_2}
            v1_10[v1_3] = v1_11
            if math.random() < 0.01 then
              v1_10, v1_11, v1_12 = v0(pairs(v140))
              for v1_13, v1_14 in v1_10, v1_11, v1_12 do
                v1_15 = v1_14.time
                v1_15 = (v1_2 - v1_15)
                if 1 < v1_15 then
                  v140[v1_13] = nil
                end
              end
            end
            return v1_9
          end

          v143 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            if not a1_1 then
              return nil, nil
            end
            if v134.AimPart == "Random" then
              v1_1 = {}
              v1_2, v1_3, v1_4 = v0(ipairs(a1_1:GetChildren()))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_6:IsA("BasePart") then
                  v1_7 = v1_6.Name
                  _cf1 = true
                  repeat
                    if not (v1_7 ~= "Head") then _cf1 = false; break end
                    if not (v1_6.Name ~= "HumanoidRootPart") then _cf1 = false; break end
                    v1_7 = v1_6.Name:find("Torso")
                    if not (not v1_7) then _cf1 = false; break end
                    v1_7 = v1_6.Name:find("Arm")
                    if not (not v1_7) then _cf1 = false; break end
                    if (v1_6.Name:find("Leg")) then _cf1 = false end
                  until true
                  if not _cf1 then
                    table.insert(v1_1, v1_6)
                  end
                end
              end
              v1_2 = #v1_1
              if 0 < v1_2 then
                v1_2 = math.random
                v1_4 = #v1_1
                v1_2 = v1_2(1, v1_4)
                v1_2 = v1_1[v1_2]
                return v1_2.Position, v1_2
              end
            end
            v1_1 = a1_1:FindFirstChild("Head")
            v1_4 = "HumanoidRootPart"
            v1_2 = a1_1:FindFirstChild(v1_4)
            if not v1_2 then
              v1_4 = "Torso"
              v1_2 = a1_1:FindFirstChild(v1_4)
              if not v1_2 then
                v1_4 = "UpperTorso"
                v1_2 = a1_1:FindFirstChild(v1_4)
              end
            end
            v1_3 = v134.AimPart
            if not (v1_3 == "Head") or not v1_1 then
              v1_3 = v134.AimPart
              if not (v1_3 == "HumanoidRootPart") or not v1_2 then
                if not v1_1 then
                  v1_3 = v1_2
                else
                  v1_3 = v1_1
                end
              else
                v1_3 = v1_2
              end
            else
              v1_3 = v1_1
            end
            if v1_3 then
              v1_4 = v1_3.Position
            else
              v1_4 = v1_3
            end
            return v1_4, v1_3
          end

          v144 = function()
            local v1_0, v1_1, v1_2, v1_3
            if v133.TouchEnabled and not v133.MouseEnabled then
              v1_0 = v97
              if v1_0 then
                v1_0 = v97.ViewportSize
              end
              if v1_0 then
                v1_1 = Vector2.new
                v1_2 = v1_0.X
                v1_2 = (v1_2 * 0.5)
                v1_3 = v1_0.Y
                v1_3 = (v1_3 * 0.5)
                return v1_1(v1_2, v1_3)
              end
            end
            v1_0 = v133:GetMouseLocation()
            v1_1 = Vector2.new
            v1_2 = v1_0.X
            v1_3 = v1_0.Y
            return v1_1(v1_2, v1_3)
          end

          v145 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
            local v1_14, v1_15, v1_16
            v1_2 = v144()
            v1_3, v1_4, v1_5 = v0(ipairs(v82:GetPlayers()))
            for v1_6, v1_7 in v1_3, v1_4, v1_5 do
              v1_8 = v82.LocalPlayer
              if v1_7 ~= v1_8 then
                v1_8 = v134.TeamCheck
                if not v1_8 or (not v139(v1_7)) then
                  v1_9 = v1_7
                  v1_8 = v101(v1_9)
                  if v1_8 then
                    v1_9 = v1_8:FindFirstChildOfClass("Humanoid")
                  else
                    v1_9 = v1_8
                  end
                  if v1_9 then
                    v1_10 = v1_9.Health
                    if 0 < v1_10 then
                      v1_10, v1_11 = v143(v1_8)
                      if v1_10 and v1_11 then
                        v1_12, v1_13 = v97:WorldToViewportPoint(v1_10)
                        if v1_13 and v142(v1_10, v1_8) then
                          v1_14 = Vector2.new
                          v1_15 = v1_12.X
                          v1_16 = v1_12.Y
                          v1_14 = v1_14(v1_15, v1_16)
                          v1_14 = (v1_14 - v1_2)
                          v1_14 = v1_14.Magnitude
                          v1_15 = v134.FOV
                          if v1_14 <= v1_15 and (not v1_1 or v1_14 < v1_1) then
                            v1_0 = v1_11
                            v1_1 = v1_14
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
            return v1_0
          end
          do
            v83.RenderStepped:Connect(function()
              local _cf1
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
              if v137 then
                v137.Position = v144()
                v137.Radius = v134.FOV
                v137.Visible = v134.ShowFOV
              end
              v1_0 = v145()
              v1_1 = v110.Shared
              v1_1.currentTarget = v1_0
              if v138 then
                if v134.TrackerEnabled then
                  if v1_0 and v1_0.Parent then
                    v1_1 = Vector2.new
                    v1_2 = v97.ViewportSize.X
                    v1_2 = (v1_2 / 2)
                    v1_3 = v97.ViewportSize.Y
                    v1_3 = (v1_3 / 2)
                    v1_1 = v1_1(v1_2, v1_3)
                    v1_2 = v97
                    v1_4 = v1_0.Position
                    v1_2, v1_3 = v1_2:WorldToViewportPoint(v1_4)
                    if v1_3 then
                      v138.From = v1_1
                      v1_4 = v138
                      v1_5 = Vector2.new
                      v1_6 = v1_2.X
                      v1_7 = v1_2.Y
                      v1_4.To = v1_5(v1_6, v1_7)
                      v138.Visible = true
                    else
                      v138.Visible = false
                    end
                  end
                else
                  v138.Visible = false
                end
              end
              if v136.Enabled and not v136._firing then
                v1_1 = v133.TouchEnabled
                _cf1 = true
                repeat
                  if not (v1_1) then _cf1 = false; break end
                  v1_1 = v133.MouseEnabled
                  v1_1 = not (v1_1)
                  if (not v1_1) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_1 = v82.LocalPlayer:GetMouse()
                  if v1_1 then
                    v1_2 = v1_1.Target
                  else
                    v1_2 = v1_1
                  end
                  if v1_2 then
                    v1_5 = workspace
                    if v1_2:IsDescendantOf(v1_5) then
                      v1_3 = v1_2:FindFirstAncestorOfClass("Model")
                      if v1_3 then
                        v1_4 = v82:GetPlayerFromCharacter(v1_3)
                        if not v1_4 then
                          v1_4 = v82
                          v1_6 = v1_3.Name
                          v1_4 = v1_4:FindFirstChild(v1_6)
                        end
                        if v1_4 then
                          v1_5 = v82.LocalPlayer
                          if v1_4 ~= v1_5 then
                            v1_5 = v134.TeamCheck
                            if not v1_5 or (not v139(v1_4)) then
                              v1_5 = v1_3:FindFirstChildOfClass("Humanoid")
                              if v1_5 then
                                v1_6 = v1_5.Health
                                if 0 < v1_6 then
                                  v136._firing = true
                                  do
                                    task.spawn(function()
                                      pcall(function()
                                        if mouse1click then
                                          mouse1click()
                                        elseif mouse1press and mouse1release then
                                          mouse1press()
                                          task.wait(0.03)
                                          mouse1release()
                                        end
                                      end)
                                      task.wait(0.08)
                                      v136._firing = false
                                    end)
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end)
          end
          do
            v110.AddDirProvider(function(a1_1, a1_2, a1_3, a1_4)
              local _ecells1 = {}
              _ecells1[9] = {nil}
              local v1_4, v1_5, v1_6, v1_7, v1_8, v1_10, v1_11, v1_12, v1_13, v1_14
              if not v134.Enabled then
                return nil
              end
              v1_4 = v110.Shared.currentTarget
              if not v1_4 then
                v1_4 = v145()
              end
              if not v1_4 or not v1_4.Parent or not a1_2 or not a1_2.Parent then
                return nil
              end
              v1_5 = v96.Character
              v1_6 = v96.CameraMode
              v1_7 = Enum.CameraMode.LockFirstPerson
              v1_6 = (v1_6 == v1_7)
              if not v1_6 and v1_5 and v1_5:FindFirstChild("Head") then
                v1_7 = v97.CFrame.Position
                v1_8 = v1_5.Head.Position
                v1_7 = (v1_7 - v1_8)
                v1_7 = v1_7.Magnitude
                v1_6 = not (v1_7 >= 1.6)
              end
              v1_7 = nil
              if v1_6 then
                v1_7 = v97.CFrame.Position
              else
                v1_8 = v110.GetMuzzlePos(a1_2, a1_4)
                if not v1_8 then
                  v1_8 = v97.CFrame
                  v1_7 = v1_8.Position
                else
                  v1_7 = v1_8
                end
              end
              v1_8 = v1_4.Position
              if v134.Prediction then
                _ecells1[9][1] = 1000
                do
                  local _eup0 = _ecells1[9]
                  pcall(function()
                    local v2_0, v2_1
                    v2_0 = a1_1
                    if v2_0 then
                      v2_0 = a1_1:FindFirstChild("Setting", true)
                    end
                    if v2_0 and v2_0:IsA("ModuleScript") then
                      v2_1 = require(v2_0)
                      if type(v2_1) == "table" and type(v2_1.BulletSpeed) == "number" then
                        _eup0[1] = v2_1.BulletSpeed
                      end
                    end
                  end)
                end
                v1_10 = v1_4.AssemblyLinearVelocity
                if not v1_10 then
                  v1_10 = v1_4.Velocity
                  if not v1_10 then
                    v1_10 = Vector3.zero
                  end
                end
                v1_11 = (v1_8 - v1_7)
                v1_11 = v1_11.Magnitude
                v1_14 = _ecells1[9][1]
                v1_12 = math.max(1, v1_14)
                v1_11 = (v1_11 / v1_12)
                v1_12 = (v1_10 * v1_11)
                v1_13 = v134.PredictionMultiplier
                if not v1_13 then
                  v1_13 = 1
                end
                v1_12 = (v1_12 * v1_13)
                v1_8 = (v1_8 + v1_12)
                _ecells1[9] = {_ecells1[9][1]}
              end
              _ecells1[9][1] = (v1_8 - v1_7)
              if _ecells1[9][1].Magnitude < 1e-06 then
                return nil
              end
              v1_10 = _ecells1[9][1].Unit
              v1_11 = 1
              if v107.MultiShot then
                v1_12 = math.clamp
                v1_13 = v107.MultiCount
                if not v1_13 then
                  v1_13 = 5
                end
                v1_11 = v1_12(v1_13, 1, 100)
              elseif typeof(a1_3) == "table" then
                v1_12 = #a1_3
                if 0 < v1_12 then
                  v1_11 = #a1_3
                end
              end
              return table.create(v1_11, v1_10)
            end)
          end
        end
        do
          local v134_3, v139_2, v140_2, v141_2
          do
            local v136_2, v137_2, v138_2, v142_2
            do
              local v133_2, v134_2
              v133_2 = {
                Enabled = false,
                Life = 3,
                Color = Color3.new(1, 1, 1),
                Step = 25,
                MaxSeg = 150,
                MaxPaths = 50,
                MaxDistance = 2000,
              }
              v134_2 = {}
              v135 = function(a1_1)
                  local _ecells1 = {}
                  _ecells1[6] = {nil}
                local v1_1, v1_2, v1_3, v1_4, v1_5
                v1_1 = Drawing
                if not v1_1 or not v133_2.Enabled then
                  return
                end
                v1_1 = v134_2
                v1_1 = #v1_1
                if v133_2.MaxPaths <= v1_1 then
                  v1_2 = v134_2
                  v1_1 = table.remove(v1_2, 1)
                  v1_2, v1_3, v1_4 = v0(ipairs(v1_1.lines))
                  for _efor_v1, _efor_v2 in v1_2, v1_3, v1_4 do
                    v1_5 = _efor_v1
                    _ecells1[6][1] = _efor_v2
                    do
                      local _eup0 = _ecells1[6]
                      pcall(function()
                        _eup0[1].Visible = false
                        _eup0[1]:Remove()
                      end)
                    end
                    _ecells1[6] = {_ecells1[6][1]}
                  end
                end
                v1_1 = {}
                v1_2 = 1
                v1_3 = math.max
                v1_5 = #a1_1
                v1_5 = (v1_5 - 1)
                v1_3 = v1_3(0, v1_5)
                v1_4 = 1
                for v1_5 = v1_2, v1_3, v1_4 do
                  _ecells1[6][1] = Drawing.new("Line")
                  _ecells1[6][1].Visible = false
                  _ecells1[6][1].Thickness = 1.5
                  _ecells1[6][1].Transparency = 1
                  _ecells1[6][1].Color = v133_2.Color
                  v1_1[v1_5] = _ecells1[6][1]
                end
                v1_2 = table.insert
                v1_3 = v134_2
                v1_4 = {
                  points3 = a1_1,
                  lines = v1_1,
                  born = tick(),
                  life = v133_2.Life,
                }
                v1_2(v1_3, v1_4)
              end
              do
                v110.AddPostFire(function(a1_1)
                  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14
                  v1_1 = Drawing
                  if not v1_1 or not v133_2.Enabled then
                    return
                  end
                  v1_1 = v110.GetMuzzlePos
                  v1_2 = a1_1.handle
                  v1_3 = a1_1.muzzle
                  v1_1 = v1_1(v1_2, v1_3)
                  v1_2 = a1_1.directions
                  v1_3 = a1_1.projectile
                  if not v1_3 then
                    v1_3 = {}
                  end
                  v1_4 = v1_3[6]
                  if not v1_4 then
                    v1_4 = 1000
                  end
                  if v1_1 and typeof(v1_2) == "table" then
                    v1_5, v1_6, v1_7 = v0(ipairs(v1_2))
                    for v1_8, v1_9 in v1_5, v1_6, v1_7 do
                      if typeof(v1_9) == "Vector3" then
                        v1_10 = v1_9.Unit
                        v1_11 = math.min
                        v1_13 = v133_2.MaxDistance
                        v1_11 = v1_11(v1_4, v1_13)
                        v1_10 = (v1_10 * v1_11)
                        v1_10 = (v1_1 + v1_10)
                        v1_11 = v135
                        v1_12 = {}
                        v1_14 = v1_10
                        v1_12[1] = v1_1
                        v1_12[2] = v1_14
                        v1_11(v1_12)
                      end
                    end
                  end
                end)
              end
              do
                v110.AddPostFire(function(a1_1)
                  local _cf1
                  local _ecells1 = {}
                  _ecells1[11] = {nil}
                  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_13
                  v1_1 = v109.Enabled
                  if not v1_1 or not v109.ExplosiveBullets then
                    return
                  end
                  v1_1 = v110.GetMuzzlePos
                  v1_2 = a1_1.handle
                  v1_3 = a1_1.muzzle
                  v1_1 = v1_1(v1_2, v1_3)
                  if not v1_1 then
                    v1_1 = v97
                    if v1_1 then
                      v1_1 = v97.CFrame.Position
                    end
                  end
                  v1_2 = a1_1.directions
                  if not v1_1 or (typeof(v1_2) ~= "table") then
                    return
                  end
                  v1_3 = v96.Character
                  v1_4 = RaycastParams.new()
                  v1_4.FilterType = Enum.RaycastFilterType.Exclude
                  if v1_3 then
                    v1_5 = {v1_3}
                    v1_4.FilterDescendantsInstances = v1_5
                  end
                  v1_5, v1_6, v1_7 = v0(ipairs(v1_2))
                  for v1_8, v1_9 in v1_5, v1_6, v1_7 do
                    v1_10 = typeof
                    _ecells1[11][1] = v1_9
                    if v1_10(_ecells1[11][1]) == "Vector3" then
                      v1_10 = workspace
                      v1_13 = v1_9.Unit
                      v1_13 = (v1_13 * 3000)
                      v1_10 = v1_10:Raycast(v1_1, v1_13, v1_4)
                      _cf1 = true
                      repeat
                        if not (v1_10) then _cf1 = false; break end
                        _ecells1[11][1] = v1_10.Position
                        if (not _ecells1[11][1]) then _cf1 = false end
                      until true
                      if not _cf1 then
                        _ecells1[11][1] = v1_9.Unit
                        _ecells1[11][1] = (_ecells1[11][1] * 300)
                        _ecells1[11][1] = (v1_1 + _ecells1[11][1])
                      end
                      do
                        local _eup0 = _ecells1[11]
                        task.spawn(function()
                          local v2_0, v2_1
                          v2_0 = Instance.new("Explosion")
                          v2_0.Position = _eup0[1]
                          v2_0.BlastRadius = 0
                          v2_0.BlastPressure = 0
                          v2_0.DestroyJointRadiusPercent = 0
                          v2_0.Visible = true
                          v2_0.Parent = workspace
                          v2_1 = Instance.new("Sound")
                          v2_1.SoundId = "rbxassetid://142070127"
                          v2_1.Volume = 0.8
                          v2_1.PlayOnRemove = true
                          v2_1.Parent = workspace
                          v2_1:Destroy()
                        end)
                      end
                      _ecells1[11] = {_ecells1[11][1]}
                    end
                  end
                end)
              end
              do
                v83.RenderStepped:Connect(function()
                  local _ecells1 = {}
                  _ecells1[11] = {nil}
                  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_12, v1_13, v1_14
                  local v1_15, v1_16, v1_17, v1_18, v1_19
                  if not Drawing then
                    return
                  end
                  if not v133_2.Enabled then
                    v1_0 = v134_2
                    v1_0 = #v1_0
                    if v1_0 == 0 then
                      return
                    end
                  end
                  v1_0 = tick()
                  v1_1 = v134_2
                  v1_1 = #v1_1
                  v1_2 = 1
                  v1_3 = -1
                  for v1_4 = v1_1, v1_2, v1_3 do
                    v1_5 = v134_2[v1_4]
                    v1_6 = v1_5.born
                    v1_6 = (v1_0 - v1_6)
                    if v1_5.life <= v1_6 then
                      v1_7, v1_8, v1_9 = v0(ipairs(v1_5.lines))
                      for _efor_v1, _efor_v2 in v1_7, v1_8, v1_9 do
                        v1_10 = _efor_v1
                        _ecells1[11][1] = _efor_v2
                        do
                          local _eup0 = _ecells1[11]
                          pcall(function()
                            _eup0[1].Visible = false
                            _eup0[1]:Remove()
                          end)
                        end
                        _ecells1[11] = {_ecells1[11][1]}
                      end
                      v1_8 = v134_2
                      table.remove(v1_8, v1_4)
                    else
                      v1_7 = v1_5.points3
                      v1_8 = 1
                      v1_9 = v1_5.lines
                      v1_9 = #v1_9
                      v1_10 = 1
                      for _efor_i = v1_8, v1_9, v1_10 do
                        _ecells1[11][1] = _efor_i
                        v1_12 = v1_5.lines[_ecells1[11][1]]
                        v1_13 = v97
                        v1_15 = v1_7[_ecells1[11][1]]
                        v1_13, v1_14 = v1_13:WorldToViewportPoint(v1_15)
                        v1_15 = v97
                        v1_17 = (_ecells1[11][1] + 1)
                        v1_17 = v1_7[v1_17]
                        v1_15, v1_16 = v1_15:WorldToViewportPoint(v1_17)
                        v1_17 = Vector2.new
                        v1_18 = v1_13.X
                        v1_19 = v1_13.Y
                        v1_12.From = v1_17(v1_18, v1_19)
                        v1_17 = Vector2.new
                        v1_18 = v1_15.X
                        v1_19 = v1_15.Y
                        v1_12.To = v1_17(v1_18, v1_19)
                        v1_12.Color = v133_2.Color
                        v1_12.Visible = true
                      end
                    end
                  end
                end)
              end
              v138_2 = {Side = "Right", Name = "Path Tracers"}
              v136_2 = v95:Section(v138_2)
              v139_2 = {Text = "Path Tracers"}
              v136_2:Header(v139_2)
              v138_2 = v136_2
              v137_2 = v138_2.Toggle
              v139_2 = {Name = "Enabled"}
              v140_2 = v55
              v142_2 = v133_2.Enabled
              v139_2.Default = v140_2("Pvp_PT_Enabled", v142_2)
              v140_2 = function(a1_1)
                v133_2.Enabled = a1_1
                v56("Pvp_PT_Enabled", a1_1)
              end
              v139_2.Callback = v140_2
              v137_2(v138_2, v139_2, "Pvp_PT_Enabled")
              v138_2 = v136_2
              v137_2 = v138_2.Slider
              v139_2 = {Name = "Lifetime (sec)"}
              v140_2 = v55
              v142_2 = v133_2.Life
              v139_2.Default = v140_2("Pvp_PT_Life", v142_2)
              v139_2.Minimum = 0.5
              v139_2.Maximum = 10
              v139_2.Precision = 1
              v140_2 = function(a1_1)
                local v1_1
                v1_1 = tonumber(a1_1)
                if not v1_1 then
                  v1_1 = 3
                end
                v133_2.Life = v1_1
                v56("Pvp_PT_Life", v1_1)
              end
              v139_2.Callback = v140_2
              v137_2(v138_2, v139_2, "Pvp_PT_Life")
              v138_2 = v136_2
              v137_2 = v138_2.Colorpicker
              v139_2 = {Name = "Color"}
              v140_2 = v55
              v142_2 = v133_2.Color
              v139_2.Default = v140_2("Pvp_PT_Color", v142_2)
              v140_2 = function(a1_1)
                v133_2.Color = a1_1
                v56("Pvp_PT_Color", a1_1)
              end
              v139_2.Callback = v140_2
              v137_2(v138_2, v139_2, "Pvp_PT_Color")
            end
            do
              local v133_3, v135_2, v143_2, v144_2, v145_2, v146, v147, v148, v149, v150, v151, v152
              local v153, v154, v155, v156, v157, v158
              v133_3 = game:GetService("Players")
              v134_3 = game:GetService("RunService")
              v135_2 = game:GetService("UserInputService")
              v136_2 = workspace
              v137_2 = v133_3.LocalPlayer
              v138_2 = v136_2.CurrentCamera
              v139_2 = v55("Pvp_Aim_Button", "M2")
              v140_2 = nil
              v141_2 = Enum.UserInputType.MouseButton2
              if v139_2 == "E" then
                v140_2 = Enum.KeyCode.E
                v141_2 = nil
              elseif v139_2 == "X" then
                v140_2 = Enum.KeyCode.X
                v141_2 = nil
              elseif v139_2 == "M1" then
                v141_2 = Enum.UserInputType.MouseButton1
              else
                v141_2 = Enum.UserInputType.MouseButton2
              end
              v142_2 = {
                Enabled = v55("Pvp_Aim_Enabled", false),
                TeamCheck = v55("Pvp_Aim_TeamCheck", true),
                ShowFOV = v55("Pvp_Aim_ShowFOV", false),
                VisibilityCheck = v55("Pvp_Aim_VisCheck", false),
                FOVSize = v55("Pvp_Aim_FOVSize", 100),
                Smoothness = v55("Pvp_Aim_Smoothness", 0.5),
                PredictionAmount = v55("Pvp_Aim_Prediction", 0),
                TargetPart = v55("Pvp_Aim_TargetPart", "Head"),
                HeadOffset = Vector3.new(0, 0, 0),
                FOVColor = Color3.fromRGB(255, 255, 255),
                FOVTransparency = 1,
                Keybind = v140_2,
                MouseButton = v141_2,
                Tracker = v55("Pvp_Aim_Tracker", false),
                TrackerColor = Color3.fromRGB(255, 255, 255),
                TrackerThickness = 1.5,
                TrackerYOffset = 5,
                Type = v55("Pvp_Aim_Type", "vector"),
              }
              v143_2 = nil
              v144_2 = nil
              do
                pcall(function()
                  v143_2 = Drawing.new("Circle")
                  v143_2.Thickness = 1.5
                  v143_2.NumSides = 64
                  v143_2.Radius = v142_2.FOVSize
                  v143_2.Filled = false
                  v143_2.Visible = false
                  v143_2.Transparency = v142_2.FOVTransparency
                  v143_2.Color = v142_2.FOVColor
                  v144_2 = Drawing.new("Line")
                  v144_2.Thickness = v142_2.TrackerThickness
                  v144_2.Transparency = 1
                  v144_2.Visible = false
                  v144_2.Color = v142_2.TrackerColor
                end)
              end

              v145_2 = function()
                local v1_0, v1_1, v1_2, v1_3
                if v135_2.TouchEnabled and not v135_2.MouseEnabled then
                  v1_0 = v138_2
                  if v1_0 then
                    v1_0 = v138_2.ViewportSize
                  end
                  if v1_0 then
                    v1_1 = Vector2.new
                    v1_2 = v1_0.X
                    v1_2 = (v1_2 * 0.5)
                    v1_3 = v1_0.Y
                    v1_3 = (v1_3 * 0.5)
                    return v1_1(v1_2, v1_3)
                  end
                end
                v1_0 = v135_2:GetMouseLocation()
                v1_1 = Vector2.new
                v1_2 = v1_0.X
                v1_3 = v1_0.Y
                return v1_1(v1_2, v1_3)
              end

              v146 = function(a1_1, a1_2)
                local v1_2, v1_3, v1_4, v1_5
                v1_2 = a1_1.X
                v1_3 = a1_2.X
                v1_2 = (v1_2 - v1_3)
                v1_3 = a1_1.Y
                v1_4 = a1_2.Y
                v1_3 = (v1_3 - v1_4)
                v1_4 = (v1_2 * v1_2)
                v1_5 = (v1_3 * v1_3)
                return (v1_4 + v1_5)
              end
              v147 = RaycastParams.new()
              v147.FilterType = Enum.RaycastFilterType.Exclude
              v148 = {}
              v149 = 0.08
              do
                task.spawn(function()
                  local _cf1
                  local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
                  while true do
                    task.wait(1)
                    v1_0 = tick()
                    v1_1, v1_2, v1_3 = v0(pairs(v148))
                    for v1_4, v1_5 in v1_1, v1_2, v1_3 do
                      _cf1 = true
                      repeat
                        if not (v1_4) then _cf1 = false; break end
                        if not (v1_4.Parent) then _cf1 = false; break end
                        v1_6 = v1_5.time
                        v1_6 = (v1_0 - v1_6)
                        if (1 < v1_6) then _cf1 = false end
                      until true
                      if not _cf1 then
                        v148[v1_4] = nil
                      end
                    end
                  end
                end)
              end

              v150 = function(a1_1, a1_2)
                local _cf1
                local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9
                if not v142_2.VisibilityCheck then
                  return true
                end
                if not a1_1 then
                  return false
                end
                v1_2 = tick()
                v1_3 = v148[a1_1]
                if v1_3 then
                  v1_4 = v1_3.time
                  v1_5 = v149
                  if (v1_2 - v1_4) < v1_5 then
                    return v1_3.result
                  end
                end
                if v147.FilterDescendantsInstances then
                  v1_4 = v147.FilterDescendantsInstances[1]
                  v1_5 = v137_2.Character
                  if v1_4 ~= v1_5 then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v1_4 = v147
                  v1_5 = {}
                  v1_7 = v138_2
                  v1_5[1] = v137_2.Character
                  v1_5[2] = v1_7
                  v1_4.FilterDescendantsInstances = v1_5
                end
                v1_4 = v138_2.CFrame.Position
                v1_5 = a1_1.Position
                v1_6 = v136_2
                v1_9 = (v1_5 - v1_4)
                v1_6 = v1_6:Raycast(v1_4, v1_9, v147)
                if v1_6 then
                  v1_7 = v1_6.Instance:IsDescendantOf(a1_2)
                else
                  v1_7 = true
                end
                v1_8 = v148
                v1_9 = {result = v1_7, time = v1_2}
                v1_8[a1_1] = v1_9
                return v1_7
              end

              v151 = function(a1_1, a1_2)
                local v1_2, v1_3
                if not v142_2.TeamCheck then
                  return false
                end
                if a1_1.Team and a1_2.Team then
                  v1_2 = a1_1.Team
                  v1_3 = a1_2.Team
                  v1_2 = (v1_2 == v1_3)
                  return v1_2
                end
                if a1_1.TeamColor and a1_2.TeamColor then
                  v1_2 = a1_1.TeamColor
                  v1_3 = a1_2.TeamColor
                  v1_2 = (v1_2 == v1_3)
                  return v1_2
                end
                return false
              end

              v152 = function(a1_1)
                local v1_1, v1_3
                if a1_1 then
                  v1_3 = v142_2.TargetPart
                  v1_1 = a1_1:FindFirstChild(v1_3)
                else
                  v1_1 = a1_1
                end
                return v1_1
              end

              v153 = function(a1_1)
                local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14
                local v1_15, v1_17, v1_18, v1_19
                v1_1 = v145_2()
                v1_2 = nil
                v1_3 = nil
                v1_4 = v142_2.FOVSize
                if not v1_4 then
                  v1_4 = 100
                end
                v1_4 = (v1_4 ^ 2)
                v1_5, v1_6, v1_7 = v0(ipairs(v133_3:GetPlayers()))
                for v1_8, v1_9 in v1_5, v1_6, v1_7 do
                  if v1_9 ~= v137_2 and not v151(v137_2, v1_9) then
                    v1_11 = v1_9
                    v1_10 = v101(v1_11)
                    if v1_10 then
                      v1_11 = v1_10:FindFirstChildOfClass("Humanoid")
                    else
                      v1_11 = v1_10
                    end
                    if v1_11 then
                      v1_12 = v1_11.Health
                      if 0 < v1_12 then
                        v1_12 = v152(v1_10)
                        if v1_12 and v150(v1_12, v1_10) then
                          v1_13 = v138_2
                          v1_15 = v1_12.Position
                          v1_13, v1_14 = v1_13:WorldToViewportPoint(v1_15)
                          if v1_14 then
                            v1_15 = v146
                            v1_17 = Vector2.new
                            v1_18 = v1_13.X
                            v1_19 = v1_13.Y
                            v1_15 = v1_15(v1_1, v1_17(v1_18, v1_19))
                            if (a1_1 or v1_15 <= v1_4) and (not v1_3 or v1_15 < v1_3) then
                              v1_3 = v1_15
                              v1_2 = v1_9
                            end
                          end
                        end
                      end
                    end
                  end
                end
                return v1_2
              end

              v154 = function(a1_1)
                local _cf1
                local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
                if not a1_1 then
                  return nil
                end
                v1_1 = v101(a1_1)
                if not v1_1 then
                  return nil
                end
                v1_2 = v152(v1_1)
                if not v1_2 then
                  return nil
                end
                v1_3 = v1_2.Position
                v1_4 = v1_2.AssemblyLinearVelocity
                if not v1_4 then
                  v1_4 = v1_2.Velocity
                  if not v1_4 then
                    v1_4 = Vector3.zero
                  end
                end
                v1_5 = v142_2.PredictionAmount
                if not v1_5 then
                  v1_5 = 0
                end
                _cf1 = true
                repeat
                  if not (0 < v1_5) then _cf1 = false; break end
                  v1_6 = (v1_4 * v1_5)
                  v1_6 = (v1_3 + v1_6)
                  if (not v1_6) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_6 = v1_3
                end
                v1_7 = v142_2.HeadOffset
                if not v1_7 then
                  v1_7 = Vector3.zero
                end
                return (v1_6 + v1_7)
              end
              v155 = false
              v156 = nil
              v157 = nil
              v158 = {plr = nil, time = 0}
              do
                v134_3.RenderStepped:Connect(function(a1_1)
                  local _cf1
                  local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
                  v1_1 = v136_2.CurrentCamera
                  if not v1_1 then
                    v1_1 = v138_2
                  end
                  v138_2 = v1_1
                  if v143_2 then
                    v143_2.Position = v145_2()
                    v143_2.Radius = v142_2.FOVSize
                    v143_2.Transparency = v142_2.FOVTransparency
                    v143_2.Color = v142_2.FOVColor
                    v1_1 = v143_2
                    v1_2 = v142_2.ShowFOV
                    if v1_2 then
                      v1_2 = v142_2.FOVSize
                      v1_2 = not (0 >= v1_2)
                    end
                    v1_1.Visible = v1_2
                  end
                  if v142_2.Tracker then
                    v1_1 = tick()
                    v1_2 = v158.plr
                    v1_3 = v158.time
                    v1_3 = (v1_1 - v1_3)
                    _cf1 = true
                    repeat
                      if not (0.12 >= v1_3) then _cf1 = false; break end
                      if not (v1_2) then _cf1 = false; break end
                      v1_3 = v1_2.Parent
                      if (not v1_3) then _cf1 = false end
                    until true
                    if not _cf1 then
                      v1_2 = v153(false)
                      v158.plr = v1_2
                      v1_3 = v158
                      v1_3.time = v1_1
                    end
                    if v1_2 then
                      v1_3 = v101(v1_2)
                    else
                      v1_3 = v1_2
                    end
                    if v1_3 then
                      v1_4 = v152(v1_3)
                      if v1_4 then
                        v1_5 = v145_2()
                        v1_6 = v138_2
                        v1_8 = v1_4.Position
                        v1_6, v1_7 = v1_6:WorldToViewportPoint(v1_8)
                        if v1_7 then
                          v144_2.From = v1_5
                          v1_8 = v144_2
                          v1_9 = Vector2.new
                          v1_10 = v1_6.X
                          v1_11 = v1_6.Y
                          v1_12 = v142_2.TrackerYOffset
                          if not v1_12 then
                            v1_12 = 0
                          end
                          v1_11 = (v1_11 + v1_12)
                          v1_8.To = v1_9(v1_10, v1_11)
                          v1_8 = v144_2
                          v1_9 = v142_2.TrackerThickness
                          if not v1_9 then
                            v1_9 = 1.5
                          end
                          v1_8.Thickness = v1_9
                          v1_8 = v144_2
                          v1_9 = v142_2.TrackerColor
                          if not v1_9 then
                            v1_9 = Color3.fromRGB(255, 255, 255)
                          end
                          v1_8.Color = v1_9
                          v144_2.Visible = true
                        else
                          v144_2.Visible = false
                        end
                      end
                    else
                      v144_2.Visible = false
                    end
                  else
                    v144_2.Visible = false
                  end
                  if v142_2.Enabled then
                    if v155 then
                      v1_1 = v156
                      if v1_1 then
                        v1_2 = v156
                        v1_1 = v101(v1_2)
                      end
                      if v1_1 then
                        v1_2 = v1_1:FindFirstChildOfClass("Humanoid")
                      else
                        v1_2 = v1_1
                      end
                      if not v1_2 then
                        v156 = v153(false)
                      end
                      if v156 then
                        v1_3 = v154(v156)
                        if v1_3 then
                          v1_4 = v138_2.CFrame.Position
                          v1_5 = CFrame.new(v1_4, v1_3)
                          v1_6 = v142_2.Type
                          if not v1_6 then
                            v1_6 = "vector"
                          end
                          if v1_6 == "memory" then
                            v138_2.CFrame = v1_5
                          else
                            v1_6 = math.clamp
                            v1_7 = v142_2.Smoothness
                            if not v1_7 then
                              v1_7 = 0
                            end
                            v1_6 = v1_6((1 - v1_7), 0, 1)
                            v1_7 = (1 - v1_6)
                            v1_8 = math.max(a1_1, 0.004166666666666667)
                            v1_8 = (v1_8 * 60)
                            v1_7 = (v1_7 ^ v1_8)
                            v1_7 = (1 - v1_7)
                            v138_2.CFrame = v138_2.CFrame:Lerp(v1_5, v1_7)
                          end
                        end
                      end
                    end
                  else
                    v156 = nil
                  end
                end)
              end
              do
                v135_2.InputBegan:Connect(function(a1_1, a1_2)
                  local v1_2, v1_3
                  if v142_2.MouseButton then
                    v1_2 = a1_1.UserInputType
                    v1_3 = v142_2.MouseButton
                    if v1_2 == v1_3 then
                      if not v157 then
                        v157 = "Mouse"
                        v155 = true
                      end
                      return
                    end
                  end
                  if v142_2.Keybind then
                    v1_2 = a1_1.KeyCode
                    v1_3 = v142_2.Keybind
                    if v1_2 == v1_3 then
                      if not v157 then
                        v157 = "Key"
                        v155 = true
                      end
                      return
                    end
                  end
                end)
              end
              do
                v135_2.InputEnded:Connect(function(a1_1, a1_2)
                  local v1_2, v1_3
                  if v157 == "Mouse" and v142_2.MouseButton then
                    v1_2 = a1_1.UserInputType
                    v1_3 = v142_2.MouseButton
                    if v1_2 == v1_3 then
                      v155 = false
                      v157 = nil
                      return
                    end
                  end
                  if v157 == "Key" and v142_2.Keybind then
                    v1_2 = a1_1.KeyCode
                    v1_3 = v142_2.Keybind
                    if v1_2 == v1_3 then
                      v155 = false
                      v157 = nil
                      return
                    end
                  end
                end)
              end
              v161 = {Side = "Right", Name = "Default Aimbot"}
              v159 = v95:Section(v161)
              v162 = {Text = "Default Aimbot"}
              v159:Header(v162)
              v161 = v159
              v160 = v161.Toggle
              v162 = {Name = "Enable"}
              v163 = v55
              v165 = v142_2.Enabled
              v162.Default = v163("Pvp_Aim_Enabled", v165)
              v163 = function(a1_1)
                v142_2.Enabled = a1_1
                v56("Pvp_Aim_Enabled", a1_1)
                if not a1_1 then
                  v155 = false
                  v157 = nil
                  v156 = nil
                end
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Enabled")
              v161 = v159
              v160 = v161.Toggle
              v162 = {Name = "Team Check"}
              v163 = v55
              v165 = v142_2.TeamCheck
              v162.Default = v163("Pvp_Aim_TeamCheck", v165)
              v163 = function(a1_1)
                v142_2.TeamCheck = a1_1
                v56("Pvp_Aim_TeamCheck", a1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_TeamCheck")
              v161 = v159
              v160 = v161.Toggle
              v162 = {Name = "Show FOV"}
              v163 = v55
              v165 = v142_2.ShowFOV
              v162.Default = v163("Pvp_Aim_ShowFOV", v165)
              v163 = function(a1_1)
                v142_2.ShowFOV = a1_1
                v56("Pvp_Aim_ShowFOV", a1_1)
                if v143_2 then
                  v143_2.Visible = a1_1
                end
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_ShowFOV")
              v161 = v159
              v160 = v161.Toggle
              v162 = {Name = "Show Tracker"}
              v163 = v55
              v165 = v142_2.Tracker
              v162.Default = v163("Pvp_Aim_Tracker", v165)
              v163 = function(a1_1)
                v142_2.Tracker = a1_1
                v56("Pvp_Aim_Tracker", a1_1)
                if not a1_1 and v144_2 then
                  v144_2.Visible = false
                end
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Tracker")
              v161 = v159
              v160 = v161.Toggle
              v162 = {Name = "Visibility Check"}
              v163 = v55
              v165 = v142_2.VisibilityCheck
              v162.Default = v163("Pvp_Aim_VisCheck", v165)
              v163 = function(a1_1)
                v142_2.VisibilityCheck = a1_1
                v56("Pvp_Aim_VisCheck", a1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_VisCheck")
              v161 = v159
              v160 = v161.Slider
              v162 = {Name = "FOV Size"}
              v163 = v55
              v165 = v142_2.FOVSize
              v162.Default = v163("Pvp_Aim_FOVSize", v165)
              v162.Minimum = 5
              v162.Maximum = 800
              v162.Precision = 0
              v162.Suffix = " px"
              v163 = function(a1_1)
                local v1_1, v1_2
                v1_1 = math.floor
                v1_2 = tonumber(a1_1)
                if not v1_2 then
                  v1_2 = 100
                end
                v1_1 = v1_1(v1_2)
                v142_2.FOVSize = v1_1
                v56("Pvp_Aim_FOVSize", v1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_FOVSize")
              v161 = v159
              v160 = v161.Slider
              v162 = {Name = "Smoothness"}
              v163 = v55
              v165 = v142_2.Smoothness
              v162.Default = v163("Pvp_Aim_Smoothness", v165)
              v162.Minimum = 0
              v162.Maximum = 1
              v162.Precision = 2
              v163 = function(a1_1)
                local v1_1
                v1_1 = tonumber(a1_1)
                if not v1_1 then
                  v1_1 = 0.5
                end
                v142_2.Smoothness = v1_1
                v56("Pvp_Aim_Smoothness", v1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Smoothness")
              v161 = v159
              v160 = v161.Slider
              v162 = {Name = "Prediction"}
              v163 = v55
              v165 = v142_2.PredictionAmount
              v162.Default = v163("Pvp_Aim_Prediction", v165)
              v162.Minimum = 0
              v162.Maximum = 1
              v162.Precision = 2
              v163 = function(a1_1)
                local v1_1
                v1_1 = tonumber(a1_1)
                if not v1_1 then
                  v1_1 = 0
                end
                v142_2.PredictionAmount = v1_1
                v56("Pvp_Aim_Prediction", v1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Prediction")
              v161 = v159
              v160 = v161.Dropdown
              v162 = {Name = "Target Part"}
              v164 = {"Head", "HumanoidRootPart", "Torso"}
              v162.Options = v164
              v163 = v55
              v165 = v142_2.TargetPart
              v162.Default = v163("Pvp_Aim_TargetPart", v165)
              v163 = function(a1_1)
                local _cf1
                local v1_1, v1_2, v1_4
                v1_1 = type(a1_1)
                _cf1 = true
                repeat
                  if not (v1_1 == "table") then _cf1 = false; break end
                  v1_1 = a1_1[1]
                  if (not v1_1) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_1 = a1_1
                end
                v142_2.TargetPart = tostring(v1_1)
                v1_2 = v56
                v1_4 = tostring
                v1_2("Pvp_Aim_TargetPart", v1_4(v1_1))
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_TargetPart")
              v161 = v159
              v160 = v161.Dropdown
              v162 = {Name = "Aimbot Button"}
              v164 = {
                "M1",
                "M2",
                "E",
                "X",
              }
              v162.Options = v164
              v162.Default = v55("Pvp_Aim_Button", v139_2)
              v163 = function(a1_1)
                local _cf1
                local v1_1, v1_2
                v155 = false
                v157 = nil
                v156 = nil
                v142_2.Keybind = nil
                v142_2.MouseButton = nil
                v1_1 = string.upper
                v1_2 = type(a1_1)
                _cf1 = true
                repeat
                  if not (v1_2 == "table") then _cf1 = false; break end
                  v1_2 = tostring(a1_1[1])
                  if (not v1_2) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_2 = tostring(a1_1)
                end
                v1_1 = v1_1(v1_2)
                v56("Pvp_Aim_Button", v1_1)
                if v1_1 == "E" then
                  v142_2.Keybind = Enum.KeyCode.E
                elseif v1_1 == "X" then
                  v142_2.Keybind = Enum.KeyCode.X
                elseif v1_1 == "M1" then
                  v142_2.MouseButton = Enum.UserInputType.MouseButton1
                else
                  v142_2.MouseButton = Enum.UserInputType.MouseButton2
                end
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Button")
              v161 = v159
              v160 = v161.Dropdown
              v162 = {Name = "Aimbot Type"}
              v164 = {"vector", "memory"}
              v162.Options = v164
              v163 = v55
              v165 = v142_2.Type
              v162.Default = v163("Pvp_Aim_Type", v165)
              v163 = function(a1_1)
                local _cf1
                local v1_1, v1_2
                v1_1 = tostring
                v1_2 = type(a1_1)
                _cf1 = true
                repeat
                  if not (v1_2 == "table") then _cf1 = false; break end
                  v1_2 = a1_1[1]
                  if (not v1_2) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_2 = a1_1
                end
                v1_1 = v1_1(v1_2):lower()
                if v1_1 ~= "vector" and v1_1 ~= "memory" then
                  v1_1 = "vector"
                end
                v142_2.Type = v1_1
                v56("Pvp_Aim_Type", v1_1)
              end
              v162.Callback = v163
              v160(v161, v162, "Pvp_Aim_Type")
            end
          end
          do
            local v133_4, v135_3, v136_3, v137_3, v138_3, v142_3, v143_3, v144_3
            v133_4 = {
              Loop = false,
              AttackOnShoot = false,
              NoEffects = true,
              AutoWallbang = true,
              TeamCheck = true,
              AutoEquip = true,
              AimPart = "Head",
              ShotsPerTarget = 3,
              LoopDelay = 60,
            }
            v134_3 = {Running = false}
            v110.KillAllConfig = v133_4
            v110.KillAllState = v134_3
            v135_3 = function(a1_1)
              local v1_1, v1_2, v1_3
              if not a1_1 then
                return false
              end
              v1_1 = v82.LocalPlayer
              if not v1_1 then
                return false
              end
              if v1_1.Team and a1_1.Team then
                v1_2 = v1_1.Team
                v1_3 = a1_1.Team
                v1_2 = (v1_2 == v1_3)
                return v1_2
              end
              if v1_1.TeamColor and a1_1.TeamColor then
                v1_2 = v1_1.TeamColor
                v1_3 = a1_1.TeamColor
                if v1_2 == v1_3 and v1_1.TeamColor.Name ~= "White" then
                  return true
                end
              end
              return false
            end

            v136_3 = function()
              local _cf1
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
              local v1_14, v1_15, v1_16
              v1_0 = {}
              v1_1 = v82.LocalPlayer
              if not v1_1 then
                return v1_0
              end
              v1_2, v1_3, v1_4 = v0(ipairs(v82:GetPlayers()))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_6 ~= v1_1 then
                  v1_7 = v133_4.TeamCheck
                  if not v1_7 or (not v135_3(v1_6)) then
                    v1_8 = v1_6
                    v1_7 = v101(v1_8)
                    if v1_7 then
                      v1_8 = v1_7:FindFirstChildOfClass("Humanoid")
                    else
                      v1_8 = v1_7
                    end
                    if v1_8 then
                      v1_9 = v1_8.Health
                      if 0 < v1_9 and not v1_7:FindFirstChildOfClass("ForceField") then
                        v1_9 = nil
                        if v133_4.AimPart == "Head" then
                          v1_9 = v1_7:FindFirstChild("Head")
                        elseif v133_4.AimPart == "HumanoidRootPart" then
                          v1_10 = v1_7:FindFirstChild("HumanoidRootPart")
                          if not v1_10 then
                            v1_10 = v1_7:FindFirstChild("Torso")
                            if not v1_10 then
                              v1_10 = v1_7:FindFirstChild("UpperTorso")
                              v1_9 = v1_10
                            else
                              v1_9 = v1_10
                            end
                          else
                            v1_9 = v1_10
                          end
                        elseif v133_4.AimPart == "Random" then
                          v1_10 = {}
                          v1_11, v1_12, v1_13 = v0(ipairs(v1_7:GetChildren()))
                          for v1_14, v1_15 in v1_11, v1_12, v1_13 do
                            if v1_15:IsA("BasePart") then
                              v1_16 = v1_15.Name
                              _cf1 = true
                              repeat
                                if not (v1_16 ~= "Head") then _cf1 = false; break end
                                v1_16 = v1_15.Name:find("Torso")
                                if not (not v1_16) then _cf1 = false; break end
                                v1_16 = v1_15.Name:find("Arm")
                                if not (not v1_16) then _cf1 = false; break end
                                if (v1_15.Name:find("Leg")) then _cf1 = false end
                              until true
                              if not _cf1 then
                                table.insert(v1_10, v1_15)
                              end
                            end
                          end
                          v1_11 = #v1_10
                          _cf1 = true
                          repeat
                            if not (0 < v1_11) then _cf1 = false; break end
                            v1_11 = math.random
                            v1_13 = #v1_10
                            v1_11 = v1_11(1, v1_13)
                            v1_11 = v1_10[v1_11]
                            if (not v1_11) then _cf1 = false end
                          until true
                          if not _cf1 then
                            v1_11 = v1_7:FindFirstChild("Head")
                            v1_9 = v1_11
                          else
                            v1_9 = v1_11
                          end
                        end
                        if not v1_9 then
                          v1_10 = v1_7:FindFirstChild("Head")
                          if not v1_10 then
                            v1_10 = v1_7:FindFirstChild("HumanoidRootPart")
                            v1_9 = v1_10
                          else
                            v1_9 = v1_10
                          end
                        end
                        if v1_9 then
                          table.insert(v1_0, v1_9)
                        end
                      end
                    end
                  end
                end
              end
              return v1_0
            end
            do
              v110.AddDirProvider(function(a1_1, a1_2, a1_3, a1_4)
                local _cf1
                local v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14, v1_15, v1_16
                local v1_17, v1_18, v1_19, v1_20
                if not v133_4.AttackOnShoot then
                  return nil
                end
                v1_4 = v136_3()
                v1_5 = #v1_4
                if v1_5 == 0 then
                  return nil
                end
                v1_5 = v82.LocalPlayer
                v1_6 = v1_5.Character
                v1_7 = v1_5.CameraMode
                v1_8 = Enum.CameraMode.LockFirstPerson
                v1_7 = (v1_7 == v1_8)
                if not v1_7 and v1_6 then
                  v1_8 = v1_6:FindFirstChild("Head")
                  if v1_8 then
                    v1_8 = v97.CFrame.Position
                    v1_9 = v1_6.Head.Position
                    v1_8 = (v1_8 - v1_9)
                    v1_8 = v1_8.Magnitude
                    v1_7 = not (v1_8 >= 1.6)
                  end
                end
                _cf1 = true
                repeat
                  if not (v1_7) then _cf1 = false; break end
                  v1_8 = v97.CFrame.Position
                  if (not v1_8) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_8 = v110.GetMuzzlePos(a1_2, a1_4)
                  if not v1_8 then
                    v1_8 = v97.CFrame.Position
                  end
                end
                v1_9 = math.clamp
                v1_10 = v133_4.ShotsPerTarget
                if not v1_10 then
                  v1_10 = 3
                end
                v1_9 = v1_9(v1_10, 1, 10)
                v1_10 = {}
                v1_11, v1_12, v1_13 = v0(ipairs(v1_4))
                for v1_14, v1_15 in v1_11, v1_12, v1_13 do
                  if v1_15 and v1_15.Parent then
                    v1_16 = v1_15.Position
                    v1_16 = (v1_16 - v1_8)
                    v1_16 = v1_16.Unit
                    v1_17 = 1
                    v1_18 = v1_9
                    v1_19 = 1
                    for v1_20 = v1_17, v1_18, v1_19 do
                      table.insert(v1_10, v1_16)
                    end
                  end
                end
                v1_11 = #v1_10
                if 0 < v1_11 then
                  return v1_10
                end
                return nil
              end)
            end

            v137_3 = function(a1_1)
              local _cf1
              local v1_1, v1_2
              if not a1_1 or (not a1_1:IsA("Tool")) then
                return false
              end
              v1_1 = a1_1:FindFirstChild("GunScript_Local")
              if v1_1 or (a1_1:FindFirstChild("Setting")) then
                return true
              end
              v1_1 = a1_1:FindFirstChild("Handle")
              if not v1_1 then
                v1_1 = a1_1:FindFirstChild("Gun")
              end
              if v1_1 then
                v1_2 = v1_1:FindFirstChild("GunFirePoint")
                _cf1 = true
                repeat
                  if not (not v1_2) then _cf1 = false; break end
                  v1_2 = v1_1:FindFirstChild("FireSounds")
                  if not (not v1_2) then _cf1 = false; break end
                  if (v1_1:FindFirstChild("GunMuzzlePoint")) then _cf1 = false end
                until true
                if not _cf1 then
                  return true
                end
              end
              return false
            end

            v138_3 = function()
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
              v1_0 = v82.LocalPlayer
              v1_1 = v1_0.Character
              if not v1_1 then
                v1_1 = workspace
                v1_3 = v1_0.Name
                v1_1 = v1_1:FindFirstChild(v1_3)
              end
              if not v1_1 then
                return nil
              end
              v1_2 = v102()
              if v137_3(v1_2) then
                return v1_2
              end
              v1_3 = v1_0:FindFirstChildOfClass("Backpack")
              if v1_3 then
                v1_4, v1_5, v1_6 = v0(ipairs(v1_3:GetChildren()))
                for v1_7, v1_8 in v1_4, v1_5, v1_6 do
                  if v137_3(v1_8) then
                    v1_8.Parent = v1_1
                    task.wait(0.08)
                    return v1_8
                  end
                end
              end
              return nil
            end
            v139_2 = nil
            v140_2 = function()
              local v1_0, v1_1, v1_2, v1_3
              if v139_2 then
                return v139_2
              end
              v1_0, v1_1 = pcall(function()
                return game:GetService("ReplicatedStorage"):WaitForChild("Modules", 2):WaitForChild("RemoteHandler", 2)
              end)
              if v1_0 and v1_1 then
                v1_2, v1_3 = pcall(require, v1_1)
                if v1_2 and type(v1_3) == "table" and type(v1_3.Fire) == "function" then
                  v139_2 = v1_3
                  return v1_3
                end
              end
              return nil
            end

            v141_2 = function()
              local v1_0, v1_1, v1_2, v1_3
              v1_0, v1_1 = pcall(function()
                return workspace:GetServerTimeNow()
              end)
              if not v1_0 or (type(v1_1) ~= "number") then
                v1_1 = os.time()
              end
              v1_2 = 0
              do
                pcall(function()
                  local v2_0
                  v2_0 = v82.LocalPlayer.UserId
                  if not v2_0 then
                    v2_0 = 0
                  end
                  v1_2 = v2_0
                end)
              end
              v1_3 = (v1_2 % 10)
              v1_3 = (v1_3 + 3)
              return (v1_1 * v1_3)
            end

            v142_3 = function(a1_1)
              local v1_1
              v1_1 = {DropOff = false, ZeroDist = 1000, FullDist = 100}
              pcall(function()
                local v2_0, v2_1, v2_2, v2_3
                v2_0 = a1_1
                if v2_0 then
                  v2_0 = a1_1:FindFirstChild("Setting")
                end
                if v2_0 and v2_0:IsA("ModuleScript") then
                  v2_1 = require(v2_0)
                  if type(v2_1) == "table" then
                    if v2_1.DamageDropOffEnabled ~= nil then
                      v2_2 = v1_1
                      v2_3 = v2_1.DamageDropOffEnabled
                      v2_3 = (v2_3 == true)
                      v2_2.DropOff = v2_3
                    end
                    if type(v2_1.ZeroDamageDistance) == "number" then
                      v1_1.ZeroDist = v2_1.ZeroDamageDistance
                    end
                    if type(v2_1.FullDamageDistance) == "number" then
                      v1_1.FullDist = v2_1.FullDamageDistance
                    end
                  end
                end
              end)
              return v1_1
            end

            v143_3 = function(a1_1, a1_2, a1_3, a1_4, a1_5, a1_6, a1_7)
              local _cf1
              local v1_7, v1_8, v1_9
              _cf1 = true
              repeat
                if not (a1_4) then _cf1 = false; break end
                if not (a1_4.Parent) then _cf1 = false; break end
                v1_7 = a1_4.Health
                if (0 >= v1_7) then _cf1 = false end
              until true
              if not _cf1 then
                return false
              end
              if not a1_5 or not a1_5.Parent then
                return false
              end
              v1_7 = a1_5.Position
              v1_8 = (v1_7 - a1_2)
              v1_8 = v1_8.Magnitude
              v1_9 = a1_3:FindFirstChild("HumanoidRootPart")
              if not v1_9 then
                v1_9 = a1_3:FindFirstChild("Head")
                if not v1_9 then
                  v1_9 = a1_5
                end
              end
              return pcall(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_10, v2_11, v2_12, v2_13
                v2_0 = a1_1.Fire
                v2_1 = "InflictTarget"
                v2_2 = a1_2
                v2_3 = a1_7
                v2_4 = a1_4
                v2_5 = v1_9
                v2_6 = {}
                v2_10 = v1_8
                v2_11 = a1_6.DropOff
                v2_12 = a1_6.ZeroDist
                v2_13 = a1_6.FullDist
                v2_6[1] = nil
                v2_6[2] = nil
                v2_6[3] = nil
                v2_6[4] = v2_10
                v2_6[5] = v2_11
                v2_6[6] = v2_12
                v2_6[7] = v2_13
                v2_0(v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, a1_5, v1_7)
              end)
            end

            v144_3 = function()
              local _cf1
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
              local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
              local v1_20, v1_21, v1_22
              v1_0 = v82.LocalPlayer
              v1_1 = v1_0.Character
              if not v1_1 then
                v1_1 = workspace
                v1_3 = v1_0.Name
                v1_1 = v1_1:FindFirstChild(v1_3)
              end
              if not v1_1 then
                return 0, "No character"
              end
              v1_2 = v102()
              if not v137_3(v1_2) and v133_4.AutoEquip then
                v1_2 = v138_3()
              end
              if not v137_3(v1_2) then
                return 0, "No weapon"
              end
              v1_3 = v136_3()
              v1_4 = #v1_3
              if v1_4 == 0 then
                return 0, "No targets"
              end
              v1_6 = "Handle"
              v1_4 = v1_2:FindFirstChild(v1_6)
              if not v1_4 then
                v1_6 = "Gun"
                v1_4 = v1_2:FindFirstChild(v1_6)
                if not v1_4 then
                  v1_6 = "BasePart"
                  v1_4 = v1_2:FindFirstChildWhichIsA(v1_6)
                  if not v1_4 then
                    v1_6 = "HumanoidRootPart"
                    v1_4 = v1_1:FindFirstChild(v1_6)
                  end
                end
              end
              if v1_4 then
                v1_5 = v1_4:FindFirstChild("GunFirePoint")
              else
                v1_5 = v1_4
              end
              if v1_5 then
                v1_6 = v1_5:IsA("Attachment")
                if not v1_6 then
                  if v1_4 then
                    v1_6 = v1_4:FindFirstChildOfClass("Attachment")
                    v1_5 = v1_6
                  else
                    v1_5 = v1_4
                  end
                end
              end
              _cf1 = true
              repeat
                if not (v1_5) then _cf1 = false; break end
                v1_6 = v1_5:IsA("Attachment")
                if not (v1_6) then _cf1 = false; break end
                v1_6 = v1_5.WorldPosition
                if (not v1_6) then _cf1 = false end
              until true
              if not _cf1 then
                _cf1 = true
                repeat
                  if not (v1_4) then _cf1 = false; break end
                  v1_6 = v1_4:IsA("BasePart")
                  if not (v1_6) then _cf1 = false; break end
                  v1_6 = v1_4.Position
                  if (not v1_6) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_6 = v97
                  _cf1 = true
                  repeat
                    if not (v1_6) then _cf1 = false; break end
                    v1_6 = v97.CFrame.Position
                    if (not v1_6) then _cf1 = false end
                  until true
                  if not _cf1 then
                    v1_6 = Vector3.zero
                  end
                end
              end
              v1_7 = v140_2()
              if not v1_7 then
                return 0, "No RemoteHandler"
              end
              v1_8 = v142_3(v1_2)
              v1_9 = v141_2()
              v1_10 = math.clamp
              v1_11 = v133_4.ShotsPerTarget
              if not v1_11 then
                v1_11 = 3
              end
              v1_10 = v1_10(v1_11, 1, 10)
              v1_11 = 0
              v1_12, v1_13, v1_14 = v0(ipairs(v1_3))
              for v1_15, v1_16 in v1_12, v1_13, v1_14 do
                if v1_16 and v1_16.Parent then
                  v1_17 = v1_16.Parent
                  if v1_17 then
                    v1_18 = v1_17:FindFirstChildOfClass("Humanoid")
                  else
                    v1_18 = v1_17
                  end
                  if v1_18 then
                    v1_19 = v1_18.Health
                    if 0 < v1_19 then
                      v1_19 = 1
                      v1_20 = v1_10
                      v1_21 = 1
                      for v1_22 = v1_19, v1_20, v1_21 do
                        if v143_3(v1_7, v1_6, v1_17, v1_18, v1_16, v1_8, v1_9) then
                          v1_11 = (v1_11 + 1)
                        end
                      end
                    end
                  end
                end
                if (v1_15 % 15) == 0 then
                  task.wait()
                end
              end
              if 0 < v1_11 then
                v1_12 = #v1_3
                return v1_12, "OK"
              end
              return 0, "Execution failed"
            end
            do
              task.spawn(function()
                local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
                v1_0 = false
                while true do
                  if v133_4.Loop then
                    v134_3.Running = true
                    v1_1, v1_2, v1_3 = pcall(v144_3)
                    if not v1_1 then
                      v1_3 = "Execution failed"
                      v1_2 = 0
                    end
                    if v1_3 == "No weapon" then
                      if not v1_0 then
                        v1_0 = true
                        v52("Оружие", "Возьмите оружие в руки для работы Kill All!")
                      end
                    else
                      if v1_3 ~= "No weapon" then
                        v1_0 = false
                      end
                    end
                    v1_4 = task.wait
                    v1_5 = math.max
                    v1_6 = 0.02
                    v1_7 = v133_4.LoopDelay
                    if not v1_7 then
                      v1_7 = 60
                    end
                    v1_7 = (v1_7 / 1000)
                    v1_4(v1_5(v1_6, v1_7))
                    continue
                  end
                  v134_3.Running = false
                  v1_0 = false
                  task.wait(0.2)
                end
              end)
            end
            v147_2 = {Side = "Right", Name = "Simultaneous Kill All"}
            v145_3 = v95:Section(v147_2)
            v148_2 = {Text = "Simultaneous Mass Kill"}
            v145_3:Header(v148_2)
            v145_3:Toggle({
              Name = "Kill All (Loop)",
              Default = false,
              Callback = function(enabled)
                v133_4.Loop = enabled
                if enabled then
                  v52("Combat", "Kill All Loop: ACTIVE — hitting all enemies simultaneously!")
                else
                  v134_3.Running = false
                  v52("Combat", "Kill All Loop: DISABLED")
                end
              end,
            })
            v148_2 = {Name = "Kill All (Instant Once)"}
            v149_2 = function()
              do
                task.spawn(function()
                  local v2_0, v2_1, v2_2, v2_4, v2_6
                  v2_0, v2_1 = v144_3()
                  if v2_1 == "No weapon" then
                    v52("Оружие", "Возьмите оружие в руки! В инвентаре нет огнестрела.")
                  elseif v2_1 == "No targets" then
                    v52("Kill All", "Нет подходящих целей (проверьте Team Check)")
                  elseif v2_0 then
                    if 0 < v2_0 then
                      v2_2 = v52
                      v2_4 = string.format
                      v2_2("Kill All", v2_4("Стрельба по всем: %d целей одновременно!", v2_0))
                    end
                  else
                    v2_2 = v52
                    v2_4 = string.format
                    v2_6 = tostring
                    v2_2("Kill All", v2_4("Статус: %s", v2_6(v2_1)))
                  end
                end)
              end
            end
            v148_2.Callback = v149_2
            v145_3:Button(v148_2)
            v145_3:Toggle({
              Name = "Attack On Manual Shoot",
              Default = false,
              Callback = function(enabled)
                v133_4.AttackOnShoot = enabled
                if enabled then
                  v113()
                  v118()
                  if v133_4.AutoWallbang and not v129 then
                    v131(true)
                  end
                  v52("Combat", "Attack On Shoot: ON — manual shots will strike all enemies at once!")
                end
              end,
            })

            v145_3:Toggle({
              Name = "Auto Wallbang",
              Default = v133_4.AutoWallbang,
              Callback = function(enabled)
                v133_4.AutoWallbang = enabled
              end,
            })

            v145_3:Toggle({
              Name = "Team Check",
              Default = v133_4.TeamCheck,
              Callback = function(enabled)
                v133_4.TeamCheck = enabled
              end,
            })

            v145_3:Toggle({
              Name = "Auto Equip Weapon",
              Default = v133_4.AutoEquip,
              Callback = function(enabled)
                v133_4.AutoEquip = enabled
              end,
            })

            v145_3:Dropdown({
              Name = "Aim Part",
              Options = {"Head", "HumanoidRootPart", "Random"},
              Default = v133_4.AimPart,
              Callback = function(selection)
                local _cf1
                local v1_1
                v1_1 = type(selection)
                _cf1 = true
                repeat
                  if not (v1_1 == "table") then _cf1 = false; break end
                  v1_1 = selection[1]
                  if (not v1_1) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_1 = selection
                end
                v133_4.AimPart = tostring(v1_1)
              end,
            })

            v145_3:Slider({
              Name = "Bullets Per Target",
              Default = v133_4.ShotsPerTarget,
              Minimum = 1,
              Maximum = 10,
              Precision = 0,
              Suffix = " rnd",
              Callback = function(value)
                local v1_1, v1_2, v1_3
                v1_1 = math.clamp
                v1_2 = math.floor
                v1_3 = tonumber(value)
                if not v1_3 then
                  v1_3 = 3
                end
                v1_2 = v1_2(v1_3)
                v133_4.ShotsPerTarget = v1_1(v1_2, 1, 10)
              end,
            })

            v145_3:Slider({
              Name = "Loop Speed",
              Default = v133_4.LoopDelay,
              Minimum = 20,
              Maximum = 500,
              Precision = 0,
              Suffix = " ms",
              Callback = function(value)
                local v1_1, v1_2
                v1_1 = math.floor
                v1_2 = tonumber(value)
                if not v1_2 then
                  v1_2 = 60
                end
                v133_4.LoopDelay = v1_1(v1_2)
              end,
            })
          end
        end
      end
      do
        local v135_4, v137_4, v140_3, v141_3, v142_4, v143_4, v144_4, v158_2, v170, v171, v172, v173
        local v174, v175, v176, v177, v178, v179, v180, v181, v182
        do
          local v134_4, v136_4, v139_3, v146_2, v150_2, v151_2, v152_2, v153_2, v154_2, v155_2, v156_2, v157_2
          local v166, v167, v168, v169
          v135_4 = {Name = "ESP", Image = "rbxassetid://7733774602"}
          v133_5 = v79:Tab(v135_4)
          v134_4 = game:GetService("Players")
          v135_4 = game:GetService("RunService")
          v136_4 = workspace
          v137_4 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
            if not a1_1 then
              a1_1 = 10
            end
            v1_1 = table.create
            _cf1 = true
            repeat
              if not (v1_1) then _cf1 = false; break end
              v1_1 = table.create(a1_1)
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = {}
            end
            v1_2 = 1
            v1_3 = a1_1
            v1_4 = 1
            for v1_5 = v1_2, v1_3, v1_4 do
              v1_6 = math.random(1, 62)
              if v1_6 <= 10 then
                v1_1[v1_5] = string.char((47 + v1_6))
              elseif v1_6 <= 36 then
                v1_1[v1_5] = string.char((54 + v1_6))
              else
                v1_1[v1_5] = string.char((60 + v1_6))
              end
            end
            return table.concat(v1_1)
          end

          v138_4 = function()
            local v1_0, v1_1
            if _G.RAIL_ESP_Camera and _G.RAIL_ESP_Camera.Parent then
              return _G.RAIL_ESP_Camera
            end
            v1_0 = _G
            v1_1 = v136_4.CurrentCamera
            if not v1_1 then
              v1_1 = v136_4:FindFirstChildOfClass("Camera")
            end
            v1_0.RAIL_ESP_Camera = v1_1
            return _G.RAIL_ESP_Camera
          end

          v139_3 = function()
            local v1_0, v1_1, v1_2
            do
              v1_0, v1_1 = pcall(function()
                local v2_0
                v2_0 = v136_4:FindFirstChild("Player")
                if not v2_0 then
                  v2_0 = v136_4:FindFirstChild("Players")
                  if not v2_0 then
                    v2_0 = v136_4:FindFirstChild("Characters")
                  end
                end
                return v2_0
              end)
            end
            if v1_0 and v1_1 then
              v1_2 = _G
              v1_2.RAIL_ESP_CharFolder = v1_1
              return v1_1
            end
            return nil
          end

          v140_3 = function(a1_1)
            local v1_1, v1_2, v1_4
            if not a1_1 then
              return nil
            end
            v1_1 = v134_4:GetPlayerFromCharacter(a1_1)
            if v1_1 then
              return v1_1
            end
            v1_2 = v134_4
            v1_4 = a1_1.Name
            v1_1 = v1_2:FindFirstChild(v1_4)
            if v1_1 then
              return v1_1
            end
            return nil
          end

          v141_3 = function()
            local v1_0, v1_1, v1_2, v1_3
            v1_0 = {}
            v1_1 = v134_4.LocalPlayer
            if v1_1 then
              v1_1 = v134_4.LocalPlayer.Character
            end
            v1_2 = v134_4.LocalPlayer
            if v1_2 then
              v1_2 = v134_4.LocalPlayer.Name
            end
            v1_3 = v139_3()
            if v1_3 then
              pcall(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4
                v2_0, v2_1, v2_2 = v0(ipairs(v1_3:GetChildren()))
                for v2_3, v2_4 in v2_0, v2_1, v2_2 do
                  if v2_4:IsA("Model") and v2_4 ~= v1_1 and v2_4.Name ~= v1_2 then
                    table.insert(v1_0, v2_4)
                  end
                end
              end)
            end
            do
              pcall(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7
                v2_0, v2_1, v2_2 = v0(ipairs(v134_4:GetPlayers()))
                for v2_3, v2_4 in v2_0, v2_1, v2_2 do
                  v2_5 = v134_4.LocalPlayer
                  if v2_4 ~= v2_5 and v2_4.Character and v2_4.Character ~= v1_1 then
                    v2_5 = table.find
                    v2_6 = v1_0
                    v2_7 = v2_4.Character
                    if not v2_5(v2_6, v2_7) then
                      v2_5 = table.insert
                      v2_6 = v1_0
                      v2_7 = v2_4.Character
                      v2_5(v2_6, v2_7)
                    end
                  end
                end
              end)
            end
            do
              pcall(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_7
                v2_0, v2_1, v2_2 = v0(ipairs(v136_4:GetChildren()))
                for v2_3, v2_4 in v2_0, v2_1, v2_2 do
                  if v2_4:IsA("Model") and v2_4 ~= v1_1 and v2_4.Name ~= v1_2 then
                    v2_5 = v134_4
                    v2_7 = v2_4.Name
                    if v2_5:FindFirstChild(v2_7) and not table.find(v1_0, v2_4) then
                      table.insert(v1_0, v2_4)
                    end
                  end
                end
              end)
            end
            return v1_0
          end
          v143_4 = v136_4
          v142_4 = v143_4.GetPropertyChangedSignal(v143_4, "CurrentCamera")
          v142_4:Connect(function()
            local v1_0
            v1_0 = _G
            v1_0.RAIL_ESP_Camera = nil
          end)

          v142_4 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
            v1_1 = "Hands"
            if a1_1 then
              v1_2, v1_3, v1_4 = v0(pairs(a1_1:GetChildren()))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_6:IsA("Tool") then
                  if v1_6:FindFirstChild("Handle") then
                    v1_1 = v1_6.Name
                  end
                  break
                end
              end
            end
            return v1_1
          end

          v143_4 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
            v1_2 = a1_1:FindFirstChild("Head")
            v1_3 = a1_2:FindFirstChild("Head")
            if not v1_2 or not v1_3 then
              return false
            end
            v1_4 = v1_3.Position
            v1_5 = v1_2.Position
            v1_4 = (v1_4 - v1_5)
            v1_4 = v1_4.Unit
            v1_8 = v1_2.CFrame.LookVector
            v1_6 = v1_4:Dot(v1_8)
            v1_7 = not (0.9 >= v1_6)
            return v1_7
          end

          v144_4 = function(a1_1)
            if not a1_1 or not a1_1.Team then
              return Color3.fromRGB(255, 255, 255)
            end
            return a1_1.Team.TeamColor.Color
          end
          v145_3 = {
            Enabled = v55("ESP_Enabled", false),
            TeamCheck = v55("ESP_TeamCheck", false),
            TeamColor = v55("ESP_TeamColor", false),
            TeamDisplay = v55("ESP_TeamDisplay", false),
            StatusIcons = v55("ESP_StatusIcons", true),
            GodmodeCheck = v55("ESP_GodmodeIcon", true),
            FlyCheck = v55("ESP_FlyIcon", true),
            InvisCheck = v55("ESP_InvisIcon", true),
            MaxDistance = 10000,
            FontSize = v55("ESP_FontSize", 11),
          }
          v146_2 = "FadeOut"
          v147_2 = {OnDistance = true, OnDeath = false, OnLeave = false}
          v145_3[v146_2] = v147_2
          v146_2 = "Options"
          v147_2 = {VisibleCheck = v55("ESP_VisibleCheck", false)}
          v145_3[v146_2] = v147_2
          v145_3.Weapon = v55("ESP_Weapon", false)
          v145_3.Combat = v55("ESP_CombatTimer", false)
          v145_3.Chams = v55("ESP_Chams", false)
          v145_3.Tracers = false
          v145_3.TracerFrom = "Bottom"
          v145_3.TracerThickness = 2
          v145_3.LookAt = false
          v147_2 = v54
          v148_2 = v55
          v150_2 = Color3.fromRGB
          v148_2 = v148_2("ESP_Color", v150_2(255, 255, 255))
          v149_2 = Color3.fromRGB
          v145_3.Color = v147_2(v148_2, v149_2(255, 255, 255))
          v145_3.NameType = v55("ESP_NameType", "Username")
          v145_3.DistanceUnit = v55("ESP_DistanceUnit", "Meters")
          v146_2 = "Drawing"
          v147_2 = {}
          v148_2 = "Names"
          v149_2 = {
            Enabled = v55("ESP_Names", true),
            RGB = Color3.fromRGB(255, 255, 255),
          }
          v147_2[v148_2] = v149_2
          v148_2 = "Distances"
          v149_2 = {
            Enabled = v55("ESP_Distance", true),
            Position = "Text",
            RGB = Color3.fromRGB(255, 255, 255),
          }
          v147_2[v148_2] = v149_2
          v148_2 = "Healthbar"
          v149_2 = {
            Enabled = v55("ESP_Healthbar", true),
            HealthText = v55("ESP_HealthText", true),
            Lerp = false,
            HealthTextRGB = Color3.fromRGB(119, 120, 255),
            Width = 2.5,
            Gradient = true,
            GradientRGB1 = Color3.fromRGB(200, 0, 0),
            GradientRGB2 = Color3.fromRGB(150, 150, 0),
            GradientRGB3 = Color3.fromRGB(0, 255, 0),
          }
          v147_2[v148_2] = v149_2
          v148_2 = "Boxes"
          v149_2 = {
            Animate = false,
            RotationSpeed = 300,
            Gradient = true,
            GradientRGB1 = Color3.fromRGB(19, 0, 255),
            GradientRGB2 = Color3.fromRGB(255, 0, 0),
            GradientFill = true,
            GradientFillRGB1 = Color3.fromRGB(19, 0, 255),
            GradientFillRGB2 = Color3.fromRGB(255, 0, 0),
          }
          v150_2 = "Filled"
          v151_2 = {
            Enabled = v55("ESP_FilledBox", false),
            Transparency = v55("ESP_FillTransp", 0.75),
            RGB = Color3.fromRGB(0, 0, 0),
          }
          v149_2[v150_2] = v151_2
          v150_2 = "Full"
          v151_2 = {
            Enabled = v55("ESP_Box", true),
            RGB = Color3.fromRGB(255, 255, 255),
          }
          v149_2[v150_2] = v151_2
          v150_2 = "Corner"
          v151_2 = {Enabled = false, RGB = Color3.fromRGB(255, 255, 255)}
          v149_2[v150_2] = v151_2
          v149_2.BoxType = v55("ESP_BoxType", "Default")
          v149_2.UseDrawingBoxes = true
          v147_2[v148_2] = v149_2
          v145_3[v146_2] = v147_2
          v146_2 = game:GetService("Players")
          v147_2 = game:GetService("RunService")
          v148_2 = workspace
          v149_2 = v146_2.LocalPlayer
          v150_2 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
            if not a1_1 then
              a1_1 = 8
            end
            v1_1 = table.create(a1_1)
            v1_2 = 1
            v1_3 = a1_1
            v1_4 = 1
            for v1_5 = v1_2, v1_3, v1_4 do
              v1_6 = math.random(1, 62)
              if v1_6 <= 10 then
                v1_1[v1_5] = string.char((47 + v1_6))
              elseif v1_6 <= 36 then
                v1_1[v1_5] = string.char((54 + v1_6))
              else
                v1_1[v1_5] = string.char((60 + v1_6))
              end
            end
            return table.concat(v1_1)
          end
          v151_2 = v148_2.CurrentCamera
          if not v151_2 then
            v152_2 = v148_2
            v151_2 = v152_2.FindFirstChildOfClass(v152_2, "Camera")
          end
          v153_2 = v148_2
          v152_2 = v153_2.GetPropertyChangedSignal(v153_2, "CurrentCamera")
          do
            v152_2:Connect(function()
              local v1_0
              v1_0 = v148_2.CurrentCamera
              if not v1_0 then
                v1_0 = v148_2:FindFirstChildOfClass("Camera")
              end
              v151_2 = v1_0
            end)
          end

          v152_2 = function()
            local v1_0, v1_1
            do
              v1_0, v1_1 = pcall(function()
                local v2_0, v2_1
                v2_0 = v146_2.LocalPlayer
                if v2_0 then
                  v2_1 = v2_0:FindFirstChild("PlayerGui")
                  if v2_1 then
                    return v2_1
                  end
                end
                return game:GetService("CoreGui")
              end)
            end
            if v1_0 and v1_1 then
              return v1_1
            end
            return game:GetService("CoreGui")
          end
          v153_2 = nil
          do
            pcall(function()
              v153_2 = Instance.new("ScreenGui")
              v153_2.Name = v150_2(10)
              v153_2.ResetOnSpawn = false
              v153_2.IgnoreGuiInset = true
              v153_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
              v153_2.Parent = v152_2()
            end)
          end

          v154_2 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            v1_2 = Instance.new(a1_1)
            v1_3, v1_4, v1_5 = v0(pairs(a1_2))
            for v1_6, v1_7 in v1_3, v1_4, v1_5 do
              v1_2[v1_6] = v1_7
            end
            return v1_2
          end

          v155_2 = function(a1_1)
            local v1_1, v1_2, v1_4
            if not a1_1 then
              return nil
            end
            v1_1 = v146_2:GetPlayerFromCharacter(a1_1)
            if v1_1 then
              return v1_1
            end
            v1_2 = v146_2
            v1_4 = a1_1.Name
            return v1_2:FindFirstChild(v1_4)
          end

          v156_2 = function(a1_1)
            if not a1_1 or not a1_1.Team then
              return Color3.fromRGB(255, 255, 255)
            end
            return a1_1.Team.TeamColor.Color
          end

          v157_2 = function(a1_1)
            local _cf1
            local v1_1, v1_2
            if not a1_1 then
              return ""
            end
            v1_1 = a1_1:FindFirstChildOfClass("Tool")
            _cf1 = true
            repeat
              if not (v1_1) then _cf1 = false; break end
              v1_2 = v1_1.Name
              if (not v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              v1_2 = ""
            end
            return v1_2
          end

          v158_2 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_6
            if not a1_1 or not a1_2 then
              return false
            end
            v1_2 = a1_2.Position
            v1_3 = a1_1.Position
            v1_2 = (v1_2 - v1_3)
            v1_2 = v1_2.Unit
            v1_6 = a1_1.CFrame.LookVector
            v1_4 = v1_2:Dot(v1_6)
            v1_4 = not (0.9 >= v1_4)
            return v1_4
          end
          v159 = RaycastParams.new()
          v159.FilterType = Enum.RaycastFilterType.Exclude
          v159.IgnoreWater = true
          v160 = {}
          v161 = function(a1_1, a1_2, a1_3)
            local _cf1
            local v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10
            v1_3 = v160[a1_1]
            if v1_3 then
              v1_4 = v1_3.time
              if (a1_3 - v1_4) < 0.15 then
                return v1_3.result
              end
            end
            if v151_2 then
              if not a1_2 then
                _cf1 = true
              else
                _cf1 = false
              end
            else
              _cf1 = true
            end
            if _cf1 then
              return false
            end
            v1_4 = v151_2.CFrame.Position
            v1_5 = v149_2
            if v1_5 then
              v1_5 = v149_2.Character
            end
            v1_6 = v159
            v1_7 = {}
            v1_8 = v1_5
            v1_9 = a1_1
            v1_7[1] = v1_8
            v1_7[2] = v1_9
            v1_6.FilterDescendantsInstances = v1_7
            v1_6 = a1_2.Position
            v1_7 = v148_2
            v1_10 = (v1_6 - v1_4)
            v1_7 = v1_7:Raycast(v1_4, v1_10, v159)
            if v1_7 then
              v1_8 = v1_7.Instance
              if v1_8 then
                v1_8 = v1_7.Instance:IsDescendantOf(a1_1)
              end
            else
              v1_8 = true
            end
            v1_9 = v160
            v1_10 = {result = v1_8, time = a1_3}
            v1_9[a1_1] = v1_10
            return v1_8
          end

          v162 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
            if not a1_2 then
              return 100, 100
            end
            v1_2 = a1_2.MaxHealth
            v1_3 = a1_2.Health
            v1_4 = a1_2:GetAttribute("MaxHealth")
            if not v1_4 then
              v1_4 = a1_2:GetAttribute("maxHealth")
            end
            if v1_4 ~= nil then
              v1_5 = tonumber(v1_4)
              if v1_5 and 0 < v1_5 then
                v1_2 = v1_5
              end
            end
            v1_5 = a1_2:GetAttribute("Health")
            if not v1_5 then
              v1_5 = a1_2:GetAttribute("health")
              if not v1_5 then
                v1_5 = a1_2:GetAttribute("currentHealth")
              end
            end
            if v1_5 ~= nil then
              v1_6 = tonumber(v1_5)
              if v1_6 and 0 <= v1_6 then
                v1_3 = v1_6
              end
            end
            if a1_1 then
              v1_6 = a1_1:GetAttribute("MaxHealth")
              if not v1_6 then
                v1_6 = a1_1:GetAttribute("maxHealth")
              end
              if v1_6 ~= nil then
                v1_7 = tonumber(v1_6)
                if v1_7 and 0 < v1_7 then
                  v1_2 = v1_7
                end
              end
              v1_7 = a1_1:GetAttribute("Health")
              if not v1_7 then
                v1_7 = a1_1:GetAttribute("health")
                if not v1_7 then
                  v1_7 = a1_1:GetAttribute("currentHealth")
                end
              end
              if v1_7 ~= nil then
                v1_8 = tonumber(v1_7)
                if v1_8 and 0 <= v1_8 then
                  v1_3 = v1_8
                end
              end
            end
            return v1_3, v1_2
          end

          v163 = function(a1_1, a1_2)
            local _cf1
            local v1_2, v1_3, v1_4, v1_5, v1_6
            if not a1_2 then
              return false
            end
            v1_2, v1_3 = v162(a1_1, a1_2)
            v1_4 = math.huge
            _cf1 = true
            repeat
              if (v1_3 == v1_4) then _cf1 = false; break end
              v1_4 = math.huge
              if (v1_2 == v1_4) then _cf1 = false; break end
              if not (1000000 > v1_3) then _cf1 = false; break end
              if (1000000 <= v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              return true
            end
            v1_4 = tostring(v1_3):lower()
            v1_5 = tostring(v1_2):lower()
            v1_6 = v1_4:find("inf")
            _cf1 = true
            repeat
              if not (not v1_6) then _cf1 = false; break end
              v1_6 = v1_5:find("inf")
              if not (not v1_6) then _cf1 = false; break end
              v1_6 = v1_4:find("nan")
              if not (not v1_6) then _cf1 = false; break end
              if (v1_5:find("nan")) then _cf1 = false end
            until true
            if not _cf1 then
              return true
            end
            v1_6 = a1_1:FindFirstChildOfClass("ForceField")
            if v1_6 or (a1_2:FindFirstChildOfClass("ForceField")) then
              return true
            end
            v1_6 = a1_1:GetAttribute("Godmode")
            _cf1 = true
            repeat
              if (v1_6 == true) then _cf1 = false; break end
              if not (a1_1:GetAttribute("Invulnerable") ~= true) then _cf1 = false; break end
              if not (a1_2:GetAttribute("Godmode") ~= true) then _cf1 = false; break end
              if (a1_2:GetAttribute("Invulnerable") == true) then _cf1 = false end
            until true
            if not _cf1 then
              return true
            end
            return false
          end

          v164 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10
            if not a1_1 then
              return false
            end
            v1_1 = a1_1:GetAttribute("Invisible")
            if v1_1 == true or not (a1_1:GetAttribute("Cloaked") ~= true) or (a1_1:GetAttribute("Ghost") == true) then
              return true
            end
            v1_1 = a1_1:FindFirstChild("Head")
            v1_2 = a1_1:FindFirstChild("Torso")
            if not v1_2 then
              v1_2 = a1_1:FindFirstChild("UpperTorso")
            end
            if v1_1 and v1_1:IsA("BasePart") then
              v1_3 = v1_1.Transparency
              if 0.85 <= v1_3 then
                _cf1 = true
                repeat
                  if not (v1_2) then _cf1 = false; break end
                  v1_3 = v1_2:IsA("BasePart")
                  if v1_3 then
                    v1_3 = v1_2.Transparency
                  end
                  if (0.85 <= v1_3) then _cf1 = false end
                until true
                if not _cf1 then
                  return true
                end
              end
            end
            v1_3 = 0
            v1_4 = 0
            v1_5, v1_6, v1_7 = v0(ipairs(a1_1:GetChildren()))
            for v1_8, v1_9 in v1_5, v1_6, v1_7 do
              if v1_9:IsA("BasePart") and v1_9.Name ~= "HumanoidRootPart" then
                v1_4 = (v1_4 + 1)
                v1_10 = v1_9.Transparency
                _cf1 = true
                repeat
                  if not (0.85 > v1_10) then _cf1 = false; break end
                  v1_10 = v1_9.LocalTransparencyModifier
                  if v1_10 then
                    v1_10 = v1_9.LocalTransparencyModifier
                  end
                  if (0.85 <= v1_10) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_3 = (v1_3 + 1)
                end
              end
            end
            _cf1 = true
            repeat
              if not (0 < v1_4) then _cf1 = false; break end
              v1_5 = (v1_4 * 0.75)
              if (v1_5 > v1_3) then _cf1 = false end
            until true
            if not _cf1 then
              v1_5 = false
            else
              v1_5 = true
            end
            return v1_5
          end

          v165 = function(a1_1, a1_2, a1_3, a1_4)
            local _cf1
            local v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
            if not a1_3 or not a1_2 then
              return false
            end
            v1_4 = a1_2.Health
            if not (v1_4 > 0) or a1_2.Sit then
              return false
            end
            if a1_4 and 300 < a1_4 then
              return false
            end
            v1_4, v1_5, v1_6 = v0(ipairs(a1_3:GetChildren()))
            for v1_7, v1_8 in v1_4, v1_5, v1_6 do
              v1_9 = v1_8:IsA("BodyVelocity")
              _cf1 = true
              repeat
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("BodyPosition")
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("LinearVelocity")
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("VectorForce")
                if not (not v1_9) then _cf1 = false; break end
                if (v1_8:IsA("AlignPosition")) then _cf1 = false end
              until true
              if not _cf1 then
                return true
              end
            end
            v1_4, v1_5, v1_6 = v0(ipairs(a1_1:GetChildren()))
            for v1_7, v1_8 in v1_4, v1_5, v1_6 do
              v1_9 = v1_8:IsA("BodyVelocity")
              _cf1 = true
              repeat
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("BodyPosition")
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("LinearVelocity")
                if not (not v1_9) then _cf1 = false; break end
                v1_9 = v1_8:IsA("VectorForce")
                if not (not v1_9) then _cf1 = false; break end
                if (v1_8:IsA("AlignPosition")) then _cf1 = false end
              until true
              if not _cf1 then
                return true
              end
            end
            v1_4 = a1_2:GetState()
            v1_5 = Enum.HumanoidStateType.Flying
            if v1_4 == v1_5 then
              return true
            end
            v1_5 = a1_2.FloorMaterial
            v1_6 = Enum.Material.Air
            if v1_5 == v1_6 then
              v1_5 = a1_3.AssemblyLinearVelocity
              if not v1_5 then
                v1_5 = a1_3.Velocity
                if not v1_5 then
                  v1_5 = Vector3.zero
                end
              end
              v1_6 = v1_5.Y
              v1_7 = Vector3.new
              v1_8 = v1_5.X
              v1_10 = v1_5.Z
              v1_7 = v1_7(v1_8, 0, v1_10).Magnitude
              v1_8 = RaycastParams.new()
              v1_8.FilterType = Enum.RaycastFilterType.Exclude
              v1_9 = {a1_1}
              v1_8.FilterDescendantsInstances = v1_9
              v1_9 = workspace
              v1_11 = a1_3.Position
              v1_12 = Vector3.new(0, -12, 0)
              if not v1_9:Raycast(v1_11, v1_12, v1_8) and (-12 < v1_6 and (not (3 >= v1_7) or (math.abs(v1_6) < 1))) then
                v1_10 = workspace
                v1_12 = a1_3.Position
                v1_13 = Vector3.new(0, 10, 0)
                v1_12 = (v1_12 + v1_13)
                v1_13 = Vector3.new(0, -60, 0)
                if v1_10:Raycast(v1_12, v1_13, v1_8) then
                  return true
                end
              end
            end
            return false
          end
          v166 = {}
          v167 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13, v1_14
            local v1_15, v1_16, v1_17, v1_18, v1_19, v1_20
            local v1_21, v1_22, v1_23, v1_24, v1_25, v1_26, v1_27, v1_28, v1_29, v1_30, v1_31, v1_32
            local v1_33, v1_34, v1_35, v1_36, v1_37, v1_38, v1_39, v1_40
            local v1_41, v1_42, v1_43, v1_44, v1_45, v1_46, v1_47, v1_48, v1_49, v1_50
            _cf1 = true
            repeat
              if not (a1_1) then _cf1 = false; break end
              if not (a1_1:IsA("Model")) then _cf1 = false; break end
              v1_1 = v153_2
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              return
            end
            v1_1 = v149_2.Character
            _cf1 = true
            repeat
              if (a1_1 == v1_1) then _cf1 = false; break end
              v1_1 = a1_1.Name
              v1_2 = v149_2.Name
              if (v1_1 == v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              return
            end
            if v166[a1_1] then
              return
            end
            v1_1 = v155_2(a1_1)
            v1_2 = v154_2
            v1_3 = "Folder"
            v1_4 = {}
            v1_5 = a1_1.Name
            v1_7 = v150_2(5)
            v1_5 = v1_5 .. "_" .. v1_7
            v1_4.Name = v1_5
            v1_4.Parent = v153_2
            v1_2 = v1_2(v1_3, v1_4)
            v1_3 = v154_2
            v1_4 = "TextLabel"
            v1_5 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundTransparency = 1,
              TextColor3 = Color3.new(1, 1, 1),
              Font = Enum.Font.Code,
              TextSize = v145_3.FontSize,
              TextStrokeTransparency = 0,
              TextStrokeColor3 = Color3.new(0, 0, 0),
              RichText = true,
              Visible = false,
              AnchorPoint = Vector2.new(0.5, 1),
            }
            v1_3 = v1_3(v1_4, v1_5)
            v1_4 = v1_3:Clone()
            v1_4.Parent = v1_2
            v1_4.Visible = false
            v1_4.AnchorPoint = Vector2.new(0.5, 0)
            v1_5 = v1_3:Clone()
            v1_5.Parent = v1_2
            v1_5.Visible = false
            v1_5.AnchorPoint = Vector2.new(0.5, 0)
            v1_6 = v1_3:Clone()
            v1_6.Parent = v1_2
            v1_6.Visible = false
            v1_6.AnchorPoint = Vector2.new(0.5, 0)
            v1_7 = v1_3:Clone()
            v1_7.Parent = v1_2
            v1_7.Visible = false
            v1_7.AnchorPoint = Vector2.new(0.5, 1)
            v1_8 = v1_3:Clone()
            v1_8.Parent = v1_2
            v1_8.Text = "👁️"
            v1_8.Visible = false
            v1_8.AnchorPoint = Vector2.new(0.5, 1)
            v1_9 = v154_2
            v1_10 = "Frame"
            v1_11 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundTransparency = 1,
              Size = UDim2.fromOffset(60, 16),
              AnchorPoint = Vector2.new(0.5, 1),
              Visible = false,
              ZIndex = 3,
            }
            v1_9 = v1_9(v1_10, v1_11)
            v1_10 = v154_2
            v1_11 = "UIListLayout"
            v1_12 = {
              Parent = v1_9,
              FillDirection = Enum.FillDirection.Horizontal,
              HorizontalAlignment = Enum.HorizontalAlignment.Center,
              VerticalAlignment = Enum.VerticalAlignment.Center,
              Padding = UDim.new(0, 3),
            }
            v1_10 = v1_10(v1_11, v1_12)
            v1_11 = v154_2
            v1_12 = "ImageLabel"
            v1_13 = {
              Name = "Ghost",
              Parent = v1_9,
              BackgroundTransparency = 1,
              Image = "rbxassetid://14436167187",
              ImageColor3 = Color3.fromRGB(255, 255, 255),
              Size = UDim2.fromOffset(15, 15),
              ScaleType = Enum.ScaleType.Fit,
              Visible = false,
              ZIndex = 3,
            }
            v1_11 = v1_11(v1_12, v1_13)
            v1_12 = v154_2
            v1_13 = "ImageLabel"
            v1_14 = {
              Name = "Wings",
              Parent = v1_9,
              BackgroundTransparency = 1,
              Image = "rbxassetid://16303542164",
              ImageColor3 = Color3.fromRGB(255, 255, 255),
              Size = UDim2.fromOffset(15, 15),
              ScaleType = Enum.ScaleType.Fit,
              Visible = false,
              ZIndex = 3,
            }
            v1_12 = v1_12(v1_13, v1_14)
            v1_13 = v154_2
            v1_14 = "ImageLabel"
            v1_15 = {
              Name = "Shield",
              Parent = v1_9,
              BackgroundTransparency = 1,
              Image = "rbxassetid://11322093465",
              ImageColor3 = Color3.fromRGB(255, 255, 255),
              Size = UDim2.fromOffset(15, 15),
              ScaleType = Enum.ScaleType.Fit,
              Visible = false,
              ZIndex = 3,
            }
            v1_13 = v1_13(v1_14, v1_15)
            v1_14 = v154_2
            v1_15 = "Frame"
            v1_16 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_14 = v1_14(v1_15, v1_16)
            v1_15 = v154_2
            v1_16 = "Frame"
            v1_17 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_15 = v1_15(v1_16, v1_17)
            v1_16 = v154_2
            v1_17 = "Frame"
            v1_18 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_16 = v1_16(v1_17, v1_18)
            v1_17 = v154_2
            v1_18 = "Frame"
            v1_19 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_17 = v1_17(v1_18, v1_19)
            v1_18 = v154_2
            v1_19 = "Frame"
            v1_20 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_18 = v1_18(v1_19, v1_20)
            v1_19 = v154_2
            v1_20 = "Frame"
            v1_21 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_19 = v1_19(v1_20, v1_21)
            v1_20 = v154_2
            v1_21 = "Frame"
            v1_22 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_20 = v1_20(v1_21, v1_22)
            v1_21 = v154_2
            v1_22 = "Frame"
            v1_23 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_21 = v1_21(v1_22, v1_23)
            v1_22 = v154_2
            v1_23 = "Frame"
            v1_24 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_22 = v1_22(v1_23, v1_24)
            v1_23 = v154_2
            v1_24 = "Frame"
            v1_25 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_23 = v1_23(v1_24, v1_25)
            v1_24 = v154_2
            v1_25 = "Frame"
            v1_26 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_24 = v1_24(v1_25, v1_26)
            v1_25 = v154_2
            v1_26 = "Frame"
            v1_27 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_25 = v1_25(v1_26, v1_27)
            v1_26 = v154_2
            v1_27 = "Frame"
            v1_28 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_26 = v1_26(v1_27, v1_28)
            v1_27 = v154_2
            v1_28 = "Frame"
            v1_29 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_27 = v1_27(v1_28, v1_29)
            v1_28 = v154_2
            v1_29 = "Frame"
            v1_30 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_28 = v1_28(v1_29, v1_30)
            v1_29 = v154_2
            v1_30 = "Frame"
            v1_31 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_29 = v1_29(v1_30, v1_31)
            v1_30 = v154_2
            v1_31 = "Frame"
            v1_32 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_30 = v1_30(v1_31, v1_32)
            v1_31 = v154_2
            v1_32 = "Frame"
            v1_33 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_31 = v1_31(v1_32, v1_33)
            v1_32 = v154_2
            v1_33 = "Frame"
            v1_34 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_32 = v1_32(v1_33, v1_34)
            v1_33 = v154_2
            v1_34 = "Frame"
            v1_35 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_33 = v1_33(v1_34, v1_35)
            v1_34 = v154_2
            v1_35 = "Frame"
            v1_36 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_34 = v1_34(v1_35, v1_36)
            v1_35 = v154_2
            v1_36 = "Frame"
            v1_37 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_35 = v1_35(v1_36, v1_37)
            v1_36 = v154_2
            v1_37 = "Frame"
            v1_38 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_36 = v1_36(v1_37, v1_38)
            v1_37 = v154_2
            v1_38 = "Frame"
            v1_39 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_37 = v1_37(v1_38, v1_39)
            v1_38 = v154_2
            v1_39 = "Frame"
            v1_40 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_38 = v1_38(v1_39, v1_40)
            v1_39 = v154_2
            v1_40 = "Frame"
            v1_41 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.new(1, 1, 1),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 2,
            }
            v1_39 = v1_39(v1_40, v1_41)
            v1_40 = v154_2
            v1_41 = "Frame"
            v1_42 = {
              Name = v150_2(5),
              Parent = v1_2,
              BackgroundColor3 = Color3.new(0, 0, 0),
              BorderSizePixel = 0,
              Visible = false,
              ZIndex = 1,
            }
            v1_40 = v1_40(v1_41, v1_42)
            v1_41 = v154_2
            v1_42 = "UIGradient"
            v1_43 = {Name = v150_2(5), Parent = v1_39, Rotation = -90}
            v1_44 = ColorSequence.new
            v1_45 = {}
            v1_46 = ColorSequenceKeypoint.new
            v1_48 = v145_3.Drawing.Healthbar.GradientRGB1
            v1_46 = v1_46(0, v1_48)
            v1_47 = ColorSequenceKeypoint.new
            v1_49 = v145_3.Drawing.Healthbar.GradientRGB2
            v1_47 = v1_47(0.5, v1_49)
            v1_48 = ColorSequenceKeypoint.new
            v1_49 = 1
            v1_50 = v145_3.Drawing.Healthbar.GradientRGB3
            v1_45[1] = v1_46
            v1_45[2] = v1_47
            v1_45[3] = v1_48(v1_49, v1_50)
            v1_43.Color = v1_44(v1_45)
            v1_41 = v1_41(v1_42, v1_43)
            v1_42 = v1_3:Clone()
            v1_42.Parent = v1_2
            v1_42.Visible = false
            v1_42.AnchorPoint = Vector2.new(0, 0)
            v1_43 = v154_2
            v1_44 = "Highlight"
            v1_45 = {
              Parent = a1_1,
              FillColor = v145_3.Color,
              OutlineColor = v145_3.Color,
              FillTransparency = 0.5,
              OutlineTransparency = 0,
              DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
              Enabled = false,
            }
            v1_43 = v1_43(v1_44, v1_45)
            v1_44 = {
              model = a1_1,
              owner = v1_1,
              holder = v1_2,
              name = v1_3,
              dist = v1_4,
              weapon = v1_5,
              combat = v1_6,
              team = v1_7,
              lookAt = v1_8,
              iconsHolder = v1_9,
              ghostIcon = v1_11,
              wingsIcon = v1_12,
              shieldIcon = v1_13,
              box = v1_14,
              topBlack = v1_15,
              bottomBlack = v1_16,
              leftBlack = v1_17,
              rightBlack = v1_18,
              topOutline = v1_19,
              bottomOutline = v1_20,
              leftOutline = v1_21,
              rightOutline = v1_22,
              leftTop = v1_23,
              leftSide = v1_24,
              rightTop = v1_25,
              rightSide = v1_26,
              bottomSide = v1_27,
              bottomDown = v1_28,
              bottomRightSide = v1_29,
              bottomRightDown = v1_30,
              leftTopBlack = v1_31,
              leftSideBlack = v1_32,
              rightTopBlack = v1_33,
              rightSideBlack = v1_34,
              bottomSideBlack = v1_35,
              bottomDownBlack = v1_36,
              bottomRightSideBlack = v1_37,
              bottomRightDownBlack = v1_38,
              healthbar = v1_39,
              behindHealthbar = v1_40,
            }
            v1_44.healthGradient = v1_41
            v1_44.healthText = v1_42
            v1_44.chams = v1_43
            v1_44.visible = false

            v1_45 = function(a2_1)
              local v2_1
              if not a2_1.visible then
                return
              end
              a2_1.visible = false
              v2_1 = a2_1.box
              v2_1.Visible = false
              v2_1 = a2_1.topOutline
              v2_1.Visible = false
              v2_1 = a2_1.bottomOutline
              v2_1.Visible = false
              v2_1 = a2_1.leftOutline
              v2_1.Visible = false
              v2_1 = a2_1.rightOutline
              v2_1.Visible = false
              v2_1 = a2_1.topBlack
              v2_1.Visible = false
              v2_1 = a2_1.bottomBlack
              v2_1.Visible = false
              v2_1 = a2_1.leftBlack
              v2_1.Visible = false
              v2_1 = a2_1.rightBlack
              v2_1.Visible = false
              v2_1 = a2_1.leftTop
              v2_1.Visible = false
              v2_1 = a2_1.leftSide
              v2_1.Visible = false
              v2_1 = a2_1.rightTop
              v2_1.Visible = false
              v2_1 = a2_1.rightSide
              v2_1.Visible = false
              v2_1 = a2_1.bottomSide
              v2_1.Visible = false
              v2_1 = a2_1.bottomDown
              v2_1.Visible = false
              v2_1 = a2_1.bottomRightSide
              v2_1.Visible = false
              v2_1 = a2_1.bottomRightDown
              v2_1.Visible = false
              v2_1 = a2_1.leftTopBlack
              v2_1.Visible = false
              v2_1 = a2_1.leftSideBlack
              v2_1.Visible = false
              v2_1 = a2_1.rightTopBlack
              v2_1.Visible = false
              v2_1 = a2_1.rightSideBlack
              v2_1.Visible = false
              v2_1 = a2_1.bottomSideBlack
              v2_1.Visible = false
              v2_1 = a2_1.bottomDownBlack
              v2_1.Visible = false
              v2_1 = a2_1.bottomRightSideBlack
              v2_1.Visible = false
              v2_1 = a2_1.bottomRightDownBlack
              v2_1.Visible = false
              v2_1 = a2_1.name
              v2_1.Visible = false
              v2_1 = a2_1.dist
              v2_1.Visible = false
              v2_1 = a2_1.weapon
              v2_1.Visible = false
              v2_1 = a2_1.combat
              v2_1.Visible = false
              v2_1 = a2_1.team
              v2_1.Visible = false
              v2_1 = a2_1.lookAt
              v2_1.Visible = false
              v2_1 = a2_1.iconsHolder
              v2_1.Visible = false
              v2_1 = a2_1.ghostIcon
              v2_1.Visible = false
              v2_1 = a2_1.wingsIcon
              v2_1.Visible = false
              v2_1 = a2_1.shieldIcon
              v2_1.Visible = false
              v2_1 = a2_1.healthbar
              v2_1.Visible = false
              v2_1 = a2_1.behindHealthbar
              v2_1.Visible = false
              v2_1 = a2_1.healthText
              v2_1.Visible = false
              if a2_1.chams then
                v2_1 = a2_1.chams
                v2_1.Enabled = false
              end
            end
            v1_44.hide = v1_45
            v1_45 = function(a2_1)
              local v2_1, v2_2
              v2_1 = v166
              v2_2 = a1_1
              v2_1[v2_2] = nil
              v2_1 = v160
              v2_2 = a1_1
              v2_1[v2_2] = nil
              if a2_1.holder then
                pcall(function()
                  a2_1.holder:Destroy()
                end)
              end
              if a2_1.chams then
                pcall(function()
                  a2_1.chams:Destroy()
                end)
              end
            end
            v1_44.destroy = v1_45
            a1_1.AncestryChanged:Connect(function(a2_1, a2_2)
              if not a2_2 then
                v1_44:destroy()
              end
            end)
            v166[a1_1] = v1_44
          end

          v168 = function(a1_1, a1_2, a1_3, a1_4)
            local _cf1
            local v1_4, v1_6
            if not a1_1 then
              return
            end
            if a1_3 then
              _cf1 = true
              repeat
                if not (0.5 <= a1_4) then _cf1 = false; break end
                v1_4 = math.min
                v1_6 = (1 - a1_2)
                v1_6 = (a1_4 + v1_6)
                v1_4 = v1_4(1, v1_6)
                if (not v1_4) then _cf1 = false end
              until true
              if not _cf1 then
                v1_4 = (1 - a1_2)
              end
              a1_1.BackgroundTransparency = v1_4
            else
              v1_4 = a1_1:IsA("ImageLabel")
              if v1_4 or (a1_1:IsA("ImageButton")) then
                a1_1.ImageTransparency = (1 - a1_2)
                return
              end
              a1_1.TextTransparency = (1 - a1_2)
            end
          end
          do
            v147_2.RenderStepped:Connect(function()
              local _cf1
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
              local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
              local v1_20, v1_21, v1_22, v1_23, v1_24, v1_25, v1_26, v1_27, v1_28, v1_29, v1_30, v1_31
              local v1_32, v1_33, v1_34, v1_35, v1_36, v1_37, v1_38, v1_39
              local v1_40, v1_41, v1_42, v1_43, v1_44, v1_45, v1_46, v1_47, v1_48, v1_49, v1_50, v1_51
              local v1_52, v1_53, v1_54, v1_55
              if not v145_3.Enabled then
                v1_0, v1_1, v1_2 = v0(pairs(v166))
                for v1_3, v1_4 in v1_0, v1_1, v1_2 do
                  if v1_4.visible then
                    v1_4:hide()
                  end
                end
                return
              end
              v1_0 = v151_2
              if not v1_0 then
                return
              end
              v1_1 = v1_0.CFrame.Position
              v1_2 = tick()
              v1_3 = v149_2.Character
              if v1_3 then
                v1_4 = v1_3:FindFirstChild("Head")
              end
              v1_5 = v149_2.Team
              v1_6, v1_7, v1_8 = v0(pairs(v166))
              for v1_9, v1_10 in v1_6, v1_7, v1_8 do
                if not v1_9.Parent then
                  v1_10:destroy()
                else
                  v1_11 = v1_9:FindFirstChild("HumanoidRootPart")
                  if not v1_11 then
                    v1_11 = v1_9:FindFirstChild("Torso")
                    if not v1_11 then
                      v1_11 = v1_9:FindFirstChild("UpperTorso")
                      if not v1_11 then
                        v1_11 = v1_9.PrimaryPart
                      end
                    end
                  end
                  v1_14 = "Humanoid"
                  v1_12 = v1_9:FindFirstChildOfClass(v1_14)
                  v1_13 = v1_10.owner
                  if not v1_13 then
                    v1_14 = v1_9
                    v1_13 = v155_2(v1_14)
                  end
                  v1_10.owner = v1_13
                  if v1_12 then
                    v1_14 = v1_12.Health
                    if v1_14 > 0 then
                      v1_14 = false
                    else
                      v1_14 = true
                    end
                  else
                    v1_14 = v1_12
                  end
                  v1_15 = v149_2
                  if v1_13 ~= v1_15 then
                    if v1_9 ~= v1_3 then
                      v1_15 = v1_9.Name
                      v1_16 = v149_2.Name
                      if v1_15 ~= v1_16 then
                        v1_15 = false
                        _cf1 = false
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
                    v1_15 = true
                  end
                  if not v1_14 then
                    if not v1_15 then
                      if not v1_11 then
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
                    v1_10:hide()
                  else
                    v1_16 = v1_11.Position
                    v1_17 = (v1_1 - v1_16)
                    v1_17 = v1_17.Magnitude
                    v1_18 = (v1_17 / 3.5714285714)
                    if v145_3.MaxDistance < v1_18 then
                      v1_10:hide()
                    else
                      if v145_3.TeamCheck then
                        if v1_13 then
                          if v1_13 ~= v149_2 then
                            if v1_5 then
                              if v1_13.Team then
                                v1_19 = v1_13.Team
                                if v1_5 == v1_19 then
                                  v1_10:hide()
                                  _cf1 = false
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
                        v1_19 = v1_9:FindFirstChild("Head")
                        if v1_19 then
                          v1_20 = v1_19.Position.Y
                          v1_21 = v1_19.Size.Y
                          v1_21 = (v1_21 * 0.5)
                          v1_20 = (v1_20 + v1_21)
                          v1_20 = (v1_20 + 0.2)
                          if not v1_20 then
                            _cf1 = true
                          else
                            _cf1 = false
                          end
                        else
                          _cf1 = true
                        end
                        if _cf1 then
                          v1_20 = v1_16.Y
                          v1_20 = (v1_20 + 2.5)
                        end
                        v1_21 = v1_16.Y
                        v1_21 = (v1_21 - 2.85)
                        v1_22 = Vector3.new
                        v1_23 = v1_16.X
                        v1_25 = v1_16.Z
                        v1_22 = v1_22(v1_23, v1_20, v1_25)
                        v1_23 = Vector3.new
                        v1_24 = v1_16.X
                        v1_26 = v1_16.Z
                        v1_23 = v1_23(v1_24, v1_21, v1_26)
                        v1_24 = v1_11.CFrame
                        v1_27 = Vector3.new
                        v1_25 = v1_24:PointToWorldSpace(v1_27(-2, 0, 0))
                        v1_28 = Vector3.new
                        v1_26 = v1_24:PointToWorldSpace(v1_28(2, 0, 0))
                        v1_27, v1_28 = v1_0:WorldToViewportPoint(v1_22)
                        v1_29, v1_30 = v1_0:WorldToViewportPoint(v1_23)
                        v1_31 = v1_0:WorldToViewportPoint(v1_25)
                        v1_32 = v1_0:WorldToViewportPoint(v1_26)
                        if v1_27.Z > 0 then
                          if not v1_28 then
                            if not v1_30 then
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
                          v1_10:hide()
                        else
                          v1_10.visible = true
                          v1_33 = v1_27.Y
                          v1_34 = v1_29.Y
                          v1_35 = math.max
                          v1_37 = math.abs
                          v1_38 = (v1_34 - v1_33)
                          v1_35 = v1_35(2, v1_37(v1_38))
                          v1_36 = math.abs
                          v1_37 = v1_32.X
                          v1_38 = v1_31.X
                          v1_36 = v1_36((v1_37 - v1_38))
                          v1_37 = math.max
                          v1_40 = (v1_35 * 0.58)
                          v1_37 = v1_37(2, v1_36, v1_40)
                          v1_38 = v1_31.X
                          v1_39 = v1_32.X
                          v1_38 = (v1_38 + v1_39)
                          v1_38 = (v1_38 * 0.5)
                          v1_39 = (v1_37 * 0.5)
                          v1_39 = (v1_38 - v1_39)
                          v1_40 = v145_3.TeamColor
                          if v1_40 then
                            if v1_13 then
                              v1_40 = v156_2(v1_13)
                              if not v1_40 then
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
                            v1_40 = v145_3.Color
                          end
                          v1_41 = 1
                          if v145_3.FadeOut.OnDistance then
                            v1_42 = math.clamp
                            v1_43 = math.max(v145_3.MaxDistance, 1)
                            v1_43 = (v1_18 / v1_43)
                            v1_43 = (1 - v1_43)
                            v1_44 = 0.1
                            v1_41 = v1_42(v1_43, v1_44, 1)
                          end
                          v1_42 = v145_3.Drawing.Boxes.BoxType
                          if not v1_42 then
                            v1_42 = "Default"
                          end
                          if v1_42 == "Default" then
                            v1_43 = v145_3.Drawing.Boxes.Full.Enabled
                          else
                            v1_43 = false
                          end
                          if v1_42 ~= "Corner" then
                            v1_44 = false
                          else
                            v1_44 = true
                          end
                          v1_45 = v145_3.Drawing.Boxes.Filled.Enabled
                          if v1_43 then
                            v1_46 = math.clamp
                            v1_47 = v145_3.Drawing.Boxes.Filled.Transparency
                            if not v1_47 then
                              v1_47 = 0.75
                            end
                            v1_46 = v1_46(v1_47, 0, 1)
                            v1_47 = v1_10.box
                            v1_47.Visible = v1_45
                            if v1_45 then
                              v1_47 = v1_10.box
                              v1_47.Position = UDim2.fromOffset(v1_39, v1_33)
                              v1_47 = v1_10.box
                              v1_47.Size = UDim2.fromOffset(v1_37, v1_35)
                              v1_47 = v1_10.box
                              v1_47.BackgroundColor3 = v1_40
                              v168(v1_10.box, v1_41, true, v1_46)
                            end
                            v1_47 = v1_10.topOutline
                            v1_47.Position = UDim2.fromOffset(v1_39, v1_33)
                            v1_47 = v1_10.topOutline
                            v1_47.Size = UDim2.fromOffset(v1_37, 1)
                            v1_47 = v1_10.topOutline
                            v1_47.BackgroundColor3 = v1_40
                            v1_47 = v1_10.topOutline
                            v1_47.Visible = true
                            v1_47 = v1_10.bottomOutline
                            v1_48 = UDim2.fromOffset
                            v1_50 = (v1_33 + v1_35)
                            v1_50 = (v1_50 - 1)
                            v1_47.Position = v1_48(v1_39, v1_50)
                            v1_47 = v1_10.bottomOutline
                            v1_47.Size = UDim2.fromOffset(v1_37, 1)
                            v1_47 = v1_10.bottomOutline
                            v1_47.BackgroundColor3 = v1_40
                            v1_47 = v1_10.bottomOutline
                            v1_47.Visible = true
                            v1_47 = v1_10.leftOutline
                            v1_47.Position = UDim2.fromOffset(v1_39, v1_33)
                            v1_47 = v1_10.leftOutline
                            v1_47.Size = UDim2.fromOffset(1, v1_35)
                            v1_47 = v1_10.leftOutline
                            v1_47.BackgroundColor3 = v1_40
                            v1_47 = v1_10.leftOutline
                            v1_47.Visible = true
                            v1_47 = v1_10.rightOutline
                            v1_48 = UDim2.fromOffset
                            v1_49 = (v1_39 + v1_37)
                            v1_47.Position = v1_48((v1_49 - 1), v1_33)
                            v1_47 = v1_10.rightOutline
                            v1_47.Size = UDim2.fromOffset(1, v1_35)
                            v1_47 = v1_10.rightOutline
                            v1_47.BackgroundColor3 = v1_40
                            v1_47 = v1_10.rightOutline
                            v1_47.Visible = true
                            v1_47 = v1_10.topBlack
                            v1_48 = UDim2.fromOffset
                            v1_49 = (v1_39 - 1)
                            v1_50 = (v1_33 - 1)
                            v1_47.Position = v1_48(v1_49, v1_50)
                            v1_47 = v1_10.topBlack
                            v1_47.Size = UDim2.fromOffset((v1_37 + 2), 3)
                            v1_47 = v1_10.topBlack
                            v1_47.Visible = true
                            v1_47 = v1_10.bottomBlack
                            v1_48 = UDim2.fromOffset
                            v1_49 = (v1_39 - 1)
                            v1_50 = (v1_33 + v1_35)
                            v1_50 = (v1_50 - 2)
                            v1_47.Position = v1_48(v1_49, v1_50)
                            v1_47 = v1_10.bottomBlack
                            v1_47.Size = UDim2.fromOffset((v1_37 + 2), 3)
                            v1_47 = v1_10.bottomBlack
                            v1_47.Visible = true
                            v1_47 = v1_10.leftBlack
                            v1_47.Position = UDim2.fromOffset((v1_39 - 1), v1_33)
                            v1_47 = v1_10.leftBlack
                            v1_47.Size = UDim2.fromOffset(3, v1_35)
                            v1_47 = v1_10.leftBlack
                            v1_47.Visible = true
                            v1_47 = v1_10.rightBlack
                            v1_48 = UDim2.fromOffset
                            v1_49 = (v1_39 + v1_37)
                            v1_47.Position = v1_48((v1_49 - 2), v1_33)
                            v1_47 = v1_10.rightBlack
                            v1_49 = 3
                            v1_47.Size = UDim2.fromOffset(v1_49, v1_35)
                            v1_47 = v1_10.rightBlack
                            v1_47.Visible = true
                          else
                            v1_46 = v1_10.box
                            v1_46.Visible = false
                            v1_46 = v1_10.topOutline
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomOutline
                            v1_46.Visible = false
                            v1_46 = v1_10.leftOutline
                            v1_46.Visible = false
                            v1_46 = v1_10.rightOutline
                            v1_46.Visible = false
                            v1_46 = v1_10.topBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.leftBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.rightBlack
                            v1_46.Visible = false
                          end
                          if v1_44 then
                            if 4 <= v1_37 then
                              if 4 <= v1_35 then
                                v1_46 = math.max
                                v1_48 = math.min
                                v1_49 = (v1_37 * 0.25)
                                v1_50 = (v1_35 * 0.25)
                                v1_46 = v1_46(2, v1_48(v1_49, v1_50, 15))
                                v1_47 = v1_10.leftTop
                                v1_47.Position = UDim2.fromOffset(v1_39, v1_33)
                                v1_47 = v1_10.leftTop
                                v1_47.Size = UDim2.fromOffset(v1_46, 1)
                                v1_47 = v1_10.leftTop
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.leftTop
                                v1_47.Visible = true
                                v1_47 = v1_10.leftSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_33 + 1)
                                v1_47.Position = v1_48(v1_39, v1_50)
                                v1_47 = v1_10.leftSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 1)
                                v1_47.Size = v1_48(1, v1_50)
                                v1_47 = v1_10.leftSide
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.leftSide
                                v1_47.Visible = true
                                v1_47 = v1_10.rightTop
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_47.Position = v1_48((v1_49 - v1_46), v1_33)
                                v1_47 = v1_10.rightTop
                                v1_47.Size = UDim2.fromOffset(v1_46, 1)
                                v1_47 = v1_10.rightTop
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.rightTop
                                v1_47.Visible = true
                                v1_47 = v1_10.rightSide
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - 1)
                                v1_50 = (v1_33 + 1)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.rightSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 1)
                                v1_47.Size = v1_48(1, v1_50)
                                v1_47 = v1_10.rightSide
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.rightSide
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - v1_46)
                                v1_47.Position = v1_48(v1_39, v1_50)
                                v1_47 = v1_10.bottomSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 1)
                                v1_47.Size = v1_48(1, v1_50)
                                v1_47 = v1_10.bottomSide
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.bottomSide
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomDown
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - 1)
                                v1_47.Position = v1_48(v1_39, v1_50)
                                v1_47 = v1_10.bottomDown
                                v1_47.Size = UDim2.fromOffset(v1_46, 1)
                                v1_47 = v1_10.bottomDown
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.bottomDown
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomRightSide
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - 1)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - v1_46)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomRightSide
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 1)
                                v1_47.Size = v1_48(1, v1_50)
                                v1_47 = v1_10.bottomRightSide
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.bottomRightSide
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomRightDown
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - v1_46)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - 1)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomRightDown
                                v1_47.Size = UDim2.fromOffset(v1_46, 1)
                                v1_47 = v1_10.bottomRightDown
                                v1_47.BackgroundColor3 = v1_40
                                v1_47 = v1_10.bottomRightDown
                                v1_47.Visible = true
                                v1_47 = v1_10.leftTopBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 - 1)
                                v1_50 = (v1_33 - 1)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.leftTopBlack
                                v1_47.Size = UDim2.fromOffset((v1_46 + 2), 3)
                                v1_47 = v1_10.leftTopBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.leftSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 - 1)
                                v1_50 = (v1_33 + 2)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.leftSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 2)
                                v1_47.Size = v1_48(3, v1_50)
                                v1_47 = v1_10.leftSideBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.rightTopBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - v1_46)
                                v1_49 = (v1_49 - 1)
                                v1_50 = (v1_33 - 1)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.rightTopBlack
                                v1_47.Size = UDim2.fromOffset((v1_46 + 2), 3)
                                v1_47 = v1_10.rightTopBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.rightSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - 2)
                                v1_50 = (v1_33 + 2)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.rightSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 2)
                                v1_47.Size = v1_48(3, v1_50)
                                v1_47 = v1_10.rightSideBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 - 1)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - v1_46)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 2)
                                v1_47.Size = v1_48(3, v1_50)
                                v1_47 = v1_10.bottomSideBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomDownBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 - 1)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - 2)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomDownBlack
                                v1_47.Size = UDim2.fromOffset((v1_46 + 2), 3)
                                v1_47 = v1_10.bottomDownBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomRightSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - 2)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - v1_46)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomRightSideBlack
                                v1_48 = UDim2.fromOffset
                                v1_50 = (v1_46 - 2)
                                v1_47.Size = v1_48(3, v1_50)
                                v1_47 = v1_10.bottomRightSideBlack
                                v1_47.Visible = true
                                v1_47 = v1_10.bottomRightDownBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_39 + v1_37)
                                v1_49 = (v1_49 - v1_46)
                                v1_49 = (v1_49 - 1)
                                v1_50 = (v1_33 + v1_35)
                                v1_50 = (v1_50 - 2)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.bottomRightDownBlack
                                v1_48 = UDim2.fromOffset
                                v1_49 = (v1_46 + 2)
                                v1_47.Size = v1_48(v1_49, 3)
                                v1_47 = v1_10.bottomRightDownBlack
                                v1_47.Visible = true
                              else
                                v1_46 = v1_10.leftTop
                                v1_46.Visible = false
                                v1_46 = v1_10.leftSide
                                v1_46.Visible = false
                                v1_46 = v1_10.rightTop
                                v1_46.Visible = false
                                v1_46 = v1_10.rightSide
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomSide
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomDown
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomRightSide
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomRightDown
                                v1_46.Visible = false
                                v1_46 = v1_10.leftTopBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.leftSideBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.rightTopBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.rightSideBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomSideBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomDownBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomRightSideBlack
                                v1_46.Visible = false
                                v1_46 = v1_10.bottomRightDownBlack
                                v1_46.Visible = false
                              end
                            else
                              v1_46 = v1_10.leftTop
                              v1_46.Visible = false
                              v1_46 = v1_10.leftSide
                              v1_46.Visible = false
                              v1_46 = v1_10.rightTop
                              v1_46.Visible = false
                              v1_46 = v1_10.rightSide
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomSide
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomDown
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomRightSide
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomRightDown
                              v1_46.Visible = false
                              v1_46 = v1_10.leftTopBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.leftSideBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.rightTopBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.rightSideBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomSideBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomDownBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomRightSideBlack
                              v1_46.Visible = false
                              v1_46 = v1_10.bottomRightDownBlack
                              v1_46.Visible = false
                            end
                          else
                            v1_46 = v1_10.leftTop
                            v1_46.Visible = false
                            v1_46 = v1_10.leftSide
                            v1_46.Visible = false
                            v1_46 = v1_10.rightTop
                            v1_46.Visible = false
                            v1_46 = v1_10.rightSide
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomSide
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomDown
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomRightSide
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomRightDown
                            v1_46.Visible = false
                            v1_46 = v1_10.leftTopBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.leftSideBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.rightTopBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.rightSideBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomSideBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomDownBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomRightSideBlack
                            v1_46.Visible = false
                            v1_46 = v1_10.bottomRightDownBlack
                            v1_46.Visible = false
                          end
                          if v145_3.Drawing.Healthbar.Enabled then
                            if v1_12 then
                              v1_46 = v163(v1_9, v1_12)
                              v1_47, v1_48 = v162(v1_9, v1_12)
                              v1_49 = 1
                              if not v1_46 then
                                v1_50 = math.huge
                                if v1_48 ~= v1_50 then
                                  if tostring(v1_48):find("inf") then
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
                                v1_49 = 1
                              else
                                v1_48 = math.max(v1_48, 1)
                                v1_49 = math.clamp((v1_47 / v1_48), 0, 1)
                              end
                              v1_50 = (v1_39 - 6)
                              v1_51 = v1_10.healthbar
                              v1_52 = UDim2.fromOffset
                              v1_54 = (1 - v1_49)
                              v1_54 = (v1_35 * v1_54)
                              v1_54 = (v1_33 + v1_54)
                              v1_51.Position = v1_52(v1_50, v1_54)
                              v1_51 = v1_10.healthbar
                              v1_52 = UDim2.fromOffset
                              v1_53 = v145_3.Drawing.Healthbar.Width
                              v1_54 = (v1_35 * v1_49)
                              v1_51.Size = v1_52(v1_53, v1_54)
                              v1_51 = v1_10.healthbar
                              v1_51.Visible = true
                              v1_51 = v1_10.behindHealthbar
                              v1_51.Position = UDim2.fromOffset(v1_50, v1_33)
                              v1_51 = v1_10.behindHealthbar
                              v1_51.Size = UDim2.fromOffset(v145_3.Drawing.Healthbar.Width, v1_35)
                              v1_51 = v1_10.behindHealthbar
                              v1_51.Visible = true
                              if v145_3.Drawing.Healthbar.HealthText then
                                if v1_46 then
                                  v1_51 = v1_10.healthText
                                  v1_52 = UDim2.fromOffset
                                  v1_54 = (v1_33 + 3)
                                  v1_51.Position = v1_52(v1_50, v1_54)
                                  v1_51 = v1_10.healthText
                                  v1_51.Text = "INF"
                                  v1_51 = v1_10.healthText
                                  v1_51.TextColor3 = Color3.fromRGB(100, 255, 120)
                                  v1_51 = v1_10.healthText
                                  v1_51.Visible = true
                                  v168(v1_10.healthText, v1_41)
                                elseif v1_47 < v1_48 then
                                  v1_51 = math.floor((v1_49 * 100))
                                  v1_52 = v1_10.healthText
                                  v1_53 = UDim2.fromOffset
                                  v1_55 = (1 - v1_49)
                                  v1_55 = (v1_35 * v1_55)
                                  v1_55 = (v1_33 + v1_55)
                                  v1_55 = (v1_55 + 3)
                                  v1_52.Position = v1_53(v1_50, v1_55)
                                  v1_52 = v1_10.healthText
                                  v1_52.Text = tostring(v1_51)
                                  v1_52 = v1_10.healthText
                                  v1_52.TextColor3 = v145_3.Drawing.Healthbar.HealthTextRGB
                                  v1_52 = v1_10.healthText
                                  v1_52.Visible = true
                                  v168(v1_10.healthText, v1_41)
                                else
                                  v1_51 = v1_10.healthText
                                  v1_51.Visible = false
                                end
                              else
                                v1_51 = v1_10.healthText
                                v1_51.Visible = false
                              end
                            else
                              v1_46 = v1_10.healthbar
                              v1_46.Visible = false
                              v1_46 = v1_10.behindHealthbar
                              v1_46.Visible = false
                              v1_46 = v1_10.healthText
                              v1_46.Visible = false
                            end
                          else
                            v1_46 = v1_10.healthbar
                            v1_46.Visible = false
                            v1_46 = v1_10.behindHealthbar
                            v1_46.Visible = false
                            v1_46 = v1_10.healthText
                            v1_46.Visible = false
                          end
                          v1_46 = v145_3.Drawing.Names.Enabled
                          if v1_46 then
                            if v1_13 then
                              v1_46 = v145_3.NameType
                              if v1_46 == "DisplayName" then
                                v1_46 = v1_13.DisplayName
                                if not v1_46 then
                                  v1_46 = v1_13.Name
                                  if not v1_46 then
                                    _cf1 = true
                                  else
                                    _cf1 = false
                                  end
                                else
                                  _cf1 = false
                                end
                              else
                                v1_46 = v1_13.Name
                                if not v1_46 then
                                  _cf1 = true
                                else
                                  _cf1 = false
                                end
                              end
                            else
                              _cf1 = true
                            end
                            if _cf1 then
                              v1_46 = v1_9.Name
                            end
                            v1_47 = nil
                            if v145_3.Options.VisibleCheck then
                              if v161(v1_9, v1_11, v1_2) then
                                v1_48 = "<font color=\"rgb(0, 170, 0)\">V</font>"
                                if not v1_48 then
                                  _cf1 = true
                                else
                                  v1_47 = v1_48
                                  _cf1 = false
                                end
                              else
                                _cf1 = true
                              end
                              if _cf1 then
                                v1_47 = "<font color=\"rgb(170, 0, 0)\">NV</font>"
                              end
                            end
                            if v145_3.Drawing.Distances.Enabled then
                              v1_48 = v145_3.DistanceUnit
                              if v1_48 == "Meters" then
                                v1_48 = math.floor(v1_18)
                                if not v1_48 then
                                  _cf1 = true
                                else
                                  _cf1 = false
                                end
                              else
                                _cf1 = true
                              end
                              if _cf1 then
                                v1_48 = math.floor(v1_17)
                              end
                              v1_49 = v145_3.DistanceUnit
                              if v1_49 == "Meters" then
                                v1_49 = "m"
                                if not v1_49 then
                                  _cf1 = true
                                else
                                  _cf1 = false
                                end
                              else
                                _cf1 = true
                              end
                              if _cf1 then
                                v1_49 = "st"
                              end
                              if v1_47 then
                                v1_50 = v1_10.name
                                v1_50.Text = string.format("(%s) %s [%d%s]", v1_47, v1_46, v1_48, v1_49)
                              else
                                v1_50 = v1_10.name
                                v1_50.Text = string.format("%s [%d%s]", v1_46, v1_48, v1_49)
                              end
                            end
                            v1_48 = v1_10.name
                            v1_48.TextColor3 = v1_40
                            v1_48 = v1_10.name
                            v1_48.TextSize = v145_3.FontSize
                            v1_48 = v1_10.name
                            v1_49 = UDim2.fromOffset
                            v1_51 = (v1_33 - 9)
                            v1_48.Position = v1_49(v1_38, v1_51)
                            v1_48 = v1_10.name
                            v1_48.Visible = true
                            v1_48 = v168
                            v1_49 = v1_10.name
                            v1_48(v1_49, v1_41)
                          else
                            v1_46 = v1_10.name
                            v1_46.Visible = false
                          end
                          if v145_3.Weapon then
                            v1_47 = v1_9
                            v1_46 = v157_2(v1_47)
                            if v1_46 ~= "" then
                              v1_47 = v1_10.weapon
                              v1_47.Text = v1_46
                              v1_47 = v1_10.weapon
                              v1_47.TextColor3 = v1_40
                              v1_47 = v1_10.weapon
                              v1_48 = UDim2.fromOffset
                              v1_49 = v1_38
                              v1_50 = v145_3.Drawing.Distances.Enabled
                              if v1_50 then
                                v1_50 = 10
                                if not v1_50 then
                                  _cf1 = true
                                else
                                  _cf1 = false
                                end
                              else
                                _cf1 = true
                              end
                              if _cf1 then
                                v1_50 = 0
                              end
                              v1_50 = (v1_34 + v1_50)
                              v1_47.Position = v1_48(v1_49, v1_50)
                              v1_47 = v1_10.weapon
                              v1_47.Visible = true
                              v1_47 = v168
                              v1_49 = v1_41
                              v1_47(v1_10.weapon, v1_49)
                            else
                              v1_47 = v1_10.weapon
                              v1_47.Visible = false
                            end
                          else
                            v1_46 = v1_10.weapon
                            v1_46.Visible = false
                          end
                          if v145_3.Combat then
                            v1_46 = v1_9:GetAttribute("CombatTimeRemaining")
                            v1_47 = type(v1_46)
                            if v1_47 == "number" then
                              if 0 < v1_46 then
                                v1_47 = v1_10.combat
                                v1_47.Text = string.format("Combat: %.1fs", v1_46)
                                v1_47 = v1_10.combat
                                v1_47.TextColor3 = v1_40
                                v1_47 = v1_10.combat
                                v1_48 = UDim2.fromOffset
                                v1_49 = v1_38
                                v1_50 = v145_3.Drawing.Distances.Enabled
                                if v1_50 then
                                  v1_50 = 20
                                  if not v1_50 then
                                    _cf1 = true
                                  else
                                    _cf1 = false
                                  end
                                else
                                  _cf1 = true
                                end
                                if _cf1 then
                                  v1_50 = 10
                                end
                                v1_50 = (v1_34 + v1_50)
                                v1_47.Position = v1_48(v1_49, v1_50)
                                v1_47 = v1_10.combat
                                v1_47.Visible = true
                                v1_47 = v168
                                v1_49 = v1_41
                                v1_47(v1_10.combat, v1_49)
                              else
                                v1_47 = v1_10.combat
                                v1_47.Visible = false
                              end
                            else
                              v1_47 = v1_10.combat
                              v1_47.Visible = false
                            end
                          else
                            v1_46 = v1_10.combat
                            v1_46.Visible = false
                          end
                          if v145_3.TeamDisplay then
                            if v1_13 then
                              if v1_13.Team then
                                v1_46 = v1_10.team
                                v1_48 = v1_13.Team.Name
                                v1_47 = "[" .. v1_48 .. "]"
                                v1_46.Text = v1_47
                                v1_46 = v1_10.team
                                v1_46.TextColor3 = v1_13.Team.TeamColor.Color
                                v1_46 = v1_10.team
                                v1_47 = UDim2.fromOffset
                                v1_49 = (v1_33 - 30)
                                v1_46.Position = v1_47(v1_38, v1_49)
                                v1_46 = v1_10.team
                                v1_46.Visible = true
                                v1_46 = v168
                                v1_47 = v1_10.team
                                v1_46(v1_47, v1_41)
                                _cf1 = false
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
                            v1_46 = v1_10.team
                            v1_46.Visible = false
                          end
                          v1_46 = v1_10.lookAt
                          v1_46.Visible = false
                          if v145_3.Chams then
                            if v1_10.chams then
                              v1_46 = v1_10.chams
                              v1_46.FillColor = v1_40
                              v1_46 = v1_10.chams
                              v1_46.OutlineColor = v1_40
                              v1_46 = v1_10.chams
                              v1_46.Enabled = true
                              _cf1 = false
                            else
                              _cf1 = true
                            end
                          else
                            _cf1 = true
                          end
                          if _cf1 and v1_10.chams then
                            v1_46 = v1_10.chams
                            v1_46.Enabled = false
                          end
                          if v145_3.StatusIcons then
                            v1_46 = v145_3.GodmodeCheck
                            if v1_46 then
                              v1_47 = v1_9
                              v1_46 = v163(v1_47, v1_12)
                            end
                            if v1_18 <= 300 then
                              v1_47 = v145_3.FlyCheck
                              if v1_47 then
                                v1_49 = v1_12
                                v1_47 = v165(v1_9, v1_49, v1_11, v1_18)
                              end
                            else
                              v1_47 = false
                            end
                            v1_48 = v145_3.InvisCheck
                            if v1_48 then
                              v1_49 = v1_9
                              v1_48 = v164(v1_49)
                            end
                            if not v1_46 then
                              if not v1_47 then
                                v1_49 = v1_48
                              else
                                v1_49 = v1_47
                              end
                            else
                              v1_49 = v1_46
                            end
                            v1_50 = v1_10.iconsHolder
                            v1_50.Visible = v1_49
                            if v1_49 then
                              v1_50 = (v1_33 - 10)
                              if v145_3.Drawing.Names.Enabled then
                                v1_50 = (v1_50 - 14)
                              end
                              if v145_3.TeamDisplay and v1_13 and v1_13.Team then
                                v1_50 = (v1_50 - 14)
                              end
                              v1_51 = v1_10.iconsHolder
                              v1_51.Position = UDim2.fromOffset(v1_38, v1_50)
                              v1_51 = v1_10.ghostIcon
                              v1_51.Visible = v1_48
                              v1_51 = v1_10.wingsIcon
                              v1_51.Visible = v1_47
                              v1_51 = v1_10.shieldIcon
                              v1_51.Visible = v1_46
                              if v1_48 then
                                v168(v1_10.ghostIcon, v1_41)
                              end
                              if v1_47 then
                                v168(v1_10.wingsIcon, v1_41)
                              end
                              if v1_46 then
                                v168(v1_10.shieldIcon, v1_41)
                              end
                            else
                              v1_50 = v1_10.ghostIcon
                              v1_50.Visible = false
                              v1_50 = v1_10.wingsIcon
                              v1_50.Visible = false
                              v1_50 = v1_10.shieldIcon
                              v1_50.Visible = false
                            end
                          else
                            v1_46 = v1_10.iconsHolder
                            v1_46.Visible = false
                            v1_46 = v1_10.ghostIcon
                            v1_46.Visible = false
                            v1_46 = v1_10.wingsIcon
                            v1_46.Visible = false
                            v1_46 = v1_10.shieldIcon
                            v1_46.Visible = false
                          end
                        end
                      end
                    end
                  end
                end
              end
            end)
          end

          v169 = function(a1_1)
            local v1_1, v1_2
            if a1_1 and a1_1:IsA("Model") then
              v1_1 = v149_2.Character
              if a1_1 ~= v1_1 then
                v1_1 = a1_1.Name
                v1_2 = v149_2.Name
                if v1_1 ~= v1_2 then
                  v167(a1_1)
                end
              end
            end
          end
          v170 = v0
          v171 = ipairs
          v173 = v146_2
          v172 = v173.GetPlayers
          v170, v171, v172 = v170(v171(v172(v173)))
          for _efor_v173, _efor_v174 in v170, v171, v172 do
            v173 = _efor_v173
            v174 = _efor_v174
            if v174 ~= v149_2 then
              if v174.Character then
                v175 = v169
                v176 = v174.Character
                v175(v176)
              end
              v174.CharacterAdded:Connect(v169)
            end
          end
          do
            v146_2.PlayerAdded:Connect(function(a1_1)
              local v1_3
              if a1_1 ~= v149_2 then
                if a1_1.Character then
                  v169(a1_1.Character)
                end
                v1_3 = v169
                a1_1.CharacterAdded:Connect(v1_3)
              end
            end)
          end
          v170 = v0
          v171 = ipairs
          v172 = {"Player", "Players", "Characters"}
          v170, v171, v172 = v170(v171(v172))
          for _efor_v173, _efor_v174 in v170, v171, v172 do
            v173 = _efor_v173
            v177 = _efor_v174
            v175 = v148_2:FindFirstChild(v177)
            if v175 then
              v176 = v0
              v177 = ipairs
              v176, v177, v178 = v176(v177(v175:GetChildren()))
              for _efor_v179, _efor_v180 in v176, v177, v178 do
                v179 = _efor_v179
                v180 = _efor_v180
                v169(v180)
              end
              v175.ChildAdded:Connect(v169)
            end
          end
          do
            v148_2.ChildAdded:Connect(function(a1_1)
              local _cf1
              local v1_1, v1_2, v1_3, v1_4, v1_5
              if a1_1:IsA("Model") then
                v1_1 = v146_2
                v1_3 = a1_1.Name
                if not v1_1:FindFirstChild(v1_3) then
                  if a1_1:FindFirstChildOfClass("Humanoid") then
                    v169(a1_1)
                    _cf1 = false
                  else
                    _cf1 = true
                  end
                else
                  v169(a1_1)
                  _cf1 = false
                end
              else
                _cf1 = true
              end
              if _cf1 then
                if a1_1.Name ~= "Player" then
                  if a1_1.Name ~= "Players" then
                    if a1_1.Name == "Characters" then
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
                  v1_3 = v169
                  a1_1.ChildAdded:Connect(v1_3)
                  v1_1, v1_2, v1_3 = v0(ipairs(a1_1:GetChildren()))
                  for v1_4, v1_5 in v1_1, v1_2, v1_3 do
                    v169(v1_5)
                  end
                end
              end
            end)
          end
          v172 = {Side = "Left", Name = "Options"}
          v170 = v133_5:Section(v172)
          v173 = {Text = "Options"}
          v170:Header(v173)
          v172 = v170
          v171 = v172.Toggle
          v173 = {Name = "Enable ESP"}
          v174 = v55
          v176 = v145_3.Enabled
          v173.Default = v174("ESP_Enabled", v176)
          v174 = function(a1_1)
            v145_3.Enabled = a1_1
            v56("ESP_Enabled", a1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_Enabled")
          v172 = v170
          v171 = v172.Toggle
          v173 = {Name = "Team Check"}
          v174 = v55
          v176 = v145_3.TeamCheck
          v173.Default = v174("ESP_TeamCheck", v176)
          v174 = function(a1_1)
            v145_3.TeamCheck = a1_1
            v56("ESP_TeamCheck", a1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_TeamCheck")
          v172 = v170
          v171 = v172.Toggle
          v173 = {Name = "Team Color"}
          v174 = v55
          v176 = v145_3.TeamColor
          v173.Default = v174("ESP_TeamColor", v176)
          v174 = function(a1_1)
            v145_3.TeamColor = a1_1
            v56("ESP_TeamColor", a1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_TeamColor")
          v172 = v170
          v171 = v172.Toggle
          v173 = {Name = "Visible Check"}
          v174 = v55
          v176 = v145_3.Options.VisibleCheck
          v173.Default = v174("ESP_VisibleCheck", v176)
          v174 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Options
            v1_1.VisibleCheck = a1_1
            v56("ESP_VisibleCheck", a1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_VisibleCheck")
          v172 = v170
          v171 = v172.Slider
          v173 = {Name = "Font Size"}
          v174 = v55
          v176 = v145_3.FontSize
          v173.Default = v174("ESP_FontSize", v176)
          v173.Minimum = 8
          v173.Maximum = 20
          v173.Precision = 0
          v173.Suffix = " px"
          v174 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 11
            end
            v1_1 = v1_1(v1_2)
            v145_3.FontSize = v1_1
            v56("ESP_FontSize", v1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_FontSize")
          v172 = v170
          v171 = v172.Colorpicker
          v173 = {Name = "ESP Color"}
          v174 = v55
          v176 = v145_3.Color
          v173.Default = v174("ESP_Color", v176)
          v174 = function(a1_1)
            v145_3.Color = a1_1
            v56("ESP_Color", a1_1)
          end
          v173.Callback = v174
          v171(v172, v173, "ESP_Color")
          v173 = {Side = "Left", Name = "Box"}
          v171 = v133_5:Section(v173)
          v174 = {Text = "Box"}
          v171:Header(v174)
          v173 = v171
          v172 = v173.Toggle
          v174 = {Name = "ESP Box"}
          v175 = v55
          v177 = v145_3.Drawing.Boxes.Full.Enabled
          v174.Default = v175("ESP_Box", v177)
          v175 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Boxes.Full
            v1_1.Enabled = a1_1
            v56("ESP_Box", a1_1)
          end
          v174.Callback = v175
          v172(v173, v174, "ESP_Box")
          v173 = v171
          v172 = v173.Dropdown
          v174 = {Name = "Box Type"}
          v176 = {"Default", "Corner"}
          v174.Options = v176
          v175 = v55
          v177 = v145_3.Drawing.Boxes.BoxType
          v174.Default = v175("ESP_BoxType", v177)
          v175 = function(a1_1)
            local _cf1
            local v1_1, v1_2
            v1_1 = type(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            v1_2 = v145_3.Drawing.Boxes
            v1_2.BoxType = v1_1
            v56("ESP_BoxType", v1_1)
          end
          v174.Callback = v175
          v172(v173, v174, "ESP_BoxType")
          v173 = v171
          v172 = v173.Toggle
          v174 = {Name = "Filled Box"}
          v175 = v55
          v177 = v145_3.Drawing.Boxes.Filled.Enabled
          v174.Default = v175("ESP_FilledBox", v177)
          v175 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Boxes.Filled
            v1_1.Enabled = a1_1
            v56("ESP_FilledBox", a1_1)
          end
          v174.Callback = v175
          v172(v173, v174, "ESP_FilledBox")
          v173 = v171
          v172 = v173.Slider
          v174 = {Name = "Fill Transparency"}
          v175 = v55
          v177 = v145_3.Drawing.Boxes.Filled.Transparency
          v174.Default = v175("ESP_FillTransp", v177)
          v174.Minimum = 0
          v174.Maximum = 1
          v174.Precision = 2
          v175 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Boxes.Filled
            v1_1.Transparency = a1_1
            v56("ESP_FillTransp", a1_1)
          end
          v174.Callback = v175
          v172(v173, v174, "ESP_FillTransp")
          v174 = {Side = "Left", Name = "Names"}
          v172 = v133_5:Section(v174)
          v175 = {Text = "Names"}
          v172:Header(v175)
          v174 = v172
          v173 = v174.Toggle
          v175 = {Name = "Names"}
          v176 = v55
          v178 = v145_3.Drawing.Names.Enabled
          v175.Default = v176("ESP_Names", v178)
          v176 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Names
            v1_1.Enabled = a1_1
            v56("ESP_Names", a1_1)
          end
          v175.Callback = v176
          v173(v174, v175, "ESP_Names")
          v174 = v172
          v173 = v174.Dropdown
          v175 = {Name = "Name Type"}
          v177 = {"Username", "DisplayName"}
          v175.Options = v177
          v176 = v55
          v178 = v145_3.NameType
          v175.Default = v176("ESP_NameType", v178)
          v176 = function(a1_1)
            local _cf1
            local v1_1
            v1_1 = type(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            v145_3.NameType = v1_1
            v56("ESP_NameType", v1_1)
          end
          v175.Callback = v176
          v173(v174, v175, "ESP_NameType")
          v175 = {Side = "Left", Name = "Distance"}
          v173 = v133_5:Section(v175)
          v176 = {Text = "Distance"}
          v173:Header(v176)
          v175 = v173
          v174 = v175.Toggle
          v176 = {Name = "Distance"}
          v177 = v55
          v179 = v145_3.Drawing.Distances.Enabled
          v176.Default = v177("ESP_Distance", v179)
          v177 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Distances
            v1_1.Enabled = a1_1
            v56("ESP_Distance", a1_1)
          end
          v176.Callback = v177
          v174(v175, v176, "ESP_Distance")
          v175 = v173
          v174 = v175.Dropdown
          v176 = {Name = "Unit"}
          v178 = {"Studs", "Meters"}
          v176.Options = v178
          v177 = v55
          v179 = v145_3.DistanceUnit
          v176.Default = v177("ESP_DistanceUnit", v179)
          v177 = function(a1_1)
            local _cf1
            local v1_1
            v1_1 = type(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            v145_3.DistanceUnit = v1_1
            v56("ESP_DistanceUnit", v1_1)
          end
          v176.Callback = v177
          v174(v175, v176, "ESP_DistanceUnit")
          v176 = {Side = "Right", Name = "Healthbar"}
          v174 = v133_5:Section(v176)
          v177 = {Text = "Healthbar"}
          v174:Header(v177)
          v176 = v174
          v175 = v176.Toggle
          v177 = {Name = "Healthbar"}
          v178 = v55
          v180 = v145_3.Drawing.Healthbar.Enabled
          v177.Default = v178("ESP_Healthbar", v180)
          v178 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Healthbar
            v1_1.Enabled = a1_1
            v56("ESP_Healthbar", a1_1)
          end
          v177.Callback = v178
          v175(v176, v177, "ESP_Healthbar")
          v176 = v174
          v175 = v176.Toggle
          v177 = {Name = "Health Text"}
          v178 = v55
          v180 = v145_3.Drawing.Healthbar.HealthText
          v177.Default = v178("ESP_HealthText", v180)
          v178 = function(a1_1)
            local v1_1
            v1_1 = v145_3.Drawing.Healthbar
            v1_1.HealthText = a1_1
            v56("ESP_HealthText", a1_1)
          end
          v177.Callback = v178
          v175(v176, v177, "ESP_HealthText")
          v177 = {Side = "Right", Name = "Weapon"}
          v175 = v133_5:Section(v177)
          v178 = {Text = "Weapon"}
          v175:Header(v178)
          v177 = v175
          v176 = v177.Toggle
          v178 = {Name = "Weapon"}
          v179 = v55
          v181 = v145_3.Weapon
          v178.Default = v179("ESP_Weapon", v181)
          v179 = function(a1_1)
            v145_3.Weapon = a1_1
            v56("ESP_Weapon", a1_1)
          end
          v178.Callback = v179
          v176(v177, v178, "ESP_Weapon")
          v177 = v175
          v176 = v177.Toggle
          v178 = {Name = "Combat Timer"}
          v179 = v55
          v181 = v145_3.Combat
          v178.Default = v179("ESP_CombatTimer", v181)
          v179 = function(a1_1)
            v145_3.Combat = a1_1
            v56("ESP_CombatTimer", a1_1)
          end
          v178.Callback = v179
          v176(v177, v178, "ESP_CombatTimer")
          v178 = {Side = "Right", Name = "Team"}
          v176 = v133_5:Section(v178)
          v179 = {Text = "Team"}
          v176:Header(v179)
          v178 = v176
          v177 = v178.Toggle
          v179 = {Name = "Team Display"}
          v180 = v55
          v182 = v145_3.TeamDisplay
          v179.Default = v180("ESP_TeamDisplay", v182)
          v180 = function(a1_1)
            v145_3.TeamDisplay = a1_1
            v56("ESP_TeamDisplay", a1_1)
          end
          v179.Callback = v180
          v177(v178, v179, "ESP_TeamDisplay")
          v179 = {Side = "Right", Name = "Chams"}
          v177 = v133_5:Section(v179)
          v180 = {Text = "Chams"}
          v177:Header(v180)
          v179 = v177
          v178 = v179.Toggle
          v180 = {Name = "Chams"}
          v181 = v55
          v183 = v145_3.Chams
          v180.Default = v181("ESP_Chams", v183)
          v181 = function(a1_1)
            v145_3.Chams = a1_1
            v56("ESP_Chams", a1_1)
          end
          v180.Callback = v181
          v178(v179, v180, "ESP_Chams")
          v180 = {Side = "Right", Name = "Status Icons"}
          v178 = v133_5:Section(v180)
          v181 = {Text = "Status Icons"}
          v178:Header(v181)
          v180 = v178
          v179 = v180.Toggle
          v181 = {Name = "Status Icons"}
          v182 = v55
          v184 = v145_3.StatusIcons
          v181.Default = v182("ESP_StatusIcons", v184)
          v182 = function(a1_1)
            v145_3.StatusIcons = a1_1
            v56("ESP_StatusIcons", a1_1)
          end
          v181.Callback = v182
          v179(v180, v181, "ESP_StatusIcons")
          v180 = v178
          v179 = v180.Toggle
          v181 = {Name = "Godmode (Shield)"}
          v182 = v55
          v184 = v145_3.GodmodeCheck
          v181.Default = v182("ESP_GodmodeIcon", v184)
          v182 = function(a1_1)
            v145_3.GodmodeCheck = a1_1
            v56("ESP_GodmodeIcon", a1_1)
          end
          v181.Callback = v182
          v179(v180, v181, "ESP_GodmodeIcon")
          v180 = v178
          v179 = v180.Toggle
          v181 = {Name = "Fly (Wings)"}
          v182 = v55
          v184 = v145_3.FlyCheck
          v181.Default = v182("ESP_FlyIcon", v184)
          v182 = function(a1_1)
            v145_3.FlyCheck = a1_1
            v56("ESP_FlyIcon", a1_1)
          end
          v181.Callback = v182
          v179(v180, v181, "ESP_FlyIcon")
          v180 = v178
          v179 = v180.Toggle
          v181 = {Name = "Invis (Ghost)"}
          v182 = v55
          v184 = v145_3.InvisCheck
          v181.Default = v182("ESP_InvisIcon", v184)
          v182 = function(a1_1)
            v145_3.InvisCheck = a1_1
            v56("ESP_InvisIcon", a1_1)
          end
          v181.Callback = v182
          v179(v180, v181, "ESP_InvisIcon")
        end
        do
          local v134_5, v136_5, v139_4, v146_3, v148_3, v149_3, v150_3, v152_3, v153_3, v155_3, v156_3, v157_3
          local v159_2, v161_2, v162_2, v163_2, v164_2, v165_2, v166_2, v167_2, v168_2, v169_2, v186, v187
          local v188, v189, v190, v191, v192, v195, v196, v198, v199
          v135_4 = {Name = "Player", Image = "rbxassetid://6022668898"}
          v133_5 = v79:Tab(v135_4)
          v134_5 = game:GetService("Workspace")
          v135_4 = game:GetService("Players")
          v136_5 = game:GetService("RunService")
          v137_4 = game:GetService("UserInputService")
          v140_3 = {Side = "Left", Name = "Camera"}
          v138_4 = v133_5:Section(v140_3)
          v141_3 = {Text = "Camera"}
          v138_4:Header(v141_3)
          v139_4 = v134_5.CurrentCamera
          if v139_4 then
            v139_4 = v134_5.CurrentCamera.FieldOfView
            if not v139_4 then
              _cf = true
            else
              _cf = false
            end
          else
            _cf = true
          end
          if _cf then
            v139_4 = 70
          end
          v140_3 = v55("Player_FOV", v139_4)
          if v140_3 and v140_3 ~= v139_4 and v134_5.CurrentCamera then
            v141_3 = v134_5.CurrentCamera
            v141_3.FieldOfView = v140_3
          end
          v141_3 = false
          v144_4 = {Name = "Reset FOV"}
          v145_4 = function()
            local v1_0
            v1_0 = v134_5.CurrentCamera
            v1_0.FieldOfView = v139_4
            v140_3 = v139_4
            v56("Player_FOV", v139_4)
          end
          v144_4.Callback = v145_4
          v138_4:Button(v144_4)
          v143_4 = v138_4
          v142_4 = v143_4.Slider
          v144_4 = {
            Name = "FOV",
            Default = v55("Player_FOV", v139_4),
            Minimum = 10,
            Maximum = 120,
            Precision = 0,
          }
          v144_4["Suffix"] = ""
          v145_4 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = v139_4
            end
            v1_1 = v1_1(v1_2)
            v1_2 = v134_5.CurrentCamera
            v1_2.FieldOfView = v1_1
            v140_3 = v1_1
            v56("Player_FOV", v1_1)
            v141_3 = true
          end
          v144_4.Callback = v145_4
          v142_4(v143_4, v144_4, "Player_FOV")
          v142_4 = v55("Player_LockFOV", false)
          v143_4 = nil
          v144_4 = function(a1_1)
            local v1_1
            v142_4 = a1_1
            if a1_1 then
              if v143_4 then
                v143_4:Disconnect()
              end
              v1_1 = v134_5.CurrentCamera:GetPropertyChangedSignal("FieldOfView")
              v143_4 = v1_1:Connect(function()
                local v2_0
                if v142_4 and not v141_3 then
                  v2_0 = v134_5.CurrentCamera
                  v2_0.FieldOfView = v140_3
                end
              end)
              v1_1 = v134_5.CurrentCamera
              v1_1.FieldOfView = v140_3
            else
              if v143_4 then
                v143_4:Disconnect()
                v143_4 = nil
              end
            end
            v141_3 = false
          end
          if v142_4 then
            v144_4(true)
          end
          v146_3 = v138_4
          v145_4 = v146_3.Toggle
          v147_2 = {Name = "Lock FOV", Default = v142_4}
          v148_3 = function(a1_1)
            v56("Player_LockFOV", a1_1)
            v144_4(a1_1)
          end
          v147_2.Callback = v148_3
          v145_4(v146_3, v147_2, "Player_LockFOV")
          v147_2 = {Name = "Infinite Zoom"}
          v148_3 = function()
            local v1_0
            v1_0 = v135_4.LocalPlayer
            v1_0.CameraMaxZoomDistance = 9000000000
          end
          v147_2.Callback = v148_3
          v138_4:Button(v147_2)
          v147_2 = {Name = "free cam (shift + p)"}
          v148_3 = function()
            local v1_3
            v1_3 = "https://raw.githubusercontent.com/Rollimonster/Roblox-FreeCam-Script/refs/heads/main/Roblox-FreeCam-Script"
            loadstring(game:HttpGet(v1_3))()
          end
          v147_2.Callback = v148_3
          v138_4:Button(v147_2)
          v147_2 = {Side = "Left", Name = "Screen Stretching"}
          v145_4 = v133_5:Section(v147_2)
          v148_3 = {Text = "Screen Stretching"}
          v145_4:Header(v148_3)
          v146_3 = v55("Player_Stretch_Enabled", false)
          v147_2 = v55("Player_Stretch_Value", 0.65)
          v148_3 = nil
          v149_3 = getgenv()
          v150_3 = "Resolution"
          v151_3 = getgenv().Resolution
          if not v151_3 then
            v151_3 = {}
            v151_3[".gg/scripters"] = v147_2
          end
          v149_3[v150_3] = v151_3
          v149_3 = function()
            local v1_0, v1_1, v1_2, v1_11, v1_12
            v1_0 = workspace.CurrentCamera
            if not v1_0 then
              return
            end
            v1_1 = tonumber
            v1_2 = getgenv().Resolution
            v1_2 = v1_2[".gg/scripters"]
            v1_1 = v1_1(v1_2)
            if not v1_1 then
              v1_1 = v147_2
            end
            v1_11 = v1_0.CFrame
            v1_12 = CFrame.new(0, 0, 0, 1, 0, 0, 0, v1_1, 0, 0, 0, 1)
            v1_0.CFrame = (v1_11 * v1_12)
          end

          v150_3 = function(a1_1)
            local v1_1
            if a1_1 then
              if not v148_3 then
                v1_1 = getgenv().Resolution
                v1_1[".gg/scripters"] = v147_2
                v1_1 = game:GetService("RunService").RenderStepped
                v148_3 = v1_1:Connect(v149_3)
              end
            else
              if v148_3 then
                v148_3:Disconnect()
                v148_3 = nil
              end
            end
          end
          if v146_3 then
            v150_3(true)
          end
          v152_3 = v145_4
          v151_3 = v152_3.Toggle
          v153_3 = {Name = "Screen Stretching", Default = v146_3}
          v154_3 = function(a1_1)
            v146_3 = a1_1
            v56("Player_Stretch_Enabled", a1_1)
            v150_3(a1_1)
          end
          v153_3.Callback = v154_3
          v151_3(v152_3, v153_3, "Player_Stretch_Enabled")
          v152_3 = v145_4
          v151_3 = v152_3.Slider
          v153_3 = {
            Name = "Stretching Value",
            Default = v147_2,
            Minimum = 0.3,
            Maximum = 2,
            Precision = 2,
            Suffix = "x",
          }
          v154_3 = function(a1_1)
            local v1_1
            v1_1 = tonumber(a1_1)
            if not v1_1 then
              v1_1 = 0.65
            end
            v147_2 = v1_1
            v56("Player_Stretch_Value", v147_2)
            if v146_3 then
              v1_1 = getgenv().Resolution
              if v1_1 then
                v1_1 = getgenv().Resolution
                v1_1[".gg/scripters"] = v147_2
              end
            end
          end
          v153_3.Callback = v154_3
          v151_3(v152_3, v153_3, "Player_Stretch_Value")
          v153_3 = {Side = "Left", Name = "Zoom"}
          v151_3 = v133_5:Section(v153_3)
          v154_3 = {Text = "Zoom"}
          v151_3:Header(v154_3)
          v152_3 = {
            Enabled = v55("Player_Zoom_Enabled", false),
            FOV = v55("Player_Zoom_FOV", 30),
            Keybind = Enum.KeyCode.Z,
            Active = false,
          }
          v153_3 = function(a1_1)
            local v1_1, v1_2
            if not v134_5.CurrentCamera then
              return
            end
            if a1_1 then
              v152_3.Active = true
              v141_3 = true
              v1_1 = v134_5.CurrentCamera
              v1_1.FieldOfView = v152_3.FOV
              v141_3 = false
            else
              v152_3.Active = false
              v141_3 = true
              v1_1 = v134_5.CurrentCamera
              v1_2 = v140_3
              if not v1_2 then
                v1_2 = v134_5.CurrentCamera.FieldOfView
              end
              v1_1.FieldOfView = v1_2
              v141_3 = false
            end
          end
          if _G.__ZOOM_IB then
            v155_3 = _G.__ZOOM_IB
            v155_3.Disconnect(v155_3)
          end
          if _G.__ZOOM_IE then
            v155_3 = _G.__ZOOM_IE
            v155_3.Disconnect(v155_3)
          end
          v154_3 = _G
          v155_3 = "__ZOOM_IB"
          v156_3 = v137_4.InputBegan
          v158_2 = function(a1_1)
            local v1_1, v1_2
            v1_1 = a1_1.KeyCode
            v1_2 = v152_3.Keybind
            if v1_1 == v1_2 and v152_3.Enabled then
              v153_3(true)
            end
          end
          v154_3[v155_3] = v156_3:Connect(v158_2)
          v154_3 = _G
          v155_3 = "__ZOOM_IE"
          v156_3 = v137_4.InputEnded
          v158_2 = function(a1_1)
            local v1_1, v1_2
            v1_1 = a1_1.KeyCode
            v1_2 = v152_3.Keybind
            if v1_1 == v1_2 and v152_3.Enabled then
              v153_3(false)
            end
          end
          v154_3[v155_3] = v156_3:Connect(v158_2)
          v155_3 = v151_3
          v154_3 = v155_3.Toggle
          v156_3 = {Name = "Enable Zoom [Bind: Z]", Default = v152_3.Enabled}
          v157_3 = function(a1_1)
            v152_3.Enabled = a1_1
            v56("Player_Zoom_Enabled", a1_1)
            if not a1_1 and v152_3.Active then
              v153_3(false)
            end
          end
          v156_3.Callback = v157_3
          v154_3(v155_3, v156_3, "Player_Zoom_Enabled")
          v155_3 = v151_3
          v154_3 = v155_3.Slider
          v156_3 = {
            Name = "Zoom FOV",
            Default = v152_3.FOV,
            Minimum = 10,
            Maximum = 45,
            Precision = 0,
          }
          v156_3["Suffix"] = ""
          v157_3 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 30
            end
            v1_1 = v1_1(v1_2)
            v152_3.FOV = v1_1
            v56("Player_Zoom_FOV", v1_1)
            if v152_3.Active and v152_3.Enabled then
              v141_3 = true
              v1_2 = v134_5.CurrentCamera
              v1_2.FieldOfView = v152_3.FOV
              v141_3 = false
            end
          end
          v156_3.Callback = v157_3
          v154_3(v155_3, v156_3, "Player_Zoom_FOV")
          v156_3 = {Side = "Right", Name = "Movement Settings"}
          v154_3 = v133_5:Section(v156_3)
          v157_3 = {Text = "Movement Settings"}
          v154_3:Header(v157_3)
          v155_3 = getgenv()
          v155_3.TpWalking = v55("Player_TpWalk", false)
          v155_3 = getgenv()
          v155_3.Speed = v55("Player_MoveSpeed", 50)
          v155_3 = nil
          v156_3 = nil
          v157_3 = 16
          v159_2 = v154_3
          v158_2 = v159_2.Slider
          v160_2 = {
            Name = "Movement Speed",
            Default = getgenv().Speed,
            Minimum = 0,
            Maximum = 500,
            Precision = 0,
          }
          v160_2["Suffix"] = ""
          v161_2 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 50
            end
            v1_1 = v1_1(v1_2)
            v1_2 = getgenv()
            v1_2.Speed = v1_1
            v56("Player_MoveSpeed", v1_1)
          end
          v160_2.Callback = v161_2
          v158_2(v159_2, v160_2, "Player_MoveSpeed")
          v158_2 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
            local v1_14
            v1_0 = v135_4.LocalPlayer
            if v1_0 then
              v1_1 = v1_0.Character
            else
              v1_1 = v1_0
            end
            v1_2 = getgenv().TpWalking
            if not v1_2 or not v1_1 or not v1_1.Parent then
              return
            end
            v1_2 = v1_1:FindFirstChild("Humanoid")
            v1_3 = v1_1:FindFirstChild("HumanoidRootPart")
            if not v1_2 or not v1_2.Parent or not v1_3 or not v1_3.Parent then
              return
            end
            v1_4 = v134_5.CurrentCamera
            v1_5 = Vector3.new(0, 0, 0)
            v1_6 = v1_4.CFrame.LookVector
            v1_7 = v1_4.CFrame.RightVector
            v1_8 = Vector3.new
            v1_9 = v1_6.X
            v1_11 = v1_6.Z
            v1_8 = v1_8(v1_9, 0, v1_11)
            v1_9 = v1_8.Magnitude
            if 0.001 < v1_9 then
              v1_8 = v1_8.Unit
            end
            v1_9 = Vector3.new
            v1_10 = v1_7.X
            v1_12 = v1_7.Z
            v1_9 = v1_9(v1_10, 0, v1_12)
            v1_10 = v1_9.Magnitude
            if 0.001 < v1_10 then
              v1_9 = v1_9.Unit
            end
            v1_10 = v137_4
            v1_12 = Enum.KeyCode.W
            if v1_10:IsKeyDown(v1_12) then
              v1_5 = (v1_5 + v1_8)
            end
            v1_10 = v137_4
            v1_12 = Enum.KeyCode.S
            if v1_10:IsKeyDown(v1_12) then
              v1_5 = (v1_5 - v1_8)
            end
            v1_10 = v137_4
            v1_12 = Enum.KeyCode.A
            if v1_10:IsKeyDown(v1_12) then
              v1_5 = (v1_5 - v1_9)
            end
            v1_10 = v137_4
            v1_12 = Enum.KeyCode.D
            if v1_10:IsKeyDown(v1_12) then
              v1_5 = (v1_5 + v1_9)
            end
            v1_10 = getgenv().Speed
            v1_11 = v1_5.Magnitude
            if 0.001 < v1_11 then
              v1_5 = v1_5.Unit
              v1_11 = Vector3.new
              v1_12 = v1_5.X
              v1_12 = (v1_12 * v1_10)
              v1_13 = v1_3.Velocity.Y
              v1_14 = v1_5.Z
              v1_14 = (v1_14 * v1_10)
              v1_3.Velocity = v1_11(v1_12, v1_13, v1_14)
            else
              v1_11 = Vector3.new
              v1_13 = v1_3.Velocity.Y
              v1_3.Velocity = v1_11(0, v1_13, 0)
            end
          end

          v159_2 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            v1_1 = v135_4.LocalPlayer
            if v1_1 then
              v1_2 = v1_1.Character
            else
              v1_2 = v1_1
            end
            if v1_2 then
              v1_3 = v1_2:FindFirstChild("Humanoid")
            else
              v1_3 = v1_2
            end
            if a1_1 then
              if not v155_3 then
                if v1_3 then
                  v156_3 = v1_3.PlatformStand
                  v157_3 = v1_3.WalkSpeed
                  v1_3.PlatformStand = false
                  v1_3.WalkSpeed = 0
                else
                  v156_3 = false
                  v157_3 = 16
                end
                v1_6 = v158_2
                v155_3 = v136_5.RenderStepped:Connect(v1_6)
              end
            else
              if v155_3 then
                v155_3:Disconnect()
                v155_3 = nil
                if v1_3 then
                  if v156_3 ~= nil then
                    v1_3.PlatformStand = v156_3
                  else
                    v1_3.PlatformStand = false
                  end
                  v1_4 = v157_3
                  v1_3.WalkSpeed = v1_4
                  if v1_2 then
                    v1_4 = v1_2:FindFirstChild("HumanoidRootPart")
                  else
                    v1_4 = v1_2
                  end
                  if v1_4 then
                    v1_5 = Vector3.new
                    v1_7 = v1_4.Velocity.Y
                    v1_4.Velocity = v1_5(0, v1_7, 0)
                  end
                end
                v156_3 = nil
              end
            end
          end

          v160_2 = function(a1_1)
            local v1_1
            v1_1 = getgenv().TpWalking
            if v1_1 then
              v159_2(false)
              if a1_1:WaitForChild("Humanoid", 5) then
                v159_2(true)
              end
            end
          end
          v135_4.LocalPlayer.CharacterAdded:Connect(v160_2)
          if v135_4.LocalPlayer.Character then
            v161_2 = v160_2
            v162_2 = v135_4.LocalPlayer.Character
            v161_2(v162_2)
          end
          if getgenv().TpWalking then
            v159_2(true)
          end
          v162_2 = v154_3
          v161_2 = v162_2.Toggle
          v163_2 = {Name = "Enable", Default = getgenv().TpWalking}
          v164_2 = function(a1_1)
            local v1_1
            v1_1 = getgenv()
            v1_1.TpWalking = a1_1
            v56("Player_TpWalk", a1_1)
            v159_2(a1_1)
          end
          v163_2.Callback = v164_2
          v161_2(v162_2, v163_2, "Player_TpWalk")
          v161_2 = v135_4.LocalPlayer
          v162_2 = nil
          v163_2 = nil
          v164_2 = nil
          v165_2 = nil
          v166_2 = nil
          v167_2 = nil
          v168_2 = nil
          v169_2 = false
          v170 = false
          v171 = 12
          v172 = 21
          v173 = {
            InfStamina = v55("Player_InfStamina", false),
            AutoSprint = v55("Player_AutoSprint", false),
          }
          v174 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            v1_0 = v161_2:FindFirstChild("PlayerGui")
            if not v1_0 then
              return nil
            end
            v1_1, v1_2, v1_3 = v0(ipairs(v1_0:GetDescendants()))
            for v1_4, v1_5 in v1_1, v1_2, v1_3 do
              if v1_5:IsA("Folder") and v1_5.Name == "RunningAnimations" and v1_5:FindFirstChildWhichIsA("Animation") then
                return v1_5
              end
            end
            return nil
          end

          v175 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            v1_0 = v174()
            if v1_0 then
              v1_1, v1_2, v1_3 = v0(ipairs(v1_0:GetChildren()))
              for v1_4, v1_5 in v1_1, v1_2, v1_3 do
                if v1_5:IsA("Animation") then
                  v170 = false
                  return v1_5
                end
              end
            end
            v1_1 = Instance.new("Animation")
            if v163_2 then
              v1_2 = v163_2.RigType
              v1_3 = Enum.HumanoidRigType.R6
              if v1_2 == v1_3 then
                v1_1.AnimationId = "rbxassetid://180426354"
              end
            else
              v1_1.AnimationId = "rbxassetid://913376220"
            end
            v170 = true
            return v1_1
          end

          v176 = function(a1_1)
            local v1_1, v1_3
            v1_1 = v163_2
            if not v1_1 or not v163_2.Parent then
              return
            end
            v1_1 = v163_2:FindFirstChildOfClass("Animator")
            if not v1_1 then
              v1_3 = v163_2
              v1_1 = Instance.new("Animator", v1_3)
            end
            v164_2 = v1_1
            v1_1 = v175()
            if v165_2 then
              do
                pcall(function()
                  if v165_2.IsPlaying then
                    v165_2:Stop(0.05)
                  end
                  v165_2:Destroy()
                end)
              end
              v165_2 = nil
            end
            v165_2 = v164_2:LoadAnimation(v1_1)
            v165_2.Priority = Enum.AnimationPriority.Action
            v165_2.Looped = true
            if a1_1 and v169_2 then
              do
                pcall(function()
                  v165_2:Play(0.12)
                end)
              end
            end
          end

          v177 = function()
            local v1_0, v1_1
            v1_0 = v161_2:WaitForChild("PlayerGui", 10)
            if not v1_0 then
              return
            end
            if v168_2 then
              v168_2:Disconnect()
            end
            v1_1 = v1_0.DescendantAdded
            v168_2 = v1_1:Connect(function(a2_1)
              if a2_1:IsA("Folder") then
                if a2_1.Name == "RunningAnimations" and a2_1:FindFirstChildWhichIsA("Animation") and v170 then
                  v176(true)
                end
              end
            end)
          end

          v178 = function()
            local v1_0
            if v166_2 then
              v166_2:Disconnect()
            end
            v1_0 = v136_5.Heartbeat
            v166_2 = v1_0:Connect(function()
              local v2_0
              v2_0 = v161_2:GetAttribute("maxStamina")
              if v2_0 then
                v161_2:SetAttribute("currentStamina", v2_0)
              end
            end)
          end

          v179 = function()
            if v166_2 then
              v166_2:Disconnect()
              v166_2 = nil
            end
          end

          v180 = function()
            local _cf1
            local v1_0, v1_1
            v1_0 = v163_2
            if not v1_0 or not v163_2.Parent then
              return false
            end
            v1_0 = v163_2:GetState()
            v1_1 = Enum.HumanoidStateType.Climbing
            _cf1 = true
            repeat
              if (v1_0 == v1_1) then _cf1 = false; break end
              v1_1 = Enum.HumanoidStateType.Seated
              if (v1_0 == v1_1) then _cf1 = false; break end
              v1_1 = Enum.HumanoidStateType.PlatformStanding
              if (v1_0 == v1_1) then _cf1 = false; break end
              v1_1 = Enum.HumanoidStateType.FallingDown
              if (v1_0 == v1_1) then _cf1 = false; break end
              v1_1 = Enum.HumanoidStateType.Ragdoll
              if (v1_0 == v1_1) then _cf1 = false; break end
              v1_1 = Enum.HumanoidStateType.Dead
              if (v1_0 == v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = false
            else
              v1_1 = true
            end
            return v1_1
          end

          v181 = function()
            local v1_0
            if v167_2 then
              v167_2:Disconnect()
            end
            v1_0 = v136_5.Heartbeat
            v167_2 = v1_0:Connect(function()
              local v2_0, v2_2
              v2_0 = v163_2
              if not v2_0 or not v163_2.Parent then
                return
              end
              v2_0 = v163_2.MoveDirection.Magnitude
              v2_0 = not (0.05 >= v2_0)
              if v2_0 then
                if v180() then
                  v169_2 = true
                  v2_2 = v172
                  if v163_2.WalkSpeed ~= v2_2 then
                    v163_2.WalkSpeed = v172
                  end
                  if not v165_2 then
                    v176(false)
                  end
                  if v165_2 and not v165_2.IsPlaying then
                    do
                      pcall(function()
                        v165_2:Play(0.12)
                      end)
                    end
                  end
                  if v161_2:GetAttribute("sprinting") ~= true then
                    v161_2:SetAttribute("sprinting", true)
                  end
                end
              else
                v169_2 = false
                v2_2 = v171
                if v163_2.WalkSpeed ~= v2_2 then
                  v163_2.WalkSpeed = v171
                end
                if v165_2 and v165_2.IsPlaying then
                  do
                    pcall(function()
                      v165_2:Stop(0.12)
                    end)
                  end
                end
                if v161_2:GetAttribute("sprinting") ~= false then
                  v161_2:SetAttribute("sprinting", false)
                end
              end
            end)
          end

          v182 = function()
            if v167_2 then
              v167_2:Disconnect()
              v167_2 = nil
            end
            v169_2 = false
            if v163_2 then
              v163_2.WalkSpeed = v171
            end
            if v165_2 and v165_2.IsPlaying then
              do
                pcall(function()
                  v165_2:Stop(0.12)
                end)
              end
            end
          end

          v183 = function(a1_1)
            v162_2 = a1_1
            v163_2 = v162_2:WaitForChild("Humanoid")
            v171 = 12
            v176(false)
            v177()
            if v173.AutoSprint then
              v182()
              v181()
            end
          end
          v161_2.CharacterAdded:Connect(v183)
          if v161_2.Character then
            v183(v161_2.Character)
          else
            v186 = v161_2.CharacterAdded
            v183(v186.Wait(v186))
          end
          if v173.InfStamina then
            v178()
          end
          if v173.AutoSprint then
            v181()
          end
          v186 = {Side = "Right", Name = "Sprint / Stamina"}
          v184 = v133_5:Section(v186)
          v187 = {Text = "Sprint / Stamina"}
          v184:Header(v187)
          v186 = v184
          v185 = v186.Toggle
          v187 = {Name = "Infinite stamina", Default = v173.InfStamina}
          v188 = function(a1_1)
            v173.InfStamina = a1_1
            v56("Player_InfStamina", a1_1)
            if a1_1 then
              v178()
            else
              v179()
            end
          end
          v187.Callback = v188
          v185(v186, v187, "Player_InfStamina")
          v186 = v184
          v185 = v186.Toggle
          v187 = {Name = "Auto sprint/run", Default = v173.AutoSprint}
          v188 = function(a1_1)
            v173.AutoSprint = a1_1
            v56("Player_AutoSprint", a1_1)
            if a1_1 then
              v181()
            else
              v182()
            end
          end
          v187.Callback = v188
          v185(v186, v187, "Player_AutoSprint")
          v187 = {Side = "Right", Name = "Flight"}
          v185 = v133_5:Section(v187)
          v188 = {Text = "Flight"}
          v185:Header(v188)
          v186 = v55("Player_Flight_Enabled", false)
          v187 = v55("Player_Flight_Speed", 50)
          v188 = v55("Player_Flight_VertSpeed", 50)
          v189 = nil
          v190 = v134_5.CurrentCamera
          v191 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6
            v1_0 = v135_4.LocalPlayer
            if v1_0 then
              v1_1 = v1_0.Character
            else
              v1_1 = v1_0
            end
            if not v1_1 then
              return
            end
            v1_2 = v1_1:FindFirstChild("HumanoidRootPart")
            v1_5 = "Humanoid"
            v1_3 = v1_1:FindFirstChild(v1_5)
            if not v1_2 or not v1_3 then
              return
            end
            v1_4 = v1_3.SeatPart
            if v1_4 then
              v1_5 = v1_4:IsA("VehicleSeat")
            else
              v1_5 = v1_4
            end
            v1_6 = v136_5.Heartbeat
            v189 = v1_6:Connect(function()
              local _cf2
              local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12
              v2_0 = v1_1
              if not v2_0 or not v1_1.Parent or not v1_3 or not v1_2 or not v1_2.Parent then
                if v189 then
                  v189:Disconnect()
                  v189 = nil
                end
                return
              end
              v2_0 = Vector3.new(0, 0, 0)
              v2_1 = v137_4
              v2_3 = Enum.KeyCode.W
              if v2_1:IsKeyDown(v2_3) then
                v2_1 = v190.CFrame.LookVector
                v2_0 = (v2_0 + v2_1)
              end
              v2_1 = v137_4
              v2_3 = Enum.KeyCode.S
              if v2_1:IsKeyDown(v2_3) then
                v2_1 = v190.CFrame.LookVector
                v2_0 = (v2_0 - v2_1)
              end
              v2_1 = v137_4
              v2_3 = Enum.KeyCode.A
              if v2_1:IsKeyDown(v2_3) then
                v2_1 = v190.CFrame.RightVector
                v2_0 = (v2_0 - v2_1)
              end
              v2_1 = v137_4
              v2_3 = Enum.KeyCode.D
              if v2_1:IsKeyDown(v2_3) then
                v2_1 = v190.CFrame.RightVector
                v2_0 = (v2_0 + v2_1)
              end
              v2_1 = v2_0.Magnitude
              if 0 < v2_1 then
                if v1_5 then
                  v2_1 = Vector3.new
                  v2_2 = v2_0.X
                  v2_4 = v2_0.Z
                  v2_0 = v2_1(v2_2, 0, v2_4).Unit
                else
                  v2_0 = v2_0.Unit
                end
              end
              v2_1 = v137_4
              v2_3 = Enum.KeyCode.LeftShift
              v2_1 = v2_1:IsKeyDown(v2_3)
              _cf2 = true
              repeat
                if not (v2_1) then _cf2 = false; break end
                v2_1 = 2
                if (not v2_1) then _cf2 = false end
              until true
              if not _cf2 then
                v2_1 = 1
              end
              v2_2 = 0
              v2_3 = v137_4
              v2_5 = Enum.KeyCode.E
              if v2_3:IsKeyDown(v2_5) then
                v2_2 = (v188 * v2_1)
              else
                v2_3 = v137_4
                v2_5 = Enum.KeyCode.Q
                if v2_3:IsKeyDown(v2_5) then
                  v2_3 = v188
                  v2_3 = -(v2_3)
                  v2_2 = (v2_3 * v2_1)
                end
              end
              if not v1_5 then
                v2_3 = workspace
                v2_3.Gravity = 0
                v2_3 = v187
                v2_3 = (v2_0 * v2_3)
                v2_3 = (v2_3 * v2_1)
                v2_4 = Vector3.new
                v2_5 = v2_3.X
                if v2_2 == 0 or not v2_2 then
                  v2_6 = 0
                else
                  v2_6 = v2_2
                end
                v2_7 = v2_3.Z
                v2_3 = v2_4(v2_5, v2_6, v2_7)
                v2_4 = v1_2.Velocity
                v2_5 = 0.15
                v2_6 = v1_2
                v2_7 = Vector3.new
                v2_8 = v2_4.X
                v2_9 = v2_3.X
                v2_10 = v2_4.X
                v2_9 = (v2_9 - v2_10)
                v2_9 = (v2_9 * v2_5)
                v2_8 = (v2_8 + v2_9)
                v2_9 = v2_4.Y
                v2_10 = v2_3.Y
                v2_11 = v2_4.Y
                v2_10 = (v2_10 - v2_11)
                v2_10 = (v2_10 * v2_5)
                v2_9 = (v2_9 + v2_10)
                v2_10 = v2_4.Z
                v2_11 = v2_3.Z
                v2_12 = v2_4.Z
                v2_11 = (v2_11 - v2_12)
                v2_11 = (v2_11 * v2_5)
                v2_10 = (v2_10 + v2_11)
                v2_6.Velocity = v2_7(v2_8, v2_9, v2_10)
                v1_2.RotVelocity = Vector3.new(0, 0, 0)
                v2_6 = v2_0.Magnitude
                if 0 < v2_6 then
                  v2_6 = CFrame.lookAt
                  v2_7 = v1_2.Position
                  v2_8 = v1_2.Position
                  v2_9 = Vector3.new
                  v2_10 = v2_0.X
                  v2_12 = v2_0.Z
                  v2_9 = v2_9(v2_10, 0, v2_12)
                  v2_8 = (v2_8 + v2_9)
                  v2_6 = v2_6(v2_7, v2_8)
                  v2_7 = v1_2.CFrame.Rotation
                  v2_8 = v1_2
                  v2_9 = CFrame.new(v1_2.Position)
                  v2_12 = v2_6.Rotation
                  v2_10 = v2_7:Lerp(v2_12, 0.05)
                  v2_8.CFrame = (v2_9 * v2_10)
                end
              end
            end)
          end

          v192 = function()
            local v1_0
            v1_0 = workspace
            v1_0.Gravity = 196.2
            if v189 then
              v189:Disconnect()
              v189 = nil
            end
          end
          if v186 then
            v191()
          end
          v194 = v185
          v193 = v194.Toggle
          v195 = {Name = "Flight", Default = v186}
          v196 = function(a1_1)
            v186 = a1_1
            v56("Player_Flight_Enabled", a1_1)
            if a1_1 then
              v191()
            else
              v192()
            end
          end
          v195.Callback = v196
          v193(v194, v195, "Player_Flight_Enabled")
          v194 = v185
          v193 = v194.Slider
          v195 = {
            Name = "Flight Speed",
            Default = v187,
            Minimum = 0,
            Maximum = 500,
            Precision = 0,
          }
          v195["Suffix"] = ""
          v196 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 50
            end
            v187 = v1_1(v1_2)
            v56("Player_Flight_Speed", v187)
          end
          v195.Callback = v196
          v193(v194, v195, "Player_Flight_Speed")
          v194 = v185
          v193 = v194.Slider
          v195 = {
            Name = "Vertical Speed",
            Default = v188,
            Minimum = 0,
            Maximum = 300,
            Precision = 0,
          }
          v195["Suffix"] = ""
          v196 = function(a1_1)
            local v1_1, v1_2
            v1_1 = math.floor
            v1_2 = tonumber(a1_1)
            if not v1_2 then
              v1_2 = 50
            end
            v188 = v1_1(v1_2)
            v56("Player_Flight_VertSpeed", v188)
          end
          v195.Callback = v196
          v193(v194, v195, "Player_Flight_VertSpeed")
          v195 = {Side = "Right", Name = "Jumps Settings"}
          v193 = v133_5:Section(v195)
          v196 = {Text = "Jumps Settings"}
          v193:Header(v196)
          v194 = v55("Player_InfJumps", false)
          v195 = _G
          v195.JumpHeight = 50
          v195 = _G
          v195.IsJumpEnabled = v194
          do
            v137_4.InputBegan:Connect(function(a1_1)
              local _cf1
              local v1_1, v1_2, v1_3, v1_5
              v1_1 = a1_1.UserInputType
              v1_2 = Enum.UserInputType.Keyboard
              if v1_1 == v1_2 then
                v1_1 = a1_1.KeyCode
                v1_2 = Enum.KeyCode.Space
                if v1_1 == v1_2 then
                  v1_1 = v135_4.LocalPlayer
                  if v1_1 then
                    v1_1 = v135_4.LocalPlayer.Character
                  end
                  if _G.IsJumpEnabled and v1_1 and v1_1:FindFirstChild("Humanoid") then
                    v1_2 = v1_1.Humanoid:GetState()
                    v1_3 = Enum.HumanoidStateType.Jumping
                    _cf1 = true
                    repeat
                      if (v1_2 == v1_3) then _cf1 = false; break end
                      v1_2 = v1_1.Humanoid:GetState()
                      v1_3 = Enum.HumanoidStateType.Freefall
                      if (v1_2 == v1_3) then _cf1 = false end
                    until true
                    if not _cf1 then
                      v1_2 = v1_1:FindFirstChild("HumanoidRootPart")
                      if v1_2 then
                        v1_3 = Vector3.new
                        v1_5 = _G.JumpHeight
                        v1_2.Velocity = v1_3(0, v1_5, 0)
                      end
                    end
                  end
                end
              end
            end)
          end
          v196 = v193
          v195 = v196.Toggle
          v197 = {Name = "Infinite Jumps", Default = v194}
          v198 = function(a1_1)
            local v1_1
            v1_1 = _G
            v1_1.IsJumpEnabled = a1_1
            v56("Player_InfJumps", a1_1)
          end
          v197.Callback = v198
          v195(v196, v197, "Player_InfJumps")
          v195 = v55("Player_NoJumpCooldown", false)
          v196 = function(a1_1)
            local v1_1
            if a1_1 then
              v1_1 = a1_1:FindFirstChild("JumpPhysic")
              if v1_1 then
                v1_1.Disabled = v195
              end
            end
          end
          if v135_4.LocalPlayer.Character then
            v196(v135_4.LocalPlayer.Character)
          end
          do
            v135_4.LocalPlayer.CharacterAdded:Connect(function(a1_1)
              task.wait(0.5)
              v196(a1_1)
            end)
          end
          v198 = v193
          v197 = v198.Toggle
          v199 = {Name = "Disable Jump Cooldown", Default = v195}
          v200 = function(a1_1)
            v195 = a1_1
            v56("Player_NoJumpCooldown", a1_1)
            if v135_4.LocalPlayer.Character then
              v196(v135_4.LocalPlayer.Character)
            end
          end
          v199.Callback = v200
          v197(v198, v199, "Player_NoJumpCooldown")
          v199 = {Side = "Right", Name = "Transparent Body"}
          v197 = v133_5:Section(v199)
          v200 = {Text = "Transparent Body"}
          v197:Header(v200)
          v198 = {Enabled = v55("Player_TB_Enabled", false)}
          v199 = "Transparency"
          v200 = tonumber(v55("Player_TB_Transparency", 0.7))
          if not v200 then
            v200 = 0.7
          end
          v198[v199] = v200
          v200 = v54
          v201 = v55
          v203 = Color3.fromRGB
          v201 = v201("Player_TB_Color", v203(170, 85, 255))
          v202 = Color3.fromRGB
          v198.Color = v200(v201, v202(170, 85, 255))
          v199 = "Material"
          v200 = Enum.Material
          v201 = v55("Player_TB_Material", "ForceField")
          v200 = v200[v201]
          if not v200 then
            v200 = Enum.Material.ForceField
          end
          v198[v199] = v200
          v200 = {}
          v198.OriginalProperties = v200
          v199 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9
            v1_0 = v135_4.LocalPlayer
            if v1_0 then
              v1_1 = v1_0.Character
            else
              v1_1 = v1_0
            end
            if not v1_1 then
              return
            end
            v1_2, v1_3, v1_4 = v0(pairs(v1_1:GetDescendants()))
            for v1_5, v1_6 in v1_2, v1_3, v1_4 do
              if v1_6:IsA("BasePart") and v1_6.Name ~= "HumanoidRootPart" then
                if v198.Enabled then
                  if not v198.OriginalProperties[v1_6] then
                    v1_7 = v198.OriginalProperties
                    v1_8 = {
                      Transparency = v1_6.Transparency,
                      Color = v1_6.Color,
                      Material = v1_6.Material,
                    }
                    v1_7[v1_6] = v1_8
                  end
                  v1_6.Transparency = v198.Transparency
                  v1_7 = v54
                  v1_8 = v198.Color
                  v1_9 = Color3.fromRGB
                  v1_6.Color = v1_7(v1_8, v1_9(170, 85, 255))
                  v1_6.Material = v198.Material
                else
                  if v198.OriginalProperties[v1_6] then
                    v1_6.Transparency = v198.OriginalProperties[v1_6].Transparency
                    if typeof(v198.OriginalProperties[v1_6].Color) == "Color3" then
                      v1_6.Color = v198.OriginalProperties[v1_6].Color
                    end
                    if typeof(v198.OriginalProperties[v1_6].Material) == "EnumItem" then
                      v1_6.Material = v198.OriginalProperties[v1_6].Material
                    end
                  end
                end
              end
            end
          end
          if v198.Enabled then
            v199()
          end
          do
            v135_4.LocalPlayer.CharacterAdded:Connect(function()
              task.wait(0.5)
              if v198.Enabled then
                v199()
              end
            end)
          end
          v201 = v197
          v200 = v201.Toggle
          v202 = {Name = "Transparent Body", Default = v198.Enabled}
          v203 = function(a1_1)
            v198.Enabled = a1_1
            v56("Player_TB_Enabled", a1_1)
            v199()
          end
          v202.Callback = v203
          v200(v201, v202, "Player_TB_Enabled")
          v201 = v197
          v200 = v201.Slider
          v202 = {
            Name = "Transparency",
            Default = v198.Transparency,
            Minimum = 0,
            Maximum = 0.95,
            Precision = 2,
          }
          v203 = function(a1_1)
            local v1_1
            v1_1 = tonumber(a1_1)
            if not v1_1 then
              v1_1 = 0.7
            end
            v198.Transparency = v1_1
            v56("Player_TB_Transparency", v1_1)
            if v198.Enabled then
              v199()
            end
          end
          v202.Callback = v203
          v200(v201, v202, "Player_TB_Transparency")
          v201 = v197
          v200 = v201.Dropdown
          v202 = {Name = "Material"}
          v204 = {
            "ForceField",
            "Glass",
            "Neon",
            "SmoothPlastic",
          }
          v202.Options = v204
          v202.Default = v55("Player_TB_Material", "ForceField")
          v203 = function(a1_1)
            local _cf1
            local v1_1
            v1_1 = type(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            v56("Player_TB_Material", v1_1)
            if v1_1 == "ForceField" then
              v198.Material = Enum.Material.ForceField
            elseif v1_1 == "Glass" then
              v198.Material = Enum.Material.Glass
            elseif v1_1 == "Neon" then
              v198.Material = Enum.Material.Neon
            elseif v1_1 == "SmoothPlastic" then
              v198.Material = Enum.Material.SmoothPlastic
            end
            if v198.Enabled then
              v199()
            end
          end
          v202.Callback = v203
          v200(v201, v202, "Player_TB_Material")
          v201 = v197
          v200 = v201.Colorpicker
          v202 = {Name = "Color", Default = v198.Color}
          v203 = function(a1_1)
            local v1_1, v1_3
            v1_1 = v54
            v1_3 = v198.Color
            v1_1 = v1_1(a1_1, v1_3)
            v198.Color = v1_1
            v56("Player_TB_Color", v1_1)
            if v198.Enabled then
              v199()
            end
          end
          v202.Callback = v203
          v200(v201, v202, "Player_TB_Color")
        end
      end
    end
  end
  do
    local v141_4, v142_5, v144_5, v156_4, v157_4, v158_3, v159_3
    do
      local v134_6, v135_5, v136_6, v137_5, v139_5, v140_4, v143_5, v146_4, v147_3, v148_4, v149_4, v150_4
      local v152_4, v153_4, v155_4
      v135_5 = {Name = "Car settings", Image = "rbxassetid://13773498965"}
      v133_5 = v79:Tab(v135_5)
      v134_6 = game:GetService("Players")
      v135_5 = game:GetService("RunService")
      v136_6 = game:GetService("Workspace")
      v137_5 = _G
      v138_4 = "CarCollisionDisabled"
      v139_5 = _G.CarCollisionDisabled
      if not v139_5 then
        v139_5 = false
      end
      v137_5[v138_4] = v139_5
      v137_5 = _G
      v138_4 = "CarCollisionConnection"
      v139_5 = _G.CarCollisionConnection
      if not v139_5 then
        v139_5 = nil
      end
      v137_5[v138_4] = v139_5
      v137_5 = _G
      v138_4 = "CarChildAddedConnections"
      v139_5 = _G.CarChildAddedConnections
      if not v139_5 then
        v139_5 = {}
      end
      v137_5[v138_4] = v139_5
      v137_5 = function(a1_1)
        local _cf1
        local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10
        if not a1_1 or (not a1_1:IsA("Model")) then
          return false
        end
        v1_1 = v134_6.LocalPlayer
        if not v1_1 then
          return false
        end
        v1_2 = v1_1.UserId
        v1_3 = v1_1.Name
        v1_6 = "VehicleOwnerUserId"
        v1_4 = a1_1:GetAttribute(v1_6)
        if v1_4 ~= nil then
          _cf1 = true
          repeat
            if (v1_4 == v1_2) then _cf1 = false; break end
            v1_5 = tostring(v1_4)
            v1_6 = tostring(v1_2)
            if (v1_5 == v1_6) then _cf1 = false end
          until true
          if not _cf1 then
            return true
          end
        end
        v1_5 = v1_1.Character
        if v1_5 then
          v1_6 = v1_5:FindFirstChildOfClass("Humanoid")
        else
          v1_6 = v1_5
        end
        if v1_6 and v1_6.SeatPart and v1_6.SeatPart:IsDescendantOf(a1_1) then
          return true
        end
        v1_7 = a1_1.Name:lower()
        v1_8 = v1_3:lower()
        v1_9 = v1_7:find("car")
        _cf1 = true
        repeat
          if not (not v1_9) then _cf1 = false; break end
          v1_9 = v1_7:find("vehicle")
          if not (not v1_9) then _cf1 = false; break end
          if (v1_7:find("машина")) then _cf1 = false end
        until true
        if not _cf1 and v1_7:find(v1_8) then
          return true
        end
        v1_9 = a1_1.Name
        v1_10 = v1_3 .. "Car"
        _cf1 = true
        repeat
          if (v1_9 == v1_10) then _cf1 = false; break end
          v1_9 = a1_1.Name
          v1_10 = v1_3 .. "_Car"
          if (v1_9 == v1_10) then _cf1 = false; break end
          v1_9 = a1_1.Name
          v1_10 = v1_3 .. "Cars"
          if (v1_9 == v1_10) then _cf1 = false end
        until true
        if not _cf1 then
          return true
        end
        return false
      end

      v138_4 = function()
        local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
        v1_0 = v134_6.LocalPlayer
        if not v1_0 then
          return nil
        end
        v1_1 = v1_0.Character
        if v1_1 then
          v1_2 = v1_1:FindFirstChildOfClass("Humanoid")
        else
          v1_2 = v1_1
        end
        if v1_2 and v1_2.SeatPart and v1_2.SeatPart:IsA("VehicleSeat") then
          v1_3 = v1_2.SeatPart:FindFirstAncestorWhichIsA("Model")
          if v1_3 then
            return v1_3
          end
        end
        v1_3 = v136_6:FindFirstChild("LiveCars")
        if v1_3 then
          v1_4, v1_5, v1_6 = v0(ipairs(v1_3:GetChildren()))
          for v1_7, v1_8 in v1_4, v1_5, v1_6 do
            if v137_5(v1_8) then
              return v1_8
            end
          end
        end
        v1_4, v1_5, v1_6 = v0(ipairs(v136_6:GetChildren()))
        for v1_7, v1_8 in v1_4, v1_5, v1_6 do
          if v137_5(v1_8) then
            return v1_8
          end
        end
        return nil
      end

      v139_5 = function(a1_1, a1_2)
        local _cf1
        local v1_2, v1_3, v1_4
        if not a1_1 or (not a1_1:IsA("BasePart")) then
          return true
        end
        v1_2 = a1_1:IsA("VehicleSeat")
        if v1_2 or (a1_1:IsA("Seat")) then
          return true
        end
        v1_2 = a1_1.Parent
        while v1_2 do
          v1_3 = v136_6
          if (v1_2 == v1_3) then break end
          if (v1_2 == a1_2) then break end
          v1_3 = v1_2.Name:lower()
          _cf1 = true
          repeat
            if not (v1_3 ~= "wheels") then _cf1 = false; break end
            if not (v1_3 ~= "suspension") then _cf1 = false; break end
            if not (v1_3 ~= "chassis") then _cf1 = false; break end
            if not (v1_3 ~= "axles") then _cf1 = false; break end
            if not (v1_3 ~= "misc") then _cf1 = false; break end
            if not (v1_3 ~= "drivetrain") then _cf1 = false; break end
            if (v1_3 == "plugins") then _cf1 = false end
          until true
          if not _cf1 then
            return true
          end
          v1_2 = v1_2.Parent
        end
        v1_3 = a1_1.Name:lower()
        if not (v1_3 ~= "fl") or not (v1_3 ~= "fr") or not (v1_3 ~= "rl") or not (v1_3 ~= "rr") or not (v1_3 ~= "f") or v1_3 == "r" then
          return true
        end
        v1_4 = v1_3:find("wheel")
        _cf1 = true
        repeat
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("tire")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("tyre")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("rim")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("hub")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("колесо")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("шина")
          if not (not v1_4) then _cf1 = false; break end
          if (v1_3:find("диск")) then _cf1 = false end
        until true
        if not _cf1 then
          return true
        end
        v1_4 = v1_3:find("steer")
        _cf1 = true
        repeat
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("arm")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("base")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("spindle")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("axle")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("shock")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("strut")
          if not (not v1_4) then _cf1 = false; break end
          v1_4 = v1_3:find("spring")
          if not (not v1_4) then _cf1 = false; break end
          if (v1_3:find("weight")) then _cf1 = false end
        until true
        if not _cf1 then
          return true
        end
        return false
      end

      v140_4 = function(a1_1, a1_2)
        local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
        if not a1_1 then
          a1_1 = v138_4()
          if not a1_1 then
            return false
          end
        end
        v1_2, v1_3, v1_4 = v0(pairs(a1_1:GetDescendants()))
        for v1_5, v1_6 in v1_2, v1_3, v1_4 do
          if v1_6:IsA("BasePart") and not v139_5(v1_6, a1_1) then
            v1_7 = not (a1_2)
            v1_6.CanCollide = v1_7
          end
        end
        return true
      end
      v143_5 = {Side = "Left", Name = "Car Collision"}
      v141_4 = v133_5:Section(v143_5)
      v144_5 = {Text = "Car Collision"}
      v141_4:Header(v144_5)
      v142_5 = v55("Car_NoCollision", false)
      v143_5 = _G
      v143_5.CarCollisionDisabled = v142_5
      v143_5 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_9
        v1_1 = _G
        v1_1.CarCollisionDisabled = a1_1
        if _G.CarCollisionConnection then
          _G.CarCollisionConnection:Disconnect()
          v1_1 = _G
          v1_1.CarCollisionConnection = nil
        end
        v1_1 = v0
        v1_2 = pairs
        v1_3 = _G.CarChildAddedConnections
        v1_1, v1_2, v1_3 = v1_1(v1_2(v1_3))
        for v1_4, v1_5 in v1_1, v1_2, v1_3 do
          if v1_5 then
            v1_5:Disconnect()
          end
        end
        v1_1 = _G
        v1_2 = {}
        v1_1.CarChildAddedConnections = v1_2
        v1_1 = v138_4()
        if v1_1 then
          v140_4(v1_1, a1_1)
          do
            v1_5 = v1_1.DescendantAdded:Connect(function(a2_1)
              if _G.CarCollisionDisabled and a2_1:IsA("BasePart") then
                task.wait(0.2)
                v140_4(v1_1, true)
              end
            end)
          end
          table.insert(_G.CarChildAddedConnections, v1_5)
        end
        if a1_1 then
          v1_2 = function(a2_1)
            local v2_1
            if not v137_5(a2_1) then
              return
            end
            task.wait(0.3)
            if _G.CarCollisionDisabled then
              v140_4(a2_1, true)
              do
                v2_1 = a2_1.DescendantAdded:Connect(function(a3_1)
                  if _G.CarCollisionDisabled and a3_1:IsA("BasePart") then
                    task.wait(0.2)
                    v140_4(a2_1, true)
                  end
                end)
              end
              table.insert(_G.CarChildAddedConnections, v2_1)
            end
          end
          v1_3 = v136_6:FindFirstChild("LiveCars")
          if v1_3 then
            v1_4 = table.insert
            v1_5 = _G.CarChildAddedConnections
            v1_6 = v1_3.ChildAdded
            v1_4(v1_5, v1_6:Connect(function(a2_1)
              local v2_1
              task.wait(0.3)
              v1_2(a2_1)
              v2_1 = a2_1:GetAttributeChangedSignal("VehicleOwnerUserId")
              v2_1 = v2_1:Connect(function()
                v1_2(a2_1)
              end)
              table.insert(_G.CarChildAddedConnections, v2_1)
            end))
            v1_4, v1_5, v1_6 = v0(ipairs(v1_3:GetChildren()))
            for _efor_v1, _efor_v2 in v1_4, v1_5, v1_6 do
              v1_7 = _efor_v1
              local v1_8
              v1_8 = _efor_v2
              v1_9 = v1_8:GetAttributeChangedSignal("VehicleOwnerUserId")
              do
                v1_9 = v1_9:Connect(function()
                  v1_2(v1_8)
                end)
              end
              table.insert(_G.CarChildAddedConnections, v1_9)
            end
          end
          v1_4 = _G
          v1_5 = v136_6.ChildAdded
          v1_4.CarCollisionConnection = v1_5:Connect(function(a2_1)
            local v2_1, v2_2, v2_3, v2_5
            if a2_1.Name == "LiveCars" then
              v2_1 = table.insert
              v2_2 = _G.CarChildAddedConnections
              v2_3 = a2_1.ChildAdded
              v2_5 = v1_2
              v2_1(v2_2, v2_3:Connect(v2_5))
            else
              v1_2(a2_1)
            end
          end)
        end
      end
      if v142_5 then
        do
          task.spawn(function()
            task.wait(0.5)
            v143_5(true)
          end)
        end
      end
      v145_4 = v141_4
      v144_5 = v145_4.Toggle
      v146_4 = {Name = "No Car Collision", Default = v142_5}
      v147_3 = function(a1_1)
        v56("Car_NoCollision", a1_1)
        v143_5(a1_1)
      end
      v146_4.Callback = v147_3
      v144_5(v145_4, v146_4, "Car_NoCollision")
      v146_4 = {Side = "Right", Name = "Speed & Handling"}
      v144_5 = v133_5:Section(v146_4)
      v147_3 = {Text = "Speed & Handling"}
      v144_5:Header(v147_3)
      v145_4 = {}
      v146_4 = setmetatable
      v147_3 = {}
      v148_4 = {__mode = "k"}
      v146_4 = v146_4(v147_3, v148_4)
      v147_3 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11
        if not a1_1 then
          return nil
        end
        v1_1 = v146_4[a1_1]
        if v1_1 then
          if v1_1.tune and v1_1.tune.Parent then
            v1_2 = v1_1.tune
            v1_3 = v1_1.module
            return v1_2, v1_3
          end
          v146_4[a1_1] = nil
        end
        v1_2 = a1_1:FindFirstChild("A-Chassis Tune")
        if v1_2 and v1_2:IsA("ModuleScript") then
          v1_3, v1_4 = pcall(require, v1_2)
          if v1_3 then
            v1_6 = v1_4
            if type(v1_6) == "table" and v1_4.SteerInner ~= nil then
              v1_5 = v146_4
              v1_6 = {tune = v1_4, module = v1_2}
              v1_5[a1_1] = v1_6
              return v1_4, v1_2
            end
          end
        end
        v1_3, v1_4, v1_5 = v0(ipairs(a1_1:GetChildren()))
        for v1_6, v1_7 in v1_3, v1_4, v1_5 do
          if v1_7:IsA("ModuleScript") then
            v1_8 = v1_7.Name
            if not (v1_8 ~= "A-Chassis Tune") or v1_7.Name == "Tune" then
              v1_8, v1_9 = pcall(require, v1_7)
              if v1_8 and type(v1_9) == "table" and v1_9.SteerInner ~= nil then
                v1_10 = v146_4
                v1_11 = {tune = v1_9, module = v1_7}
                v1_10[a1_1] = v1_11
                return v1_9, v1_7
              end
            end
          end
        end
        return nil
      end
      v148_4 = _G
      v148_4.AC6CustomSpeedLimitEnabled = v55("Car_SpeedLimit_Enabled", false)
      v148_4 = _G
      v148_4.AC6CustomSpeedLimitValue = v55("Car_SpeedLimit_Value", 250)
      v148_4 = _G
      v148_4.AC6SteerAngle = v55("Car_SteerAngle", 40)
      v148_4 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_5
        if not a1_1 then
          return
        end
        v1_1 = v147_3(a1_1)
        if not v1_1 then
          return
        end
        if not v145_4[a1_1] then
          v1_2 = v145_4
          v1_3 = {
            SteerInner = v1_1.SteerInner,
            SteerOuter = v1_1.SteerOuter,
            SteerSpeed = v1_1.SteerSpeed,
            ReturnSpeed = v1_1.ReturnSpeed,
          }
          v1_2[a1_1] = v1_3
        end
        if _G.AC6SteerAngle then
          v1_2 = math.clamp(_G.AC6SteerAngle, 0, 90)
          v1_1.SteerInner = v1_2
          v1_3 = math.max
          v1_5 = (v1_2 - 3)
          v1_1.SteerOuter = v1_3(0, v1_5)
        end
      end

      v149_4 = function(a1_1, a1_2)
        local v1_2, v1_3
        if a1_1:IsA("BasePart") then
          return a1_1
        end
        v1_2 = a1_1:FindFirstAncestorWhichIsA("Model")
        if v1_2 then
          if v1_2.PrimaryPart and v1_2.PrimaryPart:IsA("BasePart") then
            return v1_2.PrimaryPart
          end
          v1_3 = v1_2:FindFirstChild("Chassis")
          if not v1_3 then
            v1_3 = v1_2:FindFirstChild("Body")
            if not v1_3 then
              v1_3 = v1_2:FindFirstChild("Frame")
              if not v1_3 then
                v1_3 = v1_2:FindFirstChild("DriveSeat")
              end
            end
          end
          if v1_3 and v1_3:IsA("BasePart") then
            return v1_3
          end
        end
        if a1_1.Parent and a1_1.Parent:IsA("BasePart") and a1_1.Parent ~= a1_2 then
          return a1_1.Parent
        end
        return a1_1
      end
      v150_4 = v55("Car_Accelerator_Enabled", false)
      v151_3 = v55("Car_Accelerator_Factor", 1)
      v152_4 = nil
      v153_4 = 0
      v154_3 = nil
      v155_4 = nil
      v156_4 = function()
        local v1_0
        if v152_4 then
          return
        end
        v1_0 = v135_5.Heartbeat
        v152_4 = v1_0:Connect(function(a2_1)
          local v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8, v2_9, v2_10, v2_11, v2_12
          v2_1 = v134_6.LocalPlayer
          if v2_1 then
            v2_2 = v2_1.Character
          else
            v2_2 = v2_1
          end
          if not v2_2 or not v2_2.Parent then
            return
          end
          v2_3 = v2_2:FindFirstChildOfClass("Humanoid")
          if not v2_3 or not v2_3.Parent then
            return
          end
          if v2_3.SeatPart then
            if v2_3.SeatPart:IsA("VehicleSeat") then
              v2_4 = v2_3.SeatPart
              v2_5 = v2_4:FindFirstAncestorWhichIsA("Model")
              if v2_5 then
                v2_6 = tick()
                v2_7 = v153_4
                v2_7 = (v2_6 - v2_7)
                if 1 < v2_7 then
                  v153_4 = v2_6
                  v148_4(v2_5)
                end
                if v155_4 ~= v2_5 then
                  v155_4 = v2_5
                  v154_3 = v149_4(v2_4, v2_2)
                end
                v2_7 = v154_3
                if not v2_7 or not v2_7.Parent then
                  v154_3 = v149_4(v2_4, v2_2)
                  v2_7 = v154_3
                end
                if v2_7 and v2_7:IsA("BasePart") and not v2_7.Anchored then
                  if v150_4 then
                    v2_8 = v2_4.CFrame.LookVector
                    v2_9 = v2_4.ThrottleFloat
                    if v2_9 ~= 0 then
                      v2_11 = (v2_8 * 80)
                      v2_12 = v151_3
                      v2_11 = (v2_11 * v2_12)
                      v2_11 = (v2_11 * v2_9)
                      if not a2_1 then
                        v2_12 = 0.016666666666666666
                      else
                        v2_12 = a2_1
                      end
                      v2_11 = (v2_11 * v2_12)
                      v2_12 = v2_7.AssemblyLinearVelocity
                      v2_7.AssemblyLinearVelocity = (v2_12 + v2_11)
                    end
                  end
                  if _G.AC6CustomSpeedLimitEnabled then
                    if _G.AC6CustomSpeedLimitValue then
                      v2_8 = _G.AC6CustomSpeedLimitValue
                      v2_8 = (v2_8 / 1.008)
                      v2_9 = v2_7.AssemblyLinearVelocity.Magnitude
                      if v2_8 < v2_9 then
                        v2_9 = v2_7.AssemblyLinearVelocity.Unit
                        v2_7.AssemblyLinearVelocity = (v2_9 * v2_8)
                      end
                    end
                  else
                    if v150_4 then
                      v2_8 = v151_3
                      v2_8 = (100 * v2_8)
                      v2_8 = (160 + v2_8)
                      v2_9 = (v2_8 / 1.008)
                      v2_10 = v2_7.AssemblyLinearVelocity.Magnitude
                      if v2_9 < v2_10 then
                        v2_10 = v2_7.AssemblyLinearVelocity.Unit
                        v2_7.AssemblyLinearVelocity = (v2_10 * v2_9)
                      end
                    end
                  end
                end
              end
            end
          else
            v155_4 = nil
            v154_3 = nil
          end
        end)
      end
      v156_4()
      v158_3 = v144_5
      v157_4 = v158_3.Slider
      v159_3 = {
        Name = "Steering Angle",
        Default = _G.AC6SteerAngle,
        Minimum = 0,
        Maximum = 90,
        Precision = 0,
        Suffix = " °",
      }
      v160_2 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5
        v1_1 = math.floor
        v1_2 = tonumber(a1_1)
        if not v1_2 then
          v1_2 = 40
        end
        v1_1 = v1_1(v1_2)
        v1_2 = _G
        v1_2.AC6SteerAngle = v1_1
        v1_3 = "Car_SteerAngle"
        v1_4 = v1_1
        v56(v1_3, v1_4)
        v1_2 = v134_6.LocalPlayer
        if v1_2 then
          v1_3 = v1_2.Character
        else
          v1_3 = v1_2
        end
        if v1_3 then
          v1_4 = v1_3:FindFirstChildOfClass("Humanoid")
        else
          v1_4 = v1_3
        end
        if v1_4 and v1_4.SeatPart and v1_4.SeatPart:IsA("VehicleSeat") then
          v1_5 = v1_4.SeatPart:FindFirstAncestorWhichIsA("Model")
          if v1_5 then
            v148_4(v1_5)
          end
        end
      end
      v159_3.Callback = v160_2
      v157_4(v158_3, v159_3, "Car_SteerAngle")
      v158_3 = v144_5
      v157_4 = v158_3.Toggle
      v159_3 = {
        Name = "Custom Speed Limiter",
        Default = _G.AC6CustomSpeedLimitEnabled,
      }
      v160_2 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4
        v1_1 = _G
        v1_1.AC6CustomSpeedLimitEnabled = a1_1
        v1_2 = "Car_SpeedLimit_Enabled"
        v1_3 = a1_1
        v56(v1_2, v1_3)
        v1_1 = v134_6.LocalPlayer
        if v1_1 then
          v1_2 = v1_1.Character
        else
          v1_2 = v1_1
        end
        if v1_2 then
          v1_3 = v1_2:FindFirstChildOfClass("Humanoid")
        else
          v1_3 = v1_2
        end
        if v1_3 and v1_3.SeatPart and v1_3.SeatPart:IsA("VehicleSeat") then
          v1_4 = v1_3.SeatPart:FindFirstAncestorWhichIsA("Model")
          if v1_4 then
            v148_4(v1_4)
          end
        end
      end
      v159_3.Callback = v160_2
      v157_4(v158_3, v159_3, "Car_SpeedLimit_Enabled")
      v158_3 = v144_5
      v157_4 = v158_3.Slider
      v159_3 = {
        Name = "Speed Limit",
        Default = _G.AC6CustomSpeedLimitValue,
        Minimum = 30,
        Maximum = 800,
        Precision = 0,
      }
      v160_2 = function(a1_1)
        local v1_1, v1_2, v1_3, v1_4, v1_5
        v1_1 = math.floor
        v1_2 = tonumber(a1_1)
        if not v1_2 then
          v1_2 = 250
        end
        v1_1 = v1_1(v1_2)
        v1_2 = _G
        v1_2.AC6CustomSpeedLimitValue = v1_1
        v1_3 = "Car_SpeedLimit_Value"
        v1_4 = v1_1
        v56(v1_3, v1_4)
        v1_2 = v134_6.LocalPlayer
        if v1_2 then
          v1_3 = v1_2.Character
        else
          v1_3 = v1_2
        end
        if v1_3 then
          v1_4 = v1_3:FindFirstChildOfClass("Humanoid")
        else
          v1_4 = v1_3
        end
        if v1_4 and v1_4.SeatPart and v1_4.SeatPart:IsA("VehicleSeat") then
          v1_5 = v1_4.SeatPart:FindFirstAncestorWhichIsA("Model")
          if v1_5 then
            v148_4(v1_5)
          end
        end
      end
      v159_3.Callback = v160_2
      v157_4(v158_3, v159_3, "Car_SpeedLimit_Value")
      v158_3 = v144_5
      v157_4 = v158_3.Toggle
      v159_3 = {Name = "Car Speed Boost", Default = v150_4}
      v160_2 = function(a1_1)
        v150_4 = a1_1
        v56("Car_Accelerator_Enabled", a1_1)
      end
      v159_3.Callback = v160_2
      v157_4(v158_3, v159_3, "Car_Accelerator_Enabled")
      v158_3 = v144_5
      v157_4 = v158_3.Slider
      v159_3 = {
        Name = "Boost Power",
        Default = v151_3,
        Minimum = 1,
        Maximum = 10,
        Precision = 1,
        Suffix = " x",
      }
      v160_2 = function(a1_1)
        local v1_1
        v1_1 = tonumber(a1_1)
        if not v1_1 then
          v1_1 = 1
        end
        v151_3 = v1_1
        v56("Car_Accelerator_Factor", v1_1)
      end
      v159_3.Callback = v160_2
      v157_4(v158_3, v159_3, "Car_Accelerator_Factor")
    end
    do
      local v137_7, v138_5, v139_6, v141_5, v143_7, v146_6, v152_5, v153_5, v154_4
      do
        local v134_7, v135_6, v149_5, v150_5, v151_4, v155_5, v161_3, v162_3, v163_3, v164_3, v165_3, v166_3
        local v167_3, v168_3, v169_3
        do
          local v136_7, v137_6, v140_5, v143_6, v145_5, v146_5, v147_4, v148_5, v170_2, v171_2, v172_2, v173_2
          local v174_2, v175_2, v176_2, v177_2, v178_2, v179_2, v180_2, v181_2
          v135_6 = {Name = "World", Image = "rbxassetid://7734068321"}
          v133_5 = v79:Tab(v135_6)
          v134_7 = game:GetService("Lighting")
          v135_6 = game:GetService("RunService")
          v136_7 = game:GetService("Workspace")
          v137_6 = {L = v134_7, RS = v135_6, WS = v136_7}
          v138_5 = "FB"
          v139_6 = {enabled = false, saved = nil}
          v141_4 = {}
          v139_6.conns = v141_4
          v141_4 = {}
          v139_6.effects = v141_4
          v137_6[v138_5] = v139_6
          v138_5 = "FB_Apply"
          v139_6 = function(a1_1)
            local v1_1
            v1_1 = a1_1.L
            v1_1.Brightness = 2
            v1_1.GlobalShadows = false
            v1_1.Ambient = Color3.fromRGB(199, 199, 199)
            v1_1.OutdoorAmbient = Color3.fromRGB(199, 199, 199)
            v1_1.ClockTime = 14
            v1_1.FogEnd = 786543
            v1_1.FogStart = 0
          end
          v137_6[v138_5] = v139_6
          v138_5 = "ToggleFullBright"
          v139_6 = function(a1_1, a1_2)
            local _cf1
            local _ecells1 = {}
            _ecells1[6] = {nil}
            _ecells1[7] = {nil}
            local v1_2, v1_3, v1_4, v1_5, v1_8, v1_9, v1_10
            v1_2 = a1_1.FB.enabled
            if a1_2 == v1_2 then
              return
            end
            v1_2 = a1_1.L
            if a1_2 then
              v1_3 = a1_1.FB
              v1_4 = {
                Brightness = v1_2.Brightness,
                ClockTime = v1_2.ClockTime,
                FogEnd = v1_2.FogEnd,
                FogStart = v1_2.FogStart,
                FogColor = v1_2.FogColor,
                GlobalShadows = v1_2.GlobalShadows,
                Ambient = v1_2.Ambient,
                OutdoorAmbient = v1_2.OutdoorAmbient,
              }
              v1_3.saved = v1_4
              table.clear(a1_1.FB.effects)
              v1_3, v1_4, v1_5 = v0(ipairs(v1_2:GetChildren()))
              for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                _ecells1[6][1] = _efor_v1
                _ecells1[7][1] = _efor_v2
                v1_8 = _ecells1[7][1]:IsA("BlurEffect")
                _cf1 = true
                repeat
                  if not (not v1_8) then _cf1 = false; break end
                  v1_8 = _ecells1[7][1]:IsA("ColorCorrectionEffect")
                  if not (not v1_8) then _cf1 = false; break end
                  v1_8 = _ecells1[7][1]:IsA("BloomEffect")
                  if not (not v1_8) then _cf1 = false; break end
                  if (_ecells1[7][1]:IsA("SunRaysEffect")) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_8 = table.insert
                  v1_9 = a1_1.FB.effects
                  v1_10 = {inst = _ecells1[7][1], Enabled = _ecells1[7][1].Enabled}
                  v1_8(v1_9, v1_10)
                  _ecells1[7][1].Enabled = false
                end
              end
              a1_1:FB_Apply()
              v1_3 = table.insert
              v1_4 = a1_1.FB.conns
              v1_5 = a1_1.RS.RenderStepped
              v1_3(v1_4, v1_5:Connect(function()
                if a1_1.FB.enabled then
                  a1_1:FB_Apply()
                end
              end))
              v1_3 = v0
              v1_4 = ipairs
              v1_5 = {
                "Brightness",
                "GlobalShadows",
                "Ambient",
                "OutdoorAmbient",
                "ClockTime",
                "FogEnd",
                "FogStart",
              }
              v1_3, v1_4, v1_5 = v1_3(v1_4(v1_5))
              for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                _ecells1[6][1] = _efor_v1
                _ecells1[7][1] = _efor_v2
                v1_8 = table.insert
                v1_9 = a1_1.FB.conns
                v1_10 = v1_2:GetPropertyChangedSignal(_ecells1[7][1])
                v1_8(v1_9, v1_10:Connect(function()
                  if a1_1.FB.enabled then
                    a1_1:FB_Apply()
                  end
                end))
              end
              v1_3 = a1_1.FB
              v1_3.enabled = true
            else
              v1_3, v1_4, v1_5 = v0(ipairs(a1_1.FB.conns))
              for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                _ecells1[6][1] = _efor_v1
                _ecells1[7][1] = _efor_v2
                if _ecells1[7][1] then
                  _ecells1[7][1]:Disconnect()
                end
              end
              table.clear(a1_1.FB.conns)
              if a1_1.FB.saved then
                v1_3, v1_4, v1_5 = v0(pairs(a1_1.FB.saved))
                for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                  _ecells1[6][1] = _efor_v1
                  _ecells1[7][1] = _efor_v2
                  do
                    local _eup0, _eup1 = _ecells1[6], _ecells1[7]
                    pcall(function()
                      local v2_0, v2_1
                      v2_0 = a1_1.L
                      v2_1 = _eup0[1]
                      v2_0[v2_1] = _eup1[1]
                    end)
                  end
                  _ecells1[6] = {_ecells1[6][1]}
                  _ecells1[7] = {_ecells1[7][1]}
                end
              end
              v1_3, v1_4, v1_5 = v0(ipairs(a1_1.FB.effects))
              for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                _ecells1[6][1] = _efor_v1
                _ecells1[7][1] = _efor_v2
                if _ecells1[7][1].inst and _ecells1[7][1].inst.Parent then
                  do
                    local _eup0 = _ecells1[7]
                    pcall(function()
                      local v2_0
                      v2_0 = _eup0[1].inst
                      v2_0.Enabled = _eup0[1].Enabled
                    end)
                  end
                end
                _ecells1[7] = {_ecells1[7][1]}
              end
              table.clear(a1_1.FB.effects)
              v1_3 = a1_1.FB
              v1_3.saved = nil
              v1_3 = a1_1.FB
              v1_3.enabled = false
            end
          end
          v137_6[v138_5] = v139_6
          v140_5 = {Side = "Left", Name = "Map"}
          v138_5 = v133_5:Section(v140_5)
          v141_4 = {Text = "Map"}
          v138_5:Header(v141_4)
          v139_6 = v55("World_FullBright", false)
          if v139_6 then
            do
              task.spawn(function()
                task.wait(0.2)
                v137_6:ToggleFullBright(true)
              end)
            end
          end
          v141_4 = v138_5
          v140_5 = v141_4.Toggle
          v142_5 = {Name = "Full Bright", Default = v139_6}
          v143_6 = function(a1_1)
            v56("World_FullBright", a1_1)
            v137_6:ToggleFullBright(a1_1)
          end
          v142_5.Callback = v143_6
          v140_5(v141_4, v142_5, "World_FullBright")
          v140_5 = "Foliage"
          v141_4 = {enabled = false}
          v142_5 = "parts"
          v143_6 = setmetatable
          v144_5 = {}
          v145_5 = {__mode = "k"}
          v141_4[v142_5] = v143_6(v144_5, v145_5)
          v143_6 = {}
          v141_4.conns = v143_6
          v137_6[v140_5] = v141_4
          v140_5 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4
            v1_2, v1_3 = pcall(function()
              local v2_0, v2_1
              v2_0 = a1_1
              v2_1 = a1_2
              return v2_0[v2_1]
            end)
            if not v1_2 or not v1_3 then
              v1_4 = nil
            else
              v1_4 = v1_3
            end
            return v1_4
          end

          v141_4 = function(a1_1, a1_2, a1_3)
            pcall(function()
              local v2_0, v2_1
              v2_0 = a1_1
              v2_1 = a1_2
              v2_0[v2_1] = a1_3
            end)
          end
          v142_5 = {
            "tree",
            "trees",
            "leaf",
            "leaves",
            "bush",
            "grass",
            "plant",
            "vegetation",
            "foliage",
            "pine",
            "palm",
            "oak",
            "shrub",
          }
          v143_6 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_7
            v1_1 = tostring
            if not a1_1 then
              v1_2 = ""
            else
              v1_2 = a1_1
            end
            a1_1 = v1_1(v1_2):lower()
            v1_1 = 1
            v1_2 = v142_5
            v1_2 = #v1_2
            v1_3 = 1
            for v1_4 = v1_1, v1_2, v1_3 do
              v1_7 = v142_5[v1_4]
              if a1_1:find(v1_7, 1, true) then
                return true
              end
            end
            return false
          end
          v144_5 = "IsFoliageContainer"
          v145_5 = function(a1_1, a1_2)
            local v1_2, v1_3
            v1_2 = a1_2:IsA("Folder")
            if v1_2 or (a1_2:IsA("Model")) then
              v1_2 = v143_6
              v1_3 = a1_2.Name
              return v1_2(v1_3)
            end
            return false
          end
          v137_6[v144_5] = v145_5
          v144_5 = "IsFoliagePart"
          v145_5 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5
            if not a1_2 or (not a1_2:IsA("BasePart")) then
              return false
            end
            v1_2 = game:GetService("Players").LocalPlayer
            if v1_2 then
              v1_3 = v1_2.Character
            else
              v1_3 = v1_2
            end
            if v1_3 and a1_2:IsDescendantOf(v1_3) then
              return false
            end
            v1_4 = a1_2.Material
            v1_5 = Enum.Material.Grass
            if v1_4 == v1_5 then
              return true
            end
            v1_4 = v143_6
            v1_5 = a1_2.Name
            return v1_4(v1_5)
          end
          v137_6[v144_5] = v145_5
          v144_5 = "RecordAndHidePart"
          v145_5 = function(a1_1, a1_2)
            local v1_2, v1_3
            if not a1_1:IsFoliagePart(a1_2) then
              return
            end
            if a1_1.Foliage.parts[a1_2] == nil then
              v1_2 = a1_1.Foliage.parts
              v1_3 = {
                LocalTransparencyModifier = v140_5(a1_2, "LocalTransparencyModifier"),
                CastShadow = v140_5(a1_2, "CastShadow"),
              }
              v1_2[a1_2] = v1_3
              pcall(function()
                a1_2.Destroying:Once(function()
                  local v3_0, v3_1
                  v3_0 = a1_1.Foliage.parts
                  v3_1 = a1_2
                  v3_0[v3_1] = nil
                end)
              end)
            end
            v141_4(a1_2, "LocalTransparencyModifier", 1)
            v141_4(a1_2, "CastShadow", false)
          end
          v137_6[v144_5] = v145_5
          v144_5 = "ApplyFoliageIn"
          v145_5 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_10
            v1_2, v1_3 = pcall(function()
              return a1_2:GetDescendants()
            end)
            if not v1_2 or not v1_3 then
              return
            end
            v1_4 = 1
            v1_5 = #v1_3
            v1_6 = 1
            for v1_7 = v1_4, v1_5, v1_6 do
              v1_10 = v1_3[v1_7]
              if a1_1:IsFoliagePart(v1_10) then
                v1_10 = v1_3[v1_7]
                a1_1:RecordAndHidePart(v1_10)
              end
              if (v1_7 % 1500) == 0 then
                task.wait()
              end
            end
          end
          v137_6[v144_5] = v145_5
          v144_5 = "ToggleFoliage"
          v145_5 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_10
            v1_2 = a1_1.Foliage.enabled
            if a1_2 == v1_2 then
              return
            end
            if a1_2 then
              v1_2 = a1_1.WS
              v1_3 = v1_2:FindFirstChild("map")
              if v1_3 then
                a1_1:ApplyFoliageIn(v1_3)
                v1_4, v1_5, v1_6 = v0(ipairs(v1_3:GetChildren()))
                for v1_7, v1_8 in v1_4, v1_5, v1_6 do
                  if a1_1:IsFoliageContainer(v1_8) then
                    a1_1:ApplyFoliageIn(v1_8)
                  end
                end
              end
              v1_4 = v1_2:FindFirstChild("Trees")
              if v1_4 then
                a1_1:ApplyFoliageIn(v1_4)
              end
              v1_5 = table.insert
              v1_6 = a1_1.Foliage.conns
              v1_7 = v1_2.DescendantAdded
              v1_5(v1_6, v1_7:Connect(function(a2_1)
                if not a1_1.Foliage.enabled then
                  return
                end
                if a1_1:IsFoliagePart(a2_1) then
                  a1_1:RecordAndHidePart(a2_1)
                end
              end))
              v1_5 = a1_1.Foliage
              v1_5.enabled = true
            else
              v1_2, v1_3, v1_4 = v0(pairs(a1_1.Foliage.parts))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_5 and v1_5.Parent and v1_6 then
                  if v1_6.LocalTransparencyModifier ~= nil then
                    v1_7 = v141_4
                    v1_10 = v1_6.LocalTransparencyModifier
                    v1_7(v1_5, "LocalTransparencyModifier", v1_10)
                  end
                  if v1_6.CastShadow ~= nil then
                    v1_7 = v141_4
                    v1_10 = v1_6.CastShadow
                    v1_7(v1_5, "CastShadow", v1_10)
                  end
                end
                v1_7 = a1_1.Foliage.parts
                v1_7[v1_5] = nil
              end
              v1_2, v1_3, v1_4 = v0(ipairs(a1_1.Foliage.conns))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                if v1_6 then
                  v1_6:Disconnect()
                end
              end
              table.clear(a1_1.Foliage.conns)
              v1_2 = a1_1.Foliage
              v1_2.enabled = false
            end
          end
          v137_6[v144_5] = v145_5
          v144_5 = v55("World_RemoveFoliage", false)
          if v144_5 then
            do
              task.spawn(function()
                task.wait(0.2)
                v137_6:ToggleFoliage(true)
              end)
            end
          end
          v146_5 = v138_5
          v145_5 = v146_5.Toggle
          v147_4 = {Name = "Remove Foliage", Default = v144_5}
          v148_5 = function(a1_1)
            v56("World_RemoveFoliage", a1_1)
            v137_6:ToggleFoliage(a1_1)
          end
          v147_4.Callback = v148_5
          v145_5(v146_5, v147_4, "World_RemoveFoliage")
          v145_5 = function(a1_1, a1_2, a1_3)
            local v1_3, v1_4, v1_5
            if not a1_1 then
              return false
            end
            v1_3 = false
            if typeof(sethiddenproperty) == "function" then
              v1_3 = pcall(sethiddenproperty, a1_1, a1_2, a1_3)
            end
            if not v1_3 and typeof(set_hidden_property) == "function" then
              v1_3 = pcall(set_hidden_property, a1_1, a1_2, a1_3)
            end
            if not v1_3 and typeof(sethiddenprop) == "function" then
              v1_3 = pcall(sethiddenprop, a1_1, a1_2, a1_3)
            end
            if not v1_3 and typeof(set_hidden_prop) == "function" then
              v1_3 = pcall(set_hidden_prop, a1_1, a1_2, a1_3)
            end
            if typeof(setscriptable) == "function" then
              pcall(setscriptable, a1_1, a1_2, true)
            end
            if typeof(set_scriptable) == "function" then
              pcall(set_scriptable, a1_1, a1_2, true)
            end
            v1_4 = pcall

            v1_5 = function()
              local v2_0, v2_1
              v2_0 = a1_1
              v2_1 = a1_2
              v2_0[v2_1] = a1_3
            end
            v1_4 = v1_4(v1_5)
            if not v1_3 then
              v1_5 = v1_4
            else
              v1_5 = v1_3
            end
            return v1_5
          end

          v146_5 = function(a1_1, a1_2)
            local v1_2, v1_3
            if not a1_1 then
              return nil
            end
            if typeof(gethiddenproperty) == "function" then
              v1_2, v1_3 = pcall(gethiddenproperty, a1_1, a1_2)
              if v1_2 and v1_3 ~= nil then
                return v1_3
              end
            end
            if typeof(get_hidden_property) == "function" then
              v1_2, v1_3 = pcall(get_hidden_property, a1_1, a1_2)
              if v1_2 and v1_3 ~= nil then
                return v1_3
              end
            end
            if typeof(gethiddenprop) == "function" then
              v1_2, v1_3 = pcall(gethiddenprop, a1_1, a1_2)
              if v1_2 and v1_3 ~= nil then
                return v1_3
              end
            end
            if typeof(get_hidden_prop) == "function" then
              v1_2, v1_3 = pcall(get_hidden_prop, a1_1, a1_2)
              if v1_2 and v1_3 ~= nil then
                return v1_3
              end
            end
            if typeof(setscriptable) == "function" then
              pcall(setscriptable, a1_1, a1_2, true)
            end
            if typeof(set_scriptable) == "function" then
              pcall(set_scriptable, a1_1, a1_2, true)
            end
            v1_2, v1_3 = pcall(function()
              local v2_0, v2_1
              v2_0 = a1_1
              v2_1 = a1_2
              return v2_0[v2_1]
            end)
            if v1_2 and v1_3 ~= nil then
              return v1_3
            end
            return nil
          end
          v147_4 = {}
          v148_5 = "grass"
          v149_5 = "trava"
          v150_5 = "трава"
          v151_4 = "травка"
          v152_5 = "weed"
          v153_5 = "сорняк"
          v154_4 = "сорняки"
          v155_5 = "foliage"
          v156_4 = "bush"
          v157_4 = "куст"
          v158_3 = "кустик"
          v159_3 = "кусты"
          v160_2 = "plant"
          v161_3 = "растение"
          v162_3 = "растения"
          v163_3 = "растительность"
          v164_3 = "fern"
          v165_3 = "папоротник"
          v166_3 = "reed"
          v167_3 = "камыш"
          v168_3 = "тростник"
          v169_3 = "clover"
          v170_2 = "клевер"
          v171_2 = "flower"
          v172_2 = "цвет"
          v173_2 = "цветок"
          v174_2 = "цветы"
          v175_2 = "flora"
          v176_2 = "флора"
          v177_2 = "sprout"
          v178_2 = "росток"
          v179_2 = "ростки"
          v180_2 = "dandelion"
          v181_2 = "одуванчик"
          v147_4[1] = v148_5
          v147_4[2] = v149_5
          v147_4[3] = v150_5
          v147_4[4] = v151_4
          v147_4[5] = v152_5
          v147_4[6] = v153_5
          v147_4[7] = v154_4
          v147_4[8] = v155_5
          v147_4[9] = v156_4
          v147_4[10] = v157_4
          v147_4[11] = v158_3
          v147_4[12] = v159_3
          v147_4[13] = v160_2
          v147_4[14] = v161_3
          v147_4[15] = v162_3
          v147_4[16] = v163_3
          v147_4[17] = v164_3
          v147_4[18] = v165_3
          v147_4[19] = v166_3
          v147_4[20] = v167_3
          v147_4[21] = v168_3
          v147_4[22] = v169_3
          v147_4[23] = v170_2
          v147_4[24] = v171_2
          v147_4[25] = v172_2
          v147_4[26] = v173_2
          v147_4[27] = v174_2
          v147_4[28] = v175_2
          v147_4[29] = v176_2
          v147_4[30] = v177_2
          v147_4[31] = v178_2
          v147_4[32] = v179_2
          v147_4[33] = v180_2
          v147_4[34] = v181_2
          v148_5 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_8
            v1_1 = tostring
            if not a1_1 then
              v1_2 = ""
            else
              v1_2 = a1_1
            end
            v1_1 = v1_1(v1_2):lower()
            v1_2 = 1
            v1_3 = v147_4
            v1_3 = #v1_3
            v1_4 = 1
            for v1_5 = v1_2, v1_3, v1_4 do
              v1_8 = v147_4[v1_5]
              if v1_1:find(v1_8, 1, true) then
                return true
              end
            end
            return false
          end
          v149_5 = "Grass"
          v150_5 = {enabled = false, savedDecoration = nil, savedGrassLength = nil}
          v151_4 = "hiddenParts"
          v152_5 = setmetatable
          v153_5 = {}
          v154_4 = {__mode = "k"}
          v150_5[v151_4] = v152_5(v153_5, v154_4)
          v152_5 = {}
          v150_5.conns = v152_5
          v137_6[v149_5] = v150_5
          v149_5 = "IsGrassPart"
          v150_5 = function(a1_1, a1_2)
            local _cf1
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
            if not a1_2 then
              return false
            end
            v1_2 = game:GetService("Players").LocalPlayer
            if v1_2 then
              v1_3 = v1_2.Character
            else
              v1_3 = v1_2
            end
            if v1_3 and a1_2:IsDescendantOf(v1_3) then
              return false
            end
            if a1_2:IsA("BasePart") then
              v1_4 = a1_2.Name:lower()
              v1_5 = a1_2.Parent
              _cf1 = true
              repeat
                if not (v1_5) then _cf1 = false; break end
                v1_5 = a1_2.Parent.Name:lower()
                if (not v1_5) then _cf1 = false end
              until true
              if not _cf1 then
                v1_5 = ""
              end
              v1_6 = v148_5(v1_4)
              if v1_6 or (v148_5(v1_5)) then
                return true
              end
              v1_6 = a1_2.Material
              v1_7 = Enum.Material.Grass
              if v1_6 == v1_7 then
                v1_6 = a1_2.Size
                v1_7 = v1_6.X
                _cf1 = true
                repeat
                  if not (150 < v1_7) then _cf1 = false; break end
                  v1_7 = v1_6.Z
                  if (150 >= v1_7) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_7 = v1_6.Magnitude
                  if 350 >= v1_7 then
                    v1_7 = false
                  end
                end
                v1_7 = true
                v1_8 = v1_4:find("ground")
                if not v1_8 then
                  v1_8 = v1_4:find("floor")
                  if not v1_8 then
                    v1_8 = v1_4:find("baseplate")
                    if not v1_8 then
                      v1_8 = v1_4:find("road")
                      if not v1_8 then
                        v1_8 = v1_4:find("map")
                        if not v1_8 then
                          v1_8 = v1_4:find("land")
                          if not v1_8 then
                            v1_8 = v1_4:find("pol")
                            if not v1_8 then
                              v1_8 = v1_4:find("пол")
                              if not v1_8 then
                                v1_8 = v1_4:find("земля")
                                if not v1_8 then
                                  v1_8 = v1_5:find("road")
                                  if not v1_8 then
                                    v1_8 = v1_5:find("дорог")
                                    if not v1_8 then
                                      v1_8 = v1_5:find("floor")
                                      if not v1_8 then
                                        v1_8 = v1_5:find("пол")
                                      end
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if not v1_7 and not v1_8 then
                  return true
                end
              end
            else
              v1_4 = a1_2:IsA("Decal")
              _cf1 = true
              repeat
                if not (not v1_4) then _cf1 = false; break end
                v1_4 = a1_2:IsA("Texture")
                if not (not v1_4) then _cf1 = false; break end
                v1_4 = a1_2:IsA("ParticleEmitter")
                if not (not v1_4) then _cf1 = false; break end
                if (a1_2:IsA("BillboardGui")) then _cf1 = false end
              until true
              if not _cf1 then
                v1_4 = a1_2.Name:lower()
                v1_5 = a1_2.Parent
                _cf1 = true
                repeat
                  if not (v1_5) then _cf1 = false; break end
                  v1_5 = a1_2.Parent.Name:lower()
                  if (not v1_5) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_5 = ""
                end
                v1_6 = v148_5(v1_4)
                if v1_6 or (v148_5(v1_5)) then
                  return true
                end
              end
            end
            return false
          end
          v137_6[v149_5] = v150_5
          v149_5 = "RecordAndHideGrass"
          v150_5 = function(a1_1, a1_2)
            local _cf1
            local v1_2, v1_3
            if not a1_1:IsGrassPart(a1_2) then
              return
            end
            if a1_1.Grass.hiddenParts[a1_2] == nil then
              if a1_2:IsA("BasePart") then
                v1_2 = a1_1.Grass.hiddenParts
                v1_3 = {
                  LocalTransparencyModifier = v140_5(a1_2, "LocalTransparencyModifier"),
                  Transparency = v140_5(a1_2, "Transparency"),
                  CastShadow = v140_5(a1_2, "CastShadow"),
                }
                v1_2[a1_2] = v1_3
              else
                if not a1_2:IsA("Decal") then
                  if a1_2:IsA("Texture") then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v1_2 = a1_1.Grass.hiddenParts
                  v1_3 = {Transparency = v140_5(a1_2, "Transparency")}
                  v1_2[a1_2] = v1_3
                else
                  if not a1_2:IsA("ParticleEmitter") then
                    if a1_2:IsA("BillboardGui") then
                      _cf1 = true
                    else
                      _cf1 = false
                    end
                  else
                    _cf1 = true
                  end
                  if _cf1 then
                    v1_2 = a1_1.Grass.hiddenParts
                    v1_3 = {Enabled = v140_5(a1_2, "Enabled")}
                    v1_2[a1_2] = v1_3
                  end
                end
              end
              pcall(function()
                a1_2.Destroying:Once(function()
                  local v3_0, v3_1
                  v3_0 = a1_1.Grass.hiddenParts
                  v3_1 = a1_2
                  v3_0[v3_1] = nil
                end)
              end)
            end
            if a1_2:IsA("BasePart") then
              v141_4(a1_2, "LocalTransparencyModifier", 1)
              v141_4(a1_2, "CastShadow", false)
            else
              if not a1_2:IsA("Decal") then
                if a1_2:IsA("Texture") then
                  _cf1 = true
                else
                  _cf1 = false
                end
              else
                _cf1 = true
              end
              if _cf1 then
                v141_4(a1_2, "Transparency", 1)
              else
                if not a1_2:IsA("ParticleEmitter") then
                  if a1_2:IsA("BillboardGui") then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v141_4(a1_2, "Enabled", false)
                end
              end
            end
          end
          v137_6[v149_5] = v150_5
          v149_5 = "ToggleGrass"
          v150_5 = function(a1_1, a1_2)
              local _ecells1 = {}
              _ecells1[3] = {nil}
            local v1_2, v1_4, v1_5, v1_6, v1_7, v1_8, v1_10, v1_11
            v1_2 = a1_1.Grass.enabled
            if a1_2 == v1_2 then
              return
            end
            v1_2 = v136_7:FindFirstChildOfClass("Terrain")
            if not v1_2 then
              v1_2 = v136_7.Terrain
            end
            if a1_2 then
              if v1_2 then
                if a1_1.Grass.savedDecoration == nil then
                  _ecells1[3][1] = a1_1.Grass
                  _ecells1[3][1].savedDecoration = v146_5(v1_2, "Decoration")
                end
                if a1_1.Grass.savedGrassLength == nil then
                  _ecells1[3][1] = a1_1.Grass
                  _ecells1[3][1].savedGrassLength = v146_5(v1_2, "GrassLength")
                end
                _ecells1[3][1] = function()
                  v145_5(v1_2, "Decoration", false)
                  v145_5(v1_2, "GrassLength", 0)
                end
                _ecells1[3][1]()
                do
                  local _eup0 = _ecells1[3]
                  pcall(function()
                    local v2_0, v2_1, v2_2
                    v2_0 = table.insert
                    v2_1 = a1_1.Grass.conns
                    v2_2 = v1_2:GetPropertyChangedSignal("Decoration")
                    do
                      local _eup0 = _eup0
                      v2_0(v2_1, v2_2:Connect(function()
                        if a1_1.Grass.enabled then
                          _eup0[1]()
                        end
                      end))
                    end
                  end)
                end
                do
                  local _eup0 = _ecells1[3]
                  task.spawn(function()
                    local v2_0
                    while true do
                      v2_0 = a1_1.Grass.enabled
                      if not (v2_0) then break end
                      task.wait(10)
                      v2_0 = a1_1.Grass.enabled
                      if not (v2_0) then continue end
                      _eup0[1]()
                    end
                  end)
                end
                _ecells1[3] = {_ecells1[3][1]}
              end
              _ecells1[3][1] = v136_7:GetDescendants()
              v1_4 = 1
              v1_5 = #_ecells1[3][1]
              v1_6 = 1
              for v1_7 = v1_4, v1_5, v1_6 do
                v1_10 = _ecells1[3][1][v1_7]
                if a1_1:IsGrassPart(v1_10) then
                  v1_10 = _ecells1[3][1][v1_7]
                  a1_1:RecordAndHideGrass(v1_10)
                end
                if (v1_7 % 1500) == 0 then
                  task.wait()
                end
              end
              v1_4 = table.insert
              v1_5 = a1_1.Grass.conns
              v1_6 = v136_7.DescendantAdded
              v1_4(v1_5, v1_6:Connect(function(a2_1)
                if not a1_1.Grass.enabled then
                  return
                end
                if a1_1:IsGrassPart(a2_1) then
                  a1_1:RecordAndHideGrass(a2_1)
                end
              end))
              v1_4 = a1_1.Grass
              v1_4.enabled = true
            else
              _ecells1[3][1] = v0
              v1_4 = ipairs
              v1_5 = a1_1.Grass.conns
              _ecells1[3][1], v1_4, v1_5 = _ecells1[3][1](v1_4(v1_5))
              for v1_6, v1_7 in _ecells1[3][1], v1_4, v1_5 do
                if v1_7 then
                  v1_7:Disconnect()
                end
              end
              _ecells1[3][1] = table.clear
              v1_4 = a1_1.Grass.conns
              _ecells1[3][1](v1_4)
              if v1_2 then
                _ecells1[3][1] = a1_1.Grass.savedDecoration
                if _ecells1[3][1] == nil then
                  _ecells1[3][1] = true
                end
                v1_6 = "Decoration"
                v1_7 = _ecells1[3][1]
                v145_5(v1_2, v1_6, v1_7)
                if a1_1.Grass.savedGrassLength ~= nil then
                  v1_4 = v145_5
                  v1_5 = v1_2
                  v1_6 = "GrassLength"
                  v1_7 = a1_1.Grass.savedGrassLength
                  v1_4(v1_5, v1_6, v1_7)
                end
                v1_4 = a1_1.Grass
                v1_4.savedDecoration = nil
                v1_4 = a1_1.Grass
                v1_4.savedGrassLength = nil
              end
              _ecells1[3][1] = v0
              v1_4 = pairs
              v1_5 = a1_1.Grass.hiddenParts
              _ecells1[3][1], v1_4, v1_5 = _ecells1[3][1](v1_4(v1_5))
              for v1_6, v1_7 in _ecells1[3][1], v1_4, v1_5 do
                if v1_6 and v1_6.Parent and v1_7 then
                  if v1_7.LocalTransparencyModifier ~= nil then
                    v1_8 = v141_4
                    v1_11 = v1_7.LocalTransparencyModifier
                    v1_8(v1_6, "LocalTransparencyModifier", v1_11)
                  end
                  if v1_7.Transparency ~= nil then
                    v1_8 = v141_4
                    v1_11 = v1_7.Transparency
                    v1_8(v1_6, "Transparency", v1_11)
                  end
                  if v1_7.CastShadow ~= nil then
                    v1_8 = v141_4
                    v1_11 = v1_7.CastShadow
                    v1_8(v1_6, "CastShadow", v1_11)
                  end
                  if v1_7.Enabled ~= nil then
                    v1_8 = v141_4
                    v1_11 = v1_7.Enabled
                    v1_8(v1_6, "Enabled", v1_11)
                  end
                end
              end
              _ecells1[3][1] = table.clear
              v1_4 = a1_1.Grass.hiddenParts
              _ecells1[3][1](v1_4)
              _ecells1[3][1] = a1_1.Grass
              _ecells1[3][1].enabled = false
            end
          end
          v137_6[v149_5] = v150_5
          v149_5 = v55("World_RemoveGrass", false)
          if v149_5 then
            do
              task.spawn(function()
                task.wait(0.2)
                v137_6:ToggleGrass(true)
              end)
            end
          end
          v151_4 = v138_5
          v150_5 = v151_4.Toggle
          v152_5 = {Name = "Remove Grass", Default = v149_5}
          v153_5 = function(a1_1)
            v56("World_RemoveGrass", a1_1)
            v137_6:ToggleGrass(a1_1)
          end
          v152_5.Callback = v153_5
          v150_5(v151_4, v152_5, "World_RemoveGrass")
          v150_5 = "Fog"
          v151_4 = {enabled = false, stash = nil}
          v153_5 = {}
          v151_4.moved = v153_5
          v151_4.savedLighting = nil
          v137_6[v150_5] = v151_4
          v150_5 = "ToggleFog"
          v151_4 = function(a1_1, a1_2)
            local _cf1
            local _ecells1 = {}
            _ecells1[6] = {nil}
            _ecells1[7] = {nil}
            local v1_2, v1_3, v1_4, v1_5, v1_8, v1_9
            v1_2 = a1_1.Fog.enabled
            if a1_2 == v1_2 then
              return
            end
            v1_2 = a1_1.L
            if a1_2 then
              v1_3 = a1_1.Fog
              v1_4 = a1_1.Fog.stash
              if not v1_4 then
                v1_4 = Instance.new("Folder")
              end
              v1_3.stash = v1_4
              v1_3 = a1_1.Fog.stash
              v1_3.Name = "ClientHidden_Fog"
              v1_3 = a1_1.Fog.stash
              v1_3.Parent = v1_2
              table.clear(a1_1.Fog.moved)
              v1_3 = a1_1.Fog
              v1_4 = {
                FogEnd = v1_2.FogEnd,
                FogStart = v1_2.FogStart,
                FogColor = v1_2.FogColor,
              }
              v1_3.savedLighting = v1_4

              v1_3 = function(a2_1)
                local v2_1, v2_2, v2_3
                if a2_1 and a2_1.Parent then
                  v2_1 = a2_1.Parent
                  v2_2 = a1_1.Fog.stash
                  if v2_1 ~= v2_2 then
                    v2_1 = table.insert
                    v2_2 = a1_1.Fog.moved
                    v2_3 = {inst = a2_1, parent = a2_1.Parent}
                    v2_1(v2_2, v2_3)
                    a2_1.Parent = a1_1.Fog.stash
                  end
                end
              end
              v1_4, v1_5, _ecells1[6][1] = v0(ipairs(v1_2:GetChildren()))
              for _efor_v1, _efor_v2 in v1_4, v1_5, _ecells1[6][1] do
                _ecells1[7][1] = _efor_v1
                v1_8 = _efor_v2
                v1_9 = v1_8:IsA("Atmosphere")
                _cf1 = true
                repeat
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("Sky")
                  if not (not v1_9) then _cf1 = false; break end
                  if (v1_8.Name == "Fog") then _cf1 = false end
                until true
                if not _cf1 then
                  v1_3(v1_8)
                end
              end
              v1_2.FogEnd = 9000000000
              v1_2.FogStart = 0
              v1_2.FogColor = Color3.fromRGB(192, 192, 192)
              v1_4 = v1_2:FindFirstChildOfClass("Atmosphere")
              if v1_4 then
                v1_5 = table.insert
                _ecells1[6][1] = a1_1.Fog.moved
                _ecells1[7][1] = {inst = v1_4, parent = v1_2}
                v1_5(_ecells1[6][1], _ecells1[7][1])
                v1_4.Haze = 0
                v1_4.Density = 0
              end
              v1_5 = a1_1.Fog
              v1_5.enabled = true
            else
              if a1_1.Fog.savedLighting then
                v1_3, v1_4, v1_5 = v0(pairs(a1_1.Fog.savedLighting))
                for _efor_v1, _efor_v2 in v1_3, v1_4, v1_5 do
                  _ecells1[6][1] = _efor_v1
                  _ecells1[7][1] = _efor_v2
                  do
                    local _eup0, _eup1 = _ecells1[6], _ecells1[7]
                    pcall(function()
                      local v2_0, v2_1
                      v2_0 = a1_1.L
                      v2_1 = _eup0[1]
                      v2_0[v2_1] = _eup1[1]
                    end)
                  end
                  _ecells1[6] = {_ecells1[6][1]}
                  _ecells1[7] = {_ecells1[7][1]}
                end
              end
              v1_3 = a1_1.Fog.moved
              v1_3 = #v1_3
              v1_4 = 1
              v1_5 = -1
              for _efor_i = v1_3, v1_4, v1_5 do
                _ecells1[6][1] = _efor_i
                _ecells1[7][1] = a1_1.Fog.moved[_ecells1[6][1]]
                if _ecells1[7][1].inst then
                  do
                    local _eup0 = _ecells1[7]
                    pcall(function()
                      local v2_0
                      if _eup0[1].parent then
                        if _eup0[1].parent.Parent then
                          v2_0 = _eup0[1].inst
                          v2_0.Parent = _eup0[1].parent
                        end
                      else
                        v2_0 = _eup0[1].inst
                        v2_0.Parent = a1_1.L
                      end
                    end)
                  end
                end
                v1_8 = a1_1.Fog.moved
                v1_8[_ecells1[6][1]] = nil
                _ecells1[7] = {_ecells1[7][1]}
              end
              v1_3 = a1_1.Fog
              v1_3.enabled = false
            end
          end
          v137_6[v150_5] = v151_4
          v150_5 = v55("World_RemoveFog", false)
          if v150_5 then
            do
              task.spawn(function()
                task.wait(0.2)
                v137_6:ToggleFog(true)
              end)
            end
          end
          v152_5 = v138_5
          v151_4 = v152_5.Toggle
          v153_5 = {Name = "Remove Fog", Default = v150_5}
          v154_4 = function(a1_1)
            v56("World_RemoveFog", a1_1)
            v137_6:ToggleFog(a1_1)
          end
          v153_5.Callback = v154_4
          v151_4(v152_5, v153_5, "World_RemoveFog")
          v153_5 = {Side = "Right", Name = "Other"}
          v151_4 = v133_5:Section(v153_5)
          v154_4 = {Text = "Other"}
          v151_4:Header(v154_4)
          v152_5 = "FPS"
          v153_5 = v137_6.FPS
          if not v153_5 then
            v153_5 = {enabled = false}
          end
          v137_6[v152_5] = v153_5
          v152_5 = v137_6.FPS
          v153_5 = "records"
          v154_4 = v137_6.FPS.records
          if not v154_4 then
            v154_4 = setmetatable
            v155_5 = {}
            v156_4 = {__mode = "k"}
            v154_4 = v154_4(v155_5, v156_4)
          end
          v152_5[v153_5] = v154_4
          v152_5 = v137_6.FPS
          v153_5 = "moved"
          v154_4 = v137_6.FPS.moved
          if not v154_4 then
            v154_4 = {}
          end
          v152_5[v153_5] = v154_4
          v152_5 = v137_6.FPS
          v153_5 = "savedGlobal"
          v154_4 = v137_6.FPS.savedGlobal
          if not v154_4 then
            v154_4 = nil
          end
          v152_5[v153_5] = v154_4
          v152_5 = v137_6.FPS
          v153_5 = "conn"
          v154_4 = v137_6.FPS.conn
          if not v154_4 then
            v154_4 = nil
          end
          v152_5[v153_5] = v154_4
          v152_5 = v137_6.FPS
          v153_5 = "stash"
          v154_4 = v137_6.FPS.stash
          if not v154_4 then
            v154_4 = nil
          end
          v152_5[v153_5] = v154_4
          v152_5 = "FPSApplyInstance"
          v153_5 = function(a1_1, a1_2)
            local _cf1
            local v1_2, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
            local v1_3
            v1_2 = a1_1.FPS.records
            if not a1_2 or v1_2[a1_2] ~= nil then
              return
            end
            if a1_2:IsA("MeshPart") then
              v1_3, v1_4 = pcall(function()
                return a1_2.TextureID
              end)
              v1_5 = a1_2.Material
              v1_6 = Enum.Material.Plastic
              if v1_5 == v1_6 then
                v1_5 = a1_2.Reflectance
                if v1_5 == 0 then
                  v1_5 = a1_2.CastShadow
                  if v1_5 == false then
                    if v1_3 then
                      if v1_4 == "" then
                        v1_5 = false
                      end
                    else
                      v1_5 = v1_3
                    end
                  end
                end
              else
                v1_5 = true
              end
              if not v1_5 then
                return
              end
              v1_6 = {Material = a1_2.Material}
              v1_7 = a1_2.Reflectance
              v1_6.Reflectance = v1_7
              if not v1_3 or not v1_4 then
                v1_7 = nil
              else
                v1_7 = v1_4
              end
              v1_6.TextureID = v1_7
              v1_6.CastShadow = a1_2.CastShadow
              v1_2[a1_2] = v1_6
              a1_2.Material = Enum.Material.Plastic
              a1_2.Reflectance = 0
              a1_2.CastShadow = false
              pcall(function()
                a1_2.TextureID = ""
              end)
              return
            end
            if a1_2:IsA("BasePart") then
              v1_3, v1_4 = pcall(function()
                return a1_2.MaterialVariant
              end)
              v1_5 = a1_2.Material
              v1_6 = Enum.Material.Plastic
              if v1_5 == v1_6 then
                v1_5 = a1_2.Reflectance
                if v1_5 == 0 then
                  v1_5 = a1_2.CastShadow
                  if v1_5 == false then
                    if v1_3 then
                      if v1_4 == "" then
                        v1_5 = false
                      end
                    else
                      v1_5 = v1_3
                    end
                  end
                end
              else
                v1_5 = true
              end
              if not v1_5 then
                return
              end
              v1_6 = {Material = a1_2.Material, Reflectance = a1_2.Reflectance}
              v1_7 = a1_2.CastShadow
              v1_6.CastShadow = v1_7
              if not v1_3 or not v1_4 then
                v1_7 = nil
              else
                v1_7 = v1_4
              end
              v1_6.MaterialVariant = v1_7
              v1_2[a1_2] = v1_6
              a1_2.Material = Enum.Material.Plastic
              a1_2.Reflectance = 0
              a1_2.CastShadow = false
              pcall(function()
                a1_2.MaterialVariant = ""
              end)
              return
            end
            v1_3 = a1_2:IsA("Decal")
            if v1_3 or (a1_2:IsA("Texture")) then
              v1_3 = a1_2.Transparency
              if 1 <= v1_3 then
                return
              end
              v1_3 = {Transparency = a1_2.Transparency}
              v1_2[a1_2] = v1_3
              a1_2.Transparency = 1
              return
            end
            if a1_2:IsA("SurfaceAppearance") then
              v1_3, v1_4 = pcall(function()
                return a1_2.ColorMap
              end)
              v1_5, v1_6 = pcall(function()
                return a1_2.NormalMap
              end)
              v1_7, v1_8 = pcall(function()
                return a1_2.MetalnessMap
              end)
              v1_9, v1_10 = pcall(function()
                return a1_2.RoughnessMap
              end)
              if not v1_3 or v1_4 == "" then
                if (not v1_5 or v1_6 == "") and ((not v1_7 or v1_8 == "") and v1_9 and v1_10 == "") then
                  v1_11 = false
                end
              end
              if not true then
                return
              end
              v1_12 = {}
              if not v1_3 or not v1_4 then
                v1_13 = nil
              else
                v1_13 = v1_4
              end
              v1_12.ColorMap = v1_13
              if not v1_5 or not v1_6 then
                v1_13 = nil
              else
                v1_13 = v1_6
              end
              v1_12.NormalMap = v1_13
              if not v1_7 or not v1_8 then
                v1_13 = nil
              else
                v1_13 = v1_8
              end
              v1_12.MetalnessMap = v1_13
              if not v1_9 or not v1_10 then
                v1_13 = nil
              else
                v1_13 = v1_10
              end
              v1_12.RoughnessMap = v1_13
              v1_2[a1_2] = v1_12
              pcall(function()
                a1_2.ColorMap = ""
              end)
              pcall(function()
                a1_2.NormalMap = ""
              end)
              pcall(function()
                a1_2.MetalnessMap = ""
              end)
              pcall(function()
                a1_2.RoughnessMap = ""
              end)
              return
            end
            if a1_2:IsA("SpecialMesh") then
              v1_3, v1_4 = pcall(function()
                return a1_2.TextureId
              end)
              if not v1_3 or not v1_4 or v1_4 == "" then
                return
              end
              v1_5 = {TextureId = v1_4}
              v1_2[a1_2] = v1_5
              pcall(function()
                a1_2.TextureId = ""
              end)
              return
            end
            if a1_2:IsA("ParticleEmitter") then
              v1_3 = 0
              do
                pcall(function()
                  v1_3 = a1_2.Lifetime.Max
                end)
              end
              if a1_2.Enabled == false and a1_2.Rate == 0 and v1_3 == 0 then
                return
              end
              v1_4 = {
                Enabled = a1_2.Enabled,
                Rate = a1_2.Rate,
                Lifetime = a1_2.Lifetime,
              }
              v1_2[a1_2] = v1_4
              a1_2.Enabled = false
              a1_2.Rate = 0
              a1_2.Lifetime = NumberRange.new(0)
              do return end
            end
            if a1_2:IsA("Trail") then
              v1_3 = 0
              do
                pcall(function()
                  v1_3 = a1_2.Lifetime.Max
                end)
              end
              if a1_2.Enabled == false and v1_3 == 0 then
                return
              end
              v1_4 = {Enabled = a1_2.Enabled, Lifetime = a1_2.Lifetime}
              v1_2[a1_2] = v1_4
              a1_2.Enabled = false
              a1_2.Lifetime = NumberRange.new(0)
              do return end
            end
            if a1_2:IsA("Beam") then
              if a1_2.Enabled == false then
                return
              end
              v1_3 = {Enabled = a1_2.Enabled}
              v1_2[a1_2] = v1_3
              a1_2.Enabled = false
              return
            end
            if a1_2:IsA("Explosion") then
              if a1_2.Visible == false and a1_2.BlastPressure == 1 and a1_2.BlastRadius == 1 then
                return
              end
              v1_3 = {
                BlastPressure = a1_2.BlastPressure,
                BlastRadius = a1_2.BlastRadius,
                Visible = a1_2.Visible,
              }
              v1_2[a1_2] = v1_3
              a1_2.BlastPressure = 1
              a1_2.BlastRadius = 1
              a1_2.Visible = false
              return
            end
            v1_3 = a1_2:IsA("Fire")
            _cf1 = true
            repeat
              if not (not v1_3) then _cf1 = false; break end
              v1_3 = a1_2:IsA("Smoke")
              if not (not v1_3) then _cf1 = false; break end
              if (a1_2:IsA("Sparkles")) then _cf1 = false end
            until true
            if not _cf1 then
              if a1_2.Enabled == false then
                return
              end
              v1_3 = {Enabled = a1_2.Enabled}
              v1_2[a1_2] = v1_3
              a1_2.Enabled = false
              return
            end
            v1_3 = a1_2:IsA("SpotLight")
            _cf1 = true
            repeat
              if not (not v1_3) then _cf1 = false; break end
              v1_3 = a1_2:IsA("PointLight")
              if not (not v1_3) then _cf1 = false; break end
              if (a1_2:IsA("SurfaceLight")) then _cf1 = false end
            until true
            if not _cf1 then
              if a1_2.Enabled == false and a1_2.Brightness == 0 and a1_2.Range == 0 then
                return
              end
              v1_3 = {
                Enabled = a1_2.Enabled,
                Brightness = a1_2.Brightness,
                Range = a1_2.Range,
              }
              v1_2[a1_2] = v1_3
              a1_2.Enabled = false
              a1_2.Brightness = 0
              a1_2.Range = 0
              return
            end
          end
          v137_6[v152_5] = v153_5
          v152_5 = "FPSMoveLightingEffects"
          v153_5 = function(a1_1, a1_2)
            local _cf1
            local _ecells1 = {}
            _ecells1[7] = {nil}
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_8, v1_9
            v1_2 = a1_1.L
            v1_3 = a1_1.FPS
            v1_4 = a1_1.FPS.stash
            if not v1_4 then
              v1_4 = Instance.new("Folder")
            end
            v1_3.stash = v1_4
            v1_3 = a1_1.FPS.stash
            v1_3.Name = "ClientHidden_FPS"
            v1_3 = a1_1.FPS.stash
            v1_3.Parent = v1_2
            if a1_2 then
              table.clear(a1_1.FPS.moved)

              v1_3 = function(a2_1)
                local v2_1, v2_2, v2_3
                if a2_1 and a2_1.Parent then
                  v2_1 = a2_1.Parent
                  v2_2 = a1_1.FPS.stash
                  if v2_1 ~= v2_2 then
                    v2_1 = table.insert
                    v2_2 = a1_1.FPS.moved
                    v2_3 = {inst = a2_1, parent = a2_1.Parent}
                    v2_1(v2_2, v2_3)
                    a2_1.Parent = a1_1.FPS.stash
                  end
                end
              end
              v1_4, v1_5, v1_6 = v0(ipairs(v1_2:GetChildren()))
              for _efor_v1, _efor_v2 in v1_4, v1_5, v1_6 do
                _ecells1[7][1] = _efor_v1
                v1_8 = _efor_v2
                v1_9 = v1_8:IsA("BloomEffect")
                _cf1 = true
                repeat
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("SunRaysEffect")
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("ColorCorrectionEffect")
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("DepthOfFieldEffect")
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("BlurEffect")
                  if not (not v1_9) then _cf1 = false; break end
                  v1_9 = v1_8:IsA("Atmosphere")
                  if not (not v1_9) then _cf1 = false; break end
                  if (v1_8:IsA("Clouds")) then _cf1 = false end
                until true
                if not _cf1 then
                  v1_3(v1_8)
                end
              end
            else
              v1_3 = a1_1.FPS.moved
              v1_3 = #v1_3
              v1_4 = 1
              v1_5 = -1
              for v1_6 = v1_3, v1_4, v1_5 do
                _ecells1[7][1] = a1_1.FPS.moved[v1_6]
                v1_8 = a1_1.FPS.moved
                v1_8[v1_6] = nil
                if _ecells1[7][1] and _ecells1[7][1].inst then
                  do
                    local _eup0 = _ecells1[7]
                    pcall(function()
                      local v2_0
                      if _eup0[1].parent then
                        if _eup0[1].parent.Parent then
                          v2_0 = _eup0[1].inst
                          v2_0.Parent = _eup0[1].parent
                        end
                      else
                        v2_0 = _eup0[1].inst
                        v2_0.Parent = v1_2
                      end
                    end)
                  end
                end
                _ecells1[7] = {_ecells1[7][1]}
              end
            end
          end
          v137_6[v152_5] = v153_5
          v152_5 = "ToggleFPS"
          v153_5 = function(a1_1, a1_2)
            local _cf1
            local _ecells1 = {}
            _ecells1[9] = {}
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_10, v1_11, v1_12, v1_13
            v1_2 = a1_1.FPS.enabled
            if a1_2 == v1_2 then
              return
            end
            v1_2 = a1_1.L
            v1_3 = a1_1.WS
            v1_4 = a1_1.WS.Terrain
            if a1_2 then
              v1_5 = a1_1.FPS
              v1_6 = {
                Technology = v1_2.Technology,
                GlobalShadows = v1_2.GlobalShadows,
                FogEnd = v1_2.FogEnd,
                FogStart = v1_2.FogStart,
                FogColor = v1_2.FogColor,
                Brightness = v1_2.Brightness,
                Ambient = v1_2.Ambient,
                OutdoorAmbient = v1_2.OutdoorAmbient,
                ShadowSoftness = v1_2.ShadowSoftness,
                ExposureCompensation = v1_2.ExposureCompensation,
                EnvironmentDiffuseScale = v1_2.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = v1_2.EnvironmentSpecularScale,
              }
              v1_7 = settings().Rendering
              v1_6.QualityLevel = v1_7.QualityLevel
              v1_6.WaterWaveSize = v1_4.WaterWaveSize
              v1_6.WaterWaveSpeed = v1_4.WaterWaveSpeed
              v1_6.WaterReflectance = v1_4.WaterReflectance
              v1_6.WaterTransparency = v1_4.WaterTransparency
              v1_7 = pcall(function()
                return v1_4.Decoration
              end)
              _cf1 = true
              repeat
                if not (v1_7) then _cf1 = false; break end
                v1_7 = v1_4.Decoration
                if (not v1_7) then _cf1 = false end
              until true
              if not _cf1 then
                v1_7 = nil
              end
              v1_6.TerrainDecoration = v1_7
              v1_5.savedGlobal = v1_6
              pcall(function()
                v1_2.Technology = Enum.Technology.Compatibility
              end)
              v1_2.GlobalShadows = false
              v1_2.FogEnd = 9000000000
              v1_2.FogStart = 0
              v1_8 = 192
              v1_2.FogColor = Color3.fromRGB(192, 192, v1_8)
              pcall(function()
                v1_2.ShadowSoftness = 0
              end)
              pcall(function()
                v1_2.ExposureCompensation = 0
              end)
              pcall(function()
                v1_2.EnvironmentDiffuseScale = 0
              end)
              pcall(function()
                v1_2.EnvironmentSpecularScale = 0
              end)
              pcall(function()
                local v2_0
                v2_0 = settings().Rendering
                v2_0.QualityLevel = Enum.QualityLevel.Level01
              end)
              v1_4.WaterWaveSize = 0
              v1_4.WaterWaveSpeed = 0
              v1_4.WaterReflectance = 0
              v1_4.WaterTransparency = 1
              pcall(function()
                v1_4.Decoration = false
              end)
              a1_1:FPSMoveLightingEffects(true)
              v1_5 = v0
              v1_6 = pairs
              v1_7 = a1_1.FPS.records
              v1_5, v1_6, v1_7 = v1_5(v1_6(v1_7))
              for v1_8 in v1_5, v1_6, v1_7 do
                _ecells1[9][1] = a1_1.FPS.records
                _ecells1[9][1][v1_8] = nil
              end
              v1_5 = v1_3:GetDescendants()
              v1_6 = 1
              v1_7 = #v1_5
              v1_8 = 1
              for _efor_i = v1_6, v1_7, v1_8 do
                _ecells1[9][1] = _efor_i
                v1_12 = v1_5[_ecells1[9][1]]
                a1_1:FPSApplyInstance(v1_12)
                if (_ecells1[9][1] % 2000) == 0 then
                  task.wait()
                end
              end
              if a1_1.FPS.conn then
                pcall(function()
                  a1_1.FPS.conn:Disconnect()
                end)
                v1_6 = a1_1.FPS
                v1_6.conn = nil
              end
              v1_6 = a1_1.FPS
              v1_7 = v1_3.DescendantAdded
              v1_6.conn = v1_7:Connect(function(a2_1)
                if a1_1.FPS.enabled then
                  a1_1:FPSApplyInstance(a2_1)
                end
              end)
              v1_6 = a1_1.FPS
              v1_6.enabled = true
            else
              if a1_1.FPS.conn then
                pcall(function()
                  a1_1.FPS.conn:Disconnect()
                end)
                v1_5 = a1_1.FPS
                v1_5.conn = nil
              end
              a1_1:FPSMoveLightingEffects(false)
              v1_5 = a1_1.FPS.savedGlobal
              if not v1_5 then
                v1_5 = {}
              end
              pcall(function()
                v1_2.Technology = v1_5.Technology
              end)
              if v1_5.GlobalShadows ~= nil then
                v1_2.GlobalShadows = v1_5.GlobalShadows
              end
              if v1_5.FogEnd ~= nil then
                v1_2.FogEnd = v1_5.FogEnd
              end
              if v1_5.FogStart ~= nil then
                v1_2.FogStart = v1_5.FogStart
              end
              if v1_5.FogColor ~= nil then
                v1_2.FogColor = v1_5.FogColor
              end
              if v1_5.Brightness ~= nil then
                v1_2.Brightness = v1_5.Brightness
              end
              if v1_5.Ambient ~= nil then
                v1_2.Ambient = v1_5.Ambient
              end
              if v1_5.OutdoorAmbient ~= nil then
                v1_2.OutdoorAmbient = v1_5.OutdoorAmbient
              end
              if v1_5.ShadowSoftness ~= nil then
                pcall(function()
                  v1_2.ShadowSoftness = v1_5.ShadowSoftness
                end)
              end
              if v1_5.ExposureCompensation ~= nil then
                pcall(function()
                  v1_2.ExposureCompensation = v1_5.ExposureCompensation
                end)
              end
              if v1_5.EnvironmentDiffuseScale ~= nil then
                pcall(function()
                  v1_2.EnvironmentDiffuseScale = v1_5.EnvironmentDiffuseScale
                end)
              end
              if v1_5.EnvironmentSpecularScale ~= nil then
                pcall(function()
                  v1_2.EnvironmentSpecularScale = v1_5.EnvironmentSpecularScale
                end)
              end
              v1_6 = v1_5.WaterWaveSize
              if not v1_6 then
                v1_6 = v1_4.WaterWaveSize
              end
              v1_4.WaterWaveSize = v1_6
              v1_6 = v1_5.WaterWaveSpeed
              if not v1_6 then
                v1_6 = v1_4.WaterWaveSpeed
              end
              v1_4.WaterWaveSpeed = v1_6
              v1_6 = v1_5.WaterReflectance
              if not v1_6 then
                v1_6 = v1_4.WaterReflectance
              end
              v1_4.WaterReflectance = v1_6
              v1_6 = v1_5.WaterTransparency
              if not v1_6 then
                v1_6 = v1_4.WaterTransparency
              end
              v1_4.WaterTransparency = v1_6
              if v1_5.TerrainDecoration ~= nil then
                pcall(function()
                  v1_4.Decoration = v1_5.TerrainDecoration
                end)
              end
              pcall(function()
                local v2_0, v2_1
                v2_0 = settings().Rendering
                v2_1 = v1_5.QualityLevel
                if not v2_1 then
                  v2_1 = settings().Rendering
                  v2_1 = v2_1.QualityLevel
                end
                v2_0.QualityLevel = v2_1
              end)
              v1_6, v1_7, v1_8 = v0(pairs(a1_1.FPS.records))
              for _efor_v1, _efor_v2 in v1_6, v1_7, v1_8 do
                _ecells1[9][1] = _efor_v1
                v1_10 = _efor_v2
                if _ecells1[9][1] and _ecells1[9][1].Parent and type(v1_10) == "table" then
                  v1_11, v1_12, v1_13 = v0(pairs(v1_10))
                  for _efor_v1, _efor_v2 in v1_11, v1_12, v1_13 do
                    local v1_14
                    v1_14 = _efor_v1
                    local v1_15
                    v1_15 = _efor_v2
                    do
                      local _eup0 = _ecells1[9]
                      pcall(function()
                        local v2_1
                        v2_1 = v1_14
                        _eup0[1][v2_1] = v1_15
                      end)
                    end
                  end
                end
                v1_11 = a1_1.FPS.records
                v1_11[_ecells1[9][1]] = nil
                _ecells1[9] = {_ecells1[9][1]}
              end
              v1_6 = a1_1.FPS
              v1_6.savedGlobal = nil
              v1_6 = a1_1.FPS
              v1_6.enabled = false
            end
          end
          v137_6[v152_5] = v153_5
          v152_5 = v55("World_FPSBoost", false)
          if v152_5 then
            do
              task.spawn(function()
                task.wait(0.2)
                v137_6:ToggleFPS(true)
              end)
            end
          end
          v154_4 = v151_4
          v153_5 = v154_4.Toggle
          v155_5 = {Name = "FPS Boost", Default = v152_5}
          v156_4 = function(a1_1)
            v56("World_FPSBoost", a1_1)
            v137_6:ToggleFPS(a1_1)
          end
          v155_5.Callback = v156_4
          v153_5(v154_4, v155_5, "World_FPSBoost")
        end
        do
          local v136_8, v140_6, v142_6, v145_6, v147_5, v148_6
          v135_6 = {Name = "Misc", Image = "rbxassetid://4384401360"}
          v133_5 = v79:Tab(v135_6)
          v134_7 = game:GetService("Players")
          v135_6 = game:GetService("ReplicatedStorage")
          v136_8 = game:GetService("SoundService")
          v137_7 = game:GetService("TeleportService")
          v138_5 = game:GetService("HttpService")
          v139_6 = game.PlaceId
          v140_6 = _G
          v141_5 = "RAIL_AutoMoney"
          v142_6 = _G.RAIL_AutoMoney
          if not v142_6 then
            v142_6 = {Enabled = false}
          end
          v140_6[v141_5] = v142_6
          v140_6 = _G.RAIL_AutoMoney
          v143_7 = {Side = "Left", Name = "HitSound"}
          v141_5 = v133_5:Section(v143_7)
          v144_5 = {Text = "HitSound"}
          v141_5:Header(v144_5)
          v142_6 = {
            TF2 = "rbxassetid://8255306220",
            Gamesense = "rbxassetid://4817809188",
            Rust = "rbxassetid://1255040462",
            Neverlose = "rbxassetid://8726881116",
            Bubble = "rbxassetid://198598793",
            Quake = "rbxassetid://1455817260",
          }
          v142_6["Among-Us"] = "rbxassetid://7227567562"
          v142_6.Ding = "rbxassetid://2868331684"
          v142_6.Minecraft = "rbxassetid://6361963422"
          v142_6.Blackout = "rbxassetid://3748776946"
          v142_6["Osu!"] = "rbxassetid://7151989073"
          v143_7 = function(a1_1)
            local _cf1
            local v1_1, v1_2
            v1_2 = a1_1
            v1_1 = tostring(v1_2):match("%d+")
            _cf1 = true
            repeat
              if not (v1_1) then _cf1 = false; break end
              v1_2 = tonumber(v1_1)
              if (not v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              v1_2 = nil
            end
            return v1_2
          end
          v144_5 = {
            Enabled = v55("Misc_HitSound_Enabled", false),
            Preset = v55("Misc_HitSound_Preset", "Rust"),
            Volume = v55("Misc_HitSound_Volume", 2),
          }
          v145_6 = function(a1_1, a1_2)
            local v1_2, v1_3
            if not a1_1 or a1_1 == "" then
              return
            end
            do
              v1_2, v1_3 = pcall(function()
                local v2_0, v2_1
                v2_0 = Instance.new("Sound")
                v2_0.SoundId = a1_1
                v2_1 = a1_2
                if not v2_1 then
                  v2_1 = 3
                end
                v2_0.Volume = v2_1
                v2_0.PlaybackSpeed = 1
                v2_0.RollOffMode = Enum.RollOffMode.Inverse
                v2_0.EmitterSize = 5
                v2_0.Parent = v136_8
                v2_1 = nil
                v2_1 = v2_0.Loaded:Connect(function()
                  if v2_1 then
                    v2_1:Disconnect()
                  end
                  pcall(function()
                    v2_0:Play()
                  end)
                end)
                task.delay(5, function()
                  if v2_0 and v2_0.Parent and not v2_0.IsLoaded then
                    pcall(function()
                      v2_0:Destroy()
                    end)
                  end
                end)
                v2_0.Ended:Once(function()
                  if v2_1 then
                    v2_1:Disconnect()
                  end
                  pcall(function()
                    v2_0:Destroy()
                  end)
                end)
                pcall(function()
                  v2_0:Play()
                end)
              end)
            end
            if not v1_2 then
            end
          end
          v146_6 = setmetatable
          v147_5 = {}
          v148_6 = {__mode = "k"}
          v146_6 = v146_6(v147_5, v148_6)
          v147_5 = setmetatable
          v148_6 = {}
          v149_5 = {__mode = "k"}
          v147_5 = v147_5(v148_6, v149_5)
          v148_6 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4
            v1_1 = a1_1:FindFirstChild("GunScript_Local")
            if not v1_1 or (not v1_1:IsA("LocalScript")) then
              return
            end
            v1_2 = v1_1:FindFirstChild("MarkerEvent")
            if not v1_2 then
              v1_2 = v1_1:WaitForChild("MarkerEvent", 5)
            end
            if not v1_2 or (not v1_2:IsA("BindableEvent")) then
              return
            end
            if v147_5[v1_2] then
              return
            end
            v1_3 = v147_5
            v1_4 = v1_2.Event
            do
              v1_3[v1_2] = v1_4:Connect(function(a2_1)
                local v2_1, v2_2, v2_4
                if not v144_5.Enabled then
                  return
                end
                v2_1 = v142_6
                v2_2 = v144_5.Preset
                v2_1 = v2_1[v2_2]
                if v2_1 then
                  v2_2 = v145_6
                  v2_4 = v144_5.Volume
                  v2_2(v2_1, v2_4)
                end
              end)
            end
            do
              v1_2.Destroying:Once(function()
                local v2_0, v2_1
                v2_0 = v147_5
                v2_1 = v1_2
                if v2_0[v2_1] then
                  v2_0 = v147_5
                  v2_1 = v1_2
                  v2_0[v2_1]:Disconnect()
                  v2_0 = v147_5
                  v2_1 = v1_2
                  v2_0[v2_1] = nil
                end
              end)
            end
          end

          v149_5 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            v1_0 = {}
            v1_1 = v134_7.LocalPlayer.Character
            if v1_1 then
              v1_2, v1_3, v1_4 = v0(ipairs(v1_1:GetChildren()))
              for v1_5, v1_6 in v1_2, v1_3, v1_4 do
                v1_7 = v1_6:IsA("Tool")
                if v1_7 then
                  v1_7 = table.insert
                  v1_7(v1_0, v1_6)
                end
              end
            end
            v1_2 = v134_7.LocalPlayer:FindFirstChildOfClass("Backpack")
            if v1_2 then
              v1_3, v1_4, v1_5 = v0(ipairs(v1_2:GetChildren()))
              for v1_6, v1_7 in v1_3, v1_4, v1_5 do
                if v1_7:IsA("Tool") then
                  table.insert(v1_0, v1_7)
                end
              end
            end
            return v1_0
          end

          v150_5 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4
            v1_0, v1_1, v1_2 = v0(ipairs(v149_5()))
            for v1_3, v1_4 in v1_0, v1_1, v1_2 do
              v148_6(v1_4)
            end
          end

          v151_4 = function(a1_1)
            local v1_1
            do
              a1_1.ChildAdded:Connect(function(a2_1)
                local v2_2
                if a2_1:IsA("Tool") then
                  v2_2 = v150_5
                  task.defer(v2_2)
                end
              end)
            end
            v1_1 = v134_7.LocalPlayer:WaitForChild("Backpack", 10)
            if v1_1 then
              do
                v1_1.ChildAdded:Connect(function(a2_1)
                  local v2_2
                  if a2_1:IsA("Tool") then
                    v2_2 = v150_5
                    task.defer(v2_2)
                  end
                end)
              end
            end
          end
          if v134_7.LocalPlayer.Character then
            v152_5 = v151_4
            v153_5 = v134_7.LocalPlayer.Character
            v152_5(v153_5)
            v150_5()
          end
          do
            v134_7.LocalPlayer.CharacterAdded:Connect(function(a1_1)
              v151_4(a1_1)
              task.wait(0.2)
              v150_5()
            end)
          end
          v153_5 = v141_5
          v152_5 = v153_5.Toggle
          v154_4 = {Name = "Enable custom hitsound", Default = v144_5.Enabled}
          v155_5 = function(a1_1)
            v144_5.Enabled = a1_1
            v56("Misc_HitSound_Enabled", a1_1)
            v150_5()
          end
          v154_4.Callback = v155_5
          v152_5(v153_5, v154_4, "Misc_HitSound_Enabled")
          v152_5 = {}
          v153_5 = v0
          v154_4 = next
          v153_5, v154_4, v155_5 = v153_5(v154_4, v142_6)
          for _efor_v156 in v153_5, v154_4, v155_5 do
            v156_4 = _efor_v156
            table.insert(v152_5, v156_4)
          end
          table.sort(v152_5)
          v154_4 = v141_5
          v153_5 = v154_4.Dropdown
          v155_5 = {Name = "Preset", Options = v152_5, Default = v144_5.Preset}
          v156_4 = function(a1_1)
            local _cf1
            local v1_1
            v1_1 = typeof(a1_1)
            _cf1 = true
            repeat
              if not (v1_1 == "table") then _cf1 = false; break end
              v1_1 = a1_1[1]
              if (not v1_1) then _cf1 = false end
            until true
            if not _cf1 then
              v1_1 = a1_1
            end
            if v142_6[v1_1] then
              v144_5.Preset = v1_1
              v56("Misc_HitSound_Preset", v1_1)
            end
          end
          v155_5.Callback = v156_4
          v153_5(v154_4, v155_5, "Misc_HitSound_Preset")
          v153_5 = v141_5
          v152_5 = v153_5.Slider
          v154_4 = {
            Name = "Hitsound Volume",
            Default = v144_5.Volume,
            Minimum = 0,
            Maximum = 10,
            Precision = 1,
          }
          v155_5 = function(a1_1)
            local v1_1
            v1_1 = tonumber(a1_1)
            if not v1_1 then
              v1_1 = 2
            end
            v144_5.Volume = v1_1
            v56("Misc_HitSound_Volume", v1_1)
          end
          v154_4.Callback = v155_5
          v152_5(v153_5, v154_4, "Misc_HitSound_Volume")
          v154_4 = {Name = "Test sound"}
          v155_5 = function()
            local v1_0, v1_1, v1_3
            v1_0 = v142_6
            v1_1 = v144_5.Preset
            v1_0 = v1_0[v1_1]
            if v1_0 then
              v1_1 = v145_6
              v1_3 = v144_5.Volume
              v1_1(v1_0, v1_3)
            end
          end
          v154_4.Callback = v155_5
          v141_5:Button(v154_4)
          v154_4 = {Side = "Left", Name = "Privacy"}
          v152_5 = v133_5:Section(v154_4)
          v155_5 = {Text = "Privacy"}
          v152_5:Header(v155_5)
          v153_5 = v55("Misc_HideName", false)
          if v153_5 then
            task.spawn(function()
              local v1_0
              task.wait(0.2)
              v1_0 = _G.__RAIL_PRIVACY
              if v1_0 and v1_0.SetEnabled then
                v1_0:SetEnabled(true)
              end
            end)
          end
          v155_5 = v152_5
          v154_4 = v155_5.Toggle
          v156_4 = {Name = "Hide Nickname", Default = v153_5}
          v157_4 = function(a1_1)
            local v1_1
            v56("Misc_HideName", a1_1)
            v1_1 = _G.__RAIL_PRIVACY
            if v1_1 and v1_1.SetEnabled then
              v1_1:SetEnabled(a1_1)
            end
          end
          v156_4.Callback = v157_4
          v154_4(v155_5, v156_4, "Misc_HideName")
          v156_4 = {Side = "Right", Name = "Auto Loot"}
          v154_4 = v133_5:Section(v156_4)
          v157_4 = {Text = "Auto Loot"}
          v154_4:Header(v157_4)
          v140_6.Enabled = v55("Misc_AutoMoney_Enabled", false)
          v156_4 = v154_4
          v155_5 = v156_4.Toggle
          v157_4 = {Name = "Auto steal money", Default = v140_6.Enabled}
          v158_3 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3
            v1_1 = v140_6
            _cf1 = true
            repeat
              if not (a1_1) then _cf1 = false; break end
              v1_2 = true
              if (not v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              v1_2 = false
            end
            v1_1.Enabled = v1_2
            v1_1 = v56
            v1_3 = v140_6.Enabled
            v1_1("Misc_AutoMoney_Enabled", v1_3)
            if v140_6.SetEnabled then
              v140_6.SetEnabled(v140_6.Enabled)
            end
          end
          v157_4.Callback = v158_3
          v155_5(v156_4, v157_4, "Misc_AutoMoney_Enabled")
          v155_5 = (function(_eup3)
            return function()
              local _cf1
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
              local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
              local v1_20, v1_21, v1_22, v1_23, v1_24, v1_25, v1_26
              v1_2 = "CanJoinArmy"
              v1_0 = v18:GetAttribute(v1_2)
              if v1_0 == nil then
                v1_0 = v18:GetAttribute("canjoinarmy")
              end
              if v1_0 == true then
                v52("Military Test", "Test already passed! You can join the army.")
                return
              end
              v1_1 = v18.Character
              if v1_1 then
                v1_2 = v1_1:FindFirstChild("HumanoidRootPart")
              else
                v1_2 = v1_1
              end
              if not v1_2 then
                v52("Military Test", "Character not found!")
                return
              end
              v52("Military Test", "Teleporting to recruitment office...")
              v1_2.AssemblyLinearVelocity = Vector3.zero
              v1_2.AssemblyAngularVelocity = Vector3.zero
              v1_2.CFrame = CFrame.new(967.606079, 2.93125272, -427.185242)
              task.wait(0.3)
              v1_3 = Vector3.new(967.456421, 2.8692162, -430.815765)

              v1_4 = function(a2_1)
                local v2_1
                if not a2_1 or (not a2_1:IsA("ProximityPrompt")) then
                  return false
                end
                v2_1 = false
                pcall(function()
                  local v3_0, v3_1, v3_2
                  v3_0 = a2_1.MaxActivationDistance
                  v3_1 = a2_1.RequiresLineOfSight
                  v3_2 = a2_1.HoldDuration
                  a2_1.MaxActivationDistance = math.huge
                  a2_1.RequiresLineOfSight = false
                  a2_1.HoldDuration = 0
                  if type(fireproximityprompt) == "function" then
                    fireproximityprompt(a2_1)
                    task.wait(0.02)
                    fireproximityprompt(a2_1, 1)
                    v2_1 = true
                  elseif a2_1.InputHoldBegin then
                    if a2_1.InputHoldEnd then
                      a2_1:InputHoldBegin()
                      task.wait(0.02)
                      a2_1:InputHoldEnd()
                      v2_1 = true
                    end
                  else
                    if firesignal and a2_1.Triggered then
                      firesignal(a2_1.Triggered, v18)
                      v2_1 = true
                    end
                  end
                  a2_1.MaxActivationDistance = v3_0
                  a2_1.RequiresLineOfSight = v3_1
                  a2_1.HoldDuration = v3_2
                end)
                return v2_1
              end

              v1_5 = function()
                local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5, v2_6, v2_7, v2_8
                v2_0 = {}
                v2_1, v2_2, v2_3 = v0(ipairs(v98:GetDescendants()))
                for v2_4, v2_5 in v2_1, v2_2, v2_3 do
                  if v2_5:IsA("ProximityPrompt") and v2_5.Enabled then
                    v2_6 = v2_5.MaxActivationDistance
                    if not v2_6 then
                      v2_6 = 0
                    end
                    if 0 < v2_6 then
                      v2_6 = v2_5.Parent
                      v2_7 = nil
                      if v2_6:IsA("BasePart") then
                        v2_7 = v2_6.Position
                      elseif v2_6:IsA("Attachment") then
                        v2_7 = v2_6.WorldPosition
                      end
                      if v2_7 then
                        v2_8 = v1_3
                        v2_8 = (v2_7 - v2_8)
                        if v2_8.Magnitude <= 12 then
                          table.insert(v2_0, v2_5)
                        end
                      end
                    end
                  end
                end
                return v2_0
              end
              v1_6 = v21:WaitForChild("UI", 5)
              if v1_6 then
                v1_7 = v1_6:FindFirstChild("MilTest")
              else
                v1_7 = v1_6
              end
              v52("Military Test", "Finding prompt and opening test...")
              v1_8 = v1_5()
              v1_9, v1_10, v1_11 = v0(ipairs(v1_8))
              for v1_12, v1_13 in v1_9, v1_10, v1_11 do
                v1_4(v1_13)
                task.wait(0.12)
                if v1_6 then
                  v1_7 = v1_6:FindFirstChild("MilTest")
                else
                  v1_7 = v1_6
                end
                if v1_7 then
                  v1_14 = v1_7.Visible
                  if v1_14 then
                    break
                  end
                  if v1_7:IsA("ScreenGui") then
                    if not v1_7.Enabled then
                      _cf1 = true
                    else
                      _cf1 = false
                    end
                  else
                    _cf1 = true
                  end
                  if not _cf1 then
                    break
                  end
                  if v1_7:FindFirstChild("Current") and v1_7.Current.Visible then
                    break
                  end
                end
              end
              if v1_7 then
                if not v1_7.Visible then
                  if v1_7:IsA("ScreenGui") then
                    if not v1_7.Enabled then
                      if v1_7:FindFirstChild("Current") then
                        if not v1_7.Current.Visible then
                          _cf1 = true
                        else
                          _cf1 = false
                        end
                      else
                        _cf1 = true
                      end
                    else
                      _cf1 = false
                    end
                  else
                    if v1_7:FindFirstChild("Current") then
                      if not v1_7.Current.Visible then
                        _cf1 = true
                      else
                        _cf1 = false
                      end
                    else
                      _cf1 = true
                    end
                  end
                else
                  _cf1 = false
                end
              else
                _cf1 = true
              end
              if _cf1 then
                task.wait(0.2)
                v1_8 = v1_5()
                v1_9, v1_10, v1_11 = v0(ipairs(v1_8))
                for v1_12, v1_13 in v1_9, v1_10, v1_11 do
                  v1_4(v1_13)
                end
                task.wait(0.25)
                if v1_6 then
                  v1_7 = v1_6:FindFirstChild("MilTest")
                else
                  v1_7 = v1_6
                end
              end
              if not v1_7 then
                v52("Military Test", "Failed to open test window (MilTest)")
                return
              end
              v52("Military Test", "Test window opened. Answering...")
              v1_9 = {
                1,
                1,
                3,
                2,
                2,
              }
              v1_10 = 5
              v1_11 = 1
              v1_12 = tick()
              while true do
                v1_13 = tick()
                if not ((v1_13 - v1_12) < 15) then
                  break
                end
                v1_14 = 0.08
                task.wait(v1_14)
                v1_13 = v1_7:FindFirstChild("Current")
                if v1_13 then
                  v1_14 = v1_13.Visible
                  if not v1_14 then
                    _cf1 = true
                  else
                    _cf1 = false
                  end
                else
                  _cf1 = true
                end
                if _cf1 then
                  v1_14 = v18:GetAttribute("CanJoinArmy")
                  if not v1_14 then
                    v1_14 = v18:GetAttribute("canjoinarmy")
                  end
                  if v1_14 == true then
                    v52("Military Test", "Test successfully passed! Army role unlocked.")
                    return
                  end
                end
                if v1_13 then
                  v1_14 = v1_13:FindFirstChild("Title")
                else
                  v1_14 = v1_13
                end
                v1_15 = v1_11
                if v1_14 and v1_14:IsA("TextLabel") and v1_14.Text ~= "" then
                  v1_16 = tonumber
                  v1_17 = v1_14.Text
                  v1_16 = v1_16(v1_17:match("%d+"))
                  if v1_16 then
                    v1_15 = v1_16
                  end
                end
                if v1_10 < v1_15 then
                  break
                end
                v1_16 = v1_9[v1_15]
                if not v1_16 then
                  v1_16 = 1
                end
                if v1_13 then
                  v1_17 = v1_13:FindFirstChild("Answers")
                else
                  v1_17 = v1_13
                end
                if v1_17 then
                  v1_20 = tostring
                  v1_18 = v1_17:FindFirstChild(v1_20(v1_16))
                  if not v1_18 then
                    v1_19, v1_20, v1_21 = v0(ipairs(v1_17:GetChildren()))
                    for v1_22, v1_23 in v1_19, v1_20, v1_21 do
                      if v1_23:IsA("GuiButton") then
                        v1_24 = v1_23.Name
                        v1_25 = tostring(v1_16)
                        if v1_24 ~= v1_25 then
                          v1_24 = v1_23.Name
                          v1_26 = tostring
                          if v1_24:match(v1_26(v1_16)) then
                            _cf1 = true
                          else
                            _cf1 = false
                          end
                        else
                          _cf1 = true
                        end
                        if _cf1 then
                          v1_18 = v1_23
                          break
                        end
                      end
                    end
                  end
                  if v1_18 then
                    v41(v1_18)
                    _eup3[1](v1_18.MouseButton1Click)
                    _eup3[1](v1_18.Activated)
                    task.wait(0.08)
                    v1_19 = v1_7:FindFirstChild("Submit")
                    if not v1_19 then
                      if v1_13 then
                        v1_19 = v1_13:FindFirstChild("Submit")
                        if not v1_19 then
                          _cf1 = true
                        else
                          _cf1 = false
                        end
                      else
                        _cf1 = true
                      end
                      if _cf1 then
                        v1_22 = true
                        v1_19 = v1_7:FindFirstChild("Submit", v1_22)
                      end
                    end
                    if v1_19 then
                      v41(v1_19)
                      _eup3[1](v1_19.MouseButton1Click)
                      _eup3[1](v1_19.Activated)
                      task.wait(0.12)
                    end
                    v1_11 = (v1_15 + 1)
                  end
                end
              end
              v1_13 = v18:GetAttribute("CanJoinArmy")
              if not v1_13 then
                v1_13 = v18:GetAttribute("canjoinarmy")
              end
              if v1_13 == true then
                v52("Military Test", "Test successfully passed! You can now join the army.")
              else
                v52("Military Test", "Test finished. Check your status.")
              end
            end
          end)(_ecells[39])
          v158_3 = {Side = "Right", Name = "Army Test"}
          v156_4 = v133_5:Section(v158_3)
          v159_3 = {Text = "Military Test"}
          v156_4:Header(v159_3)
          v159_3 = {Name = "Pass Military Test (Auto Test)"}
          v160_2 = function()
            local v1_1
            v1_1 = v155_5
            task.spawn(v1_1)
          end
          v159_3.Callback = v160_2
          v156_4:Button(v159_3)
          v157_4 = nil
          do
            pcall(function()
              v157_4 = v135_6:WaitForChild("Network", 5):WaitForChild("NPCShop", 5):WaitForChild("Update", 5)
            end)
          end

          v158_3 = function()
            local _cf1
            local v1_0, v1_1, v1_2
            v1_2 = "leaderstats"
            v1_0 = v18:FindFirstChild(v1_2)
            if v1_0 then
              v1_1 = v1_0:FindFirstChild("Cash")
            else
              v1_1 = v1_0
            end
            _cf1 = true
            repeat
              if not (v1_1) then _cf1 = false; break end
              v1_2 = v1_1.Value
              if (not v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              v1_2 = 0
            end
            return v1_2
          end
          v159_3 = v55("GunShop_IgnoreBalance", false)
          v160_2 = v55("GunShop_BuyCount", 1)
          v161_3 = function(a1_1, a1_2, a1_3, a1_4, a1_5)
            local _cf1
            local v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
            if not v157_4 then
              do
                pcall(function()
                  local v2_0
                  v2_0 = v135_6:FindFirstChild("Network")
                  if v2_0 then
                    v2_0 = v135_6.Network:FindFirstChild("NPCShop")
                    if v2_0 then
                      v2_0 = v135_6.Network.NPCShop:FindFirstChild("Update")
                    end
                  end
                  v157_4 = v2_0
                end)
              end
            end
            if not v157_4 then
              v52("Gun Shop", "Shop remote not found!")
              return
            end
            v1_5 = v159_3
            if not v1_5 then
              v1_5 = v158_3()
              if a1_4 and v1_5 < a1_4 then
                v1_6 = v52
                v1_8 = "Not enough cash! Need %s (You have %s)"
                v1_10 = tostring(a1_4)
                v1_11 = tostring
                v1_6("Gun Shop", v1_8:format(v1_10, v1_11(v1_5)))
                return
              end
            end
            if not a1_5 then
              v1_5 = v160_2
              if not v1_5 then
                v1_5 = 1
              end
            else
              v1_5 = a1_5
            end
            v1_6 = 1
            v1_7 = v1_5
            v1_8 = 1
            for v1_9 = v1_6, v1_7, v1_8 do
              do
                pcall(function()
                  local v2_0, v2_2
                  v2_0 = v157_4
                  v2_2 = a1_1
                  if not v2_2 then
                    v2_2 = "Smugglers"
                  end
                  v2_0:FireServer(v2_2, a1_2)
                end)
              end
              if 1 < v1_5 then
                task.wait(0.05)
              end
            end
            _cf1 = true
            repeat
              if not (1 < v1_5) then _cf1 = false; break end
              v1_6 = " x" .. v1_5
              if (not v1_6) then _cf1 = false end
            until true
            if not _cf1 then
              v1_6 = ""
            end
            v1_7 = v52
            v1_8 = "Gun Shop"
            v1_9 = "Purchased: %s%s"
            v1_11 = tostring
            if not a1_3 then
              v1_12 = a1_2
            else
              v1_12 = a1_3
            end
            v1_11 = v1_11(v1_12)
            v1_7(v1_8, v1_9:format(v1_11, v1_6))
          end
          v162_3 = {}
          v163_3 = "AKM (3 250₽)"
          v164_3 = {npc = "Smugglers", id = "AKM", price = 3250}
          v162_3[v163_3] = v164_3
          v163_3 = "SVD Dragunov (8 500₽)"
          v164_3 = {npc = "Smugglers", id = "SVD Dragunov", price = 8500}
          v162_3[v163_3] = v164_3
          v163_3 = "PKM (12 000₽)"
          v164_3 = {npc = "Smugglers", id = "PKM", price = 12000}
          v162_3[v163_3] = v164_3
          v163_3 = "RPK-74 (14 000₽)"
          v164_3 = {npc = "Smugglers", id = "RPK-74", price = 14000}
          v162_3[v163_3] = v164_3
          v163_3 = "MG42 (32 500₽)"
          v164_3 = {npc = "Smugglers", id = "MG42", price = 32500}
          v162_3[v163_3] = v164_3
          v163_3 = "Barret M107 (35 000₽)"
          v164_3 = {npc = "Smugglers", id = "Barret M107", price = 35000}
          v162_3[v163_3] = v164_3
          v163_3 = "AT4 (80 000₽)"
          v164_3 = {npc = "Smugglers", id = "AT4", price = 80000}
          v162_3[v163_3] = v164_3
          v163_3 = "C4 (1 250₽)"
          v164_3 = {npc = "Smugglers", id = "C4", price = 1250}
          v162_3[v163_3] = v164_3
          v163_3 = "Граната F1 (24 500₽)"
          v164_3 = {npc = "Smugglers", id = "Граната F1", price = 24500}
          v162_3[v163_3] = v164_3
          v163_3 = "Светошумовая Граната (19 500₽)"
          v164_3 = {npc = "Smugglers", id = "Светошумовая Граната", price = 19500}
          v162_3[v163_3] = v164_3
          v163_3 = "Баллистический Щит (1 350₽)"
          v164_3 = {npc = "Smugglers", id = "Баллистический Щит", price = 1350}
          v162_3[v163_3] = v164_3
          v163_3 = "Аптечка (800₽)"
          v164_3 = {npc = "Smugglers", id = "Аптечка", price = 800}
          v162_3[v163_3] = v164_3
          v163_3 = "Отвертка (7 500₽)"
          v164_3 = {npc = "Smugglers", id = "Отвертка", price = 7500}
          v162_3[v163_3] = v164_3
          v163_3 = "Nokia ZERO (12 500₽)"
          v164_3 = {npc = "Smugglers", id = "Nokia ZERO", price = 12500}
          v162_3[v163_3] = v164_3
          v163_3 = "Фейковый Военный Билет (1 200₽)"
          v164_3 = {npc = "Smugglers", id = "Фейковый Военный Билет", price = 1200}
          v162_3[v163_3] = v164_3
          v163_3 = "Фейк Удостоверение на пропуски (1 200₽)"
          v164_3 = {
            npc = "Smugglers",
            id = "Фейк Удостоверение на пропуски",
            price = 1200,
          }
          v162_3[v163_3] = v164_3
          v163_3 = "Документ 1 (999₽)"
          v164_3 = {npc = "Smugglers", id = "Документ 1", price = 999}
          v162_3[v163_3] = v164_3
          v163_3 = "Документ 2 (999₽)"
          v164_3 = {npc = "Smugglers", id = "Документ 2", price = 999}
          v162_3[v163_3] = v164_3
          v163_3 = "Документ 3 (999₽)"
          v164_3 = {npc = "Smugglers", id = "Документ 3", price = 999}
          v162_3[v163_3] = v164_3
          v163_3 = {
            "AKM (3 250₽)",
            "SVD Dragunov (8 500₽)",
            "PKM (12 000₽)",
            "RPK-74 (14 000₽)",
            "MG42 (32 500₽)",
            "Barret M107 (35 000₽)",
            "AT4 (80 000₽)",
            "C4 (1 250₽)",
            "Граната F1 (24 500₽)",
            "Светошумовая Граната (19 500₽)",
            "Баллистический Щит (1 350₽)",
            "Аптечка (800₽)",
            "Отвертка (7 500₽)",
            "Nokia ZERO (12 500₽)",
            "Фейковый Военный Билет (1 200₽)",
            "Фейк Удостоверение на пропуски (1 200₽)",
            "Документ 1 (999₽)",
            "Документ 2 (999₽)",
            "Документ 3 (999₽)",
          }
          v164_3 = "AKM (3 250₽)"
          v167_3 = {Side = "Right", Name = "Gun Shop / Dealer"}
          v165_3 = v133_5:Section(v167_3)
          v168_3 = {Text = "Weapon Dealer"}
          v165_3:Header(v168_3)
          v167_3 = v165_3
          v166_3 = v167_3.Toggle
          v168_3 = {Name = "Ignore Balance (Buy in Debt)", Default = v159_3}
          v169_3 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3
            v159_3 = a1_1
            v1_3 = a1_1
            v56("GunShop_IgnoreBalance", v1_3)
            v1_1 = v52
            v1_2 = "Gun Shop"
            _cf1 = true
            repeat
              if not (a1_1) then _cf1 = false; break end
              v1_3 = "Balance check OFF — buying in debt enabled!"
              if (not v1_3) then _cf1 = false end
            until true
            if not _cf1 then
              v1_3 = "Balance check ON"
            end
            v1_1(v1_2, v1_3)
          end
          v168_3.Callback = v169_3
          v166_3(v167_3, v168_3, "GunShop_IgnoreBalance")
          v167_3 = v165_3
          v166_3 = v167_3.Slider
          v168_3 = {
            Name = "Buy Count (Multi-Buy)",
            Default = v160_2,
            Minimum = 1,
            Maximum = 50,
            Precision = 1,
          }
          v169_3 = function(a1_1)
            local v1_1
            v1_1 = tonumber(a1_1)
            if not v1_1 then
              v1_1 = 1
            end
            v160_2 = v1_1
            v56("GunShop_BuyCount", v160_2)
          end
          v168_3.Callback = v169_3
          v166_3(v167_3, v168_3, "GunShop_BuyCount")
          v165_3:Dropdown({
            Name = "Select Weapon / Item",
            Options = v163_3,
            Default = "AKM (3 250₽)",
            Callback = function(selection)
              v164_3 = selection
            end,
          })
          v168_3 = {Name = "Buy Selected Item"}
          v169_3 = function()
            local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5
            v1_1 = v164_3
            v1_0 = v162_3[v1_1]
            if v1_0 then
              v1_1 = v161_3
              v1_2 = v1_0.npc
              v1_3 = v1_0.id
              v1_4 = v164_3
              v1_5 = v1_0.price
              v1_1(v1_2, v1_3, v1_4, v1_5)
            else
              v161_3("Smugglers", v164_3, v164_3, nil)
            end
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Text = "Quick Buy"}
          v165_3:Header(v168_3)
          v168_3 = {Name = "Buy AKM (3 250₽)"}
          v169_3 = function()
            v161_3("Smugglers", "AKM", "AKM", 3250)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Name = "Buy C4 (1 250₽)"}
          v169_3 = function()
            v161_3("Smugglers", "C4", "C4", 1250)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Name = "Buy Medkit / Аптечка (800₽)"}
          v169_3 = function()
            v161_3("Smugglers", "Аптечка", "Аптечка", 800)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Name = "Buy Shield / Щит (1 350₽)"}
          v169_3 = function()
            v161_3("Smugglers", "Баллистический Щит", "Баллистический Щит", 1350)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Name = "Buy Screwdriver / Отвертка (7 500₽)"}
          v169_3 = function()
            v161_3("Smugglers", "Отвертка", "Отвертка", 7500)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
          v168_3 = {Name = "Buy Nokia ZERO (12 500₽)"}
          v169_3 = function()
            v161_3("Smugglers", "Nokia ZERO", "Nokia ZERO", 12500)
          end
          v168_3.Callback = v169_3
          v165_3:Button(v168_3)
        end
      end
      do
        local v134_8, v136_9
        do
          local v135_7
          v133_5 = game:GetService("Players").LocalPlayer
          v134_8 = game:GetService("UserInputService")
          if not _G.allvars then
            v135_7 = _G
            v136_9 = {}
            v135_7.allvars = v136_9
          end
          v135_7 = _G.allvars
          v136_9 = _G.allvars._rt
          if not v136_9 then
            v136_9 = {}
            v137_7 = {}
            v136_9.connections = v137_7
            v136_9.unloaded = false
          end
          v135_7._rt = v136_9
          if not _G.allvars._rt.track then
            v135_7 = _G.allvars._rt
            v136_9 = "track"
            v137_7 = function(a1_1)
              if a1_1 then
                table.insert(_G.allvars._rt.connections, a1_1)
              end
              return a1_1
            end
            v135_7[v136_9] = v137_7
            v135_7 = _G.allvars._rt
            v136_9 = "disconnect"
            v137_7 = function(a1_1)
              if a1_1 and a1_1.Disconnect then
                pcall(function()
                  a1_1:Disconnect()
                end)
              end
            end
            v135_7[v136_9] = v137_7
          end

          v135_7 = function(a1_1, a1_2)
            local v1_2, v1_3, v1_4, v1_5, v1_6, v1_7
            v1_2 = Instance.new(a1_1)
            if a1_2 then
              v1_3, v1_4, v1_5 = v0(pairs(a1_2))
              for v1_6, v1_7 in v1_3, v1_4, v1_5 do
                v1_2[v1_6] = v1_7
              end
            end
            return v1_2
          end
          do
            task.spawn(function()
              local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
              local v1_14, v1_15, v1_16, v1_17, v1_18, v1_19
              if _G.CustomWatermark then
                return
              end
              v1_0 = game:GetService("Players")
              v1_1 = game:GetService("RunService")
              v1_2 = v1_0.LocalPlayer
              v1_3 = v1_2:WaitForChild("PlayerGui")
              v1_4 = v135_7
              v1_5 = "ScreenGui"
              v1_6 = {
                Name = "OblivionWatermark",
                ResetOnSpawn = false,
                IgnoreGuiInset = true,
                ZIndexBehavior = Enum.ZIndexBehavior.Global,
                DisplayOrder = 1000000,
              }
              v1_4 = v1_4(v1_5, v1_6)
              if syn then
                if syn.protect_gui then
                  v1_6 = v1_4
                  syn.protect_gui(v1_6)
                  v1_4.Parent = game:GetService("CoreGui")
                end
              else
                v1_4.Parent = v1_3
              end
              v1_5 = v135_7
              v1_6 = "Frame"
              v1_7 = {
                Name = "WatermarkFrame",
                Position = UDim2.new(0, 15, 0, 60),
                BackgroundColor3 = Color3.fromRGB(20, 20, 20),
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, 30),
                ZIndex = 1000000,
                Parent = v1_4,
              }
              v1_5 = v1_5(v1_6, v1_7)
              v1_6 = v135_7
              v1_7 = "UICorner"
              v1_8 = {CornerRadius = UDim.new(0, 5), Parent = v1_5}
              v1_6(v1_7, v1_8)
              v1_6 = v135_7
              v1_7 = "UIPadding"
              v1_8 = {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 5),
                PaddingBottom = UDim.new(0, 5),
                Parent = v1_5,
              }
              v1_6(v1_7, v1_8)
              v1_6 = v135_7
              v1_7 = "UIStroke"
              v1_8 = {
                Thickness = 1,
                Color = Color3.fromRGB(60, 60, 60),
                Parent = v1_5,
              }
              v1_6(v1_7, v1_8)
              v1_6 = v135_7
              v1_7 = "Frame"
              v1_8 = {
                Name = "AccentBar",
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 1),
                BorderSizePixel = 0,
                BackgroundColor3 = Color3.fromRGB(113, 93, 255),
                ZIndex = 1000001,
                Parent = v1_5,
              }
              v1_6 = v1_6(v1_7, v1_8)
              v1_7 = v135_7
              v1_8 = "UIGradient"
              v1_9 = {}
              v1_10 = ColorSequence.new
              v1_11 = {}
              v1_12 = ColorSequenceKeypoint.new
              v1_14 = Color3.fromRGB
              v1_12 = v1_12(0, v1_14(255, 102, 102))
              v1_13 = ColorSequenceKeypoint.new
              v1_15 = Color3.fromRGB
              v1_13 = v1_13(0.5, v1_15(113, 93, 255))
              v1_14 = ColorSequenceKeypoint.new
              v1_15 = 1
              v1_16 = Color3.fromRGB
              v1_17 = 32
              v1_18 = 214
              v1_19 = 160
              v1_11[1] = v1_12
              v1_11[2] = v1_13
              v1_11[3] = v1_14(v1_15, v1_16(v1_17, v1_18, v1_19))
              v1_9.Color = v1_10(v1_11)
              v1_9.Parent = v1_6
              v1_7 = v1_7(v1_8, v1_9)
              v1_8 = v135_7
              v1_9 = "TextLabel"
              v1_10 = {
                Parent = v1_5,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundTransparency = 1,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Gotham,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                AutomaticSize = Enum.AutomaticSize.X,
                ZIndex = 1000002,
              }
              v1_8 = v1_8(v1_9, v1_10)
              v1_9 = 60
              v1_10 = 0
              v1_11 = tick()
              v1_12 = 0
              v1_13 = _G.allvars._rt.track
              v1_14 = v1_1.RenderStepped
              v1_13(v1_14:Connect(function(a2_1)
                local v2_1, v2_2, v2_3, v2_4, v2_5, v2_6
                v2_1 = tick()
                v1_12 = (v1_12 + 1)
                v2_2 = v1_10
                v2_3 = (a2_1 * 0.1)
                v2_2 = (v2_2 + v2_3)
                v1_10 = (v2_2 % 1)
                v1_7.Offset = Vector2.new(v1_10, 0)
                v2_2 = v1_11
                v2_2 = (v2_1 - v2_2)
                if 0.25 <= v2_2 then
                  v2_3 = math.clamp
                  v2_4 = math.floor
                  v2_5 = v1_12
                  v2_6 = math.max(v2_2, 1e-06)
                  v2_5 = (v2_5 / v2_6)
                  v2_4 = v2_4((v2_5 + 0.5))
                  v1_9 = v2_3(v2_4, 1, 1000)
                  v1_12 = 0
                  v1_11 = v2_1
                end
              end))

              v1_13 = function()
                local v2_0, v2_1, v2_2, v2_3
                v2_0, v2_1 = pcall(function()
                  return v1_2:GetNetworkPing()
                end)
                if not v2_0 or (type(v2_1) ~= "number") then
                  return 0
                end
                v2_2 = math.floor
                v2_3 = (v2_1 * 1000)
                v2_3 = (v2_3 + 0.5)
                return v2_2(v2_3)
              end

              v1_14 = function()
                local v2_0, v2_1, v2_2
                v2_0 = os.date("%H:%M:%S")
                v2_1 = os.date("%d.%m.%Y")
                v2_2 = v1_13()
                v1_8.Text = string.format("RAIL|hub | %s | %s | %d ms | %d FPS", v2_0, v2_1, v2_2, v1_9)
              end
              v1_15 = nil
              v1_16 = 0
              v1_17 = _G.allvars._rt.track
              v1_18 = v1_1.Heartbeat
              v1_15 = v1_17(v1_18:Connect(function()
                local v2_0, v2_1, v2_2
                if v1_4.Enabled then
                  v2_0 = tick()
                  if v1_16 <= v2_0 then
                    v1_16 = (v2_0 + 0.25)
                    v1_14()
                  end
                  v2_1, v2_2 = pcall(function()
                    local v3_0
                    v3_0 = game:GetService("CoreGui").RobloxGui
                    return v3_0.PerformanceStats
                  end)
                  if v2_1 then
                    if v2_2 and v2_2.Visible then
                      v1_5.Position = UDim2.new(0, 15, 0, 110)
                    end
                  else
                    v1_5.Position = UDim2.new(0, 15, 0, 60)
                  end
                end
              end))
              v1_17 = _G
              v1_17.CustomWatermark = v1_4
              v1_4.Enabled = true
              return v1_4
            end)
          end
        end
        do
          local v135_8, v140_7, v142_7, v144_6, v145_7, v147_6, v148_7, v149_6, v150_6, v151_5, v155_6, v157_5
          v133_5 = game:GetService("Players")
          v134_8 = game:GetService("Workspace")
          v135_8 = v133_5.LocalPlayer
          v136_9 = "439709401"
          v137_7 = true
          v138_5 = -6
          v139_6 = 1.5
          v140_7 = 3
          v141_5 = 0.25
          v142_7 = 20
          v143_7 = type
          v144_6 = fireclickdetector
          v143_7 = v143_7(v144_6)
          if v143_7 ~= "function" then
            v143_7 = false
          else
            v143_7 = true
          end
          v144_6 = type
          v145_7 = fireproximityprompt
          v144_6 = v144_6(v145_7)
          if v144_6 ~= "function" then
            v144_6 = false
          else
            v144_6 = true
          end
          v145_7 = _G.RAIL_AutoMoney
          if not v145_7 then
            v145_7 = {Enabled = false}
          end
          v146_6 = _G
          v146_6.RAIL_AutoMoney = v145_7
          v146_6 = {}
          v147_6 = setmetatable
          v148_7 = {}
          v149_6 = {__mode = "k"}
          v147_6 = v147_6(v148_7, v149_6)
          v148_7 = false
          v149_6 = nil
          v150_6 = function()
            local v1_0
            v1_0 = v135_8.Character
            if v1_0 then
              v1_0 = v135_8.Character:FindFirstChild("HumanoidRootPart")
            end
            return v1_0
          end

          v151_5 = function(a1_1)
            local v1_1, v1_2
            if not a1_1 then
              return
            end
            v1_1 = a1_1:FindFirstChildWhichIsA("ClickDetector")
            v1_2 = a1_1:FindFirstChildWhichIsA("ProximityPrompt")
            if v1_1 then
              if v143_7 then
                pcall(function()
                  fireclickdetector(v1_1, 0)
                end)
              end
            else
              if v1_2 and v144_6 then
                pcall(function()
                  fireproximityprompt(v1_2)
                end)
              end
            end
          end

          v152_5 = function(a1_1)
            local _cf1
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12
            if not v145_7.Enabled then
              return
            end
            v1_1 = a1_1.part
            v1_2 = a1_1.interactObj
            v1_3 = v150_6()
            if not v1_3 or not v1_1 or not v1_1.Parent then
              return
            end
            v1_4 = v1_3.CFrame
            v1_5 = tick()
            v1_6 = false
            v1_7 = v137_7
            _cf1 = true
            repeat
              if not (v1_7) then _cf1 = false; break end
              v1_7 = v138_5
              if (not v1_7) then _cf1 = false end
            until true
            if not _cf1 then
              v1_7 = v139_6
            end
            v1_8 = v1_4.Position
            v1_8 = (v1_4 - v1_8)
            v1_3.AssemblyLinearVelocity = Vector3.zero
            v1_3.AssemblyAngularVelocity = Vector3.zero
            v1_9 = CFrame.new
            v1_10 = v1_1.Position
            v1_11 = Vector3.new(0, v1_7, 0)
            v1_9 = v1_9((v1_10 + v1_11))
            v1_3.CFrame = (v1_9 * v1_8)
            task.wait(0.15)
            v1_9 = 0
            while true do
              v1_10 = v145_7.Enabled
              if not (v1_10) then break end
              if not (v1_1) then break end
              v1_10 = v1_1.Parent
              if not (v1_10) then break end
              v1_3 = v150_6()
              if not (v1_3) then break end
              v1_10 = tick()
              v1_10 = (v1_10 - v1_5)
              if v140_7 < v1_10 then
                break
              else
                v1_3.AssemblyLinearVelocity = Vector3.zero
                v1_3.AssemblyAngularVelocity = Vector3.zero
                v1_10 = CFrame.new
                v1_11 = v1_1.Position
                v1_12 = Vector3.new(0, v1_7, 0)
                v1_10 = v1_10((v1_11 + v1_12))
                v1_3.CFrame = (v1_10 * v1_8)
                v1_10 = tick()
                v1_10 = (v1_10 - v1_9)
                if v141_5 <= v1_10 then
                  v151_5(v1_2)
                  v1_9 = tick()
                end
                task.wait(0.05)
              end
            end
            if not v1_1 or not v1_1.Parent then
              v1_6 = true
            end
            v1_3 = v150_6()
            if v1_3 and v1_6 then
              v1_3.AssemblyLinearVelocity = Vector3.zero
              v1_3.CFrame = v1_4
            end
          end

          v153_5 = function()
            local v1_0, v1_1, v1_2
            v1_0 = v148_7
            if v1_0 or not v145_7.Enabled then
              return
            end
            v148_7 = true
            while true do
              v1_0 = v145_7.Enabled
              if not (v1_0) then break end
              v1_0 = v146_6
              v1_0 = #v1_0
              if not (0 < v1_0) then break end
              v1_1 = v146_6
              v1_0 = table.remove(v1_1, 1)
              if v1_0.part then
                v1_1 = v147_6
                v1_2 = v1_0.part
                v1_1[v1_2] = nil
              end
              if v1_0.part and v1_0.part.Parent then
                v152_5(v1_0)
              end
              task.wait(0.3)
            end
            v1_1 = v146_6
            table.clear(v1_1)
            v1_1 = v147_6
            table.clear(v1_1)
            v148_7 = false
          end

          v154_4 = function(a1_1)
            local v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8
            if not v145_7.Enabled then
              return
            end
            v1_1 = v146_6
            v1_1 = #v1_1
            if v142_7 <= v1_1 then
              return
            end
            if not pcall(function()
              local v2_0
              v2_0 = a1_1:IsA("MeshPart")
              if not v2_0 then
                v2_0 = a1_1:IsA("SpecialMesh")
              end
              return v2_0
            end) then
              return
            end
            v1_2 = false
            v1_3 = nil
            v1_4 = nil
            if a1_1:IsA("MeshPart") then
              v1_5 = string.find
              v1_6 = tostring(a1_1.MeshId)
              if v1_5(v1_6, v136_9, 1, true) then
                v1_4 = a1_1
                v1_3 = a1_1
                v1_2 = true
              end
            elseif a1_1:IsA("SpecialMesh") then
              v1_5 = string.find
              v1_6 = tostring(a1_1.MeshId)
              if v1_5(v1_6, v136_9, 1, true) and a1_1.Parent and a1_1.Parent:IsA("BasePart") then
                v1_6 = a1_1.Parent
                v1_4 = a1_1.Parent
                v1_3 = v1_6
                v1_2 = true
              end
            end
            if not v1_2 or not v1_3 then
              return
            end
            if v147_6[v1_3] then
              return
            end
            v1_5 = v1_4:FindFirstChildWhichIsA("ClickDetector")
            if not v1_5 then
              v1_5 = v1_4:FindFirstChildWhichIsA("ProximityPrompt")
            end
            if not v1_5 and v1_4.Parent then
              v1_6 = v1_4.Parent:FindFirstChildWhichIsA("ClickDetector")
              if not v1_6 then
                v1_6 = v1_4.Parent:FindFirstChildWhichIsA("ProximityPrompt")
                v1_5 = v1_6
              else
                v1_5 = v1_6
              end
              if v1_5 then
                v1_4 = v1_4.Parent
              end
            end
            if not v1_5 then
              return
            end
            v147_6[v1_3] = true
            v1_6 = v146_6
            v1_7 = v146_6
            v1_7 = #v1_7
            v1_7 = (v1_7 + 1)
            v1_8 = {part = v1_3, interactObj = v1_4}
            v1_6[v1_7] = v1_8
            v1_7 = v153_5
            task.spawn(v1_7)
          end

          v155_6 = function()
            local v1_0, v1_1
            if v149_6 then
              return
            end
            if not v143_7 and not v144_6 then
              warn("[ERROR] Executor does not support auto click functions")
            end
            v1_0 = {}
            v146_6 = v1_0
            v1_1 = v147_6
            table.clear(v1_1)
            v148_7 = false
            v1_0 = v134_8.DescendantAdded
            v149_6 = v1_0:Connect(function(a2_1)
              local v2_2
              if v145_7.Enabled then
                v2_2 = v154_4
                task.defer(v2_2, a2_1)
              end
            end)
            do
              task.spawn(function()
                local v2_0, v2_1, v2_2, v2_3, v2_4
                v2_0 = v134_8:GetDescendants()
                v2_1 = 1
                v2_2 = #v2_0
                v2_3 = 1
                for v2_4 = v2_1, v2_2, v2_3 do
                  if not v145_7.Enabled then
                    break
                  else
                    v154_4(v2_0[v2_4])
                    if (v2_4 % 1500) == 0 then
                      task.wait()
                    end
                  end
                end
              end)
            end
          end

          v156_4 = function()
            local v1_0, v1_1
            if v149_6 then
              v149_6:Disconnect()
              v149_6 = nil
            end
            v1_0 = {}
            v146_6 = v1_0
            v1_1 = v147_6
            table.clear(v1_1)
            v148_7 = false
          end

          v157_5 = function(a1_1)
            local _cf1
            local v1_1, v1_2
            v1_1 = v145_7
            _cf1 = true
            repeat
              if not (a1_1) then _cf1 = false; break end
              v1_2 = true
              if (not v1_2) then _cf1 = false end
            until true
            if not _cf1 then
              v1_2 = false
            end
            v1_1.Enabled = v1_2
            if v145_7.Enabled then
              v155_6()
            else
              v156_4()
            end
          end
          v145_7.SetEnabled = v157_5
          if v145_7.Enabled then
            v155_6()
          end
        end
      end
    end
  end
  do
    local v134_9, v135_9, v136_10, v137_8, v138_6, v139_7, v140_8, v141_6
    v135_9 = {Name = "Settings", Image = "rbxassetid://7734053495"}
    SettingsTab = v79:Tab(v135_9)
    v133_5 = SettingsTab
    v135_9 = {Side = "Left", Name = "Script Settings"}
    settingsSec = v133_5:Section(v135_9)
    v133_5 = settingsSec
    v135_9 = {Text = "Settings"}
    v133_5:Header(v135_9)
    v134_9 = settingsSec
    v133_5 = v134_9.Toggle
    v135_9 = {Name = "Save Settings", Default = v55("SS", true)}
    v136_10 = function(a1_1)
      local v1_1, v1_2, v1_3
      v53.SaveSettings = a1_1
      v56("SS", a1_1)
      v1_1 = warn
      v1_3 = tostring(a1_1)
      v1_2 = "[Army RP] Save Settings = " .. v1_3
      v1_1(v1_2)
    end
    v135_9.Callback = v136_10
    v133_5(v134_9, v135_9, "SS")
    v134_9 = settingsSec
    v133_5 = v134_9.Toggle
    v135_9 = {Name = "Auto Execute", Default = v55("AE", true)}
    v136_10 = function(a1_1)
      local v1_1, v1_2, v1_3
      v53.AutoExecute = a1_1
      v56("AE", a1_1)
      if a1_1 then
        v61()
      elseif getgenv then
        v1_1 = getgenv()
        v1_1.RAILHUB_AUTOEXEC = nil
      end
      v1_1 = warn
      v1_3 = tostring(a1_1)
      v1_2 = "[Army RP] Auto Execute = " .. v1_3
      v1_1(v1_2)
    end
    v135_9.Callback = v136_10
    v133_5(v134_9, v135_9, "AE")
    v134_9 = settingsSec
    v133_5 = v134_9.Toggle
    v135_9 = {Name = "Anti-AFK", Default = v55("AA", true)}
    v136_10 = function(a1_1)
      local v1_1, v1_2, v1_3
      v53.AntiAfk = a1_1
      v56("AA", a1_1)
      if a1_1 then
        v59()
      else
        v60()
      end
      v1_1 = warn
      v1_3 = tostring(a1_1)
      v1_2 = "[Army RP] Anti-AFK = " .. v1_3
      v1_1(v1_2)
    end
    v135_9.Callback = v136_10
    v133_5(v134_9, v135_9, "AA")
    v134_9 = settingsSec
    v133_5 = v134_9.Slider
    v135_9 = {Name = "Menu Scale"}
    v136_10 = tonumber
    v137_8 = string.format
    v135_9.Default = v136_10(v137_8("%.1f", v55("MenuScale", 1)))
    v135_9.Minimum = 0.5
    v135_9.Maximum = 1
    v135_9.Precision = 1
    v135_9.Prefix = "x"
    v135_9.DisplayMethod = "Value"
    v136_10 = function(a1_1)
      local v1_1
      v1_1 = tonumber(string.format("%.1f", a1_1))
      v56("MenuScale", v1_1)
      if v51 then
        v51:SetScale(v1_1)
      end
    end
    v135_9.Callback = v136_10
    v133_5(v134_9, v135_9, "MenuScale")
    v133_5 = SettingsTab
    v135_9 = {Side = "Right", Name = "Server"}
    reconnectSec = v133_5:Section(v135_9)
    v133_5 = reconnectSec
    v135_9 = {Text = "Server"}
    v133_5:Header(v135_9)
    v133_5 = v55("AutoRejoin", false)
    v134_9 = function()
      if v133_5 then
        pcall(function()
          local v2_0, v2_2
          v2_0 = game:GetService("TeleportService")
          v2_2 = game.PlaceId
          v2_0:Teleport(v2_2)
        end)
      end
    end
    v135_9 = game:GetService("GuiService").ErrorMessageChanged
    v135_9:Connect(v134_9)
    v135_9 = gethui
    if v135_9 then
      v135_9 = gethui()
      if not v135_9 then
        _cf = true
      else
        _cf = false
      end
    else
      _cf = true
    end
    if _cf then
      v135_9 = game:GetService("CoreGui")
    end
    v136_10 = v135_9:FindFirstChild("RobloxPromptGui")
    if v136_10 then
      do
        v136_10.DescendantAdded:Connect(function(a1_1)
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
              v134_9()
            end
          end
        end)
      end
    end
    v138_6 = reconnectSec
    v137_8 = v138_6.Toggle
    v139_7 = {Name = "Auto Rejoin (Kick/Error)", Default = v133_5}
    v140_8 = function(a1_1)
      v133_5 = a1_1
      v56("AutoRejoin", a1_1)
    end
    v139_7.Callback = v140_8
    v137_8(v138_6, v139_7, "AutoRejoin")
    v137_8 = reconnectSec
    v139_7 = {Name = "Reconnect"}
    v140_8 = function()
      local v1_0, v1_1, v1_3
      v52("Settings", "Reconnecting to current server...")
      task.wait(0.5)
      v1_0 = game.JobId
      if v1_0 then
        if v1_0 ~= "" then
          v1_1 = game:GetService("TeleportService")
          v1_3 = game.PlaceId
          v1_1:TeleportToPlaceInstance(v1_3, v1_0, v96)
        end
      else
        v52("Settings", "Could not get server ID, rejoining...")
        v1_1 = game:GetService("TeleportService")
        v1_3 = game.PlaceId
        v1_1:Teleport(v1_3, v96)
      end
    end
    v139_7.Callback = v140_8
    v137_8:Button(v139_7)
    v137_8 = function()
      local v1_0, v1_1, v1_2, v1_3, v1_4, v1_5, v1_6, v1_7, v1_8, v1_9, v1_10, v1_11, v1_12, v1_13
      local v1_14, v1_15
      v1_0 = game.JobId
      v1_1 = game:GetService("TeleportService")
      v1_2 = game:GetService("HttpService")
      v1_3 = game.PlaceId
      v1_4, v1_5 = pcall(function()
        local _cf2
        local v2_0, v2_1, v2_2, v2_3, v2_4, v2_5
        v2_0 = syn
        _cf2 = true
        repeat
          if not (v2_0) then _cf2 = false; break end
          v2_0 = syn.request
          if (not v2_0) then _cf2 = false end
        until true
        if not _cf2 then
          v2_0 = request
          if not v2_0 then
            v2_0 = http_request
          end
        end
        v2_1 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100", v1_3)
        if v2_0 then
          v2_2 = v2_0
          v2_3 = {Url = v2_1, Method = "GET"}
          v2_2 = v2_2(v2_3)
          v2_3 = v1_2
          v2_5 = v2_2.Body
          return v2_3:JSONDecode(v2_5)
        else
          v2_2 = v1_2
          v2_4 = game
          return v2_2:JSONDecode(v2_4:HttpGet(v2_1))
        end
      end)
      if v1_4 and v1_5 and v1_5.data then
        v1_6, v1_7, v1_8 = v0(ipairs(v1_5.data))
        for v1_9, v1_10 in v1_6, v1_7, v1_8 do
          if v1_10.id ~= v1_0 and v1_10.playing and v1_10.maxPlayers then
            v1_11 = v1_10.playing
            v1_12 = v1_10.maxPlayers
            if v1_11 < v1_12 then
              v1_13 = v1_3
              v1_14 = v1_10.id
              v1_15 = game:GetService("Players").LocalPlayer
              v1_1:TeleportToPlaceInstance(v1_13, v1_14, v1_15)
              return
            end
          end
        end
      end
      v1_8 = v1_3
      v1_9 = game:GetService("Players").LocalPlayer
      v1_1:Teleport(v1_8, v1_9)
    end
    v138_6 = reconnectSec
    v140_8 = {Name = "Server Hop"}
    v141_6 = function()
      v137_8()
    end
    v140_8.Callback = v141_6
    v138_6:Button(v140_8)
    v52("Army RP Script", "Script loaded successfully!")
    warn("[Army RP] Script execution completed.")
    v138_6 = shared
    v138_6.AntiWallshot = shared.AntiWallshot
    return
  end
end
