local ok, result = pcall(function()
	local index = {
		Renders = {},
		RenderMetadata = {},
		Connections = {},
		Keybinds = {},
		Folder = "LCKHub",
		Assets = "assets",
		Configs = "configs",
	}

	local tbl = {}
	local index2 = {}
	local index3 = {}
	index.__index = index
	index2.__index = index2
	index3.__index = index3
	local TweenService = game:GetService("TweenService")
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	local CoreGui = game:GetService("CoreGui")

	pcall(function()
		local localPlayer = game:GetService("Players").LocalPlayer
		if not localPlayer then
			return
		end
		local genv = type(getgenv) == "function" and getgenv() or _G
		local mellstroyAntiIdleConnection = genv.__MellstroyAntiIdleConnection

		if typeof(mellstroyAntiIdleConnection) == "RBXScriptConnection" then
			pcall(function()
				mellstroyAntiIdleConnection:Disconnect()
			end)
		end

		if type(getconnections) == "function" then
			pcall(function()
				for _, v in ipairs(getconnections(localPlayer.Idled)) do
					pcall(function()
						v:Disable()
					end)

					pcall(function()
						v:Disconnect()
					end)
				end
			end)
		end

		local VirtualUser = game:GetService("VirtualUser")

		genv.__MellstroyAntiIdleConnection = localPlayer.Idled:Connect(function()
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.zero)
			end)
		end)

		genv.__MellstroyAntiIdleEnabled = true
	end)

	local executorName = "desconhecido"

	pcall(function()
		local flag = type(identifyexecutor) == "function" and identifyexecutor or type(getexecutorname) == "function" and getexecutorname

		if flag then
			local v = flag()

			if type(v) == "string" and v ~= "" then
				executorName = v
			end
		end
	end)

	local isDeltaExecutor = string.find(string.lower(executorName), "delta", 1, true) ~= nil

	pcall(function()
		if getgenv().__MellstroyForceDeltaMobile == true then
			isDeltaExecutor = true
			executorName = "Delta (layout test)"
		end
	end)

	index.ExecutorName = executorName
	index.IsDeltaExecutor = isDeltaExecutor
	index.DiscordInviteCode = "MP5RPvAJC7"
	index.DiscordInviteURL = "https://discord.gg/" .. index.DiscordInviteCode

	local function fn()
		local discordInviteURL = index.DiscordInviteURL
		local flag = type(setclipboard) == "function" and setclipboard or type(toclipboard) == "function" and toclipboard

		if type(flag) == "function" then
			if pcall(flag, discordInviteURL) then
				warn("[LCK Hub] Discord invite copied: " .. discordInviteURL)
			end
		end

		local genv = type(getgenv) == "function" and getgenv() or nil

		if type(genv) == "table" then
			if genv.__MellstroyDiscordInviteAttempted then
				return
			end
			genv.__MellstroyDiscordInviteAttempted = true
		end

		local request_ = type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and type(syn.request) == "function" and syn.request or type(http) == "table" and type(http.request) == "function" and http.request or type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request or type(krnl) == "table" and type(krnl.request) == "function" and krnl.request
		local flag2 = false

		if type(request_) == "function" then
			pcall(function()
				local HttpService = game:GetService("HttpService")
				local json = HttpService:JSONEncode({ cmd = "INVITE_BROWSER", args = { code = index.DiscordInviteCode }, nonce = HttpService:GenerateGUID(false) })

				for i = 6463, 6472 do
					local ok, result = pcall(function()
						local v = request_({
							Url = "http://127.0.0.1:" .. i .. "/rpc?v=1",
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
							Body = json,
						})

						local flag3 = type(v) == "table"

						if flag3 then
							flag3 = tonumber(v.StatusCode or v.Status or v.status_code)
						end

						return flag3
					end)

					if ok and result and result >= 200 and result < 300 then
						flag2 = true
						break
					end
				end
			end)
		end
	end

	pcall(function()
		task.spawn(function()
			pcall(fn)
		end)
	end)

	index.FontFace = Font.fromEnum(Enum.Font.SourceSans)
	index.FontFaceBold = Font.fromEnum(Enum.Font.SourceSansBold)

	pcall(function()
		if type(isfile) ~= "function" or type(writefile) ~= "function" then
			return
		end
		local str = index.Folder .. "/fonts"

		if type(makefolder) == "function" then
			pcall(makefolder, index.Folder)
			pcall(makefolder, str)
		end

		local HttpService = game:GetService("HttpService")
		local str2 = "https://raw.githubusercontent.com/idanoob64/mm2/main/fonts/"

		local function fn2(arg, arg2)
			if type(arg2) ~= "string" then
				return false
			end

			if string.sub(arg, -4) == ".ttf" then
				local str3 = string.sub(arg2, 1, 4)
				return #arg2 >= 1000 and (str3 == string.char(0, 1, 0, 0) or str3 == "OTTO" or str3 == "ttcf")
			end

			local ok, result = pcall(function()
				return HttpService:JSONDecode(arg2)
			end)

			return ok and type(result) == "table" and type(result.name) == "string" and result.name ~= "" and type(result.faces) == "table" and #result.faces > 0
		end

		for _, v in ipairs({
			"Verdana.ttf",
			"Verdana-Bold.ttf",
			"Verdana.font.json",
			"TahomaXP.ttf",
			"TahomaXP.font.json",
			"ProggyTiny.ttf",
			"ProggyTiny.font.json",
		}) do
			pcall(function()
				local str3 = str .. "/" .. v
				if isfile(str3) then
					return
				end
				local response = game:HttpGet(str2 .. v)

				if fn2(v, response) then
					writefile(str3, response)
				end
			end)
		end
	end)

	local function fn2(arg, arg2)
		local v = getcustomasset or getsynasset
		local str = index.Folder .. "/fonts/" .. arg
		if type(isfile) ~= "function" or type(writefile) ~= "function" or type(v) ~= "function" or not isfile(str) then
			return nil
		end
		local ok, result = pcall(v, str)
		if not ok then
			return nil
		end
		local str2 = str .. ".font.json"

		local json = game:GetService("HttpService"):JSONEncode({
			name = "Juju " .. arg,
			faces = { { name = "Regular", weight = arg2, style = "normal", assetId = result } },
		})

		if not pcall(writefile, str2, json) then
			return nil
		end
		local ok2, result2 = pcall(v, str2)
		if not ok2 then
			return nil
		end
		local ok3, result3 = pcall(Font.new, result2, arg2 == 700 and Enum.FontWeight.Bold or Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		return ok3 and result3 or nil
	end

	index.FontFace = fn2("Menu-Semibold.ttf", 600) or index.FontFace
	index.FontFaceBold = fn2("Menu-Bold.ttf", 700) or index.FontFaceBold

	tbl.RenderObject = function(arg, arg2, arg3, arg4)
		local instance = Instance.new(arg2)
		local flag = arg3 and typeof(arg3) == "table" and arg3.PreserveTextStyle == true

		if arg3 and typeof(arg3) == "table" then
			for k, v in pairs(arg3) do
				if k ~= "RenderTime" and k ~= "PreserveTextStyle" then
					instance[k] = v
				end
			end
		end

		if not flag and index.FontFace and (instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox")) then
			instance.FontFace = instance.RichText and type(instance.Text) == "string" and string.find(instance.Text, "<b>", 1, true) ~= nil and index.FontFaceBold or index.FontFace
			instance.TextSize = 13
		end

		local tbl2 = {}

		if instance:IsA("GuiObject") then
			tbl2.BackgroundTransparency = instance.BackgroundTransparency
		end

		if instance:IsA("ImageLabel") or instance:IsA("ImageButton") then
			tbl2.ImageTransparency = instance.ImageTransparency
		end

		if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
			tbl2.TextTransparency = instance.TextTransparency
			tbl2.TextStrokeTransparency = instance.TextStrokeTransparency
		end

		if instance:IsA("ScrollingFrame") then
			tbl2.ScrollBarImageTransparency = instance.ScrollBarImageTransparency
		end

		if instance:IsA("UIStroke") then
			tbl2.Transparency = instance.Transparency
		end

		index.RenderMetadata[instance] = {
			Hidden = arg4 == true,
			OpenProperties = next(tbl2) and tbl2 or nil,
			RenderTime = arg3 and tonumber(arg3.RenderTime) or nil,
		}

		instance.Destroying:Once(function()
			index.RenderMetadata[instance] = nil
		end)

		return instance
	end

	tbl.CreateConnection = function(arg, arg2, arg3)
		local connection = arg2:Connect(arg3)
		index.Connections[#index.Connections + 1] = connection
		return connection
	end

	tbl.MouseLocation = function(arg, arg2)
		if arg2 then
			return Vector2.new(arg2.Position.X, arg2.Position.Y)
		end
		local mouseLocation = UserInputService:GetMouseLocation()
		local guiInset = GuiService:GetGuiInset()
		return Vector2.new(mouseLocation.X - guiInset.X, mouseLocation.Y - guiInset.Y)
	end

	tbl.IsPointInGui = function(arg, arg2, arg3)
		if not arg2 or not arg2.Parent then
			return false
		end
		local absolutePosition = arg2.AbsolutePosition
		local absoluteSize = arg2.AbsoluteSize
		return arg3.X >= absolutePosition.X and arg3.X <= absolutePosition.X + absoluteSize.X and arg3.Y >= absolutePosition.Y and arg3.Y <= absolutePosition.Y + absoluteSize.Y
	end

	tbl.Serialise = function(arg, arg2)
		local str = ""

		for _, v in pairs(arg2) do
			str ..= v .. ", "
		end

		return str:sub(0, #str - 2)
	end

	tbl.Sort = function(arg, arg2, arg3)
		local tbl2 = {}

		for k, v in pairs(arg3) do
			if table.find(arg2, k) then
				tbl2[#tbl2 + 1] = v
			end
		end

		return tbl2
	end

	index.CreateWindow = function()
		local tbl2 = {
			Pages = {},
			CleanupCallbacks = {},
			Keybinds = {},
			KeybindConfig = {},
			ConfigControls = {},
			ConfigControlCounts = {},
			MobileBindings = {},
			KeybindListEnabled = true,
			WatermarkEnabled = true,
			Accent = Color3.fromRGB(145, 200, 64),
			OverlayAccent = Color3.fromRGB(100, 120, 255),
			OverlayFontFace = Font.fromEnum(Enum.Font.Arial),
			IsMobile = isDeltaExecutor,
			Enabled = true,
			Key = Enum.KeyCode.Insert,
			UnloadKey = Enum.KeyCode.End,
		}

		local v = getcustomasset or getsynasset
		local str = index.Folder .. "/fonts/Verdana.ttf"
		local str2 = index.Folder .. "/fonts/Verdana.font.json"

		if type(isfile) == "function" and type(writefile) == "function" and type(v) == "function" and isfile(str) then
			local ok, result = pcall(v, str)

			if ok then
				local json = game:GetService("HttpService"):JSONEncode({
					name = "Verdana",
					faces = { { name = "Regular", weight = 400, style = "normal", assetId = result } },
				})

				if pcall(writefile, str2, json) then
					local ok2, result2 = pcall(v, str2)

					if ok2 then
						local ok3, overlayFontFace = pcall(Font.new, result2, Enum.FontWeight.Regular, Enum.FontStyle.Normal)

						if ok3 then
							tbl2.OverlayFontFace = overlayFontFace
						end
					end
				end
			end
		end

		local ScreenGui = tbl:RenderObject("ScreenGui", {
			DisplayOrder = 9999,
			Enabled = true,
			IgnoreGuiInset = true,
			Parent = CoreGui,
			ResetOnSpawn = false,
			ZIndexBehavior = "Global",
		})

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = ScreenGui,
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.fromScale(1, 1),
		}, true)

		local obj = setmetatable({}, { __mode = "k" })
		local str3 = index.Folder .. "/" .. index.Configs .. "/keybinds.json"
		local tbl3 = { "Always", "Hold", "Toggle", "Off Hold" }
		local tbl4 = { Always = "always", Hold = "holding", Toggle = "toggled", ["Off Hold"] = "off hold" }

		local tbl5 = {
			MouseButton1 = "M1",
			MouseButton2 = "M2",
			MouseButton3 = "M3",
			LeftAlt = "LALT",
			RightAlt = "RALT",
			LeftControl = "LCTRL",
			RightControl = "RCTRL",
			LeftShift = "LSHIFT",
			RightShift = "RSHIFT",
			CapsLock = "CAPS",
			Backspace = "BACK",
			Delete = "DEL",
			Insert = "INS",
			PageUp = "PGUP",
			PageDown = "PGDN",
		}

		local CanvasGroup = tbl:RenderObject("CanvasGroup", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			GroupTransparency = 1,
			Parent = ScreenGui,
			Position = UDim2.fromOffset(18, 300),
			Size = UDim2.fromOffset(165, 22),
			Visible = false,
			ZIndex = 80,
		})

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
			FontFace = tbl2.OverlayFontFace,
			Parent = CanvasGroup,
			Position = UDim2.fromOffset(0, 2),
			PreserveTextStyle = true,
			Size = UDim2.new(1, 0, 0, 20),
			Text = "atalhos",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 13,
			TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
			TextStrokeTransparency = 1,
			TextTransparency = 1,
			ZIndex = 82,
		})

		tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = tbl2.OverlayFontFace,
			Parent = TextButton,
			Position = UDim2.fromOffset(1, 1),
			PreserveTextStyle = true,
			Size = UDim2.fromScale(1, 1),
			Text = "atalhos",
			TextColor3 = Color3.fromRGB(0, 0, 0),
			TextSize = 13,
			TextStrokeTransparency = 1,
			ZIndex = 83,
		})

		tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = tbl2.OverlayFontFace,
			Parent = TextButton,
			PreserveTextStyle = true,
			Size = UDim2.fromScale(1, 1),
			Text = "atalhos",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 13,
			TextStrokeTransparency = 1,
			ZIndex = 84,
		})

		tbl:RenderObject("Frame", {
			BackgroundColor3 = tbl2.OverlayAccent,
			BorderSizePixel = 0,
			Parent = CanvasGroup,
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.new(1, 0, 0, 2),
			ZIndex = 85,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = CanvasGroup,
			Position = UDim2.fromOffset(0, 25),
			Size = UDim2.new(1, 0, 0, 0),
			ZIndex = 81,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = ScreenGui,
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.fromScale(1, 1),
			Visible = tbl2.IsMobile,
			ZIndex = 200,
		}, true)

		tbl:RenderObject("UIListLayout", {
			Parent = Frame2,
			FillDirection = "Vertical",
			HorizontalAlignment = "Center",
			Padding = UDim.new(0, 0),
			SortOrder = "LayoutOrder",
		})

		local v2 = tbl
		local renderObject = v2.RenderObject

		local frame = renderObject(v2, "Frame", {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
			Parent = ScreenGui,
			Position = tbl2.IsMobile and UDim2.new(1, -6, 0, 7) or UDim2.new(1, -8, 0, 10),
			Size = UDim2.fromOffset(tbl2.IsMobile and 180 or 280, 18),
			Visible = tbl2.WatermarkEnabled,
			ZIndex = 90,
		})

		tbl:RenderObject("Frame", {
			BackgroundColor3 = tbl2.OverlayAccent,
			BorderSizePixel = 0,
			Parent = frame,
			Position = UDim2.fromOffset(0, -2),
			Size = UDim2.new(1, 0, 0, 2),
			ZIndex = 93,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = tbl2.OverlayFontFace,
			Parent = frame,
			Position = UDim2.fromOffset(1, 1),
			PreserveTextStyle = true,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "LCK Hub",
			TextColor3 = Color3.fromRGB(0, 0, 0),
			TextSize = tbl2.IsMobile and 10 or 12,
			TextStrokeTransparency = 1,
			TextXAlignment = "Center",
			ZIndex = 91,
		})

		local TextLabel2 = tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = tbl2.OverlayFontFace,
			Parent = frame,
			Position = UDim2.fromOffset(0, 0),
			PreserveTextStyle = true,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "LCK Hub",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = tbl2.IsMobile and 10 or 12,
			TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
			TextStrokeTransparency = 1,
			TextXAlignment = "Center",
			ZIndex = 92,
		})

		tbl2.Watermark = frame
		tbl2.WatermarkText = TextLabel2
		tbl2.WatermarkTextShadow = TextLabel
		tbl2.KeybindList = CanvasGroup

		local function fn3()
			if type(isfile) ~= "function" or type(readfile) ~= "function" then
				return
			end
			local ok, result = pcall(isfile, str3)
			if not ok or not result then
				return
			end

			local ok2, keybindConfig = pcall(function()
				return game:GetService("HttpService"):JSONDecode(readfile(str3))
			end)

			if ok2 and type(keybindConfig) == "table" then
				tbl2.KeybindConfig = keybindConfig
				local listPosition = keybindConfig.__listPosition

				if type(listPosition) == "table" and type(listPosition.X) == "number" and type(listPosition.Y) == "number" then
					CanvasGroup.Position = UDim2.fromOffset(listPosition.X, listPosition.Y)
				end
			end
		end

		local n = 0

		local function fn4()
			n += 1
			local v3 = n
			local folder = index.Folder
			local str4 = folder .. "/" .. index.Configs

			task.delay(0.15, function()
				if v3 ~= n or type(writefile) ~= "function" then
					return
				end

				pcall(function()
					if type(makefolder) == "function" then
						pcall(makefolder, folder)
						pcall(makefolder, str4)
					end

					writefile(str3, game:GetService("HttpService"):JSONEncode(tbl2.KeybindConfig))
				end)
			end)
		end

		fn3()

		local function fn5(arg)
			if arg.UserInputType == Enum.UserInputType.MouseButton1 or arg.UserInputType == Enum.UserInputType.MouseButton2 or arg.UserInputType == Enum.UserInputType.MouseButton3 then
				return arg.UserInputType
			end

			if arg.KeyCode and arg.KeyCode ~= Enum.KeyCode.Unknown then
				return arg.KeyCode
			end
			return nil
		end

		local n2 = 0

		local function fn6(arg)
			local visible = not tbl2.IsMobile and arg == true
			CanvasGroup.GroupTransparency = 0
			CanvasGroup.Visible = visible

			if not visible and n2 == 0 then
				for _, keybind in ipairs(tbl2.Keybinds) do
					keybind.Row.Visible = false
				end

				Frame2.Size = UDim2.new(1, 0, 0, 0)
				CanvasGroup.Size = UDim2.fromOffset(165, 25)
			end
		end

		local function fn7()
			local tbl6 = {}

			for _, keybind in ipairs(tbl2.Keybinds) do
				local active = (keybind.Owner == nil or keybind.Owner.State == true) and keybind.Active
				keybind.RowName.TextColor3 = Color3.fromRGB(255, 255, 255)
				keybind.RowMode.TextColor3 = Color3.fromRGB(255, 255, 255)

				if active then
					tbl6[#tbl6 + 1] = keybind
				end
			end

			local n3 = #tbl6
			n2 = n3

			if n3 > 0 then
				local tbl7 = {}

				for i, v3 in ipairs(tbl6) do
					tbl7[v3] = true
					v3.Row.LayoutOrder = i
					v3.Row.Visible = true
				end

				for _, keybind in ipairs(tbl2.Keybinds) do
					if not tbl7[keybind] then
						keybind.Row.Visible = false
					end
				end

				Frame2.Size = UDim2.new(1, 0, 0, n3 * 17)
				CanvasGroup.Size = UDim2.fromOffset(165, 25 + n3 * 17)
			end

			fn6(tbl2.KeybindListEnabled and n3 > 0)
		end

		tbl2.SetKeybindListVisible = function(arg, arg2)
			tbl2.KeybindListEnabled = arg2 == true
			fn7()
		end

		tbl2.SetWatermarkVisible = function(arg, arg2)
			tbl2.WatermarkEnabled = arg2 == true
			frame.Visible = tbl2.WatermarkEnabled
		end

		tbl2.WatermarkNextUpdate = 0

		tbl:CreateConnection(game:GetService("RunService").Heartbeat, function()
			local watermarkNextUpdate = tbl2.WatermarkNextUpdate
			if os.clock() < watermarkNextUpdate then
				return
			end
			tbl2.WatermarkNextUpdate = os.clock() + 0.25
			local localPlayer = game:GetService("Players").LocalPlayer
			local n3 = 0

			if localPlayer then
				local ok, result = pcall(localPlayer.GetNetworkPing, localPlayer)

				if ok and type(result) == "number" then
					n3 = math.max(math.floor(result * 1000 + 0.5), 0)
				end
			end

			local text = "LCK Hub | " .. (localPlayer and localPlayer.Name or "desconhecido") .. " | " .. n3 .. "ms | " .. os.date("%H:%M")
			TextLabel2.Text = text
			TextLabel.Text = text

			task.defer(function()
				if frame.Parent and TextLabel2.Parent then
					frame.Size = UDim2.fromOffset(math.max(math.ceil(TextLabel2.TextBounds.X) + (tbl2.IsMobile and 14 or 30), tbl2.IsMobile and 180 or 280), 18)
				end
			end)
		end)

		local fn8 = nil

		fn8 = function(arg)
			local kind = typeof(arg)
			if kind == "Color3" then
				return { __type = "Color3", R = arg.R, G = arg.G, B = arg.B }
			end

			if kind == "table" then
				local tbl6 = {}

				for k, v3 in pairs(arg) do
					if type(k) == "string" or type(k) == "number" then
						tbl6[k] = fn8(v3)
					end
				end

				return tbl6
			end

			if kind == "boolean" or kind == "number" or kind == "string" then
				return arg
			end
			return nil
		end

		local fn9 = nil

		fn9 = function(arg)
			if type(arg) ~= "table" then
				return arg
			end

			if arg.__type == "Color3" then
				return Color3.new(math.clamp(tonumber(arg.R) or 0, 0, 1), math.clamp(tonumber(arg.G) or 0, 0, 1), math.clamp(tonumber(arg.B) or 0, 0, 1))
			end
			local tbl6 = {}

			for k, v3 in pairs(arg) do
				tbl6[k] = fn9(v3)
			end

			return tbl6
		end

		tbl2.RegisterConfigControl = function(arg, arg2, arg3, configKind)
			if not arg2 or arg3.Configurable == false or arg3.configurable == false then
				return arg2
			end
			local image = arg2.Page and arg2.Page.Image or "page"
			local name = arg2.Section and arg2.Section.Name or "section"
			local configId = arg3.ConfigId or arg3.configId or tostring(image) .. "|" .. tostring(name) .. "|" .. tostring(arg2.Name) .. "|" .. tostring(configKind)
			local n3 = (tbl2.ConfigControlCounts[configId] or 0) + 1
			tbl2.ConfigControlCounts[configId] = n3
			local configId2 = n3 == 1 and configId or configId .. "#" .. n3
			arg2.ConfigId = configId2
			arg2.ConfigKind = configKind
			tbl2.ConfigControls[configId2] = arg2
			return arg2
		end

		tbl2.GetConfigData = function()
			local tbl6 = {}

			for k, configControl in pairs(tbl2.ConfigControls) do
				if type(configControl.Get) == "function" then
					local ok, result = pcall(configControl.Get, configControl)

					if ok then
						tbl6[k] = fn8(result)
					end
				end
			end

			return { Version = 1, Controls = tbl6 }
		end

		tbl2.LoadConfigData = function(arg, arg2)
			local controls = type(arg2) == "table" and arg2.Controls
			if type(controls) ~= "table" then
				return false
			end

			for k, control in pairs(controls) do
				local v3 = tbl2.ConfigControls[k]

				if v3 and type(v3.Set) == "function" then
					pcall(v3.Set, v3, fn9(control))
				end
			end

			return true
		end

		tbl2.CloseKeybindPopup = function()
			if tbl2.KeybindPopup and tbl2.KeybindPopup.Frame then
				tbl2.KeybindPopup.Frame:Destroy()
			end

			tbl2.KeybindPopup = nil
		end

		tbl2.CreateKeybind = function(arg, arg2)
			local tbl6 = arg2 or {}
			local listeningBind = {}
			listeningBind.Id = tostring(tbl6.Id or tbl6.Name or #tbl2.Keybinds + 1)
			listeningBind.Name = tostring(tbl6.Name or "Keybind")
			listeningBind.Mode = "Toggle"
			listeningBind.Key = nil
			listeningBind.Active = false
			listeningBind.Toggled = tbl6.InitialToggled == true
			listeningBind.Owner = tbl6.Owner
			listeningBind.Listening = false
			listeningBind.MobileMode = tbl2.IsMobile and "Toggle" or nil

			listeningBind.Callback = tbl6.Callback or function()
			end

			local v3 = tbl2.KeybindConfig[listeningBind.Id]
			local mode = type(v3) == "table" and v3.Mode or nil
			local mode2 = tbl6.Mode or "Toggle"
			listeningBind.DesktopMode = table.find(tbl3, mode) and mode or table.find(tbl3, mode2) and mode2 or "Toggle"
			listeningBind.Mode = tbl2.IsMobile and "Toggle" or listeningBind.DesktopMode
			local v4 = tbl
			local renderObject2 = v4.RenderObject

			local textButton = renderObject2(v4, "TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				AutomaticSize = "X",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = tbl6.Parent,
				Position = tbl6.Position or UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(0, 18),
				Text = "[-]",
				TextColor3 = Color3.fromRGB(117, 117, 117),
				TextSize = 13,
				TextStrokeTransparency = 0,
				ZIndex = 9,
			})

			local Frame4 = tbl:RenderObject("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame2,
				Size = UDim2.new(1, -6, 0, 17),
				Visible = false,
				ZIndex = 82,
			})

			local TextLabel3 = tbl:RenderObject("TextLabel", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = tbl2.OverlayFontFace,
				Parent = Frame4,
				Position = UDim2.fromOffset(5, 1),
				PreserveTextStyle = true,
				Size = UDim2.new(0.62, -4, 1, 0),
				Text = listeningBind.Name,
				TextColor3 = Color3.fromRGB(0, 0, 0),
				TextSize = 13,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left",
				TextTruncate = "AtEnd",
				ZIndex = 83,
			})

			local TextLabel4 = tbl:RenderObject("TextLabel", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = tbl2.OverlayFontFace,
				Parent = Frame4,
				Position = UDim2.fromOffset(4, 0),
				PreserveTextStyle = true,
				Size = UDim2.new(0.62, -4, 1, 0),
				Text = listeningBind.Name,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 13,
				TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
				TextStrokeTransparency = 1,
				TextXAlignment = "Left",
				TextTruncate = "AtEnd",
				ZIndex = 84,
			})

			local TextLabel5 = tbl:RenderObject("TextLabel", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = tbl2.OverlayFontFace,
				Parent = Frame4,
				Position = UDim2.new(0.62, 1, 0, 1),
				PreserveTextStyle = true,
				Size = UDim2.new(0.38, -4, 1, 0),
				Text = "[ativado]",
				TextColor3 = Color3.fromRGB(0, 0, 0),
				TextSize = 13,
				TextStrokeTransparency = 1,
				TextXAlignment = "Right",
				ZIndex = 83,
			})

			local TextLabel6 = tbl:RenderObject("TextLabel", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = tbl2.OverlayFontFace,
				Parent = Frame4,
				Position = UDim2.new(0.62, 0, 0, 0),
				PreserveTextStyle = true,
				Size = UDim2.new(0.38, -4, 1, 0),
				Text = "[ativado]",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 13,
				TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
				TextStrokeTransparency = 1,
				TextXAlignment = "Right",
				ZIndex = 84,
			})

			listeningBind.Button = textButton
			listeningBind.Row = Frame4
			listeningBind.RowName = TextLabel4
			listeningBind.RowNameShadow = TextLabel3
			listeningBind.RowMode = TextLabel6
			listeningBind.RowModeShadow = TextLabel5
			listeningBind.MobileVisible = tbl2.IsMobile and type(v3) == "table" and v3.Mobile == true or false

			if tbl2.IsMobile then
				local n3 = #tbl2.MobileBindings + 1
				local num = type(v3) == "table" and tonumber(v3.MobileX) or nil
				local num2 = type(v3) == "table" and tonumber(v3.MobileY) or nil
				local n4 = 0.02 + (n3 - 1) % 2 * 0.19
				local n5 = 0.9 - math.floor((n3 - 1) / 2) * 0.07
				listeningBind.MobileX = math.clamp(num or n4, 0, 0.92)
				listeningBind.MobileY = math.clamp(num2 or n5, 0.08, 0.92)
				local mobileHudFactor = tbl2.MobileHudFactor or 1
				local floor = math.floor

				local TextButton2 = tbl:RenderObject("TextButton", {
					AnchorPoint = Vector2.new(0, 0),
					AutoButtonColor = false,
					BackgroundColor3 = Color3.fromRGB(17, 17, 17),
					BackgroundTransparency = 0.08,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					FontFace = tbl2.OverlayFontFace,
					Parent = Frame3,
					Position = UDim2.fromScale(listeningBind.MobileX, listeningBind.MobileY),
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(math.floor(114 * mobileHudFactor), floor(30 * mobileHudFactor)),
					Text = "",
					TextColor3 = Color3.fromRGB(225, 225, 225),
					TextSize = math.max(10, math.floor(12 * mobileHudFactor)),
					TextStrokeTransparency = 1,
					Visible = listeningBind.MobileVisible,
					ZIndex = 205,
				}, true)

				local TextLabel7 = tbl:RenderObject("TextLabel", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.OverlayFontFace,
					Parent = TextButton2,
					Position = UDim2.fromOffset(6, 0),
					PreserveTextStyle = true,
					Size = UDim2.new(1, -50, 1, 0),
					Text = listeningBind.Name,
					TextColor3 = Color3.fromRGB(225, 225, 225),
					TextSize = math.max(10, math.floor(12 * mobileHudFactor)),
					TextStrokeTransparency = 1,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 208,
				}, true)

				local Frame5 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(77, 77, 77),
					BorderSizePixel = 0,
					Parent = TextButton2,
					Position = UDim2.fromOffset(0, 0),
					Size = UDim2.new(1, 0, 0, 2),
					ZIndex = 207,
				}, true)

				local v5 = tbl
				local renderObject3 = v5.RenderObject
				local tbl7 = {}
				local colorSequence = ColorSequence.new
				local tbl8 = {}
				local v6 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70))
				local v7 = ColorSequenceKeypoint.new(0.33, Color3.fromRGB(145, 200, 64))
				local v8 = ColorSequenceKeypoint.new(0.66, Color3.fromRGB(75, 130, 255))
				tbl8[1] = v6
				tbl8[2] = v7
				tbl8[3] = v8

				do
					local values = table.pack(ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 80, 255)))
					table.move(values, 1, values.n, 4, tbl8)
				end

				tbl7.Color = colorSequence(tbl8)
				tbl7.Parent = Frame5
				renderObject3(v5, "UIGradient", tbl7, true)

				local Frame6 = tbl:RenderObject("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = Color3.fromRGB(77, 77, 77),
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 1,
					Parent = TextButton2,
					Position = UDim2.new(1, -7, 0.5, 1),
					Size = UDim2.fromOffset(6, 6),
					ZIndex = 207,
				}, true)

				local TextLabel8 = tbl:RenderObject("TextLabel", {
					AnchorPoint = Vector2.new(1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.OverlayFontFace,
					Parent = TextButton2,
					Position = UDim2.new(1, -15, 0, 0),
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(22, math.floor(30 * mobileHudFactor)),
					Text = "DESL",
					TextColor3 = Color3.fromRGB(125, 125, 125),
					TextSize = math.max(9, math.floor(10 * mobileHudFactor)),
					TextStrokeTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 208,
				}, true)

				local TextButton3 = tbl:RenderObject("TextButton", {
					Active = true,
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = TextButton2,
					Position = UDim2.fromScale(0, 0),
					Size = UDim2.fromScale(1, 1),
					Text = "",
					ZIndex = 209,
				}, true)

				listeningBind.MobileButton = TextButton2
				listeningBind.MobileTitle = TextLabel7
				listeningBind.MobileAccent = Frame5
				listeningBind.MobileState = Frame6
				listeningBind.MobileStatus = TextLabel8
				listeningBind.MobileHitbox = TextButton3
				tbl2.MobileBindings[#tbl2.MobileBindings + 1] = listeningBind
				local v9 = nil
				local v10 = nil
				local position = nil
				local flag = false
				local n6 = 9

				local function fn10(arg3)
					local absoluteSize = Frame3.AbsoluteSize
					local absoluteSize2 = TextButton2.AbsoluteSize
					if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
						return arg3
					end
					local n7 = absoluteSize.Y * arg3.Y.Scale + arg3.Y.Offset
					return UDim2.fromOffset(math.clamp(absoluteSize.X * arg3.X.Scale + arg3.X.Offset, 4, math.max(4, absoluteSize.X - absoluteSize2.X - 4)), math.clamp(n7, 4, math.max(4, absoluteSize.Y - absoluteSize2.Y - 4)))
				end

				local function fn11()
					local absoluteSize = Frame3.AbsoluteSize
					if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
						return
					end
					local absolutePosition = TextButton2.AbsolutePosition
					local absolutePosition2 = Frame3.AbsolutePosition
					listeningBind.MobileX = math.clamp((absolutePosition.X - absolutePosition2.X) / absoluteSize.X, 0, 1)
					listeningBind.MobileY = math.clamp((absolutePosition.Y - absolutePosition2.Y) / absoluteSize.Y, 0, 1)
					TextButton2.Position = UDim2.fromScale(listeningBind.MobileX, listeningBind.MobileY)
					listeningBind:Save()
				end

				listeningBind.FitMobile = function()
					if not listeningBind.MobileButton or not listeningBind.MobileButton.Parent then
						return
					end
					local mobileHudFactor2 = tbl2.MobileHudFactor or 1
					local floor2 = math.floor
					listeningBind.MobileButton.Size = UDim2.fromOffset(math.floor(114 * mobileHudFactor2), floor2(30 * mobileHudFactor2))
					listeningBind.MobileButton.TextSize = math.max(10, math.floor(12 * mobileHudFactor2))
					listeningBind.MobileButton.Position = fn10(UDim2.fromScale(listeningBind.MobileX, listeningBind.MobileY))

					task.defer(function()
						if listeningBind.MobileButton and listeningBind.MobileButton.Parent then
							local absoluteSize = Frame3.AbsoluteSize
							local absolutePosition = listeningBind.MobileButton.AbsolutePosition
							local absolutePosition2 = Frame3.AbsolutePosition

							if absoluteSize.X > 0 and absoluteSize.Y > 0 then
								listeningBind.MobileX = math.clamp((absolutePosition.X - absolutePosition2.X) / absoluteSize.X, 0, 1)
								listeningBind.MobileY = math.clamp((absolutePosition.Y - absolutePosition2.Y) / absoluteSize.Y, 0, 1)
								listeningBind.MobileButton.Position = UDim2.fromScale(listeningBind.MobileX, listeningBind.MobileY)
							end
						end
					end)
				end

				tbl:CreateConnection(TextButton3.InputBegan, function(arg3)
					local userInputType = arg3.UserInputType
					if userInputType ~= Enum.UserInputType.Touch and userInputType ~= Enum.UserInputType.MouseButton1 then
						return
					end
					v9 = arg3
					v10 = tbl:MouseLocation(arg3)
					position = TextButton2.Position
					flag = false
				end)

				tbl:CreateConnection(UserInputService.InputChanged, function(arg3)
					if not v9 then
						return
					end
					local flag2 = v9.UserInputType == Enum.UserInputType.Touch
					if flag2 and arg3 ~= v9 then
						return
					end

					if not flag2 and arg3.UserInputType ~= Enum.UserInputType.MouseMovement then
						return
					end
					local n7 = tbl:MouseLocation(arg3) - v10

					if not flag and n7.Magnitude >= n6 then
						flag = true
					end

					if flag then
						TextButton2.Position = fn10(UDim2.new(position.X.Scale, position.X.Offset + n7.X, position.Y.Scale, position.Y.Offset + n7.Y))
					end
				end)

				tbl:CreateConnection(UserInputService.InputEnded, function(arg3)
					local flag2 = not v9

					if not flag2 then
						flag2 = arg3 ~= v9

						if flag2 then
							flag2 = not (v9.UserInputType == Enum.UserInputType.MouseButton1 and arg3.UserInputType == Enum.UserInputType.MouseButton1)
						end
					end

					if flag2 then
						return
					end
					v9 = nil

					if flag then
						fn11()
					else
						local flag3 = not listeningBind.Active

						if flag3 and listeningBind.Owner and listeningBind.Owner.State ~= true and type(listeningBind.Owner.Set) == "function" then
							listeningBind.Owner:Set(true)
						end

						listeningBind:SetActive(flag3)
					end

					flag = false
				end)
			end

			listeningBind.Refresh = function()
				fn7()

				if listeningBind.MobileButton then
					local flag = listeningBind.Owner == nil or listeningBind.Owner.State == true
					local active = listeningBind.Active and flag
					local accent = tbl2.Accent
					listeningBind.MobileButton.Visible = listeningBind.MobileVisible
					listeningBind.MobileButton.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
					listeningBind.MobileAccent.BackgroundTransparency = 0
					listeningBind.MobileState.BackgroundColor3 = active and accent or Color3.fromRGB(77, 77, 77)
					listeningBind.MobileStatus.Text = active and "ON" or "OFF"
					listeningBind.MobileStatus.TextColor3 = active and accent or Color3.fromRGB(125, 125, 125)
					listeningBind.MobileTitle.TextColor3 = flag and Color3.fromRGB(235, 235, 235) or Color3.fromRGB(120, 120, 120)
				end
			end

			listeningBind.Matches = function(arg3, arg4)
				return listeningBind.Key ~= nil and (arg4.KeyCode == listeningBind.Key or arg4.UserInputType == listeningBind.Key)
			end

			listeningBind.Save = function()
				tbl2.KeybindConfig[listeningBind.Id] = {
					Mode = listeningBind.DesktopMode or listeningBind.Mode,
					KeyType = listeningBind.Key and (listeningBind.Key.EnumType == Enum.KeyCode and "KeyCode" or "UserInputType") or nil,
					Key = listeningBind.Key and listeningBind.Key.Name or nil,
					Mobile = listeningBind.MobileVisible == true,
					MobileX = listeningBind.MobileX,
					MobileY = listeningBind.MobileY,
				}

				fn4()
			end

			listeningBind.SetActive = function(arg3, arg4, arg5, arg6)
				local toggled = arg4 == true

				if listeningBind.Mode == "Toggle" then
					listeningBind.Toggled = toggled
				end

				if listeningBind.Active == toggled then
					listeningBind:Refresh()

					if arg6 and not arg5 then
						pcall(listeningBind.Callback, toggled, listeningBind)
					end

					return
				end

				listeningBind.Active = toggled
				listeningBind:Refresh()

				if not arg5 then
					pcall(listeningBind.Callback, toggled, listeningBind)
				end
			end

			listeningBind.SetKey = function(arg3, arg4, arg5, arg6)
				listeningBind.Key = typeof(arg4) == "EnumItem" and arg4 or nil
				local v5 = textButton
				local text = tbl2.IsMobile and (listeningBind.MobileVisible and "[HUD]" or "[+]")

				if not text then
					local key = listeningBind.Key

					if key then
						key = string.upper(tbl5[listeningBind.Key.Name] or listeningBind.Key.Name)
					end

					text = "[" .. (key or "-") .. "]"
				end

				v5.Text = text

				if not arg5 then
					listeningBind:Save()
				end

				if not arg6 then
					local flag = listeningBind.Mode == "Always" or listeningBind.Mode == "Off Hold"

					if listeningBind.Mode == "Toggle" then
						flag = listeningBind.Toggled
					end

					listeningBind:SetActive(flag, false, true)
				end

				fn7()
			end

			listeningBind.SetMobileVisible = function(arg3, arg4, arg5, arg6)
				if not tbl2.IsMobile then
					return
				end
				listeningBind.MobileVisible = arg4 == true
				local active = not listeningBind.MobileVisible and listeningBind.Mode ~= "Always" and listeningBind.Mode ~= "Off Hold" and listeningBind.Active
				local flag = false

				if active then
					listeningBind:SetActive(false)
					flag = true
				end

				textButton.Text = listeningBind.MobileVisible and "[HUD]" or "[+]"
				listeningBind:Refresh()

				if not arg6 and not flag then
					pcall(listeningBind.Callback, listeningBind.Active, listeningBind)
				end

				if not arg5 then
					listeningBind:Save()
				end
			end

			listeningBind.SetMode = function(arg3, mode3, arg4, arg5)
				if tbl2.IsMobile then
					mode3 = "Toggle"
				end

				if not table.find(tbl3, mode3) then
					return
				end
				listeningBind.Mode = mode3

				if not tbl2.IsMobile then
					listeningBind.DesktopMode = mode3
				end

				TextLabel6.Text = "[" .. tbl4[mode3] .. "]"
				TextLabel5.Text = TextLabel6.Text
				local flag = mode3 == "Always" or mode3 == "Off Hold"

				if mode3 == "Toggle" then
					flag = listeningBind.Toggled
				end

				local v5 = listeningBind
				local setActive = v5.SetActive

				if not arg5 then
					arg5 = listeningBind.Key == nil and mode3 ~= "Always"

					if arg5 then
						arg5 = not (tbl2.IsMobile and listeningBind.MobileVisible)
					end
				end

				setActive(v5, flag, arg5)

				if not arg4 then
					listeningBind:Save()
				end
			end

			listeningBind.BeginListening = function()
				if tbl2.ListeningBind and tbl2.ListeningBind ~= listeningBind then
					tbl2.ListeningBind:StopListening()
				end

				tbl2:CloseKeybindPopup()
				tbl2.ListeningBind = listeningBind
				listeningBind.Listening = true
				textButton.Text = "[...]"
				textButton.TextColor3 = Color3.fromRGB(235, 70, 70)
			end

			listeningBind.StopListening = function()
				listeningBind.Listening = false

				if tbl2.ListeningBind == listeningBind then
					tbl2.ListeningBind = nil
				end

				textButton.TextColor3 = Color3.fromRGB(117, 117, 117)
				listeningBind:SetKey(listeningBind.Key, true, true)
			end

			listeningBind.OpenModeMenu = function()
				tbl2:CloseKeybindPopup()
				local n3 = textButton.AbsolutePosition.Y + textButton.AbsoluteSize.Y

				local Frame5 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(20, 20, 20),
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 1,
					Parent = ScreenGui,
					Position = UDim2.fromOffset(math.max(2, textButton.AbsolutePosition.X - 92), n3),
					Size = UDim2.fromOffset(100, #tbl3 * 18 + 4),
					ZIndex = 100,
				})

				obj[Frame5] = true
				tbl:RenderObject("UIListLayout", { Parent = Frame5, Padding = UDim.new(0, 0), SortOrder = "LayoutOrder" })
				tbl:RenderObject("UIPadding", { Parent = Frame5, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) })

				for i, v5 in ipairs(tbl3) do
					tbl:CreateConnection(tbl:RenderObject("TextButton", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						LayoutOrder = i,
						Parent = Frame5,
						Size = UDim2.new(1, 0, 0, 18),
						Text = "    " .. v5,
						TextColor3 = v5 == listeningBind.Mode and tbl2.Accent or Color3.fromRGB(205, 205, 205),
						TextSize = 13,
						TextXAlignment = "Left",
						ZIndex = 101,
					}).Activated, function()
						listeningBind:SetMode(v5)
						tbl2:CloseKeybindPopup()
					end)
				end

				tbl2.KeybindPopup = { Frame = Frame5, Bind = listeningBind }
			end

			tbl:CreateConnection(textButton.Activated, function()
				if tbl2.IsMobile then
					listeningBind:SetMobileVisible(not listeningBind.MobileVisible)
				else
					listeningBind:BeginListening()
				end
			end)

			tbl:CreateConnection(textButton.MouseButton2Click, function()
				if tbl2.IsMobile then
					return
				end

				if tbl2.KeybindPopup and tbl2.KeybindPopup.Bind == listeningBind then
					tbl2:CloseKeybindPopup()
				else
					listeningBind:OpenModeMenu()
				end
			end)

			tbl:CreateConnection(textButton.MouseEnter, function()
				if not listeningBind.Listening then
					textButton.TextColor3 = Color3.fromRGB(176, 176, 176)
				end
			end)

			tbl:CreateConnection(textButton.MouseLeave, function()
				if not listeningBind.Listening then
					textButton.TextColor3 = Color3.fromRGB(117, 117, 117)
				end
			end)

			tbl2.Keybinds[#tbl2.Keybinds + 1] = listeningBind
			index.Keybinds[#index.Keybinds + 1] = listeningBind
			local key

			if type(v3) == "table" and type(v3.Key) == "string" and (v3.KeyType == "KeyCode" or v3.KeyType == "UserInputType") then
				key = Enum[v3.KeyType][v3.Key]
			else
				key = nil

				if typeof(tbl6.Key) == "EnumItem" then
					key = tbl6.Key
				end
			end

			listeningBind:SetKey(key, true, true)
			listeningBind:SetMode(listeningBind.Mode, true, true)

			if tbl2.IsMobile then
				listeningBind:SetMobileVisible(listeningBind.MobileVisible, true, true)
			end

			fn7()
			return listeningBind, v3 ~= nil
		end

		local Frame4 = tbl:RenderObject("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(25, 25, 25),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(12, 12, 12),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Interactable = true,
			Parent = ScreenGui,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 658, 0, 558),
		})

		local UIScale = tbl:RenderObject("UIScale", { Parent = Frame4, Scale = 1 })
		local vector2 = Vector2.new(658, 558)
		local n3 = tbl2.IsMobile and 6 or 12

		local function fn10()
			local absolutePosition = Frame.AbsolutePosition
			local absoluteSize = Frame.AbsoluteSize

			if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
				absoluteSize = workspace.CurrentCamera
				absolutePosition = Vector2.zero
				absoluteSize = absoluteSize and absoluteSize.ViewportSize or Vector2.new(658, 558)
			end

			local n4 = absolutePosition + absoluteSize
			local max = math.max
			local y = absolutePosition.Y
			local vector22 = Vector2.new(math.max(0, absolutePosition.X), max(0, y))
			local y2 = n4.Y
			return vector22, Vector2.new(math.max(1, n4.X - vector22.X), math.max(1, y2 - vector22.Y)), absolutePosition, absoluteSize
		end

		local function fn11(arg)
			local v3, v4, v5 = fn10()
			local n4 = v4 - Vector2.new(n3 * 2, n3 * 2)
			local n5 = math.max(0.1, math.min(1, n4.X / vector2.X, n4.Y / vector2.Y))
			local v6

			if tbl2.IsMobile then
				local n6 = math.min(v4.X, v4.Y)
				local min = math.min
				local n7 = math.clamp(n6 / 760, 0.56, 0.82)
				v6 = min(n5, n7)
				tbl2.MobileHudFactor = math.clamp(n6 / 720, 0.82, 1.08)

				for _, mobileBinding in ipairs(tbl2.MobileBindings) do
					if type(mobileBinding.FitMobile) == "function" then
						mobileBinding:FitMobile()
					end
				end
			else
				v6 = n5
			end

			UIScale.Scale = math.min(v6, tbl2.UserMenuScale or 1)

			if arg then
				local n6 = v3 + v4 * 0.5
				Frame4.Position = UDim2.fromOffset(n6.X - v5.X, n6.Y - v5.Y)
			end
		end

		local function fn12(arg)
			local v3, v4, v5, v6 = fn10()
			local n4 = vector2 * UIScale.Scale * 0.5
			local n5 = v5.Y + v6.Y * arg.Y.Scale + arg.Y.Offset
			return UDim2.new(arg.X.Scale, math.clamp(v5.X + v6.X * arg.X.Scale + arg.X.Offset, v3.X + n4.X + n3, v3.X + v4.X - n4.X - n3) - v5.X - v6.X * arg.X.Scale, arg.Y.Scale, math.clamp(n5, v3.Y + n4.Y + n3, v3.Y + v4.Y - n4.Y - n3) - v5.Y - v6.Y * arg.Y.Scale)
		end

		fn11(true)
		local TextButton2 = nil

		if tbl2.IsMobile then
			TextButton2 = tbl:RenderObject("TextButton", {
				AnchorPoint = Vector2.new(0, 0),
				AutoButtonColor = false,
				BackgroundColor3 = Color3.fromRGB(17, 17, 17),
				BackgroundTransparency = 0.05,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 1,
				FontFace = tbl2.OverlayFontFace,
				Parent = ScreenGui,
				Position = UDim2.fromOffset(8, 58),
				PreserveTextStyle = true,
				Size = UDim2.fromOffset(42, 34),
				Text = "mh",
				TextColor3 = Color3.fromRGB(235, 235, 235),
				TextSize = 13,
				TextStrokeTransparency = 1,
				ZIndex = 300,
			}, true)

			tbl:RenderObject("Frame", {
				BackgroundColor3 = tbl2.Accent,
				BorderSizePixel = 0,
				Parent = TextButton2,
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.new(1, 0, 0, 2),
				ZIndex = 302,
			}, true)

			local v3 = tbl
			local renderObject2 = v3.RenderObject
			local tbl6 = {}
			local colorSequence = ColorSequence.new
			local tbl7 = {}
			local v4 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70))
			local v5 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 130, 255))
			local new = ColorSequenceKeypoint.new
			local color = Color3.fromRGB
			tbl7[1] = v4
			tbl7[2] = v5

			do
				local values = table.pack(new(1, color(220, 80, 255)))
				table.move(values, 1, values.n, 3, tbl7)
			end

			tbl6.Color = colorSequence(tbl7)
			tbl6.Parent = TextButton2:FindFirstChildOfClass("Frame")
			renderObject2(v3, "UIGradient", tbl6, true)
			tbl2.MobileMenuButton = TextButton2
		end

		tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame4,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
		})

		local Frame5 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(60, 60, 60),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Parent = Frame4,
			Position = UDim2.new(0, 3, 0, 3),
			Size = UDim2.new(1, -6, 1, -6),
		})

		local Frame6 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame5,
			Position = UDim2.new(0, 0, 0, 4),
			Size = UDim2.new(0, 73, 1, -4),
		})

		local Frame7 = tbl:RenderObject("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame5,
			Position = UDim2.new(1, 0, 0, 4),
			Size = UDim2.new(1, -72, 1, -4),
		})

		local Frame8 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame5,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 0, 4),
		})

		tbl:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 0),
			Parent = Frame6,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top",
		})

		tbl:RenderObject("UIPadding", { Parent = Frame6, PaddingTop = UDim.new(0, 9) })

		local Frame9 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame7,
			Position = UDim2.new(0, 1, 0, 0),
			Size = UDim2.new(1, -1, 1, 0),
		})

		local Frame10 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame8,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
		})

		local v3 = tbl
		local renderObject2 = v3.RenderObject
		local tbl6 = {}
		local colorSequence = ColorSequence.new
		local tbl7 = {}
		local v4 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70))
		local v5 = ColorSequenceKeypoint.new(0.18, Color3.fromRGB(255, 205, 70))
		local v6 = ColorSequenceKeypoint.new(0.34, Color3.fromRGB(145, 200, 64))
		local v7 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 205, 190))
		local v8 = ColorSequenceKeypoint.new(0.66, Color3.fromRGB(75, 130, 255))
		local v9 = ColorSequenceKeypoint.new(0.82, Color3.fromRGB(185, 85, 255))
		tbl7[1] = v4
		tbl7[2] = v5
		tbl7[3] = v6
		tbl7[4] = v7
		tbl7[5] = v8
		tbl7[6] = v9

		do
			local values = table.pack(ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 120)))
			table.move(values, 1, values.n, 7, tbl7)
		end

		tbl6.Color = colorSequence(tbl7)
		tbl6.Parent = Frame10
		tbl6.Rotation = 0
		renderObject2(v3, "UIGradient", tbl6)

		local Frame11 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame9,
			Position = UDim2.new(0, 1, 0, 0),
			Size = UDim2.new(1, -1, 1, 0),
		})

		local Folder = tbl:RenderObject("Folder", { Parent = Frame11 })

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame11,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Image = "rbxassetid://8547666218",
			ImageColor3 = Color3.fromRGB(12, 12, 12),
			ScaleType = "Tile",
			TileSize = UDim2.new(0, 8, 0, 8),
		})

		tbl2.SetPage = function(arg, arg2)
			for _, page in pairs(tbl2.Pages) do
				if page.Open and page ~= arg2 then
					page:Set(false)
				end
			end
		end

		local function fn13()
			local n4 = 0
			local tbl8 = {}

			local function fn14(arg)
				local tbl9 = {}

				if arg:IsA("GuiObject") then
					tbl9.BackgroundTransparency = arg.BackgroundTransparency
				end

				if arg:IsA("ImageLabel") or arg:IsA("ImageButton") then
					tbl9.ImageTransparency = arg.ImageTransparency
				end

				if arg:IsA("TextLabel") or arg:IsA("TextButton") or arg:IsA("TextBox") then
					tbl9.TextTransparency = arg.TextTransparency
					tbl9.TextStrokeTransparency = arg.TextStrokeTransparency
				end

				if arg:IsA("ScrollingFrame") then
					tbl9.ScrollBarImageTransparency = arg.ScrollBarImageTransparency
				end

				if arg:IsA("UIStroke") then
					tbl9.Transparency = arg.Transparency
				end

				return next(tbl9) and tbl9 or nil
			end

			local function fn15()
				local tbl9 = { Frame4 }

				for _, descendant in ipairs(Frame4:GetDescendants()) do
					tbl9[#tbl9 + 1] = descendant
				end

				for k in pairs(obj) do
					if k.Parent then
						tbl9[#tbl9 + 1] = k

						for _, descendant in ipairs(k:GetDescendants()) do
							tbl9[#tbl9 + 1] = descendant
						end
					end
				end

				return tbl9
			end

			return function(arg, arg2)
				n4 += 1
				local v10 = n4

				for _, v11 in ipairs(tbl8) do
					v11:Cancel()
				end

				table.clear(tbl8)
				local v11 = fn15()
				local n5 = 0

				for _, v12 in ipairs(v11) do
					local renderTime = index.RenderMetadata[v12]
					local parent = v12.Parent

					if parent then
						parent = not (renderTime and renderTime.Hidden)
					end

					if parent then
						local openProperties = renderTime and renderTime.OpenProperties or fn14(v12)

						if openProperties then
							local tbl9 = {}

							for k, openProperty in pairs(openProperties) do
								openProperty = arg and openProperty or 1
								tbl9[k] = openProperty
							end

							renderTime = renderTime and renderTime.RenderTime or 0.25
							local n6 = math.max(n5, renderTime)
							local ok, result = pcall(TweenService.Create, TweenService, v12, TweenInfo.new(renderTime, Enum.EasingStyle.Linear, arg and Enum.EasingDirection.Out or Enum.EasingDirection.In), tbl9)

							if ok then
								tbl8[#tbl8 + 1] = result
								result:Play()
								n5 = n6
							else
								n5 = n6
							end
						end
					end
				end

				task.delay(n5, function()
					if v10 ~= n4 then
						return
					end
					table.clear(tbl8)
					arg2()
				end)
			end
		end

		local v10 = fn13()

		tbl2.Fade = function(arg, enabled)
			tbl2.Enabled = enabled
			Frame4.Interactable = enabled

			for k in pairs(obj) do
				if k.Parent and k:IsA("GuiObject") then
					k.Interactable = enabled
				end
			end

			Frame4.Visible = true

			v10(enabled, function()
				if not tbl2.Enabled then
					Frame4.Visible = false
					tbl2:CloseKeybindPopup()
				end
			end)
		end

		if TextButton2 then
			tbl:CreateConnection(TextButton2.Activated, function()
				tbl2:Fade(not tbl2.Enabled)
			end)
		end

		tbl2.Unload = function()
			for _, cleanupCallback in ipairs(tbl2.CleanupCallbacks) do
				pcall(cleanupCallback)
			end

			ScreenGui:Remove()

			for _, connection in pairs(index.Connections) do
				connection:Disconnect()
			end

			index = nil
			tbl = nil
		end

		tbl2.ScreenGui = ScreenGui
		tbl2.MainFrame = Frame4
		tbl2.TabsHolder = Frame6
		tbl2.PagesHolder = Folder
		tbl2.MenuScale = UIScale
		tbl2.MobileBindLayer = Frame3
		local flag = false
		local v11 = nil
		local position = nil
		local flag2 = false
		local mouseLocation = nil
		local position2 = nil

		tbl:CreateConnection(TextButton.MouseButton1Down, function()
			flag2 = true
			mouseLocation = UserInputService:GetMouseLocation()
			position2 = CanvasGroup.Position
		end)

		local v12 = nil

		tbl:CreateConnection(UserInputService.InputBegan, function(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			local v13 = tbl:MouseLocation(arg)
			local absolutePosition = Frame4.AbsolutePosition

			if v13.X >= absolutePosition.X and v13.X <= absolutePosition.X + Frame4.AbsoluteSize.X and v13.Y >= absolutePosition.Y and v13.Y <= absolutePosition.Y + 18 then
				flag = true
				v12 = arg
				v11 = tbl:MouseLocation(arg)
				position = Frame4.Position
			end
		end)

		tbl:CreateConnection(UserInputService.InputChanged, function(arg)
			if flag and (v12 and v12.UserInputType == Enum.UserInputType.Touch and arg == v12 or v12 and v12.UserInputType == Enum.UserInputType.MouseButton1 and arg.UserInputType == Enum.UserInputType.MouseMovement) then
				local n4 = tbl:MouseLocation(arg) - v11
				local udim2 = UDim2.new(position.X.Scale, position.X.Offset + n4.X, position.Y.Scale, position.Y.Offset + n4.Y)
				Frame4.Position = fn12(udim2)
			end

			if flag2 and arg.UserInputType == Enum.UserInputType.MouseMovement then
				local n4 = UserInputService:GetMouseLocation() - mouseLocation
				CanvasGroup.Position = UDim2.fromOffset(position2.X.Offset + n4.X, position2.Y.Offset + n4.Y)
			end
		end)

		tbl:CreateConnection(UserInputService.InputEnded, function(arg)
			if arg.UserInputType == Enum.UserInputType.MouseButton1 or arg.UserInputType == Enum.UserInputType.Touch then
				if not v12 or arg == v12 or arg.UserInputType == Enum.UserInputType.MouseButton1 then
					v12 = nil
					flag = false
				end

				if flag2 then
					flag2 = false
					tbl2.KeybindConfig.__listPosition = { X = CanvasGroup.Position.X.Offset, Y = CanvasGroup.Position.Y.Offset }
					fn4()
				end
			end
		end)

		tbl:CreateConnection(Frame:GetPropertyChangedSignal("AbsoluteSize"), function()
			fn11(true)
		end)

		tbl:CreateConnection(Frame:GetPropertyChangedSignal("AbsolutePosition"), function()
			fn11(true)
		end)

		tbl:CreateConnection(UserInputService.InputBegan, function(arg, arg2)
			local listeningBind = tbl2.ListeningBind

			if listeningBind then
				tbl2.SuppressMenuHotkeysUntil = os.clock() + 0.2
				local v13 = fn5(arg)

				if arg.KeyCode == Enum.KeyCode.Escape or arg.KeyCode == Enum.KeyCode.Backspace or arg.KeyCode == Enum.KeyCode.Delete or v13 == tbl2.Key or v13 == tbl2.UnloadKey then
					listeningBind:SetKey(nil)
				else
					if not v13 then
						return
					end
					listeningBind:SetKey(v13)
				end

				listeningBind:StopListening()
				return
			end

			if tbl2.KeybindPopup and (arg.UserInputType == Enum.UserInputType.MouseButton1 or arg.UserInputType == Enum.UserInputType.MouseButton2) then
				local v13 = tbl:MouseLocation(arg)

				if not tbl:IsPointInGui(tbl2.KeybindPopup.Frame, v13) then
					task.defer(function()
						tbl2:CloseKeybindPopup()
					end)
				end

				return
			end

			if arg2 or UserInputService:GetFocusedTextBox() then
				return
			end

			for _, keybind in ipairs(tbl2.Keybinds) do
				if keybind:Matches(arg) then
					if keybind.Mode == "Hold" then
						keybind:SetActive(true)
					elseif keybind.Mode == "Toggle" then
						keybind:SetActive(not keybind.Active)
					elseif keybind.Mode == "Off Hold" then
						keybind:SetActive(false)
					end
				end
			end
		end)

		tbl:CreateConnection(UserInputService.InputEnded, function(arg)
			for _, keybind in ipairs(tbl2.Keybinds) do
				if keybind:Matches(arg) then
					if keybind.Mode == "Hold" then
						keybind:SetActive(false)
					elseif keybind.Mode == "Off Hold" then
						keybind:SetActive(true)
					end
				end
			end
		end)

		tbl:CreateConnection(UserInputService.InputBegan, function(arg)
			local listeningBind = tbl2.ListeningBind

			if not listeningBind then
				listeningBind = os.clock() < (tbl2.SuppressMenuHotkeysUntil or 0)
			end

			if listeningBind then
				return
			end

			if arg.KeyCode and arg.KeyCode == tbl2.Key then
				tbl2.Enabled = not tbl2.Enabled
				tbl2:Fade(tbl2.Enabled)
			elseif arg.KeyCode and arg.KeyCode == tbl2.UnloadKey then
				tbl2:Unload()
			end
		end)

		return setmetatable(tbl2, index)
	end

	index.CreatePage = function(window, arg)
		local tbl2 = arg or {}
		local tbl3 = { Image = tbl2.image or tbl2.Image or tbl2.icon or tbl2.Icon }
		tbl3.Size = tbl2.size or tbl2.Size or UDim2.new(1, 0, 1, 0)
		tbl3.Open = false
		tbl3.Window = window

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Window.TabsHolder,
			Size = UDim2.new(1, 0, 0, 64),
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Visible = false,
			ZIndex = 2,
			RenderTime = 0.15,
		})

		local ImageLabel = tbl:RenderObject("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = tbl3.Size,
			ZIndex = 2,
			Image = tbl3.Image,
			ImageColor3 = Color3.fromRGB(109, 109, 109),
		})

		local function fn3(imageColor3)
			ImageLabel.ImageColor3 = imageColor3
		end

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 0, 0, 1),
			Size = UDim2.new(1, 1, 1, -2),
			ZIndex = 2,
			RenderTime = 0.15,
		})

		local Frame4 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 0, 0, 1),
			Size = UDim2.new(1, 0, 1, -2),
			ZIndex = 2,
			RenderTime = 0.15,
		})

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame4,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Image = "rbxassetid://8509210785",
			ImageColor3 = Color3.fromRGB(12, 12, 12),
			ScaleType = "Tile",
			TileSize = UDim2.new(0, 8, 0, 8),
			ZIndex = 2,
		})

		local Frame5 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Window.PagesHolder,
			Position = UDim2.new(0, 20, 0, 20),
			Size = UDim2.new(1, -40, 1, -40),
			Visible = false,
		})

		local Frame6 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame5,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(0.5, -10, 1, 0),
		})

		local Frame7 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame5,
			Position = UDim2.new(0.5, 10, 0, 0),
			Size = UDim2.new(0.5, -10, 1, 0),
		})

		tbl:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 18),
			Parent = Frame6,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top",
		})

		tbl:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 18),
			Parent = Frame7,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top",
		})

		tbl3.Page = Frame5
		tbl3.Left = Frame6
		tbl3.Right = Frame7

		tbl3.Set = function(arg2, open)
			tbl3.Open = open
			Frame5.Visible = tbl3.Open
			Frame2.Visible = tbl3.Open
			fn3(tbl3.Open and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(109, 109, 109))

			if tbl3.Open then
				tbl3.Window:SetPage(tbl3)
			end
		end

		tbl:CreateConnection(TextButton.Activated, function()
			if not tbl3.Open then
				tbl3:Set(true)
			end
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			fn3(Color3.fromRGB(204, 204, 204))
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			fn3(tbl3.Open and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(109, 109, 109))
		end)

		if #tbl3.Window.Pages == 0 then
			tbl3:Set(true)
		end

		tbl3.Window.Pages[#tbl3.Window.Pages + 1] = tbl3
		return setmetatable(tbl3, index2)
	end

	index2.CreateSection = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Section",
			Size = tbl2.size or tbl2.Size or 150,
			Side = tbl2.side or tbl2.Side or "Left",
			Content = {},
			Window = arg.Window,
			Page = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(12, 12, 12),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Parent = tbl3.Page[tbl3.Side],
			Size = UDim2.new(1, 0, 0, tbl3.Size),
			ZIndex = 2,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 2,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(23, 23, 23),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 2,
		})

		local Frame4 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(23, 23, 23),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 9, 0, -1),
			Size = UDim2.new(0, 0, 0, 2),
			ZIndex = 5,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 12, 0, 0),
			Size = UDim2.new(1, -26, 0, 15),
			ZIndex = 5,
			Font = "Code",
			RichText = true,
			Text = "<b>" .. tbl3.Name .. "</b>",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local ImageLabel = tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Rotation = 180,
			Size = UDim2.new(1, -2, 0, 20),
			Visible = false,
			ZIndex = 4,
			Image = "rbxassetid://7783533907",
			ImageColor3 = Color3.fromRGB(23, 23, 23),
		})

		local ImageLabel2 = tbl:RenderObject("ImageLabel", {
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, -2, 0, 20),
			Visible = false,
			ZIndex = 4,
			Image = "rbxassetid://7783533907",
			ImageColor3 = Color3.fromRGB(23, 23, 23),
		})

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(255, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(1, -21, 0, 0),
			Size = UDim2.new(0, 15, 0, 14),
			Text = "",
			Visible = false,
			ZIndex = 4,
		})

		local TextButton2 = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(1, -21, 1, -14),
			Size = UDim2.new(0, 15, 0, 14),
			Text = "",
			Visible = false,
			ZIndex = 4,
		})

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = TextButton,
			Position = UDim2.new(0, 4, 0, 4),
			Size = UDim2.new(0, 7, 0, 6),
			Visible = true,
			ZIndex = 4,
			Image = "rbxassetid://8548757311",
			ImageColor3 = Color3.fromRGB(205, 205, 205),
		})

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = TextButton2,
			Position = UDim2.new(0, 4, 0, 4),
			Size = UDim2.new(0, 7, 0, 6),
			Visible = true,
			ZIndex = 4,
			Image = "rbxassetid://8548723563",
			ImageColor3 = Color3.fromRGB(205, 205, 205),
		})

		local Frame5 = tbl:RenderObject("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.new(0, 6, 1, 0),
			Visible = false,
			ZIndex = 4,
		})

		tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 0, 0, -1),
			Size = UDim2.new(1, 0, 0, 1),
			ZIndex = 4,
		})

		local ScrollingFrame = tbl:RenderObject("ScrollingFrame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 4,
			AutomaticCanvasSize = "Y",
			BottomImage = "rbxassetid://7783554086",
			CanvasSize = UDim2.new(0, 0, 0, 0),
			MidImage = "rbxassetid://7783554086",
			ScrollBarImageColor3 = Color3.fromRGB(65, 65, 65),
			ScrollBarImageTransparency = 0,
			ScrollBarThickness = 5,
			TopImage = "rbxassetid://7783554086",
			VerticalScrollBarInset = "None",
		})

		tbl:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 0),
			Parent = ScrollingFrame,
			FillDirection = "Vertical",
			HorizontalAlignment = "Center",
			VerticalAlignment = "Top",
		})

		tbl:RenderObject("UIPadding", { Parent = ScrollingFrame, PaddingTop = UDim.new(0, 15), PaddingBottom = UDim.new(0, 15) })
		Frame4.Size = UDim2.new(0, TextLabel.TextBounds.X + 6, 0, 2)
		tbl3.Holder = ScrollingFrame
		tbl3.Extra = Frame2

		tbl3.CloseContent = function()
			if tbl3.Content.Open then
				tbl3.Content:Close()
				tbl3.Content = {}
			end
		end

		tbl:CreateConnection(ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
			ImageLabel.Visible = ScrollingFrame.AbsoluteCanvasSize.Y > ScrollingFrame.AbsoluteWindowSize.Y
			ImageLabel2.Visible = ScrollingFrame.AbsoluteCanvasSize.Y > ScrollingFrame.AbsoluteWindowSize.Y
			Frame5.Visible = ScrollingFrame.AbsoluteCanvasSize.Y > ScrollingFrame.AbsoluteWindowSize.Y

			if ScrollingFrame.AbsoluteCanvasSize.Y > ScrollingFrame.AbsoluteWindowSize.Y then
				TextButton.Visible = ScrollingFrame.CanvasPosition.Y > 5
				TextButton2.Visible = ScrollingFrame.CanvasPosition.Y + 5 < ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteSize.Y
			end
		end)

		tbl:CreateConnection(ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"), function()
			if tbl3.Content.Open then
				tbl3.Content:Close()
				tbl3.Content = {}
			end

			TextButton.Visible = ScrollingFrame.CanvasPosition.Y > 1
			TextButton2.Visible = ScrollingFrame.CanvasPosition.Y + 1 < ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteSize.Y
		end)

		tbl:CreateConnection(TextButton.Activated, function()
			ScrollingFrame.CanvasPosition = Vector2.new(0, math.clamp(ScrollingFrame.CanvasPosition.Y - 10, 0, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteSize.Y))
		end)

		tbl:CreateConnection(TextButton2.Activated, function()
			ScrollingFrame.CanvasPosition = Vector2.new(0, math.clamp(ScrollingFrame.CanvasPosition.Y + 10, 0, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteSize.Y))
		end)

		return setmetatable(tbl3, index3)
	end

	index3.CreateToggle = function(arg, arg2)
		local tbl2 = arg2 or {}

		local owner = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Toggle",
			State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or false,
			Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
			end,
			Bindable = tbl2.Bindable == true or tbl2.bindable == true,
			EffectiveState = nil,
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = owner.Section.Holder,
			Size = UDim2.new(1, 0, 0, 18),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 20, 0, 5),
			Size = UDim2.new(0, 8, 0, 8),
			ZIndex = 3,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 0),
			Size = UDim2.new(1, -41, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = owner.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			ZIndex = 5,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(77, 77, 77),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		local UIGradient = tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140)),
			Enabled = true,
			Rotation = 90,
			Parent = Frame3,
		})

		owner.Get = function()
			return owner.State
		end

		owner.GetBindState = function()
			local bind = owner.Bind
			if not bind then
				return true
			end

			if owner.Window.IsMobile then
				return not bind.MobileVisible or bind.Active == true
			end

			if bind.Key == nil and bind.Mode ~= "Always" then
				return true
			end
			return bind.Active == true
		end

		owner.GetEffective = function()
			return owner.State == true and owner:GetBindState()
		end

		owner.ApplyEffective = function(arg3, arg4)
			local effective = owner:GetEffective()

			if arg4 or owner.EffectiveState ~= effective then
				owner.EffectiveState = effective
				owner.Callback(effective)
			end
		end

		owner.Set = function(arg3, arg4)
			owner.State = arg4 == true

			if not owner.State and owner.Window.IsMobile and owner.Bind and owner.Bind.Active then
				owner.Bind:SetActive(false, true)
			end

			Frame3.BackgroundColor3 = owner.State and owner.Window.Accent or Color3.fromRGB(77, 77, 77)
			owner:ApplyEffective(true)

			if owner.Bind then
				owner.Bind:Refresh()
			end
		end

		tbl:CreateConnection(TextButton.Activated, function()
			owner:Set(not owner:Get())
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(180, 180, 180))
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(140, 140, 140))
		end)

		if owner.Bindable and owner.Window.CreateKeybind then
			TextLabel.Size = UDim2.new(1, -96, 1, 0)
			local image = owner.Page and owner.Page.Image or "page"
			local window = owner.Window
			local createKeybind = window.CreateKeybind
			local tbl3 = {}
			local bindId = tbl2.BindId or tbl2.bindId

			if not bindId then
				local str = "|" .. owner.Section.Name .. "|" .. owner.Name
				bindId = tostring(image) .. str
			end

			tbl3.Id = bindId
			tbl3.Name = owner.Name
			tbl3.Owner = owner
			tbl3.Parent = Frame
			tbl3.Key = tbl2.Bind or tbl2.bind or tbl2.Keybind or tbl2.keybind
			tbl3.Mode = tbl2.BindMode or tbl2.bindMode or "Toggle"

			tbl3.Callback = function()
				owner:ApplyEffective(false)
			end

			owner.Bind = createKeybind(window, tbl3)
		end

		owner:Set(owner.State)
		owner.Window:RegisterConfigControl(owner, tbl2, "Toggle")
		return owner
	end

	index3.CreateSlider = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or nil,
			State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or false,
			Min = tbl2.min or tbl2.Min or tbl2.minimum or tbl2.Minimum or 0,
			Max = tbl2.max or tbl2.Max or tbl2.maxmimum or tbl2.Maximum or 100,
			Ending = tbl2.ending or tbl2.Ending or tbl2.suffix or tbl2.Suffix or "",
			MaxText = tbl2.maxText or tbl2.MaxText or tbl2.maximumText or tbl2.MaximumText,
			Decimals = 1 / (tbl2.decimals or tbl2.Decimals or tbl2.tick or tbl2.Tick or 1),
			Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
			end,
			Holding = false,
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, (tbl3.Name and 24 or 13) + 5),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 40, 0, tbl3.Name and 18 or 5),
			Size = UDim2.new(1, -99, 0, 7),
			ZIndex = 3,
		})

		if tbl3.Name then
			tbl:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame,
				Position = UDim2.new(0, 41, 0, 4),
				Size = UDim2.new(1, -41, 0, 10),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = tbl3.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left",
			})
		end

		local v = tbl
		local renderObject = v.RenderObject

		local tbl4 = {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
		}

		local isMobile = tbl3.Window.IsMobile

		if isMobile then
			isMobile = UDim2.new(0, 40, 0, tbl3.Name and 12 or 0)
		end

		tbl4.Position = isMobile or UDim2.fromScale(0, 0)
		tbl4.Size = tbl3.Window.IsMobile and UDim2.new(1, -99, 0, 18) or UDim2.new(1, 0, 1, 0)
		tbl4.Text = ""
		local textButton = renderObject(v, "TextButton", tbl4)

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(71, 71, 71),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		local Frame4 = tbl:RenderObject("Frame", {
			BackgroundColor3 = tbl3.Window.Accent,
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(0, 0, 1, 0),
			ZIndex = 3,
		})

		local UIGradient = tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175)),
			Enabled = true,
			Rotation = 270,
			Parent = Frame3,
		})

		local UIGradient2 = tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175)),
			Enabled = true,
			Rotation = 90,
			Parent = Frame4,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame4,
			Position = UDim2.new(1, 0, 0.5, 1),
			Size = UDim2.new(0, 2, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = "",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 11,
			TextStrokeTransparency = 0.5,
			TextXAlignment = "Center",
			RenderTime = 0.15,
		})

		local v2 = nil
		local v3 = nil

		if tbl3.Window.IsMobile then
			local n = tbl3.Name and 10 or -2

			local function fn3(arg3, arg4)
				return tbl:RenderObject("TextButton", {
					Active = true,
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl3.Window.OverlayFontFace,
					Parent = Frame,
					Position = arg4,
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(30, 22),
					Text = arg3,
					TextColor3 = Color3.fromRGB(180, 180, 180),
					TextSize = 13,
					TextStrokeTransparency = 1,
					ZIndex = 8,
				})
			end

			v2 = fn3("-", UDim2.fromOffset(10, n))
			v3 = fn3("+", UDim2.new(1, -50, 0, n))
			tbl3.MobileMinus = v2
			tbl3.MobilePlus = v3
		end

		tbl3.Set = function(arg3, arg4)
			local decimals = tbl3.Decimals
			local min = tbl3.Min
			local max = tbl3.Max
			tbl3.State = math.clamp(math.round(arg4 * tbl3.Decimals) / decimals, min, max)
			TextLabel.Text = "<b>" .. (tbl3.MaxText and tbl3.State >= tbl3.Max and tbl3.MaxText or tbl3.State .. tbl3.Ending) .. "</b>"
			Frame4.Size = UDim2.new(1 - (tbl3.Max - tbl3.State) / (tbl3.Max - tbl3.Min), 0, 1, 0)
			tbl3.Callback(tbl3:Get())
		end

		tbl3.Refresh = function(arg3, arg4)
			local v4 = tbl:MouseLocation(arg4)
			local v5 = tbl3
			local set = v5.Set
			local clamp = math.clamp
			local floor = math.floor
			local x = Frame3.AbsoluteSize.X
			local n = tbl3.Min + (tbl3.Max - tbl3.Min) * math.clamp(v4.X - Frame4.AbsolutePosition.X, 0, Frame3.AbsoluteSize.X) / x
			local decimals = tbl3.Decimals
			local min = tbl3.Min
			local max = tbl3.Max
			set(v5, clamp(floor(n * tbl3.Decimals) / decimals, min, max))
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Step = function(arg3, arg4)
			tbl3:Set(tbl3.State + arg4 / tbl3.Decimals)
		end

		local v4 = nil
		local v5 = nil
		local flag = false

		local function fn3()
			tbl3.Holding = false
			v4 = nil
			v5 = nil
			flag = false
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(175, 175, 175))
			UIGradient2.Color = UIGradient.Color
		end

		tbl:CreateConnection(textButton.InputBegan, function(arg3)
			local userInputType = arg3.UserInputType
			if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
				return
			end
			local v6 = tbl:MouseLocation(arg3)
			if v2 and tbl:IsPointInGui(v2, v6) or v3 and tbl:IsPointInGui(v3, v6) then
				return
			end
			v4 = arg3
			v5 = v6
			flag = false

			if userInputType == Enum.UserInputType.MouseButton1 then
				tbl3:Refresh(arg3)
			end

			tbl3.Holding = true
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(215, 215, 215))
			local color2 = Color3.fromRGB
			UIGradient2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color2(215, 215, 215))
		end)

		tbl:CreateConnection(textButton.MouseEnter, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(215, 215, 215))
			local color2 = Color3.fromRGB
			UIGradient2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color2(215, 215, 215))
		end)

		tbl:CreateConnection(textButton.MouseLeave, function()
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), tbl3.Holding and Color3.fromRGB(215, 215, 215) or Color3.fromRGB(175, 175, 175))
			UIGradient2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), tbl3.Holding and Color3.fromRGB(215, 215, 215) or Color3.fromRGB(175, 175, 175))
		end)

		tbl:CreateConnection(UserInputService.InputChanged, function(arg3)
			if not tbl3.Holding or not v4 then
				return
			end

			if v4.UserInputType == Enum.UserInputType.Touch then
				if arg3 == v4 then
					local n = tbl:MouseLocation(arg3) - v5

					if not flag and n.Magnitude >= 6 then
						if math.abs(n.Y) > math.abs(n.X) then
							fn3()
							return
						end
						flag = true
					end

					if flag then
						tbl3:Refresh(arg3)
					end
				end
			elseif arg3.UserInputType == Enum.UserInputType.MouseMovement then
				tbl3:Refresh(arg3)
			end
		end)

		tbl:CreateConnection(UserInputService.InputEnded, function(arg3)
			if tbl3.Holding and v4 and (arg3 == v4 or v4.UserInputType == Enum.UserInputType.MouseButton1 and arg3.UserInputType == Enum.UserInputType.MouseButton1) then
				if v4.UserInputType == Enum.UserInputType.Touch and not flag then
					tbl3:Refresh(arg3)
				end

				fn3()
			end
		end)

		tbl3:Set(tbl3.State)
		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "Slider")
		return tbl3
	end

	index3.CreateDropdown = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Dropdown",
			State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or 1,
			Options = tbl2.options or tbl2.Options or tbl2.list or tbl2.List or { 1, 2, 3 },
			Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
			end,
			Content = { Open = false },
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 39),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 40, 0, 15),
			Size = UDim2.new(1, -98, 0, 20),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 4),
			Size = UDim2.new(1, -41, 0, 10),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			Active = true,
			AutoButtonColor = false,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Interactable = true,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			ZIndex = 5,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(36, 36, 36),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
			Enabled = true,
			Rotation = 270,
			Parent = Frame3,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 8, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = "",
			TextColor3 = Color3.fromRGB(155, 155, 155),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(1, -11, 0.5, -4),
			Size = UDim2.new(0, 7, 0, 6),
			Image = "rbxassetid://8532000591",
			ImageColor3 = Color3.fromRGB(255, 255, 255),
			ZIndex = 3,
		})

		tbl3.Set = function(arg3, state)
			tbl3.State = state
			TextLabel.Text = tbl3.Options[tbl3:Get()]
			tbl3.Callback(tbl3:Get())

			if tbl3.Content.Open then
				tbl3.Content:Refresh(tbl3:Get())
			end
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Open = function()
			tbl3.Section:CloseContent()
			local tbl4 = {}
			local tbl5 = {}
			local v = nil
			local flag = false
			local n = math.max(tbl3.Window.MenuScale and tbl3.Window.MenuScale.Scale or 1, 0.001)
			local absolutePosition = tbl3.Section.Extra.AbsolutePosition
			local n2 = (Frame2.AbsolutePosition + Vector2.new(0, Frame2.AbsoluteSize.Y) - absolutePosition) / n + Vector2.new(0, 1)

			local Frame4 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = tbl3.Section.Extra,
				Position = UDim2.fromOffset(n2.X, n2.Y),
				Size = UDim2.new(1, -98, 0, 18 * #tbl3.Options + 2),
				ZIndex = 20,
			})

			local Frame5 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame4,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 20,
			})

			local Frame6 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(35, 35, 35),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 21,
			})

			for i, option in ipairs(tbl3.Options) do
				local Frame7 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(35, 35, 35),
					BackgroundTransparency = 0,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Frame6,
					Position = UDim2.new(0, 0, 0, 18 * (i - 1)),
					Size = UDim2.new(1, 0, 1 / #tbl3.Options, 0),
					ZIndex = 21,
				})

				local TextLabel2 = tbl:RenderObject("TextLabel", {
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Frame7,
					Position = UDim2.new(0, 8, 0, 0),
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 22,
					Font = "Code",
					RichText = true,
					Text = tostring(option),
					TextColor3 = i == tbl3.State and tbl3.Window.Accent or Color3.fromRGB(205, 205, 205),
					TextSize = 9,
					TextStrokeTransparency = 1,
					TextXAlignment = "Left",
				})

				local TextButton2 = tbl:RenderObject("TextButton", {
					Active = true,
					AutoButtonColor = false,
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Interactable = true,
					Parent = Frame7,
					Size = UDim2.new(1, 0, 1, 0),
					Text = "",
					ZIndex = 23,
				})

				local flag2 = false

				local v2 = tbl:CreateConnection(TextButton2.InputBegan, function(arg3)
					local userInputType = arg3.UserInputType
					if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
						return
					end

					if flag2 or not tbl3.Content.Open then
						return
					end
					flag2 = true
					tbl3:Set(i)
					tbl3.Section:CloseContent()
				end)

				local v3 = tbl:CreateConnection(TextButton2.MouseEnter, function()
					Frame7.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				end)

				local v4 = tbl:CreateConnection(TextButton2.MouseLeave, function()
					Frame7.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
				end)

				tbl5[#tbl5 + 1] = v2
				tbl5[#tbl5 + 1] = v3
				tbl5[#tbl5 + 1] = v4
				tbl4[#tbl4 + 1] = { i, TextLabel2, Frame7, TextButton2 }
			end

			tbl3.Content.Close = function()
				if flag then
					return
				end
				flag = true
				tbl3.Content.Open = false
				Frame3.BackgroundColor3 = Color3.fromRGB(36, 36, 36)

				for _, v2 in ipairs(tbl5) do
					if v2 then
						v2:Disconnect()
					end
				end

				if v then
					v:Disconnect()
					v = nil
				end

				if Frame4 then
					Frame4:Destroy()
				end

				tbl3.Content.Refresh = function()
				end

				tbl5 = {}
				tbl4 = {}
			end

			tbl3.Content.Refresh = function()
				for _, v2 in pairs(tbl4) do
					v2[2].TextColor3 = v2[1] == tbl3.State and tbl3.Window.Accent or Color3.fromRGB(205, 205, 205)
				end
			end

			tbl3.Content.Open = true
			tbl3.Section.Content = tbl3.Content
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)

			v = tbl:CreateConnection(UserInputService.InputBegan, function(arg3, arg4)
				if arg4 or not tbl3.Content.Open then
					return
				end
				local userInputType = arg3.UserInputType
				if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
					return
				end
				local v2 = tbl:MouseLocation(arg3)

				if not tbl:IsPointInGui(Frame4, v2) and not tbl:IsPointInGui(Frame, v2) then
					tbl3.Section:CloseContent()
				end
			end)
		end

		tbl:CreateConnection(TextButton.Activated, function()
			if tbl3.Content.Open then
				tbl3.Section:CloseContent()
			else
				tbl3:Open()
			end
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			Frame3.BackgroundColor3 = tbl3.Content.Open and Color3.fromRGB(46, 46, 46) or Color3.fromRGB(36, 36, 36)
		end)

		tbl3:Set(tbl3.State)
		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "Dropdown")
		return tbl3
	end

	index3.CreateMultibox = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Dropdown",
			State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or { 1 },
			Options = tbl2.options or tbl2.Options or tbl2.list or tbl2.List or { 1, 2, 3 },
			Minimum = tbl2.min or tbl2.Min or tbl2.minimum or tbl2.Minimum or 0,
			Maximum = tbl2.max or tbl2.Max or tbl2.maximum or tbl2.Maximum or 1000,
			Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
			end,
			Content = { Open = false },
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 39),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 40, 0, 15),
			Size = UDim2.new(1, -98, 0, 20),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 4),
			Size = UDim2.new(1, -41, 0, 10),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			Active = true,
			AutoButtonColor = false,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Interactable = true,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			ZIndex = 5,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(36, 36, 36),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
			Enabled = true,
			Rotation = 270,
			Parent = Frame3,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 8, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = "",
			TextColor3 = Color3.fromRGB(155, 155, 155),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		tbl:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(1, -11, 0.5, -4),
			Size = UDim2.new(0, 7, 0, 6),
			Image = "rbxassetid://8532000591",
			ImageColor3 = Color3.fromRGB(255, 255, 255),
			ZIndex = 3,
		})

		tbl3.Set = function(arg3, state)
			table.sort(state)
			tbl3.State = state
			local options = tbl3.Options
			local v = tbl:Serialise(tbl:Sort(tbl3:Get(), options))
			TextLabel.Text = v == "" and "-" or v
			tbl3.Callback(tbl3:Get())

			if tbl3.Content.Open then
				tbl3.Content:Refresh(tbl3:Get())
			end
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Open = function()
			tbl3.Section:CloseContent()
			local tbl4 = {}
			local tbl5 = {}
			local v = nil
			local flag = false
			local n = math.max(tbl3.Window.MenuScale and tbl3.Window.MenuScale.Scale or 1, 0.001)
			local absolutePosition = tbl3.Section.Extra.AbsolutePosition
			local n2 = (Frame2.AbsolutePosition + Vector2.new(0, Frame2.AbsoluteSize.Y) - absolutePosition) / n + Vector2.new(0, 1)

			local Frame4 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = tbl3.Section.Extra,
				Position = UDim2.fromOffset(n2.X, n2.Y),
				Size = UDim2.new(1, -98, 0, 18 * #tbl3.Options + 2),
				ZIndex = 20,
			})

			local Frame5 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame4,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 20,
			})

			local Frame6 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(21, 21, 21),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 21,
			})

			for i, option in ipairs(tbl3.Options) do
				local Frame7 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(35, 35, 35),
					BackgroundTransparency = 0,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Frame6,
					Position = UDim2.new(0, 0, 0, 18 * (i - 1)),
					Size = UDim2.new(1, 0, 1 / #tbl3.Options, 0),
					ZIndex = 21,
				})

				local TextLabel2 = tbl:RenderObject("TextLabel", {
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Frame7,
					Position = UDim2.new(0, 8, 0, 0),
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 22,
					Font = "Code",
					RichText = true,
					Text = tostring(option),
					TextColor3 = table.find(tbl3.State, i) and tbl3.Window.Accent or Color3.fromRGB(205, 205, 205),
					TextSize = 9,
					TextStrokeTransparency = 1,
					TextXAlignment = "Left",
				})

				local TextButton2 = tbl:RenderObject("TextButton", {
					Active = true,
					AutoButtonColor = false,
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Interactable = true,
					Parent = Frame7,
					Size = UDim2.new(1, 0, 1, 0),
					Text = "",
					ZIndex = 23,
				})

				local v2 = tbl:CreateConnection(TextButton2.InputBegan, function(arg3)
					local userInputType = arg3.UserInputType
					if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
						return
					end

					if not tbl3.Content.Open then
						return
					end
					local v2 = tbl3:Get()

					if table.find(v2, i) then
						if tbl3.Minimum <= #v2 - 1 then
							table.remove(v2, table.find(v2, i))
						end
					elseif #v2 + 1 <= tbl3.Maximum then
						table.insert(v2, i)
					end

					tbl3:Set(v2)
				end)

				local v3 = tbl:CreateConnection(TextButton2.MouseEnter, function()
					Frame7.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				end)

				local v4 = tbl:CreateConnection(TextButton2.MouseLeave, function()
					Frame7.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
				end)

				tbl5[#tbl5 + 1] = v2
				tbl5[#tbl5 + 1] = v3
				tbl5[#tbl5 + 1] = v4
				tbl4[#tbl4 + 1] = { i, TextLabel2, Frame7, TextButton2 }
			end

			tbl3.Content.Close = function()
				if flag then
					return
				end
				flag = true
				tbl3.Content.Open = false
				Frame3.BackgroundColor3 = Color3.fromRGB(36, 36, 36)

				for _, v2 in ipairs(tbl5) do
					if v2 then
						v2:Disconnect()
					end
				end

				if v then
					v:Disconnect()
					v = nil
				end

				if Frame4 then
					Frame4:Destroy()
				end

				tbl3.Content.Refresh = function()
				end

				tbl5 = {}
				tbl4 = {}
			end

			tbl3.Content.Refresh = function()
				for _, v2 in pairs(tbl4) do
					v2[2].TextColor3 = table.find(tbl3.State, v2[1]) and tbl3.Window.Accent or Color3.fromRGB(205, 205, 205)
				end
			end

			tbl3.Content.Open = true
			tbl3.Section.Content = tbl3.Content
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)

			v = tbl:CreateConnection(UserInputService.InputBegan, function(arg3, arg4)
				if arg4 or not tbl3.Content.Open then
					return
				end
				local userInputType = arg3.UserInputType
				if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
					return
				end
				local v2 = tbl:MouseLocation(arg3)

				if not tbl:IsPointInGui(Frame4, v2) and not tbl:IsPointInGui(Frame, v2) then
					tbl3.Section:CloseContent()
				end
			end)
		end

		tbl:CreateConnection(TextButton.Activated, function()
			if tbl3.Content.Open then
				tbl3.Section:CloseContent()
			else
				tbl3:Open()
			end
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			Frame3.BackgroundColor3 = tbl3.Content.Open and Color3.fromRGB(46, 46, 46) or Color3.fromRGB(36, 36, 36)
		end)

		tbl3:Set(tbl3.State)
		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "Multibox")
		return tbl3
	end

	index3.CreateLegacyKeybind = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Toggle",
			State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or nil,
			Mode = tbl2.mode or tbl2.Mode or "Hold",
			Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
			end,
			Active = false,
			Holding = false,
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local tbl4 = {
			KeyCodes = {
				"Q",
				"W",
				"E",
				"R",
				"T",
				"Y",
				"U",
				"I",
				"O",
				"P",
				"A",
				"S",
				"D",
				"F",
				"G",
				"H",
				"J",
				"K",
				"L",
				"Z",
				"X",
				"C",
				"V",
				"B",
				"N",
				"M",
				"One",
				"Two",
				"Three",
				"Four",
				"Five",
				"Six",
				"Seveen",
				"Eight",
				"Nine",
				"0",
				"Insert",
				"Tab",
				"Home",
				"End",
				"LeftAlt",
				"LeftControl",
				"LeftShift",
				"RightAlt",
				"RightControl",
				"RightShift",
				"CapsLock",
			},
			Inputs = { "MouseButton1", "MouseButton2", "MouseButton3" },
			Shortened = {
				MouseButton1 = "M1",
				MouseButton2 = "M2",
				MouseButton3 = "M3",
				Insert = "INS",
				LeftAlt = "LA",
				LeftControl = "LC",
				LeftShift = "LS",
				RightAlt = "RA",
				RightControl = "RC",
				RightShift = "RS",
				CapsLock = "CL",
			},
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 18),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 0),
			Size = UDim2.new(1, -41, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 0),
			Size = UDim2.new(1, -61, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = "",
			TextColor3 = Color3.fromRGB(114, 114, 114),
			TextStrokeColor3 = Color3.fromRGB(15, 15, 15),
			TextSize = 9,
			TextStrokeTransparency = 0,
			TextXAlignment = "Right",
		})

		tbl3.Set = function(arg3, state)
			tbl3.State = state or {}
			tbl3.Active = false
			TextLabel.Text = "[" .. (#tbl3:Get() > 0 and tbl3:Shorten(tbl3:Get()[2]) or "-") .. "]"
			tbl3.Callback(tbl3:Get())
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Shorten = function(arg3, arg4)
			for k, v in pairs(tbl4.Shortened) do
				arg4 = string.gsub(arg4, k, v)
			end

			return arg4
		end

		tbl3.Change = function(arg3, arg4)
			if arg4.EnumType then
				if arg4.EnumType == Enum.KeyCode or arg4.EnumType == Enum.UserInputType then
					if table.find(tbl4.KeyCodes, arg4.Name) or table.find(tbl4.Inputs, arg4.Name) then
						local v = tbl3
						local set = v.Set
						local tbl5 = {}
						local str = arg4.EnumType == Enum.KeyCode and "KeyCode" or "UserInputType"
						local name = arg4.Name
						tbl5[1] = str
						tbl5[2] = name
						set(v, tbl5)
						return true
					end
				end
			end
		end

		tbl:CreateConnection(TextButton.Activated, function()
			tbl3.Holding = true
			TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
		end)

		tbl:CreateConnection(TextButton.MouseButton2Click, function()
			tbl3:Set()
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			TextLabel.TextColor3 = Color3.fromRGB(164, 164, 164)
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			TextLabel.TextColor3 = tbl3.Holding and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(114, 114, 114)
		end)

		tbl:CreateConnection(UserInputService.InputBegan, function(arg3)
			if tbl3.Holding then
				if tbl3:Change(arg3.KeyCode.Name ~= "Unknown" and arg3.KeyCode or arg3.UserInputType) then
					tbl3.Holding = false
					TextLabel.TextColor3 = Color3.fromRGB(114, 114, 114)
				end
			end

			if tbl3:Get()[1] and tbl3:Get()[2] then
				if arg3.KeyCode == Enum[tbl3:Get()[1]][tbl3:Get()[2]] or arg3.UserInputType == Enum[tbl3:Get()[1]][tbl3:Get()[2]] then
					if tbl3.Mode == "Hold" then
						tbl3.Active = true
					elseif tbl3.Mode == "Toggle" then
						tbl3.Active = not tbl3.Active
					end
				end
			end
		end)

		tbl:CreateConnection(UserInputService.InputEnded, function(arg3)
			if tbl3:Get()[1] and tbl3:Get()[2] then
				if arg3.KeyCode == Enum[tbl3:Get()[1]][tbl3:Get()[2]] or arg3.UserInputType == Enum[tbl3:Get()[1]][tbl3:Get()[2]] then
					if tbl3.Mode == "Hold" then
						tbl3.Active = false
					end
				end
			end
		end)

		tbl3:Set(tbl3.State)
		return tbl3
	end

	index3.CreateKeybind = function(arg, arg2)
		local tbl2 = arg2 or {}
		local name = tbl2.Name or tbl2.name or "Keybind"

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = arg.Holder,
			Size = UDim2.new(1, 0, 0, 18),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 0),
			Size = UDim2.new(1, -96, 1, 0),
			Text = name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 13,
			TextXAlignment = "Left",
			ZIndex = 3,
		})

		local state = tbl2.Key or tbl2.key or tbl2.State or tbl2.state

		if type(state) == "table" and type(state[1]) == "string" and type(state[2]) == "string" and Enum[state[1]] then
			state = Enum[state[1]][state[2]]
		end

		local image = arg.Page and arg.Page.Image or "page"
		local window = arg.Window
		local createKeybind = window.CreateKeybind
		local v = window
		local tbl3 = {}
		local bindId = tbl2.BindId or tbl2.bindId

		if not bindId then
			local str = "|" .. arg.Name .. "|" .. name
			bindId = tostring(image) .. str
		end

		tbl3.Id = bindId
		tbl3.Name = name
		tbl3.Parent = Frame
		tbl3.Key = state
		tbl3.Mode = tbl2.Mode or tbl2.mode or "Hold"
		tbl3.InitialActive = tbl2.Active == true or tbl2.active == true

		tbl3.Callback = tbl2.Callback or tbl2.callback or function()
		end

		local v2, v3 = createKeybind(v, tbl3)

		if arg.Window.IsMobile and not v2.MobileVisible then
			v2:SetMobileVisible(true)
		end

		if (v2.Key ~= nil or v2.Mode == "Always") and (v3 or state ~= nil) then
			pcall(v2.Callback, v2.Active, v2)
		end

		return v2
	end

	index3.CreateColorpicker = function(section, arg)
		local tbl2 = arg or {}
		local tbl3 = { Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "New Toggle" }
		tbl3.State = tbl2.state or tbl2.State or tbl2.def or tbl2.Def or tbl2.default or tbl2.Default or Color3.fromRGB(255, 255, 255)

		tbl3.Callback = tbl2.callback or tbl2.Callback or tbl2.callBack or tbl2.CallBack or function()
		end

		tbl3.Content = { Open = false }
		tbl3.Window = section.Window
		tbl3.Page = section.Page
		tbl3.Section = section

		if typeof(tbl3.State) ~= "Color3" then
			tbl3.State = Color3.fromRGB(255, 255, 255)
		end

		local Frame = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 18),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(1, -38, 0, 4),
			Size = UDim2.new(0, 17, 0, 9),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 0),
			Size = UDim2.new(1, -41, 1, 0),
			ZIndex = 3,
			Font = "Code",
			RichText = true,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			Active = true,
			AutoButtonColor = false,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Interactable = true,
			Parent = Frame,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			ZIndex = 5,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		local UIGradient = tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140)),
			Enabled = true,
			Rotation = 90,
			Parent = Frame3,
		})

		tbl3.Set = function(arg2, state)
			if typeof(state) ~= "Color3" then
				return
			end
			tbl3.State = state
			Frame3.BackgroundColor3 = tbl3.State
			tbl3.Callback(tbl3:Get())

			if tbl3.Content.Open then
				tbl3.Content:Refresh(tbl3:Get())
			end
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Open = function()
			tbl3.Section:CloseContent()
			local tbl4 = {}
			local connection = nil
			local vector2 = Vector2.new(180, 175)
			local n = math.max(tbl3.Window.MenuScale and tbl3.Window.MenuScale.Scale or 1, 0.001)
			local page = tbl3.Page and tbl3.Page.Page or tbl3.Window.MainFrame or tbl3.Section.Extra
			local n2 = (Frame2.AbsolutePosition - page.AbsolutePosition) / n
			local n3 = Frame2.AbsoluteSize / n
			local n4 = page.AbsoluteSize / n
			local n5 = n2.X + n3.X - vector2.X
			local n6 = n2.Y + n3.Y + 1

			if n4.Y < n6 + vector2.Y then
				n6 = n2.Y - vector2.Y - 1
			end

			local n7 = math.clamp(n5, 0, math.max(n4.X - vector2.X, 0))
			local n8 = math.clamp(n6, 0, math.max(n4.Y - vector2.Y, 0))

			local Frame4 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = page,
				Position = UDim2.fromOffset(n7, n8),
				Size = UDim2.fromOffset(vector2.X, vector2.Y),
				ZIndex = 20,
			})

			local Frame5 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(60, 60, 60),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(12, 12, 12),
				BorderMode = "Inset",
				BorderSizePixel = 1,
				Parent = Frame4,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 20,
			})

			local Frame6 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(40, 40, 40),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 21,
			})

			local Frame7 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(0, 2, 0, 2),
				Size = UDim2.new(0, 152, 0, 152),
				ZIndex = 22,
			})

			local Frame8 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(1, -19, 0, 2),
				Size = UDim2.new(0, 17, 0, 152),
				ZIndex = 22,
			})

			local Frame9 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(0, 2, 1, -14),
				Size = UDim2.new(0, 152, 0, 12),
				ZIndex = 22,
			})

			local Frame10 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(255, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Frame7,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 23,
			})

			local new = NumberSequenceKeypoint.new

			tbl:RenderObject("UIGradient", {
				Parent = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(255, 255, 255),
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Parent = Frame10,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 24,
				}),
				Rotation = 0,
				Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), new(1, 1) }),
			})

			local new2 = NumberSequenceKeypoint.new

			tbl:RenderObject("UIGradient", {
				Parent = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Parent = Frame10,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 25,
				}),
				Rotation = 90,
				Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), new2(1, 0) }),
			})

			local Frame11 = tbl:RenderObject("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 1,
				Parent = Frame10,
				Size = UDim2.new(0, 7, 0, 7),
				ZIndex = 26,
			})

			tbl:RenderObject("Frame", {
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 1,
				Parent = Frame11,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 27,
			})

			tbl:RenderObject("TextButton", {
				Active = true,
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Interactable = true,
				Parent = Frame10,
				Size = UDim2.new(1, 0, 1, 0),
				Text = "",
				ZIndex = 28,
			})

			local Frame12 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				Parent = Frame8,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 23,
			})

			local v = tbl
			local renderObject = v.RenderObject
			local tbl5 = {}
			local colorSequence = ColorSequence.new
			local tbl6 = {}
			local v2 = ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1))
			local v3 = ColorSequenceKeypoint.new(0.16666666666666666, Color3.fromHSV(0.16666666666666666, 1, 1))
			local v4 = ColorSequenceKeypoint.new(0.33333333333333331, Color3.fromHSV(0.33333333333333331, 1, 1))
			local v5 = ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1))
			local v6 = ColorSequenceKeypoint.new(0.66666666666666663, Color3.fromHSV(0.66666666666666663, 1, 1))
			local v7 = ColorSequenceKeypoint.new(0.83333333333333337, Color3.fromHSV(0.83333333333333337, 1, 1))
			local new3 = ColorSequenceKeypoint.new
			local color = Color3.fromHSV
			tbl6[1] = v2
			tbl6[2] = v3
			tbl6[3] = v4
			tbl6[4] = v5
			tbl6[5] = v6
			tbl6[6] = v7

			do
				local values = table.pack(new3(1, color(1, 1, 1)))
				table.move(values, 1, values.n, 7, tbl6)
			end

			tbl5.Color = colorSequence(tbl6)
			tbl5.Parent = Frame12
			tbl5.Rotation = 90
			renderObject(v, "UIGradient", tbl5)

			local Frame13 = tbl:RenderObject("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 1,
				Parent = Frame12,
				Size = UDim2.new(1, 4, 0, 3),
				ZIndex = 26,
			})

			tbl:RenderObject("TextButton", {
				Active = true,
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Interactable = true,
				Parent = Frame12,
				Size = UDim2.new(1, 0, 1, 0),
				Text = "",
				ZIndex = 28,
			})

			local Frame14 = tbl:RenderObject("Frame", {
				BackgroundColor3 = tbl3.State,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				Parent = Frame9,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 23,
			})

			local new4 = NumberSequenceKeypoint.new

			tbl:RenderObject("UIGradient", {
				Parent = Frame14,
				Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), new4(1, 0.8) }),
			})

			local n9, n10, n11 = tbl3.State:ToHSV()
			local str = nil
			local flag = false
			local flag2 = false

			local function fn3(arg2, arg3)
				local connection2 = arg2:Connect(arg3)
				tbl4[#tbl4 + 1] = connection2
				return connection2
			end

			local function fn4(arg2)
				return tbl:MouseLocation(arg2)
			end

			local function fn5(arg2, arg3)
				return tbl:IsPointInGui(arg2, arg3)
			end

			local function fn6(arg2)
				local absolutePosition = Frame10.AbsolutePosition
				local absoluteSize = Frame10.AbsoluteSize
				if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
					return
				end
				n10 = math.clamp((arg2.X - absolutePosition.X) / absoluteSize.X, 0, 1)
				n11 = 1 - math.clamp((arg2.Y - absolutePosition.Y) / absoluteSize.Y, 0, 1)
				flag2 = true
				tbl3:Set(Color3.fromHSV(n9, n10, n11))
				flag2 = false
			end

			local function fn7(arg2)
				local absolutePosition = Frame12.AbsolutePosition
				local absoluteSize = Frame12.AbsoluteSize
				if absoluteSize.Y <= 0 then
					return
				end
				n9 = math.clamp((arg2.Y - absolutePosition.Y) / absoluteSize.Y, 0, 1)
				flag2 = true
				tbl3:Set(Color3.fromHSV(n9, n10, n11))
				flag2 = false
			end

			tbl3.Content.Close = function()
				if flag then
					return
				end
				flag = true
				tbl3.Content.Open = false
				str = nil

				for _, v8 in ipairs(tbl4) do
					if v8 then
						v8:Disconnect()
					end
				end

				tbl4 = {}

				if connection then
					connection:Disconnect()
					connection = nil
				end

				if Frame4 then
					Frame4:Destroy()
				end

				tbl3.Content.Refresh = function()
				end
			end

			tbl3.Content.Refresh = function(arg2, backgroundColor3)
				if flag or typeof(backgroundColor3) ~= "Color3" then
					return
				end

				if not flag2 then
					local v8, v9, v10 = backgroundColor3:ToHSV()

					if v9 > 0.001 then
						n9 = v8
					end

					n10 = v9
					n11 = v10
				end

				Frame10.BackgroundColor3 = Color3.fromHSV(n9, 1, 1)
				Frame11.Position = UDim2.new(n10, 0, 1 - n11, 0)
				Frame13.Position = UDim2.new(0.5, 0, n9, 0)
				Frame14.BackgroundColor3 = backgroundColor3
			end

			tbl3.Content.Open = true
			tbl3.Section.Content = tbl3.Content
			tbl3.Content:Refresh(tbl3.State)

			if tbl3.Page and tbl3.Page.Page then
				fn3(tbl3.Page.Page:GetPropertyChangedSignal("Visible"), function()
					if not tbl3.Page.Page.Visible and tbl3.Content.Open then
						tbl3.Section:CloseContent()
					end
				end)
			end

			fn3(UserInputService.InputChanged, function(arg2)
				if not tbl3.Content.Open or not str then
					return
				end

				if arg2.UserInputType ~= Enum.UserInputType.MouseMovement and arg2.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local v8 = fn4(arg2)

				if str == "ValSat" then
					fn6(v8)
				elseif str == "Hue" then
					fn7(v8)
				end
			end)

			fn3(UserInputService.InputEnded, function(arg2)
				if arg2.UserInputType == Enum.UserInputType.MouseButton1 or arg2.UserInputType == Enum.UserInputType.Touch then
					str = nil
				end
			end)

			connection = UserInputService.InputBegan:Connect(function(input)
				if not tbl3.Content.Open then
					return
				end
				local userInputType = input.UserInputType
				if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
					return
				end
				local v8 = fn4(input)

				if fn5(Frame10, v8) then
					str = "ValSat"
					fn6(v8)
					return
				end

				if fn5(Frame12, v8) then
					str = "Hue"
					fn7(v8)
					return
				end

				if not fn5(Frame4, v8) and not fn5(Frame, v8) then
					tbl3.Section:CloseContent()
				end
			end)
		end

		tbl:CreateConnection(TextButton.Activated, function()
			if tbl3.Content.Open then
				tbl3.Section:CloseContent()
			else
				tbl3:Open()
			end
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(180, 180, 180))
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(140, 140, 140))
		end)

		tbl3:Set(tbl3.State)
		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "Colorpicker")
		return tbl3
	end

	index3.CreateTextbox = function(section, arg)
		local tbl2 = arg or {}
		local tbl3 = { Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "Textbox" }
		tbl3.State = tostring(tbl2.state or tbl2.State or tbl2.default or tbl2.Default or "")
		tbl3.Placeholder = tbl2.placeholder or tbl2.Placeholder or ""
		tbl3.MaxLength = tbl2.maxLength or tbl2.MaxLength
		tbl3.Numeric = tbl2.numeric or tbl2.Numeric or false

		tbl3.Callback = tbl2.callback or tbl2.Callback or function()
		end

		tbl3.Window = section.Window
		tbl3.Page = section.Page
		tbl3.Section = section

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 39),
			ZIndex = 3,
		})

		tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 41, 0, 2),
			Size = UDim2.new(1, -61, 0, 13),
			ZIndex = 3,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 40, 0, 17),
			Size = UDim2.new(1, -80, 0, 17),
			ZIndex = 3,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(36, 36, 36),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		local TextBox = tbl:RenderObject("TextBox", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClearTextOnFocus = false,
			Parent = Frame3,
			PlaceholderColor3 = Color3.fromRGB(105, 105, 105),
			PlaceholderText = tbl3.Placeholder,
			Position = UDim2.new(0, 5, 0, 0),
			Size = UDim2.new(1, -10, 1, 0),
			Text = "",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextTruncate = "AtEnd",
			TextXAlignment = "Left",
			ZIndex = 4,
		})

		local function fn3(arg2)
			local str = tostring(arg2 or "")
			local v

			if tbl3.Numeric then
				v = string.gsub(str, "[^%d]", "")
			else
				v = str
			end

			local str2

			if type(tbl3.MaxLength) == "number" and tbl3.MaxLength >= 0 then
				str2 = string.sub(v, 1, tbl3.MaxLength)
			else
				str2 = v
			end

			return str2
		end

		tbl3.Set = function(arg2, arg3, arg4)
			tbl3.State = fn3(arg3)
			TextBox.Text = tbl3.State

			if not arg4 then
				tbl3.Callback(tbl3.State)
			end
		end

		tbl3.Get = function()
			return fn3(TextBox.Text)
		end

		tbl:CreateConnection(TextBox.Focused, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
		end)

		tbl:CreateConnection(TextBox.FocusLost, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
			tbl3:Set(TextBox.Text)
		end)

		if tbl3.Numeric or tbl3.MaxLength then
			tbl:CreateConnection(TextBox:GetPropertyChangedSignal("Text"), function()
				local v = fn3(TextBox.Text)

				if TextBox.Text ~= v then
					TextBox.Text = v
				end
			end)
		end

		tbl3:Set(tbl3.State, true)
		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "Textbox")
		return tbl3
	end

	index3.CreateSearchList = function(section, arg)
		local tbl2 = arg or {}
		local tbl3 = { Name = tbl2.name or tbl2.Name or "Search list" }
		tbl3.State = tostring(tbl2.state or tbl2.State or "")
		tbl3.Options = tbl2.options or tbl2.Options or {}

		tbl3.Callback = tbl2.callback or tbl2.Callback or function()
		end

		tbl3.Height = math.max(120, tonumber(tbl2.height or tbl2.Height) or 470)
		tbl3.ShowSelectionLabel = tbl2.ShowSelectionLabel ~= false
		tbl3.BoldSelected = tbl2.BoldSelected == true
		tbl3.NoBullet = tbl2.NoBullet == true
		tbl3.Filtered = {}
		tbl3.Window = section.Window
		tbl3.Page = section.Page
		tbl3.Section = section
		local n = 18
		local n2 = math.max(12, tonumber(tbl2.poolSize or tbl2.PoolSize) or 26)

		local tbl4 = {
			Common = Color3.fromRGB(190, 190, 190),
			Uncommon = Color3.fromRGB(80, 210, 95),
			Rare = Color3.fromRGB(75, 125, 235),
			Legendary = Color3.fromRGB(150, 75, 225),
			Godly = Color3.fromRGB(235, 75, 75),
			Ancient = Color3.fromRGB(235, 155, 50),
			Unique = Color3.fromRGB(245, 205, 55),
			Vintage = Color3.fromRGB(245, 205, 55),
			Chroma = Color3.fromRGB(235, 75, 185),
			Secret = Color3.fromRGB(105, 105, 105),
			Unobtainable = Color3.fromRGB(150, 150, 150),
			Promotional = Color3.fromRGB(65, 200, 195),
			Immortal = Color3.fromRGB(255, 70, 190),
			Developer = Color3.fromRGB(255, 145, 45),
			Diamond = Color3.fromRGB(70, 220, 255),
			["Easter 2020"] = Color3.fromRGB(255, 125, 205),
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, tbl3.Height),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 20, 0, 0),
			Size = UDim2.new(1, -40, 0, 20),
			ZIndex = 3,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(36, 36, 36),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
			Rotation = 270,
			Parent = Frame3,
		})

		local TextBox = tbl:RenderObject("TextBox", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClearTextOnFocus = false,
			Parent = Frame3,
			PlaceholderColor3 = Color3.fromRGB(110, 110, 110),
			PlaceholderText = "Pesquisar...",
			Position = UDim2.new(0, 7, 0, 0),
			Size = UDim2.new(1, -24, 1, 0),
			Text = "",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left",
			ZIndex = 5,
		})

		tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(1, -17, 0, 0),
			Size = UDim2.new(0, 13, 1, 0),
			Text = "⌕",
			TextColor3 = Color3.fromRGB(125, 125, 125),
			TextSize = 9,
			TextStrokeTransparency = 1,
			ZIndex = 4,
		})

		local Frame4 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 20, 0, 28),
			Size = UDim2.new(1, -40, 1, -70),
			ZIndex = 3,
		})

		local ScrollingFrame = tbl:RenderObject("ScrollingFrame", {
			Active = true,
			BackgroundColor3 = Color3.fromRGB(31, 31, 31),
			BorderSizePixel = 0,
			BottomImage = "rbxassetid://7783554086",
			CanvasSize = UDim2.new(),
			MidImage = "rbxassetid://7783554086",
			Parent = Frame4,
			Position = UDim2.new(0, 1, 0, 1),
			ScrollBarImageColor3 = Color3.fromRGB(75, 75, 75),
			ScrollBarThickness = 5,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = true,
			Size = UDim2.new(1, -2, 1, -2),
			TopImage = "rbxassetid://7783554086",
			VerticalScrollBarInset = "ScrollBar",
			ZIndex = 3,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 22, 1, -38),
			Size = UDim2.new(1, -44, 0, 16),
			Text = "",
			TextColor3 = Color3.fromRGB(155, 155, 155),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextTruncate = "AtEnd",
			TextXAlignment = "Left",
			ZIndex = 3,
		})

		TextLabel.Visible = tbl3.ShowSelectionLabel

		local TextLabel2 = tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 22, 1, -22),
			Size = UDim2.new(1, -44, 0, 16),
			Text = "",
			TextColor3 = Color3.fromRGB(155, 155, 155),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextTruncate = "AtEnd",
			TextXAlignment = "Left",
			ZIndex = 3,
		})

		local tbl5 = {}

		local function fn3(arg2)
			if type(arg2) == "table" then
				return tostring(arg2.Display or arg2.Name or arg2.Key or "")
			end
			return tostring(arg2)
		end

		local function fn4(arg2)
			if type(arg2) == "table" then
				return tostring(arg2.Key or arg2.Value or arg2.Name or "")
			end
			return tostring(arg2)
		end

		local function fn5(arg2)
			local str = tostring(arg2 or "")

			for _, option in ipairs(tbl3.Options) do
				if fn4(option) == str then
					return option
				end
			end
		end

		local function fn6()
			local n3 = math.max(1, math.floor(ScrollingFrame.CanvasPosition.Y / n) + 1)

			for i, v in ipairs(tbl5) do
				local n4 = n3 + i - 1
				local v2 = tbl3.Filtered[n4]
				v.Option = v2
				v.Frame.Visible = v2 ~= nil

				if v2 then
					local v3 = fn4(v2)
					local flag = type(v2) == "table"

					if flag then
						flag = tostring(v2.Rarity or "")
					end

					flag = flag or ""
					local flag2 = type(v2) ~= "table" or v2.Available ~= false
					v.Frame.Position = UDim2.new(0, 0, 0, (n4 - 1) * n)
					local flag3 = v3 == tbl3.State
					local str = tbl3.NoBullet and "" or "  •  "
					v.Title.RichText = false
					v.Title.Text = str .. fn3(v2)
					v.Title.FontFace = tbl3.BoldSelected and flag3 and index.FontFaceBold or index.FontFace
					v.Title.TextColor3 = v3 == tbl3.State and tbl3.Window.Accent or not flag2 and Color3.fromRGB(82, 82, 82) or tbl4[flag] or Color3.fromRGB(205, 205, 205)
					v.Frame.BackgroundColor3 = v3 == tbl3.State and Color3.fromRGB(43, 43, 43) or Color3.fromRGB(31, 31, 31)
					v.Accent.Visible = v3 == tbl3.State
					v.Accent.BackgroundColor3 = tbl3.Window.Accent
				end
			end
		end

		local function fn7(arg2)
			local v = string.gsub(string.gsub(string.lower(TextBox.Text or ""), "^%s+", ""), "%s+$", "")
			tbl3.Filtered = {}

			for _, option in ipairs(tbl3.Options) do
				local lower = string.lower
				local v2 = fn3(option)
				local v3 = fn4(option)
				local flag = type(option) == "table"

				if flag then
					flag = tostring(option.Rarity or "")
				end

				local v4 = lower(v2 .. " " .. v3 .. " " .. (flag or ""))

				if v == "" or string.find(v4, v, 1, true) then
					tbl3.Filtered[#tbl3.Filtered + 1] = option
				end
			end

			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, #tbl3.Filtered * n)

			if arg2 then
				ScrollingFrame.CanvasPosition = Vector2.zero
			end

			fn6()
		end

		for i = 1, n2 do
			local Frame5 = tbl:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(31, 31, 31),
				BorderSizePixel = 0,
				Parent = ScrollingFrame,
				Size = UDim2.new(1, -5, 0, 18),
				Visible = false,
				ZIndex = 3,
			})

			local TextLabel3 = tbl:RenderObject("TextLabel", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.fromOffset(7, 0),
				Size = UDim2.new(1, -11, 1, 0),
				Text = "",
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTruncate = "AtEnd",
				TextXAlignment = "Left",
				ZIndex = 4,
			})

			local Frame6 = tbl:RenderObject("Frame", {
				BackgroundColor3 = tbl3.Window.Accent,
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.fromOffset(0, 1),
				Size = UDim2.new(0, 2, 1, -2),
				Visible = false,
				ZIndex = 5,
			})

			local TextButton = tbl:RenderObject("TextButton", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame5,
				Size = UDim2.new(1, 0, 1, 0),
				Text = "",
				ZIndex = 5,
			})

			local tbl6 = { Frame = Frame5, Title = TextLabel3, Accent = Frame6, Button = TextButton }
			tbl5[i] = tbl6

			tbl:CreateConnection(TextButton.Activated, function()
				if tbl6.Option then
					tbl3:Set(fn4(tbl6.Option))
				end
			end)

			tbl:CreateConnection(TextButton.MouseEnter, function()
				local option = tbl6.Option

				if option then
					local state = tbl3.State
					option = fn4(tbl6.Option) ~= state
				end

				if option then
					tbl6.Frame.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
				end
			end)

			tbl:CreateConnection(TextButton.MouseLeave, fn6)
		end

		tbl3.Get = function()
			return tbl3.State
		end

		tbl3.Set = function(arg2, arg3, arg4)
			local v = fn5(arg3)
			if not v then
				return false
			end
			tbl3.State = fn4(v)

			if tbl3.ShowSelectionLabel then
				TextLabel.Text = "selecionado: " .. fn3(v)
			end

			fn6()

			if not arg4 then
				tbl3.Callback(tbl3.State, v)
			end

			return true
		end

		tbl3.SetOptions = function(arg2, arg3, arg4, arg5, arg6)
			local canvasPosition = ScrollingFrame.CanvasPosition
			tbl3.Options = type(arg3) == "table" and arg3 or {}
			fn7(arg6 == true)

			if arg6 ~= true then
				local v = ScrollingFrame
				local vector2 = Vector2.new
				local clamp = math.clamp
				local y = canvasPosition.Y
				local n3 = math.max(0, #tbl3.Filtered * n - ScrollingFrame.AbsoluteWindowSize.Y)
				v.CanvasPosition = vector2(0, clamp(y, 0, n3))
			end

			if not tbl3.Options[1] then
				tbl3.State = ""

				if tbl3.ShowSelectionLabel then
					TextLabel.Text = "selecionado: nenhum"
				end

				TextLabel2.Text = "nenhuma aparência encontrada"
				fn6()
				return
			end

			if not tbl3:Set(arg4 or tbl3.State, arg5) and tbl3.Options[1] then
				tbl3:Set(fn4(tbl3.Options[1]), arg5)
			end
		end

		tbl3.SetStatus = function(arg2, arg3, textColor3)
			TextLabel2.Text = tostring(arg3 or "")
			TextLabel2.TextColor3 = textColor3 or Color3.fromRGB(155, 155, 155)
		end

		tbl:CreateConnection(TextBox:GetPropertyChangedSignal("Text"), function()
			fn7(true)
		end)

		tbl:CreateConnection(ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"), fn6)
		local flag = false
		local holder = tbl3.Section.Holder
		local scrollingEnabled = nil

		tbl:CreateConnection(ScrollingFrame.MouseEnter, function()
			flag = true

			if holder and holder:IsA("ScrollingFrame") then
				scrollingEnabled = holder.ScrollingEnabled
				holder.ScrollingEnabled = false
			end
		end)

		tbl:CreateConnection(ScrollingFrame.MouseLeave, function()
			flag = false

			if holder and holder:IsA("ScrollingFrame") and scrollingEnabled ~= nil then
				holder.ScrollingEnabled = scrollingEnabled
				scrollingEnabled = nil
			end
		end)

		tbl:CreateConnection(UserInputService.InputChanged, function(arg2)
			if arg2.UserInputType ~= Enum.UserInputType.MouseWheel then
				return
			end
			local mouseLocation = UserInputService:GetMouseLocation()
			local absolutePosition = ScrollingFrame.AbsolutePosition
			local absoluteSize = ScrollingFrame.AbsoluteSize
			if not (flag or mouseLocation.X >= absolutePosition.X and mouseLocation.X <= absolutePosition.X + absoluteSize.X and mouseLocation.Y >= absolutePosition.Y and mouseLocation.Y <= absolutePosition.Y + absoluteSize.Y) or not ScrollingFrame.Visible then
				return
			end
			local z = arg2.Position.Z
			if z == 0 then
				return
			end
			local n3 = math.max(0, #tbl3.Filtered * n - ScrollingFrame.AbsoluteWindowSize.Y)
			ScrollingFrame.CanvasPosition = Vector2.new(0, math.clamp(ScrollingFrame.CanvasPosition.Y - z * n * 3, 0, n3))
		end)

		tbl:CreateConnection(TextBox.Focused, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
		end)

		tbl:CreateConnection(TextBox.FocusLost, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
		end)

		fn7(true)

		if tbl3.State ~= "" then
			tbl3:Set(tbl3.State, true)
		elseif tbl3.Options[1] then
			tbl3:Set(fn4(tbl3.Options[1]), true)
		end

		tbl3.Window:RegisterConfigControl(tbl3, tbl2, "SearchList")
		return tbl3
	end

	index3.CreateButton = function(arg, arg2)
		local tbl2 = arg2 or {}

		local tbl3 = {
			Name = tbl2.name or tbl2.Name or tbl2.title or tbl2.Title or "Button",
			Callback = tbl2.callback or tbl2.Callback or function()
			end,
			Window = arg.Window,
			Page = arg.Page,
			Section = arg,
		}

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, 28),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 20, 0, 4),
			Size = UDim2.new(1, -40, 0, 20),
			ZIndex = 3,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(36, 36, 36),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 3,
		})

		local UIGradient = tbl:RenderObject("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
			Rotation = 270,
			Parent = Frame3,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame3,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 3,
			RichText = true,
			Text = tbl3.Name,
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 9,
			TextStrokeTransparency = 1,
			TextXAlignment = "Center",
		})

		local TextButton = tbl:RenderObject("TextButton", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame2,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			ZIndex = 4,
		})

		tbl3.SetName = function(arg3, name)
			tbl3.Name = name
			TextLabel.Text = name
		end

		tbl3.Fire = function()
			tbl3.Callback()
		end

		tbl:CreateConnection(TextButton.Activated, function()
			tbl3:Fire()
		end)

		tbl:CreateConnection(TextButton.MouseEnter, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(245, 245, 245))
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			local color = Color3.fromRGB
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), color(220, 220, 220))
		end)

		return tbl3
	end

	index3.CreatePlayerList = function(section, arg)
		local tbl2 = arg or {}

		local tbl3 = {
			Callback = tbl2.callback or tbl2.Callback or function()
			end,
			Filter = tbl2.filter or tbl2.Filter,
			Height = tbl2.height or tbl2.Height or 420,
			IncludeLocalPlayer = tbl2.includeLocalPlayer or tbl2.IncludeLocalPlayer or false,
		}

		tbl3.PlayersService = tbl2.playersService or tbl2.PlayersService or game:GetService("Players")
		tbl3.GetPlayerColor = tbl2.getPlayerColor or tbl2.GetPlayerColor
		tbl3.Rows = {}
		tbl3.Selected = nil
		tbl3.Window = section.Window
		tbl3.Page = section.Page
		tbl3.Section = section

		local Frame = tbl:RenderObject("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = tbl3.Section.Holder,
			Size = UDim2.new(1, 0, 0, tbl3.Height),
			ZIndex = 3,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 20, 0, 0),
			Size = UDim2.new(1, -40, 1, 0),
			ZIndex = 3,
		})

		local ScrollingFrame = tbl:RenderObject("ScrollingFrame", {
			AutomaticCanvasSize = "Y",
			BackgroundColor3 = Color3.fromRGB(32, 32, 32),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			BottomImage = "rbxassetid://7783554086",
			CanvasSize = UDim2.new(0, 0, 0, 0),
			MidImage = "rbxassetid://7783554086",
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			ScrollBarImageColor3 = Color3.fromRGB(65, 65, 65),
			ScrollBarThickness = 5,
			Size = UDim2.new(1, -2, 1, -2),
			TopImage = "rbxassetid://7783554086",
			VerticalScrollBarInset = "None",
			ZIndex = 3,
		})

		tbl:RenderObject("UIListLayout", {
			Parent = ScrollingFrame,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			SortOrder = "LayoutOrder",
			VerticalAlignment = "Top",
		})

		local function fn3()
			for k, row in pairs(tbl3.Rows) do
				local flag = k == tbl3.Selected
				local getPlayerColor = tbl3.GetPlayerColor and tbl3.GetPlayerColor(k)
				row.Frame.BackgroundTransparency = flag and 0 or 1
				row.Title.TextTransparency = 0
				row.Title.TextColor3 = getPlayerColor or Color3.fromRGB(205, 205, 205)
				row.Title.FontFace = flag and index.FontFaceBold or index.FontFace
				row.Accent.Visible = false
			end
		end

		tbl3.Get = function()
			return tbl3.Selected
		end

		tbl3.GetPlayers = function()
			local tbl4 = {}

			for _, player in ipairs(tbl3.PlayersService:GetPlayers()) do
				if (tbl3.IncludeLocalPlayer or player ~= tbl3.PlayersService.LocalPlayer) and (not tbl3.Filter or tbl3.Filter(player)) then
					tbl4[#tbl4 + 1] = player
				end
			end

			table.sort(tbl4, function(arg2, arg3)
				local str = arg2.Name:lower()
				local str2 = arg3.Name:lower()
				if str == str2 then
					return arg2.Name:lower() < arg3.Name:lower()
				end
				return str < str2
			end)

			return tbl4
		end

		tbl3.Set = function(arg2, selected, arg3)
			if selected ~= nil and not tbl3.Rows[selected] then
				return false
			end
			tbl3.Selected = selected
			fn3()

			if not arg3 then
				tbl3.Callback(selected)
			end

			return true
		end

		tbl3.RefreshColors = function()
			fn3()
		end

		tbl3.Refresh = function()
			local selected = tbl3.Selected

			for _, row in pairs(tbl3.Rows) do
				row.Frame:Destroy()
			end

			table.clear(tbl3.Rows)
			local players = tbl3:GetPlayers()

			for i, player in ipairs(players) do
				local Frame3 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(38, 38, 38),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = i,
					Parent = ScrollingFrame,
					Size = UDim2.new(1, -5, 0, 18),
					ZIndex = 3,
				})

				local TextLabel = tbl:RenderObject("TextLabel", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = Frame3,
					Position = UDim2.new(0, 8, 0, 0),
					Size = UDim2.new(1, -10, 1, 0),
					ZIndex = 3,
					Text = player.DisplayName ~= "" and player.DisplayName ~= player.Name and player.Name .. " (" .. player.DisplayName .. ")" or player.Name,
					TextColor3 = Color3.fromRGB(205, 205, 205),
					TextSize = 9,
					TextStrokeTransparency = 1,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = "Left",
				})

				local Frame4 = tbl:RenderObject("Frame", {
					BackgroundColor3 = tbl3.Window.Accent,
					BorderSizePixel = 0,
					Parent = Frame3,
					Position = UDim2.fromOffset(0, 1),
					Size = UDim2.new(0, 2, 1, -2),
					Visible = false,
					ZIndex = 4,
				})

				local TextButton = tbl:RenderObject("TextButton", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = Frame3,
					Size = UDim2.new(1, 0, 1, 0),
					Text = "",
					ZIndex = 4,
				})

				tbl3.Rows[player] = { Button = TextButton, Accent = Frame4, Frame = Frame3, Title = TextLabel }

				tbl:CreateConnection(TextButton.Activated, function()
					if tbl3.Window.Enabled then
						tbl3:Set(player)
					end
				end)

				tbl:CreateConnection(TextButton.MouseEnter, function()
					if tbl3.Window.Enabled and tbl3.Selected ~= player then
						Frame3.BackgroundTransparency = 0
						Frame3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
					end
				end)

				tbl:CreateConnection(TextButton.MouseLeave, function()
					if tbl3.Selected ~= player then
						Frame3.BackgroundTransparency = 1
					end
				end)
			end

			if selected and tbl3.Rows[selected] then
				tbl3:Set(selected)
			else
				tbl3:Set(players[1])
			end
		end

		tbl:CreateConnection(tbl3.PlayersService.PlayerAdded, function()
			task.defer(function()
				tbl3:Refresh()
			end)
		end)

		tbl:CreateConnection(tbl3.PlayersService.PlayerRemoving, function(arg2)
			if tbl3.Selected == arg2 then
				tbl3.Selected = nil
			end

			task.defer(function()
				tbl3:Refresh()
			end)
		end)

		tbl3:Refresh()
		return tbl3
	end

	local mellstroyMenuWindow = getgenv().__MellstroyMenuWindow

	if mellstroyMenuWindow and type(mellstroyMenuWindow.Unload) == "function" then
		pcall(function()
			mellstroyMenuWindow:Unload()
		end)
	end

	local v = index:CreateWindow({})
	local tbl2 = { TrashTalk = false, TrashTalkDelay = 12 }
	getgenv().__MellstroyMenuWindow = v

	v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
		if getgenv().__MellstroyMenuWindow == v then
			getgenv().__MellstroyMenuWindow = nil
		end
	end

	local v2 = v:CreatePage({ Icon = "rbxassetid://15453302474" })
	local v3 = v:CreatePage({ Icon = "rbxassetid://15453313321" })
	local v4 = v:CreatePage({ Icon = "rbxassetid://15453335745" })
	local v5 = v:CreatePage({ Icon = "rbxassetid://15453344494" })
	local v6 = v:CreatePage({ Icon = "rbxassetid://15453349637" })
	local v7 = v:CreatePage({ Icon = "rbxassetid://15453354931" })
	local v8 = v:CreatePage({ Icon = "rbxassetid://15453359751" })
	local v9 = v:CreatePage({ Icon = "rbxassetid://15453364412" })
	local v10 = v2:CreateSection({ Name = "Tipo de arma", Size = 75, Side = "Left" })
	local v11 = v2:CreateSection({ Name = "Mira automática", Size = 180, Side = "Left" })
	local v12 = v2:CreateSection({ Name = "Outros", Size = 165, Side = "Right" })
	local v13 = v3:CreateSection({ Name = "Anti-mira", Size = 90, Side = "Left" })
	local v14 = v4:CreateSection({ Name = "Coletar moedas", Size = 90, Side = "Left" })
	v14.Settings = v4:CreateSection({ Name = "Configurações", Size = 90, Side = "Right" })
	local v15 = v5:CreateSection({ Name = "ESP de jogadores", Size = 330, Side = "Left" })
	local v16 = v5:CreateSection({ Name = "Modelos coloridos", Size = 158, Side = "Left" })
	local v17 = v5:CreateSection({ Name = "Outros ESP", Size = 200, Side = "Right" })
	local v18 = v5:CreateSection({ Name = "Efeitos", Size = 288, Side = "Right" })
	local v19 = v6:CreateSection({ Name = "Movimento", Size = 506, Side = "Left" })
	local v20 = v6:CreateSection({ Name = "Diversos", Size = 506, Side = "Right" })
	local v21 = v9:CreateSection({ Name = "Predefinições", Size = 506, Side = "Left" })
	local v22 = v9:CreateSection({ Name = "Configurações", Size = 506, Side = "Right" })
	local v23 = v8:CreateSection({ Name = "Jogadores", Size = 506, Side = "Left" })
	local v24 = v8:CreateSection({ Name = "Informações", Size = 104, Side = "Right" })
	local v25 = v8:CreateSection({ Name = "Ajustes", Size = 220, Side = "Right" })
	local v26 = v8:CreateSection({ Name = "Ações", Size = 106, Side = "Right" })
	local tbl3 = {}
	v24.Holder.AutomaticCanvasSize = Enum.AutomaticSize.None
	v24.Holder.CanvasSize = UDim2.new()
	v24.Holder.ScrollingEnabled = false
	v24.Holder.ScrollBarThickness = 0
	v24.Holder.CanvasPosition = Vector2.zero

	tbl3.Card = tbl:RenderObject("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = v24.Holder,
		Size = UDim2.new(1, 0, 0, 72),
		ZIndex = 4,
	})

	tbl3.Avatar = tbl:RenderObject("ImageLabel", {
		BackgroundColor3 = Color3.fromRGB(20, 20, 20),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		BorderSizePixel = 1,
		Parent = tbl3.Card,
		Position = UDim2.fromOffset(18, 10),
		Size = UDim2.fromOffset(52, 52),
		Image = "",
		ZIndex = 5,
	})

	tbl3.Title = tbl:RenderObject("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = tbl3.Card,
		Position = UDim2.fromOffset(80, 7),
		Size = UDim2.new(1, -94, 0, 15),
		FontFace = index.FontFaceBold,
		Text = "Nenhum jogador selecionado",
		TextColor3 = Color3.fromRGB(225, 225, 225),
		TextSize = 10,
		TextStrokeTransparency = 1,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
	})

	tbl3.Subtitle = tbl:RenderObject("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = tbl3.Card,
		Position = UDim2.fromOffset(80, 23),
		Size = UDim2.new(1, -94, 0, 13),
		Text = "",
		TextColor3 = Color3.fromRGB(140, 140, 140),
		TextSize = 9,
		TextStrokeTransparency = 1,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
	})

	tbl3.Details = tbl:RenderObject("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = tbl3.Card,
		Position = UDim2.fromOffset(80, 39),
		Size = UDim2.new(1, -94, 0, 27),
		Text = "Selecione um jogador",
		TextColor3 = Color3.fromRGB(175, 175, 175),
		TextSize = 8,
		TextStrokeTransparency = 1,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 5,
	})

	local function fn3()
		for _, child in ipairs(v24.Extra:GetChildren()) do
			if child:IsA("GuiObject") then
				child.Visible = false
			end
		end
	end

	fn3()
	tbl:CreateConnection(v24.Holder:GetPropertyChangedSignal("AbsoluteCanvasSize"), fn3)

	v22:CreateToggle({
		Name = "Marca d'água",
		State = true,
		Bindable = false,
		Callback = function(arg)
			v:SetWatermarkVisible(arg)
		end,
	})

	v22:CreateToggle({
		Name = "Lista de atalhos",
		State = true,
		Bindable = false,
		Callback = function(arg)
			v:SetKeybindListVisible(arg)
		end,
	})

	v22:CreateSlider({
		Name = "Escala do menu",
		State = 100,
		Min = 60,
		Max = 100,
		Decimals = 1,
		Suffix = "%",
		Configurable = false,
		Callback = function(arg)
			v.UserMenuScale = arg / 100

			if v.MenuScale then
				v.MenuScale.Scale = math.min(v.MenuScale.Scale, v.UserMenuScale)
			end
		end,
	})

	v22:CreateDropdown({
		Name = "Idioma",
		State = 1,
		Options = { "Português" },
		Configurable = false,
		Callback = function()
			-- Versão de teste: somente Português está disponível.
			-- Outros idiomas poderão ser adicionados aqui futuramente.
		end,
	})

	v22:CreateButton({
		Name = "Limpar todos os atalhos",
		Callback = function()
			for _, keybind in ipairs(v.Keybinds) do
				keybind:SetKey(nil, true)
				keybind:SetMode("Toggle", true, true)
				keybind:SetActive(false, true)
				keybind:Save()
			end
		end,
	})

	local function fn4()
		local str = "default"
		local HttpService = game:GetService("HttpService")
		local v27 = nil

		local function fn5(arg)
			local mellstroyFeedback = getgenv().__MellstroyFeedback

			if mellstroyFeedback and not mellstroyFeedback.Unloaded and type(mellstroyFeedback.Notify) == "function" then
				mellstroyFeedback:Notify(arg)
			end
		end

		local function fn6(arg)
			local str2 = string.sub(string.gsub(tostring(arg or "default"), "[^%w_%-]", "_"), 1, 32)
			return str2 ~= "" and str2 or "default"
		end

		local function fn7()
			return index.Folder .. "/" .. index.Configs .. "/profile_" .. fn6(str) .. ".json"
		end

		local function fn8()
			local tbl4 = {}

			if type(listfiles) == "function" then
				pcall(function()
					for _, v28 in ipairs(listfiles(index.Folder .. "/" .. index.Configs)) do
						local v29 = string.match(v28, "profile_(.+)%.json$")

						if v29 then
							tbl4[#tbl4 + 1] = v29
						end
					end
				end)
			end

			if #tbl4 == 0 then
				tbl4[1] = str
			end

			table.sort(tbl4, function(arg, arg2)
				return string.lower(arg) < string.lower(arg2)
			end)

			return tbl4
		end

		local function fn9(arg)
			if v27 then
				v27:SetOptions(fn8(), str, true, arg == true)
			end
		end

		v27 = v21:CreateSearchList({
			Name = "Lista de configurações",
			Options = fn8(),
			State = str,
			Height = 270,
			PoolSize = 16,
			ShowSelectionLabel = false,
			NoBullet = true,
			Configurable = false,
			Callback = function(arg)
				str = fn6(arg)
			end,
		})

		v21:CreateTextbox({
			Name = "Nome da configuração",
			State = str,
			MaxLength = 32,
			Configurable = false,
			Callback = function(arg)
				str = fn6(arg)
			end,
		})

		v21:CreateButton({
			Name = "Carregar",
			Callback = function()
				local configNotFound = fn6(str)

				if type(readfile) ~= "function" or type(isfile) ~= "function" then
					warn("[LCK Hub] executor does not support config files")
					fn5("o carregamento de configurações não é compatível")
					return
				end

				local v28 = fn7()
				local ok, result = pcall(isfile, v28)

				if not ok or not result then
					warn("[LCK Hub] config not found: " .. v28)
					fn5("configuração não encontrada: " .. configNotFound)
					return
				end

				local ok2, result2 = pcall(function()
					return HttpService:JSONDecode(readfile(v28))
				end)

				if not ok2 or not v:LoadConfigData(result2) then
					warn("[LCK Hub] config load failed: " .. tostring(result2))
					fn5("configuração inválida: " .. configNotFound)
					return
				end

				fn5("configuração carregada: " .. configNotFound)
			end,
		})

		v21:CreateButton({
			Name = "Salvar",
			Callback = function()
				local configSaveFailed = fn6(str)

				if type(writefile) ~= "function" then
					warn("[LCK Hub] executor does not support writefile")
					fn5("o salvamento de configurações não é compatível")
					return
				end

				local ok, result = pcall(function()
					if type(makefolder) == "function" then
						pcall(makefolder, index.Folder)
						pcall(makefolder, index.Folder .. "/" .. index.Configs)
					end

					local v28 = HttpService
					local jsonEncode = v28.JSONEncode
					local getConfigData = v.GetConfigData
					writefile(fn7(), jsonEncode(v28, getConfigData(v)))
				end)

				if not ok then
					warn("[LCK Hub] config save failed: " .. tostring(result))
					fn5("falha ao salvar configuração: " .. configSaveFailed)
				else
					fn5("configuração salva: " .. configSaveFailed)
				end

				fn9()
			end,
		})

		v21:CreateButton({
			Name = "Excluir",
			Callback = function()
				if type(delfile) ~= "function" or type(isfile) ~= "function" then
					warn("[LCK Hub] executor does not support config files")
					return
				end
				local v28 = fn7()
				local ok, result = pcall(isfile, v28)

				if ok and result then
					local ok2, result2 = pcall(delfile, v28)

					if not ok2 then
						warn("[LCK Hub] config delete failed: " .. tostring(result2))
					end
				end

				fn9(true)
			end,
		})

		v21:CreateButton({
			Name = "Importar da área de transferência",
			Callback = function()
				if type(getclipboard) ~= "function" then
					return
				end

				local ok, result = pcall(function()
					return HttpService:JSONDecode(getclipboard())
				end)

				if ok and type(result) == "table" then
					v:LoadConfigData(result)
				else
					warn("[LCK Hub] clipboard does not contain a valid config")
				end
			end,
		})

		v21:CreateButton({
			Name = "Exportar para a área de transferência",
			Callback = function()
				if type(setclipboard) == "function" then
					pcall(setclipboard, HttpService:JSONEncode(v:GetConfigData()))
				end
			end,
		})
	end

	fn4()

	local function fn5()
		local Players = game:GetService("Players")
		local localPlayer = Players.LocalPlayer
		local mellstroySkinChanger = getgenv().__MellstroySkinChanger

		if mellstroySkinChanger then
			mellstroySkinChanger.Unloaded = true

			if type(mellstroySkinChanger.RestoreAvatar) == "function" then
				pcall(function()
					mellstroySkinChanger:RestoreAvatar()
				end)

				if MobileMinus and MobilePlus then
					tbl:CreateConnection(MobileMinus.Activated, function()
						Content:Step(-1)
					end)

					tbl:CreateConnection(MobilePlus.Activated, function()
						Content:Step(1)
					end)
				end
			end

			if type(mellstroySkinChanger.RestoreType) == "function" then
				pcall(function()
					mellstroySkinChanger:RestoreType()
				end)
			end
		end

		local v27 = v7:CreateSection({ Name = "Personalização do modelo", Size = 280, Side = "Left" })
		local v28 = v7:CreateSection({ Name = "Configurações", Size = 208, Side = "Left" })
		local v29 = v7:CreateSection({ Name = "Visual da arma", Size = 506, Side = "Right" })

		local mellstroySkinChanger2 = {
			Enabled = false,
			CurrentType = "Knife",
			Selected = { Knife = "DefaultKnife", Gun = "DefaultGun" },
			Items = {},
			ItemsByType = { Knife = {}, Gun = {} },
			ItemByKey = {},
			TemplateCache = {},
			TemplateSource = {},
			CollectorSignatures = {},
			FailedAt = {},
			Applied = setmetatable({}, { __mode = "k" }),
			LoadGeneration = { Knife = 0, Gun = 0 },
			AvatarEnabled = false,
			AvatarTarget = "",
			AvatarGeneration = 0,
			AvatarVisualState = nil,
			CatalogLoaded = false,
			Unloaded = false,
		}

		local weapons = nil

		pcall(function()
			local database = game:GetService("ReplicatedStorage"):WaitForChild("Database", 20)
			database = database and database:WaitForChild("Sync", 20)

			if database and database:IsA("ModuleScript") then
				local module = require(database)

				if type(module) == "table" then
					weapons = module.Weapons
				end
			else
				database = database and database:WaitForChild("Item", 20)

				if database and database:IsA("ModuleScript") then
					weapons = require(database)
				end
			end
		end)

		if type(weapons) == "table" then
			local tbl4 = { Knife = {}, Gun = {} }

			for k, weapon in pairs(weapons) do
				local itemType = type(weapon) == "table" and weapon.ItemType

				if itemType == "Knife" or itemType == "Gun" then
					local str = tostring(weapon.ItemName or k)
					local v30 = string.lower(str)
					tbl4[itemType][v30] = (tbl4[itemType][v30] or 0) + 1
					local tbl5 = { Key = tostring(k), Name = str, Display = str, Type = itemType }
					local rarity = weapon.Chroma and "Chroma"

					if not rarity then
						rarity = tostring(weapon.Rarity or "Common")
					end

					tbl5.Rarity = rarity
					tbl5.ItemID = tostring(weapon.ItemID or "")
					tbl5.Image = tostring(weapon.Image or "")
					tbl5.Available = false
					mellstroySkinChanger2.Items[#mellstroySkinChanger2.Items + 1] = tbl5
					mellstroySkinChanger2.ItemsByType[itemType][#mellstroySkinChanger2.ItemsByType[itemType] + 1] = tbl5
					mellstroySkinChanger2.ItemByKey[tbl5.Key] = tbl5
				end
			end

			for _, item in ipairs(mellstroySkinChanger2.Items) do
				if tbl4[item.Type][string.lower(item.Name)] > 1 then
					item.Display = item.Name .. " [" .. item.Key .. "]"
				end
			end
		end

		for k, v30 in pairs(mellstroySkinChanger2.ItemsByType) do
			table.sort(v30, function(arg, arg2)
				local flag = arg.Key == (k == "Knife" and "DefaultKnife" or "DefaultGun")
				if flag ~= arg2.Key == (k == "Knife" and "DefaultKnife" or "DefaultGun") then
					return flag
				end
				return string.lower(arg.Display) < string.lower(arg2.Display)
			end)
		end

		local function fn6(arg)
			if arg:IsA("BasePart") then
				return true
			end
			return arg:FindFirstChildWhichIsA("BasePart", true) ~= nil
		end

		local function fn7(arg)
			for _, descendant in ipairs(arg:GetDescendants()) do
				if descendant:IsA("LuaSourceContainer") or descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction") or descendant:IsA("BindableEvent") or descendant:IsA("BindableFunction") or descendant:IsA("ClickDetector") or descendant:IsA("ProximityPrompt") or descendant:IsA("Humanoid") or descendant:IsA("AnimationController") or descendant:IsA("Sound") or descendant:IsA("JointInstance") or descendant:IsA("Constraint") then
					pcall(descendant.Destroy, descendant)
				end
			end
		end

		local tbl4 = {
			Head = true,
			HumanoidRootPart = true,
			Torso = true,
			UpperTorso = true,
			LowerTorso = true,
			["Left Arm"] = true,
			["Right Arm"] = true,
			["Left Leg"] = true,
			["Right Leg"] = true,
			LeftUpperArm = true,
			RightUpperArm = true,
			LeftUpperLeg = true,
			RightUpperLeg = true,
		}

		local function fn8(arg)
			local abs = math.abs
			local z = arg.Z
			return math.max(math.abs(arg.X), math.abs(arg.Y), abs(z))
		end

		local function fn9(arg, arg2, arg3)
			if #arg2 == 0 or #arg2 > 96 then
				return false, "invalid weapon part count"
			end

			if arg:FindFirstChildWhichIsA("Humanoid", true) then
				return false, "captured a character instead of a weapon"
			end
			local n = 0

			for _, v30 in ipairs(arg2) do
				if tbl4[v30.Name] then
					n += 1
				end

				local v31 = arg3:ToObjectSpace(v30.CFrame)
				if fn8(v30.Size) > 32 or v31.Position.Magnitude > 32 then
					return false, "weapon geometry exceeds 32 studs"
				end
				local specialMesh = v30:FindFirstChildWhichIsA("SpecialMesh")
				if specialMesh and fn8(specialMesh.Scale) > 32 then
					return false, "weapon mesh scale exceeds 32"
				end
			end

			if n >= 3 then
				return false, "captured avatar body parts"
			end
			return true
		end

		local function createModel(arg, arg2, arg3, arg4)
			local ok, result = pcall(arg.Clone, arg)
			if not ok or not result then
				return nil, "model is not clonable"
			end
			fn7(result)
			local tbl5 = {}

			if result:IsA("BasePart") then
				tbl5[1] = result
			else
				for _, descendant in ipairs(result:GetDescendants()) do
					if descendant:IsA("BasePart") then
						tbl5[#tbl5 + 1] = descendant
					end
				end
			end

			if #tbl5 == 0 then
				result:Destroy()
				return nil, "model has no parts"
			end
			local grip = result:IsA("Tool") and result.Grip or nil
			local isBasePart = result:IsA("BasePart") and result or result:FindFirstChild("Handle", true)

			if not isBasePart or not isBasePart:IsA("BasePart") then
				isBasePart = tbl5[1]
			end

			arg3 = typeof(arg3) == "CFrame" and arg3 or isBasePart.CFrame
			local v30, v31 = fn9(result, tbl5, arg3)
			if not v30 then
				result:Destroy()
				return nil, v31
			end
			local model = Instance.new("Model")
			model.Name = "SkinTemplate_" .. arg2.Key

			for _, v32 in ipairs(tbl5) do
				local v33 = arg3:ToObjectSpace(v32.CFrame)
				v32:SetAttribute("MellstroySkinSize", v32.Size)
				v32.Parent = model
				v32.CFrame = v33
				v32.Anchored = false
				v32.CanCollide = false
				v32.CanQuery = false
				v32.CanTouch = false
				v32.Massless = true
				v32.LocalTransparencyModifier = 0
				v32:SetAttribute("MellstroySkinRelative", v33)
			end

			if result ~= isBasePart and result.Parent ~= model then
				pcall(result.Destroy, result)
			end

			model.PrimaryPart = isBasePart
			model:SetAttribute("MellstroySkinKey", arg2.Key)

			if typeof(grip) == "CFrame" then
				model:SetAttribute("MellstroySkinGripReady", true)
				model:SetAttribute("MellstroySkinToolGrip", grip)
			elseif arg4 == "Target" then
				model:SetAttribute("MellstroySkinGripReady", true)
				model:SetAttribute("MellstroySkinUsesTargetGrip", true)
			else
				model:SetAttribute("MellstroySkinGripReady", false)
			end

			return model
		end

		local function fn10(arg, arg2)
			local v30 = string.lower(tostring(arg or ""))
			if v30 == "" then
				return nil
			end
			local v31 = ipairs
			local tbl5 = mellstroySkinChanger2.ItemsByType[arg2] or {}

			for _, v32 in v31(tbl5) do
				if string.lower(v32.Name) == v30 or string.lower(v32.Key) == v30 then
					return v32
				end
			end
		end

		local function fn11(arg)
			if not arg or not arg:IsA("Tool") then
				return nil
			end

			if arg.Name == "Knife" or arg:HasTag("Weapon_Knife") then
				return "Knife"
			end

			if arg.Name == "Gun" or arg:HasTag("Weapon_Gun") then
				return "Gun"
			end
		end

		local function fn12(arg, arg2, arg3, arg4, arg5, arg6)
			local v30 = mellstroySkinChanger2.ItemByKey[tostring(arg or "")]
			if not v30 or not arg2 or not fn6(arg2) then
				return false
			end

			if mellstroySkinChanger2.TemplateCache[v30.Key] and not arg4 then
				v30.GeometryAvailable = true
				v30.Available = mellstroySkinChanger2.TemplateCache[v30.Key]:GetAttribute("MellstroySkinGripReady") == true
				return false
			end

			local v31 = createModel(arg2, v30, arg5, arg6)
			if not v31 then
				return false
			end
			local v32 = mellstroySkinChanger2.TemplateCache[v30.Key]

			if v32 then
				pcall(v32.Destroy, v32)
			end

			mellstroySkinChanger2.TemplateCache[v30.Key] = v31
			mellstroySkinChanger2.TemplateSource[v30.Key] = arg3 or "MM2 developer model"
			mellstroySkinChanger2.FailedAt[v30.Key] = nil
			v30.GeometryAvailable = true
			v30.Available = v31:GetAttribute("MellstroySkinGripReady") == true
			return true
		end

		mellstroySkinChanger2.LoadCollectorCatalog = function(arg, arg2)
			if type(isfile) ~= "function" or type(readfile) ~= "function" then
				return 0
			end

			if mellstroySkinChanger2.CatalogLoaded and arg2 ~= true then
				return 0
			end
			mellstroySkinChanger2.CatalogLoaded = true

			local function fn13(arg3)
				local ok, result = pcall(isfile, arg3)
				if not ok or not result then
					return nil
				end

				local ok2, result2 = pcall(function()
					return game:GetService("HttpService"):JSONDecode(readfile(arg3))
				end)

				return ok2 and type(result2) == "table" and type(result2.captures) == "table" and result2 or nil
			end

			local tbl5 = {}
			local json = fn13("LCKHub/skin-data/skin-catalog.json")

			if json then
				tbl5[#tbl5 + 1] = json
			end

			local json2 = fn13("LCKHub/skin-data/skins.json")

			if json2 then
				tbl5[#tbl5 + 1] = json2
			end

			if #tbl5 == 0 then
				return 0
			end

			local function fn14(arg3)
				return type(arg3) == "table" and #arg3 >= 12 and CFrame.new(table.unpack(arg3, 1, 12)) or nil
			end

			local function fn15(arg3, arg4)
				return type(arg3) == "table" and #arg3 >= 3 and Vector3.new(arg3[1], arg3[2], arg3[3]) or arg4
			end

			local function fn16(arg3, arg4)
				return type(arg3) == "table" and #arg3 >= 3 and Color3.new(arg3[1], arg3[2], arg3[3]) or arg4
			end

			local function fn17(arg3)
				local match, v30 = tostring(arg3 or ""):match("^Enum%.([^.]+)%.(.+)$")

				local ok, result = pcall(function()
					return match and Enum[match][v30]
				end)

				return ok and result or nil
			end

			local function fn18(arg3)
				if type(arg3) ~= "table" then
					return arg3
				end
				local type_ = arg3.type
				local value = type_ and arg3.value or arg3
				if type_ == "Vector2" and #value >= 2 then
					return Vector2.new(value[1], value[2])
				end

				if type_ == "Vector3" and #value >= 3 then
					return Vector3.new(value[1], value[2], value[3])
				end

				if type_ == "CFrame" and #value >= 12 then
					return CFrame.new(table.unpack(value, 1, 12))
				end

				if type_ == "NumberRange" and #value >= 2 then
					return NumberRange.new(value[1], value[2])
				end
				return arg3
			end

			local function fn19(arg3)
				arg3 = type(arg3) == "table" and arg3.type == "NumberSequence" and arg3.value or arg3
				if type(arg3) ~= "table" or #arg3 == 0 then
					return nil
				end
				local tbl6 = {}

				for _, v30 in ipairs(arg3) do
					if type(v30) == "table" and #v30 >= 2 then
						tbl6[#tbl6 + 1] = NumberSequenceKeypoint.new(v30[1], v30[2], v30[3] or 0)
					end
				end

				return #tbl6 > 0 and NumberSequence.new(tbl6) or nil
			end

			local function fn20(arg3)
				local value = type(arg3) == "table" and arg3.type == "ColorSequence" and arg3.value or arg3
				if type(value) ~= "table" or #value == 0 then
					return nil
				end
				local tbl6 = {}

				for _, v30 in ipairs(value) do
					if type(v30) == "table" and #v30 >= 4 then
						tbl6[#tbl6 + 1] = ColorSequenceKeypoint.new(v30[1], Color3.new(v30[2], v30[3], v30[4]))
					end
				end

				return #tbl6 > 0 and ColorSequence.new(tbl6) or nil
			end

			local function fn21(arg3, arg4, arg5)
				if arg5 ~= nil then
					pcall(function()
						arg3[arg4] = arg5
					end)
				end
			end

			local function fn22(arg3)
				if type(arg3.parts) ~= "table" or #arg3.parts == 0 or #arg3.parts > 96 then
					return false
				end
				local n = 0

				for _, part in ipairs(arg3.parts) do
					if tbl4[tostring(part.name or "")] then
						n += 1
					end

					local v30 = fn15(part.size, Vector3.one)
					local v31 = fn14(part.relativeCFrame)
					local vector = type(part.specialMesh) == "table" and fn15(part.specialMesh.scale, Vector3.one) or Vector3.one
					if not v31 or fn8(v30) > 32 or v31.Position.Magnitude > 32 or fn8(vector) > 32 then
						return false
					end
				end

				return n < 3
			end

			mellstroySkinChanger2.BuildSavedTemplate = function(arg3, arg4, arg5)
				local tool = arg5.tool and fn14(arg5.tool.grip)
				local flag = type(arg5.tool) == "table" and arg5.tool.useTargetGrip == true
				if not tool and not flag or not fn22(arg5) then
					return nil
				end
				local model = Instance.new("Model")
				model.Name = "SkinTemplate_" .. arg4.Key
				local tbl6 = {}
				local tbl7 = {}

				for _, part in ipairs(arg5.parts) do
					local ok, parent = pcall(Instance.new, part.class or "Part")

					if not ok or not parent or not parent:IsA("BasePart") then
						parent = Instance.new("Part")
					end

					parent.Name = tostring(part.name or "Handle")
					local v30 = fn15(part.size, Vector3.one)
					fn21(parent, "Color", fn16(part.color, Color3.new(1, 1, 1)))
					fn21(parent, "Material", fn17(part.material))
					fn21(parent, "Transparency", tonumber(part.transparency) or 0)
					fn21(parent, "Reflectance", tonumber(part.reflectance) or 0)
					fn21(parent, "CastShadow", part.castShadow ~= false)
					parent.Anchored = false
					parent.CanCollide = false
					parent.CanQuery = false
					parent.CanTouch = false
					parent.Massless = true

					if parent:IsA("MeshPart") then
						fn21(parent, "MeshId", part.meshId)
						fn21(parent, "TextureID", part.textureId)
						fn21(parent, "DoubleSided", part.doubleSided)
					elseif type(part.specialMesh) == "table" then
						local specialMesh = Instance.new("SpecialMesh")
						specialMesh.Name = tostring(part.specialMesh.name or "Mesh")
						fn21(specialMesh, "MeshType", fn17(part.specialMesh.meshType))
						fn21(specialMesh, "MeshId", part.specialMesh.meshId)
						fn21(specialMesh, "TextureId", part.specialMesh.textureId)
						fn21(specialMesh, "Scale", fn15(part.specialMesh.scale, Vector3.one))
						fn21(specialMesh, "Offset", fn15(part.specialMesh.offset, Vector3.zero))
						fn21(specialMesh, "VertexColor", fn15(part.specialMesh.vertexColor, Vector3.one))
						specialMesh.Parent = parent
					end

					fn21(parent, "Size", v30)
					parent:SetAttribute("MellstroySkinSize", v30)
					local cframe = fn14(part.relativeCFrame) or CFrame.new()
					parent.CFrame = cframe
					parent:SetAttribute("MellstroySkinRelative", cframe)
					parent.Parent = model
					tbl6[tostring(part.path or "$/" .. parent.Name)] = parent
					tbl7[#tbl7 + 1] = { Part = parent, Data = part }

					if not model.PrimaryPart or parent.Name == "Handle" then
						model.PrimaryPart = parent
					end
				end

				for _, v30 in ipairs(tbl7) do
					local v31 = ipairs
					local visualChildren = v30.Data.visualChildren or {}

					for _, v32 in v31(visualChildren) do
						if v32.class == "Attachment" or v32.class == "SurfaceAppearance" or v32.class == "Decal" or v32.class == "Texture" or v32.class == "ParticleEmitter" or v32.class == "Trail" or v32.class == "Beam" or v32.class == "PointLight" or v32.class == "SpotLight" or v32.class == "SurfaceLight" then
							local ok, result = pcall(Instance.new, v32.class)

							if ok and result then
								result.Name = tostring(v32.name or v32.class)

								if result:IsA("Attachment") then
									fn21(result, "CFrame", fn14(v32.cframe))
								elseif result:IsA("SurfaceAppearance") then
									for k, v33 in pairs({
										colorMap = "ColorMap",
										metalnessMap = "MetalnessMap",
										normalMap = "NormalMap",
										roughnessMap = "RoughnessMap",
									}) do
										fn21(result, v33, v32[k])
									end

									fn21(result, "AlphaMode", fn17(v32.alphaMode))
									fn21(result, "Color", fn16(v32.color))
								elseif result:IsA("Decal") or result:IsA("Texture") then
									fn21(result, "Texture", v32.texture)
									fn21(result, "Color3", fn16(v32.color))
									fn21(result, "Transparency", tonumber(v32.transparency))
									fn21(result, "Face", fn17(v32.face))
								elseif result:IsA("ParticleEmitter") then
									for k, v33 in pairs({
										texture = "Texture",
										rate = "Rate",
										lifetime = "Lifetime",
										speed = "Speed",
										rotation = "Rotation",
										rotSpeed = "RotSpeed",
										spreadAngle = "SpreadAngle",
										acceleration = "Acceleration",
										drag = "Drag",
										lightEmission = "LightEmission",
										lightInfluence = "LightInfluence",
										brightness = "Brightness",
										orientation = "Orientation",
										shape = "Shape",
										shapeStyle = "ShapeStyle",
										shapeInOut = "ShapeInOut",
										emissionDirection = "EmissionDirection",
										squash = "Squash",
										timeScale = "TimeScale",
										zOffset = "ZOffset",
									}) do
										local v34 = v32[k]
										local v35

										if type(v34) == "string" and string.sub(v34, 1, 5) == "Enum." then
											v35 = fn17(v34)
										elseif k == "squash" then
											v35 = fn19(v34)
										else
											v35 = fn18(v34)
										end

										fn21(result, v33, v35)
									end

									fn21(result, "Color", fn20(v32.color))
									fn21(result, "Transparency", fn19(v32.transparency))
									fn21(result, "Size", fn19(v32.size))
								elseif result:IsA("Trail") or result:IsA("Beam") then
									for k, v33 in pairs({
										texture = "Texture",
										textureLength = "TextureLength",
										textureSpeed = "TextureSpeed",
										faceCamera = "FaceCamera",
										lightEmission = "LightEmission",
										lightInfluence = "LightInfluence",
										brightness = "Brightness",
										width0 = "Width0",
										width1 = "Width1",
										curveSize0 = "CurveSize0",
										curveSize1 = "CurveSize1",
										segments = "Segments",
										zOffset = "ZOffset",
										minLength = "MinLength",
										maxLength = "MaxLength",
										lifetime = "Lifetime",
									}) do
										fn21(result, v33, fn18(v32[k]))
									end

									fn21(result, "TextureMode", fn17(v32.textureMode))
									fn21(result, "Color", fn20(v32.color))
									fn21(result, "Transparency", fn19(v32.transparency))
								else
									for k, v33 in pairs({
										brightness = "Brightness",
										range = "Range",
										shadows = "Shadows",
										angle = "Angle",
									}) do
										fn21(result, v33, fn18(v32[k]))
									end

									fn21(result, "Face", fn17(v32.face))
									fn21(result, "Color", fn16(v32.color))
								end

								result.Parent = tbl6[tostring(v32.path or ""):match("^(.*)/[^/]+$")] or v30.Part
								tbl6[tostring(v32.path or "")] = result
							end
						end
					end
				end

				if not model.PrimaryPart then
					model:Destroy()
					return nil
				end
				model:SetAttribute("MellstroySkinKey", arg4.Key)
				model:SetAttribute("MellstroySkinGripReady", true)

				if tool then
					model:SetAttribute("MellstroySkinToolGrip", tool)
				else
					model:SetAttribute("MellstroySkinUsesTargetGrip", true)
				end

				return model
			end

			local tbl6 = {}

			for _, v30 in ipairs(tbl5) do
				for k, capture in pairs(v30.captures) do
					local flag = type(v30.knownItems) == "table" and v30.knownItems[tostring(k)] or nil
					local tbl7 = mellstroySkinChanger2.ItemByKey[tostring(k)]

					if not tbl7 then
						local v31 = ipairs
						local tbl8 = mellstroySkinChanger2.ItemsByType[tostring(capture.type or "")] or {}
						tbl7 = nil

						for _, v32 in v31(tbl8) do
							if string.lower(v32.Name) == string.lower(tostring(capture.name or k)) then
								if tbl7 then
									tbl7 = nil
									break
								else
									tbl7 = v32
								end
							end
						end
					end

					local str = tostring(capture.type or "")

					if not tbl7 and (str == "Knife" or str == "Gun") then
						tbl7 = {
							Key = tostring(k),
							Name = tostring(capture.name or k),
							Display = tostring(capture.name or k),
							Type = str,
							Rarity = tostring(type(flag) == "table" and flag.rarity or capture.rarity or "Common"),
							ItemID = tostring(type(flag) == "table" and flag.itemId or capture.itemId or ""),
							Image = tostring(type(flag) == "table" and flag.image or capture.image or ""),
							Available = false,
						}

						mellstroySkinChanger2.Items[#mellstroySkinChanger2.Items + 1] = tbl7
						mellstroySkinChanger2.ItemsByType[str][#mellstroySkinChanger2.ItemsByType[str] + 1] = tbl7
						mellstroySkinChanger2.ItemByKey[tbl7.Key] = tbl7
					end

					if tbl7 and type(capture.variants) == "table" then
						local v31 = nil
						local v32 = nil
						local v33 = nil

						for k2, variant in pairs(capture.variants) do
							local n = variant.sourceKind == "EquippedTool" and 200 or variant.sourceKind == "LutosysModel" and 180 or variant.sourceKind == "CreatorArchive" and 160 or variant.sourceKind == "LutosysDisplay" and 140 or variant.sourceKind == "CopycatModel" and 100 or nil

							if n and variant.sourceKind == "CopycatModel" and type(variant.tool.grip) == "table" then
								n += 50
							end

							if n then
								n += tonumber(variant.quality) or 0
							end

							if n and type(variant.tool) == "table" and (not v31 or n > v31) then
								v31 = n
								v32 = variant
								v33 = k2
							end
						end

						if v32 and (not tbl7.SavedVariantScore or v31 >= tbl7.SavedVariantScore) then
							local flag2 = mellstroySkinChanger2.TemplateCache[tbl7.Key] and not string.find(mellstroySkinChanger2.TemplateSource[tbl7.Key] or "", "MM2 equipped Tool", 1, true)

							if flag2 then
								flag2 = v31 > (tbl7.SavedVariantScore or -math.huge)
							end

							if flag2 then
								pcall(mellstroySkinChanger2.TemplateCache[tbl7.Key].Destroy, mellstroySkinChanger2.TemplateCache[tbl7.Key])
								mellstroySkinChanger2.TemplateCache[tbl7.Key] = nil
							end

							tbl7.SavedVariant = v32
							tbl7.SavedVariantSignature = v33
							tbl7.SavedVariantSource = v32.sourceKind
							tbl7.SavedVariantScore = v31
							tbl7.GeometryAvailable = true
							tbl7.Available = true
							tbl6[tbl7.Key] = true
						end
					end
				end
			end

			for k, v30 in pairs(mellstroySkinChanger2.ItemsByType) do
				table.sort(v30, function(arg3, arg4)
					local flag = arg3.Key == (k == "Knife" and "DefaultKnife" or "DefaultGun")
					if flag ~= arg4.Key == (k == "Knife" and "DefaultKnife" or "DefaultGun") then
						return flag
					end
					return string.lower(arg3.Display) < string.lower(arg4.Display)
				end)
			end

			local n = 0

			for k in pairs(tbl6) do
				n += 1
			end

			return n
		end

		mellstroySkinChanger2:LoadCollectorCatalog(true)

		local function fn13(arg)
			local character = arg and arg.Character
			if not character then
				return 0
			end
			local n = 0

			for _, v30 in ipairs({ "Knife", "Gun" }) do
				local attribute = arg:GetAttribute("Equipped" .. v30)
				local v31 = character:FindFirstChild("DisplayRef" .. v30)
				local value = v31 and v31:IsA("ObjectValue") and v31.Value

				if attribute and value and fn12(attribute, value, "MM2 holster display | " .. arg.Name, false) then
					n += 1
				end
			end

			for _, v30 in ipairs({ character, arg:FindFirstChildOfClass("Backpack") }) do
				if v30 then
					for _, child in ipairs(v30:GetChildren()) do
						local v31 = fn11(child)

						if v31 and not child:FindFirstChild("__MellstroySkinVisual") then
							local attribute = arg:GetAttribute("Equipped" .. v31)
							local flag = not string.find(attribute and mellstroySkinChanger2.TemplateSource[tostring(attribute)] or "", "equipped Tool", 1, true)

							if attribute and fn12(attribute, child, "MM2 equipped Tool | " .. arg.Name, flag) then
								n += 1
							end
						end
					end
				end
			end

			return n
		end

		local function fn14(arg, arg2)
			local lobby = workspace:FindFirstChild("Lobby")
			lobby = lobby and lobby:FindFirstChild(arg2)

			if lobby then
				lobby = lobby:FindFirstChildWhichIsA("MeshPart", true) or lobby:FindFirstChildWhichIsA("Part", true)
			end

			if not lobby then
				return false
			end
			local main = nil

			pcall(function()
				main = localPlayer.PlayerGui.CrossPlatform.ItemPackFrame.Container.ItemPack.Main
			end)

			local center = main and main:FindFirstChild(arg, true)
			center = center and center:FindFirstChild("Center")
			center = center and center:FindFirstChild("Item")
			center = center and center:FindFirstChild("ItemName")
			center = center and center:FindFirstChild("NameLabel")
			local v30 = fn10(center and center.Text, arg)
			return v30 and fn12(v30.Key, lobby, "MM2 developer shop display", false) or false
		end

		mellstroySkinChanger2.ScanDeveloperModels = function(arg, arg2)
			local v30 = mellstroySkinChanger2:LoadCollectorCatalog(arg2 == true)

			for _, player in ipairs(Players:GetPlayers()) do
				v30 += fn13(player)
			end

			if fn14("Knife", "KnifePrompt") then
				v30 += 1
			end

			if fn14("Gun", "GunPrompt") then
				v30 += 1
			end

			return v30
		end

		mellstroySkinChanger2.GetAvailableCount = function(arg, arg2)
			local v30 = ipairs
			arg2 = arg2 and mellstroySkinChanger2.ItemsByType[arg2] or mellstroySkinChanger2.Items
			local n = 0

			for _, v31 in v30(arg2) do
				if v31.Available then
					n += 1
				end
			end

			return n
		end

		mellstroySkinChanger2.GetAvailableItems = function(arg, arg2)
			local tbl5 = {}
			local v30 = ipairs
			local tbl6 = mellstroySkinChanger2.ItemsByType[arg2] or {}

			for _, v31 in v30(tbl6) do
				if v31.Available == true and (mellstroySkinChanger2.TemplateCache[v31.Key] or type(v31.SavedVariant) == "table") then
					tbl5[#tbl5 + 1] = v31
				end
			end

			return tbl5
		end

		mellstroySkinChanger2.GetTemplate = function(arg, arg2)
			if not arg2 then
				return nil, "unknown skin"
			end
			local v30 = mellstroySkinChanger2.TemplateCache[arg2.Key]

			if v30 and v30.Parent == nil then
				if v30:GetAttribute("MellstroySkinGripReady") == true then
					return v30, mellstroySkinChanger2.TemplateSource[arg2.Key] or "local model cache"
				end
				return nil, "geometry captured; equipped Tool grip is still missing"
			end

			if type(arg2.SavedVariant) == "table" then
				local ok, result = pcall(mellstroySkinChanger2.BuildSavedTemplate, mellstroySkinChanger2, arg2, arg2.SavedVariant)

				if ok and result then
					local str = tostring(arg2.SavedVariantSource or "")
					mellstroySkinChanger2.TemplateCache[arg2.Key] = result
					mellstroySkinChanger2.TemplateSource[arg2.Key] = str == "CopycatModel" and "copycat exact model | target grip" or string.sub(str, 1, 7) == "Lutosys" and "Lutosys MM2 model database | target grip" or str == "CreatorArchive" and "verified creator archive | target grip" or "collector equipped Tool | exact grip"
					mellstroySkinChanger2.CollectorSignatures[arg2.Key] = arg2.SavedVariantSignature
					return result, mellstroySkinChanger2.TemplateSource[arg2.Key]
				end

				if not ok then
					warn("[LCK Hub] skipped invalid skin template " .. tostring(arg2.Key) .. ": " .. tostring(result))
				end
			end

			mellstroySkinChanger2:ScanDeveloperModels()
			local v31 = mellstroySkinChanger2.TemplateCache[arg2.Key]
			local v32 = mellstroySkinChanger2.TemplateSource[arg2.Key]
			if v31 and v31:GetAttribute("MellstroySkinGripReady") == true then
				mellstroySkinChanger2.FailedAt[arg2.Key] = nil
				return v31, v32 or "MM2 developer model"
			end
			mellstroySkinChanger2.FailedAt[arg2.Key] = os.clock()
			return nil, v31 and "geometry captured; equipped Tool grip is still missing" or "developer model is not streamed yet"
		end

		mellstroySkinChanger2.RestoreTool = function(arg, arg2)
			local v30 = mellstroySkinChanger2.Applied[arg2]

			if v30 then
				mellstroySkinChanger2.Applied[arg2] = nil

				if v30.Visual then
					pcall(v30.Visual.Destroy, v30.Visual)
				end

				if typeof(v30.Grip) == "CFrame" then
					pcall(function()
						arg2.Grip = v30.Grip
					end)
				end
			end

			local flag = false

			for _, child in ipairs(arg2:GetChildren()) do
				if child.Name == "__MellstroySkinVisual" or child:GetAttribute("MellstroySkinVisual") == true then
					pcall(child.Destroy, child)
					flag = true
				end
			end

			if v30 then
				for k, v31 in pairs(v30.Transparency) do
					if k and k.Parent then
						pcall(function()
							k.LocalTransparencyModifier = v31
						end)
					end
				end
			elseif flag then
				for _, descendant in ipairs(arg2:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.LocalTransparencyModifier = 0
					end
				end
			end
		end

		mellstroySkinChanger2.RestoreType = function(arg, arg2)
			for k, v30 in pairs(mellstroySkinChanger2.Applied) do
				if not arg2 or v30.Type == arg2 then
					mellstroySkinChanger2:RestoreTool(k)
				end
			end
		end

		mellstroySkinChanger2.ApplyTool = function(arg, parent, arg2, arg3, arg4)
			if mellstroySkinChanger2.Unloaded or not mellstroySkinChanger2.Enabled or not parent or not parent.Parent then
				return false
			end
			local handle = parent:FindFirstChild("Handle", true)
			if not handle or not handle:IsA("BasePart") then
				return false
			end
			mellstroySkinChanger2:RestoreTool(parent)
			local grip = parent.Grip
			local attribute = arg3:GetAttribute("MellstroySkinToolGrip")
			local cframe = CFrame.new()

			if typeof(attribute) == "CFrame" then
				if arg2 == "Gun" then
					cframe = grip * attribute:Inverse()
				else
					parent.Grip = attribute
				end
			end

			local clone = arg3:Clone()
			clone.Name = "__MellstroySkinVisual"
			clone:SetAttribute("MellstroySkinVisual", true)
			local tbl5 = {}

			for _, descendant in ipairs(parent:GetDescendants()) do
				if descendant:IsA("BasePart") and not descendant:IsDescendantOf(clone) then
					tbl5[descendant] = descendant.LocalTransparencyModifier
					descendant.LocalTransparencyModifier = 1
				end
			end

			for _, descendant in ipairs(clone:GetDescendants()) do
				if descendant:IsA("BasePart") then
					local attribute2 = descendant:GetAttribute("MellstroySkinRelative")
					local attribute3 = descendant:GetAttribute("MellstroySkinSize")

					if typeof(attribute3) == "Vector3" then
						descendant.Size = attribute3
					end

					descendant.CFrame = handle.CFrame * cframe * (typeof(attribute2) == "CFrame" and attribute2 or CFrame.new())
					descendant.Anchored = false
					descendant.CanCollide = false
					descendant.CanQuery = false
					descendant.CanTouch = false
					descendant.Massless = true
					descendant.LocalTransparencyModifier = 0
					local weldConstraint = Instance.new("WeldConstraint")
					weldConstraint.Name = "MellstroySkinWeld"
					weldConstraint.Part0 = handle
					weldConstraint.Part1 = descendant
					weldConstraint.Parent = descendant
				end
			end

			clone.Parent = parent
			mellstroySkinChanger2.Applied[parent] = { Visual = clone, Transparency = tbl5, Grip = grip, Type = arg2, Key = arg4.Key }
			return true
		end

		local v30 = nil

		local function fn15(arg, arg2)
			if v30 and mellstroySkinChanger2.CurrentType then
				v30:SetStatus(arg, arg2 == true and v.Accent or arg2 == false and Color3.fromRGB(235, 80, 80) or Color3.fromRGB(155, 155, 155))
			end
		end

		local function fn16(arg, arg2, arg3)
			arg = arg or mellstroySkinChanger2.CurrentType
			local availableItems = mellstroySkinChanger2:GetAvailableItems(arg)
			local str = mellstroySkinChanger2.Selected[arg]
			local v31 = mellstroySkinChanger2.ItemByKey[str]

			if not v31 or v31.Type ~= arg or not v31.Available then
				str = availableItems[1] and availableItems[1].Key or ""
				mellstroySkinChanger2.Selected[arg] = str
			end

			if v30 and mellstroySkinChanger2.CurrentType == arg then
				v30:SetOptions(availableItems, str, arg2 ~= false, arg3 == true)
			end

			return availableItems
		end

		local function fn17(arg)
			for _, v31 in ipairs({ localPlayer.Character, localPlayer:FindFirstChildOfClass("Backpack") }) do
				if v31 then
					for _, child in ipairs(v31:GetChildren()) do
						local v32 = fn11(child)

						if v32 then
							arg(child, v32)
						end
					end
				end
			end
		end

		mellstroySkinChanger2.RefreshType = function(arg, arg2)
			mellstroySkinChanger2.LoadGeneration[arg2] = mellstroySkinChanger2.LoadGeneration[arg2] + 1
			local v31 = mellstroySkinChanger2.LoadGeneration[arg2]
			mellstroySkinChanger2:RestoreType(arg2)
			if not mellstroySkinChanger2.Enabled then
				return
			end
			local v32 = mellstroySkinChanger2.ItemByKey[mellstroySkinChanger2.Selected[arg2]]

			if not v32 then
				if mellstroySkinChanger2.CurrentType == arg2 then
					fn15("selected skin is missing", false)
				end

				return
			end

			if mellstroySkinChanger2.CurrentType == arg2 then
				fn15("loading local model: " .. v32.Name .. "...")
			end

			task.spawn(function()
				local template = mellstroySkinChanger2:GetTemplate(v32)
				if mellstroySkinChanger2.Unloaded or v31 ~= mellstroySkinChanger2.LoadGeneration[arg2] then
					return
				end

				if not template then
					if mellstroySkinChanger2.CurrentType == arg2 then
						fn15("unavailable: " .. v32.Name, false)
					end

					return
				end

				local n = 0

				fn17(function(arg3, arg4)
					if arg4 == arg2 and mellstroySkinChanger2:ApplyTool(arg3, arg2, template, v32) then
						n += 1
					end
				end)

				if mellstroySkinChanger2.CurrentType == arg2 then
					fn15("loaded: " .. v32.Name, true)
				end
			end)
		end

		mellstroySkinChanger2.SetEnabled = function(arg, arg2)
			mellstroySkinChanger2.Enabled = arg2 == true

			if not mellstroySkinChanger2.Enabled then
				mellstroySkinChanger2:RestoreType()
				fn15("skin changer disabled")
				return
			end

			mellstroySkinChanger2:RefreshType("Knife")
			mellstroySkinChanger2:RefreshType("Gun")
		end

		mellstroySkinChanger2.SetSelected = function(arg, arg2, arg3)
			if not mellstroySkinChanger2.ItemByKey[arg3] or mellstroySkinChanger2.ItemByKey[arg3].Type ~= arg2 or mellstroySkinChanger2.ItemByKey[arg3].Available ~= true then
				return false
			end
			mellstroySkinChanger2.Selected[arg2] = arg3

			if mellstroySkinChanger2.Enabled then
				mellstroySkinChanger2:RefreshType(arg2)
			else
				local v31 = mellstroySkinChanger2.ItemByKey[arg3]
				fn15("selected: " .. v31.Name, v31.Available and true or nil)
			end

			return true
		end

		mellstroySkinChanger2.AvatarNotice = function(arg, arg2)
			local mellstroyFeedback = getgenv().__MellstroyFeedback

			if mellstroyFeedback and type(mellstroyFeedback.Notify) == "function" then
				mellstroyFeedback:Notify(arg2)
			else
				print("[LCK Hub] " .. tostring(arg2))
			end
		end

		mellstroySkinChanger2.ResolveAvatarUserId = function(arg, arg2)
			local num = tonumber(arg2)
			if num and num > 0 then
				return math.floor(num)
			end

			if arg2 == "" then
				return nil
			end
			local ok, result = pcall(Players.GetUserIdFromNameAsync, Players, arg2)
			return ok and result or nil
		end

		mellstroySkinChanger2.RestoreAvatarVisual = function()
			local avatarVisualState = mellstroySkinChanger2.AvatarVisualState
			mellstroySkinChanger2.AvatarVisualState = nil
			if not avatarVisualState then
				return
			end

			if avatarVisualState.Donor then
				pcall(avatarVisualState.Donor.Destroy, avatarVisualState.Donor)
			end

			for k, hiddenPart in pairs(avatarVisualState.HiddenParts) do
				if k.Parent then
					pcall(function()
						k.LocalTransparencyModifier = hiddenPart
					end)
				end
			end

			for k, hiddenEffect in pairs(avatarVisualState.HiddenEffects) do
				if k.Parent then
					pcall(function()
						k.Enabled = hiddenEffect
					end)
				end
			end
		end

		mellstroySkinChanger2.ApplyAvatarModel = function(arg, arg2, arg3, arg4)
			mellstroySkinChanger2:RestoreAvatarVisual()

			local avatarVisualState = {
				Character = arg2,
				Donor = arg4,
				HiddenParts = {},
				HiddenEffects = {},
				RigJoints = {},
				DonorParts = {},
				Root = arg2:FindFirstChild("HumanoidRootPart"),
				DonorRoot = arg4:FindFirstChild("HumanoidRootPart"),
			}

			mellstroySkinChanger2.AvatarVisualState = avatarVisualState

			local function fn18(arg5)
				if arg5:IsA("AnimationConstraint") then
					local attachment0 = arg5.Attachment0
					local attachment1 = arg5.Attachment1
					if attachment0 and attachment1 and attachment0.Parent and attachment1.Parent and attachment0.Parent:IsA("BasePart") and attachment1.Parent:IsA("BasePart") then
						return attachment0.Parent, attachment1.Parent, attachment0.CFrame, attachment1.CFrame
					end
				elseif arg5:IsA("Motor6D") and arg5.Part0 and arg5.Part1 then
					return arg5.Part0, arg5.Part1, arg5.C0, arg5.C1
				end
			end

			local function fn19(arg5, arg6, arg7)
				return arg6.Name .. "\0" .. arg7.Name .. "\0" .. arg5.Name
			end

			local tbl5 = {}

			for _, descendant in ipairs(arg2:GetDescendants()) do
				if descendant:IsA("Motor6D") or descendant:IsA("AnimationConstraint") then
					local v31, v32 = fn18(descendant)

					if v31 and v32 then
						tbl5[fn19(descendant, v31, v32)] = descendant
					end
				end
			end

			arg4.Name = "MellstroyAvatarVisual"
			arg4:SetAttribute("MellstroyAvatarVisual", true)
			local humanoid = arg4:FindFirstChildOfClass("Humanoid")

			if humanoid then
				pcall(function()
					humanoid.Name = "MellstroyAvatarRenderer"
					humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
					humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
					humanoid.NameDisplayDistance = 0
					humanoid.HealthDisplayDistance = 0
					humanoid.BreakJointsOnDeath = false
					humanoid.RequiresNeck = false
					humanoid.AutoRotate = false
					humanoid.PlatformStand = true
					humanoid.EvaluateStateMachine = false
					humanoid.WalkSpeed = 0
					humanoid.JumpPower = 0
				end)

				local animator = humanoid:FindFirstChildOfClass("Animator")

				if animator then
					animator:Destroy()
				end
			end

			for _, descendant in ipairs(arg4:GetDescendants()) do
				if descendant:IsA("BaseScript") then
					descendant:Destroy()
				elseif descendant:IsA("BasePart") then
					descendant.CanCollide = false
					descendant.CanQuery = false
					descendant.CanTouch = false
					descendant.Massless = true
					avatarVisualState.DonorParts[#avatarVisualState.DonorParts + 1] = descendant
					local flag = descendant.Parent == arg4 and arg2:FindFirstChild(descendant.Name)

					if flag and flag:IsA("BasePart") then
						descendant.Anchored = true
						descendant.CFrame = flag.CFrame
					else
						descendant.Anchored = false
					end

					if descendant == avatarVisualState.DonorRoot then
						descendant.Transparency = 1
					end
				elseif (descendant:IsA("Motor6D") or descendant:IsA("Constraint")) and descendant.Parent then
					if descendant:IsA("Motor6D") or descendant:IsA("AnimationConstraint") then
						local v31, v32, v33, v34 = fn18(descendant)

						if v31 and v32 then
							avatarVisualState.RigJoints[#avatarVisualState.RigJoints + 1] = {
								Part0 = v31,
								Part1 = v32,
								C0 = v33,
								C1Inverse = v34:Inverse(),
								Source = tbl5[fn19(descendant, v31, v32)],
							}
						end
					end

					pcall(function()
						descendant.Enabled = false
					end)
				end
			end

			local rigJoints = {}
			local tbl6 = {}
			local tbl7 = { [avatarVisualState.DonorRoot] = true }

			while #rigJoints < #avatarVisualState.RigJoints do
				local flag = false

				for _, rigJoint in ipairs(avatarVisualState.RigJoints) do
					if not tbl6[rigJoint] and tbl7[rigJoint.Part0] then
						tbl6[rigJoint] = true
						tbl7[rigJoint.Part1] = true
						rigJoints[#rigJoints + 1] = rigJoint
						flag = true
					end
				end

				if flag then
					continue
				end
				break
			end

			avatarVisualState.RigJoints = rigJoints

			for _, descendant in ipairs(arg2:GetDescendants()) do
				if descendant:IsA("BasePart") then
					local flag = descendant.Parent == arg2 and descendant ~= avatarVisualState.Root
					local flag2 = descendant:FindFirstAncestorOfClass("Accessory") ~= nil

					if flag or flag2 then
						avatarVisualState.HiddenParts[descendant] = descendant.LocalTransparencyModifier
						descendant.LocalTransparencyModifier = 1
					end
				elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Light") then
					if descendant:FindFirstAncestorOfClass("Accessory") then
						avatarVisualState.HiddenEffects[descendant] = descendant.Enabled
						descendant.Enabled = false
					end
				end
			end

			arg4.Parent = workspace.CurrentCamera or workspace
		end

		mellstroySkinChanger2.RestoreAvatar = function()
			mellstroySkinChanger2.AvatarGeneration = mellstroySkinChanger2.AvatarGeneration + 1
			mellstroySkinChanger2:RestoreAvatarVisual()
		end

		mellstroySkinChanger2.ApplyAvatar = function()
			if mellstroySkinChanger2.Unloaded or not mellstroySkinChanger2.AvatarEnabled then
				return
			end
			mellstroySkinChanger2.AvatarGeneration = mellstroySkinChanger2.AvatarGeneration + 1
			local avatarGeneration = mellstroySkinChanger2.AvatarGeneration
			local str = tostring(mellstroySkinChanger2.AvatarTarget or "")

			task.spawn(function()
				local v31 = mellstroySkinChanger2:ResolveAvatarUserId(str)
				if not v31 or mellstroySkinChanger2.Unloaded or avatarGeneration ~= mellstroySkinChanger2.AvatarGeneration then
					mellstroySkinChanger2:AvatarNotice("avatar target not found")
					return
				end
				local ok, result = pcall(Players.GetHumanoidDescriptionFromUserIdAsync or Players.GetHumanoidDescriptionFromUserId, Players, v31)
				if not ok or not result or mellstroySkinChanger2.Unloaded or avatarGeneration ~= mellstroySkinChanger2.AvatarGeneration then
					mellstroySkinChanger2:AvatarNotice("failed to load avatar " .. str)
					return
				end
				local character = localPlayer.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if not humanoid then
					result:Destroy()
					return
				end
				local ok2, result2 = pcall(Players.CreateHumanoidModelFromDescriptionAsync or Players.CreateHumanoidModelFromDescription, Players, result, humanoid.RigType)
				result:Destroy()

				if not ok2 or not result2 then
					warn("[LCK Hub] avatar changer: " .. tostring(result2))
					mellstroySkinChanger2:AvatarNotice("failed to build avatar")
					return
				end

				if mellstroySkinChanger2.Unloaded or avatarGeneration ~= mellstroySkinChanger2.AvatarGeneration or localPlayer.Character ~= character then
					result2:Destroy()
					return
				end
				local ok3, result3 = pcall(mellstroySkinChanger2.ApplyAvatarModel, mellstroySkinChanger2, character, humanoid, result2)

				if ok3 then
					mellstroySkinChanger2:AvatarNotice("changed avatar to " .. str)
				else
					if result2.Parent then
						result2:Destroy()
					end

					warn("[LCK Hub] avatar changer: " .. tostring(result3))
					mellstroySkinChanger2:AvatarNotice("failed to apply avatar")
				end
			end)
		end

		mellstroySkinChanger2.SetAvatarEnabled = function(arg, arg2)
			mellstroySkinChanger2.AvatarEnabled = arg2 == true

			if mellstroySkinChanger2.AvatarEnabled then
				mellstroySkinChanger2:ApplyAvatar()
			else
				mellstroySkinChanger2:RestoreAvatar()
			end
		end

		v27:CreateToggle({
			Name = "Enabled",
			State = false,
			Bindable = false,
			ConfigId = "SkinChangerEnabled",
			Callback = function(arg)
				mellstroySkinChanger2:SetEnabled(arg)
			end,
		})

		local v31 = v27:CreateDropdown({
			Name = "Tipo de arma",
			Options = { "Knife", "Gun" },
			State = 1,
			ConfigId = "SkinChangerWeaponType",
			Callback = function(arg)
				mellstroySkinChanger2.CurrentType = arg == 2 and "Gun" or "Knife"
				fn16(mellstroySkinChanger2.CurrentType, true, true)
				local v31 = mellstroySkinChanger2.ItemByKey[mellstroySkinChanger2.Selected[mellstroySkinChanger2.CurrentType]]
				fn15((mellstroySkinChanger2.Enabled and "loaded selection: " or "selected: ") .. (v31 and v31.Name or "no captured skins"))
			end,
		})

		v27:CreateButton({
			Name = "Rescan developer models",
			Callback = function()
				local v32 = mellstroySkinChanger2:ScanDeveloperModels()
				fn16(mellstroySkinChanger2.CurrentType, true, true)

				if mellstroySkinChanger2.Enabled then
					mellstroySkinChanger2:RefreshType(mellstroySkinChanger2.CurrentType)
				else
					fn15(tostring(mellstroySkinChanger2:GetAvailableCount(mellstroySkinChanger2.CurrentType)) .. " skins available" .. (v32 > 0 and " | updated" or ""), true)
				end
			end,
		})

		mellstroySkinChanger2:ScanDeveloperModels()

		v30 = v29:CreateSearchList({
			Name = "Skin list",
			Options = mellstroySkinChanger2:GetAvailableItems("Knife"),
			State = mellstroySkinChanger2.Selected.Knife,
			Height = 472,
			PoolSize = 28,
			ShowSelectionLabel = false,
			BoldSelected = true,
			NoBullet = true,
			Configurable = false,
			Callback = function(arg)
				mellstroySkinChanger2:SetSelected(mellstroySkinChanger2.CurrentType, arg)
			end,
		})

		mellstroySkinChanger2.AvatarTargetControl = v28:CreateTextbox({
			Name = "Avatar username / ID",
			State = "",
			Placeholder = "username or user id",
			MaxLength = 32,
			ConfigId = "AvatarChangerTarget",
			Callback = function(arg)
				mellstroySkinChanger2.AvatarTarget = tostring(arg or "")

				if mellstroySkinChanger2.AvatarEnabled and mellstroySkinChanger2.AvatarTarget ~= "" then
					mellstroySkinChanger2:ApplyAvatar()
				end
			end,
		})

		mellstroySkinChanger2.AvatarToggle = v28:CreateToggle({
			Name = "Avatar changer",
			State = false,
			Bindable = false,
			ConfigId = "AvatarChangerEnabled",
			Callback = function(arg)
				mellstroySkinChanger2:SetAvatarEnabled(arg)
			end,
		})

		v28:CreateButton({
			Name = "Apply avatar",
			Callback = function()
				if not mellstroySkinChanger2.AvatarEnabled then
					mellstroySkinChanger2.AvatarToggle:Set(true)
				else
					mellstroySkinChanger2:ApplyAvatar()
				end
			end,
		})

		v28:CreateButton({
			Name = "Restore avatar",
			Callback = function()
				mellstroySkinChanger2.AvatarToggle:Set(false)
			end,
		})

		v28:CreateButton({
			Name = "Download skins from GitHub",
			Callback = function()
				if mellstroySkinChanger2.DownloadingCatalog then
					return
				end
				mellstroySkinChanger2.DownloadingCatalog = true
				fn15("downloading skin pack...", true)

				task.spawn(function()
					local ok, result = pcall(function()
						if type(writefile) ~= "function" then
							error("o executor não oferece suporte ao salvamento de arquivos")
						end

						if type(makefolder) == "function" then
							pcall(makefolder, index.Folder)
							pcall(makefolder, index.Folder .. "/skin-data")
						end

						local response = game:HttpGet("https://raw.githubusercontent.com/idanoob64/mm2/main/skin-data/skins.json", true)
						local data = game:GetService("HttpService"):JSONDecode(response)

						if type(data) ~= "table" or type(data.captures) ~= "table" then
							error("GitHub returned an invalid skin pack")
						end

						writefile("LCKHub/skin-data/skins.json", response)
						local v32 = mellstroySkinChanger2:LoadCollectorCatalog(true)
						fn16(mellstroySkinChanger2.CurrentType, true)

						if mellstroySkinChanger2.Enabled then
							mellstroySkinChanger2:RefreshType(mellstroySkinChanger2.CurrentType)
						end

						return v32
					end)

					mellstroySkinChanger2.DownloadingCatalog = false

					if ok then
						fn15("skin pack downloaded | " .. tostring(result) .. " new models loaded", true)
					else
						fn15("skin download failed", false)
						warn("[LCK Hub] skin download failed: " .. tostring(result))
					end
				end)
			end,
		})

		v28:CreateButton({
			Name = "Clear model cache",
			Callback = function()
				mellstroySkinChanger2:RestoreType()

				for k, v32 in pairs(mellstroySkinChanger2.TemplateCache) do
					pcall(v32.Destroy, v32)
					mellstroySkinChanger2.TemplateCache[k] = nil
				end

				mellstroySkinChanger2.TemplateSource = {}
				mellstroySkinChanger2.CollectorSignatures = {}
				mellstroySkinChanger2.FailedAt = {}
				mellstroySkinChanger2:ScanDeveloperModels(true)
				fn16(mellstroySkinChanger2.CurrentType, true, true)
				fn15("skin and developer cache rebuilt", true)

				if mellstroySkinChanger2.Enabled then
					mellstroySkinChanger2:RefreshType(mellstroySkinChanger2.CurrentType)
				end
			end,
		})

		v:RegisterConfigControl({
			Name = "Skin selections",
			Page = v7,
			Section = v28,
			Get = function()
				return { Knife = mellstroySkinChanger2.Selected.Knife, Gun = mellstroySkinChanger2.Selected.Gun }
			end,
			Set = function(arg, arg2)
				if type(arg2) ~= "table" then
					return
				end

				for _, v32 in ipairs({ "Knife", "Gun" }) do
					local str = tostring(arg2[v32] or "")

					if mellstroySkinChanger2.ItemByKey[str] and mellstroySkinChanger2.ItemByKey[str].Type == v32 then
						mellstroySkinChanger2.Selected[v32] = str
					end
				end

				fn16(mellstroySkinChanger2.CurrentType, true, true)

				if mellstroySkinChanger2.Enabled then
					mellstroySkinChanger2:RefreshType("Knife")
					mellstroySkinChanger2:RefreshType("Gun")
				end
			end,
		}, { ConfigId = "SkinChangerSelections" }, "SkinChanger")

		local function fn18(arg)
			local v32 = fn11(arg)
			if not v32 or not mellstroySkinChanger2.Enabled then
				return
			end

			task.delay(0.15, function()
				if not mellstroySkinChanger2.Unloaded and arg.Parent then
					mellstroySkinChanger2:RefreshType(v32)
				end
			end)
		end

		local function fn19(arg)
			if not arg then
				return
			end
			tbl:CreateConnection(arg.ChildAdded, fn18)

			for _, child in ipairs(arg:GetChildren()) do
				fn18(child)
			end
		end

		fn19(localPlayer:FindFirstChildOfClass("Backpack"))
		fn19(localPlayer.Character)

		tbl:CreateConnection(localPlayer.CharacterAdded, function(arg)
			mellstroySkinChanger2:RestoreAvatarVisual()
			fn19(arg)

			if mellstroySkinChanger2.AvatarEnabled then
				task.delay(1, function()
					if not mellstroySkinChanger2.Unloaded and mellstroySkinChanger2.AvatarEnabled and localPlayer.Character == arg then
						mellstroySkinChanger2:ApplyAvatar()
					end
				end)
			end
		end)

		tbl:CreateConnection(game:GetService("RunService").RenderStepped, function()
			local avatarVisualState = mellstroySkinChanger2.AvatarVisualState
			if not mellstroySkinChanger2.AvatarEnabled or not avatarVisualState or avatarVisualState.Character ~= localPlayer.Character then
				return
			end

			for k in pairs(avatarVisualState.HiddenParts) do
				if k.Parent and k.LocalTransparencyModifier ~= 1 then
					k.LocalTransparencyModifier = 1
				end
			end

			for k in pairs(avatarVisualState.HiddenEffects) do
				if k.Parent and k.Enabled then
					k.Enabled = false
				end
			end

			if not avatarVisualState.Donor or not avatarVisualState.Donor.Parent then
				return
			end
			local currentCamera = workspace.CurrentCamera

			if currentCamera and avatarVisualState.Donor.Parent ~= currentCamera then
				avatarVisualState.Donor.Parent = currentCamera
			end

			if avatarVisualState.Root and avatarVisualState.Root.Parent and avatarVisualState.DonorRoot and avatarVisualState.DonorRoot.Parent then
				avatarVisualState.DonorRoot.CFrame = avatarVisualState.Root.CFrame

				for _, rigJoint in ipairs(avatarVisualState.RigJoints) do
					if rigJoint.Part0.Parent and rigJoint.Part1.Parent then
						rigJoint.Part1.CFrame = rigJoint.Part0.CFrame * rigJoint.C0 * (rigJoint.Source and rigJoint.Source.Parent and rigJoint.Source.Transform or CFrame.identity) * rigJoint.C1Inverse
					end
				end
			end

			local head = avatarVisualState.Character:FindFirstChild("Head")
			local flag = head and currentCamera and (currentCamera.CFrame.Position - head.Position).Magnitude < 1.25

			for _, donorPart in ipairs(avatarVisualState.DonorParts) do
				if donorPart.Parent and donorPart ~= avatarVisualState.DonorRoot then
					donorPart.CanCollide = false
					donorPart.CanTouch = false
					donorPart.CanQuery = false
					donorPart.LocalTransparencyModifier = flag and 1 or 0
				end
			end
		end)

		task.spawn(function()
			while not mellstroySkinChanger2.Unloaded do
				task.wait(8)

				if not mellstroySkinChanger2.Unloaded then
					if mellstroySkinChanger2:ScanDeveloperModels() > 0 and v30 then
						fn16(mellstroySkinChanger2.CurrentType, true)

						if mellstroySkinChanger2.Enabled then
							mellstroySkinChanger2:RefreshType("Knife")
							mellstroySkinChanger2:RefreshType("Gun")
						end
					end

					continue
				end

				break
			end
		end)

		getgenv().__MellstroySkinChanger = mellstroySkinChanger2

		v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
			mellstroySkinChanger2.Unloaded = true
			mellstroySkinChanger2:RestoreAvatar()
			mellstroySkinChanger2:RestoreType()

			for _, v32 in pairs(mellstroySkinChanger2.TemplateCache) do
				pcall(v32.Destroy, v32)
			end

			if getgenv().__MellstroySkinChanger == mellstroySkinChanger2 then
				getgenv().__MellstroySkinChanger = nil
			end
		end

		v31:Set(v31:Get())
		fn15(tostring(mellstroySkinChanger2:GetAvailableCount("Knife")) .. " knife skins available", true)
	end

	fn5()
	local tbl4 = {}

	local function fn6()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local v27 = Random.new()
		local flag = false
		local flag2 = false
		local flag3 = false
		local tbl5 = {}
		local tbl6 = nil
		local v28 = sethiddenproperty
		local flag4 = false
		local n = 1
		local v29 = nil
		local flag5 = false

		local function fn7(arg)
			if arg and not flag5 and type(getfflag) == "function" and type(setfflag) == "function" then
				local ok, result = pcall(getfflag, "S2PhysicsSenderRate")

				if ok then
					v29 = result
					flag5 = pcall(setfflag, "S2PhysicsSenderRate", "60")
				end
			elseif not arg and flag5 then
				pcall(setfflag, "S2PhysicsSenderRate", v29)
				v29 = nil
				flag5 = false
			end
		end

		local function fn8()
			local character = Players.LocalPlayer.Character
			character = character and character:FindFirstChild("HumanoidRootPart")

			if type(v28) == "function" and character and character.Parent then
				pcall(v28, character, "NetworkIsSleeping", false)
			end

			flag4 = false
			fn7(false)
		end

		local function fn9()
			local v30 = tbl6
			tbl6 = nil
			if not v30 or not v30.Root or not v30.Root.Parent then
				return
			end

			pcall(function()
				v30.Root.CFrame = v30.CFrame
				v30.Root.AssemblyLinearVelocity = v30.LinearVelocity
				v30.Root.Velocity = v30.LinearVelocity
				v30.Root.AssemblyAngularVelocity = v30.AngularVelocity
				v30.Root.RotVelocity = v30.AngularVelocity
			end)
		end

		local function fn10(arg)
			local flag6 = arg == true
			if flag == flag6 then
				return
			end
			flag = flag6

			if flag6 then
				fn7(true)
			else
				fn9()
				fn8()
			end
		end

		local function fn11()
			fn10((flag2 or flag3) and next(tbl5) == nil)
		end

		tbl4.SetSuppressed = function(arg, arg2, arg3)
			local str = tostring(arg2 or "Unknown")

			if arg3 == true then
				tbl5[str] = true
			else
				tbl5[str] = nil
			end

			fn11()
		end

		tbl4.IsSuppressed = function()
			return next(tbl5) ~= nil
		end

		tbl4.SetAutomatic = function(arg, arg2)
			flag3 = arg2 == true
			fn11()
		end

		tbl4.IsAutomatic = function()
			return flag3
		end

		tbl4.IsEnabled = function()
			return flag
		end

		tbl:CreateConnection(RunService.Heartbeat, function()
			if not flag then
				return
			end
			fn9()
			local character = Players.LocalPlayer.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or humanoid.Health <= 0 or not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then
				return
			end

			tbl6 = {
				Root = humanoidRootPart,
				CFrame = humanoidRootPart.CFrame,
				LinearVelocity = humanoidRootPart.AssemblyLinearVelocity,
				AngularVelocity = humanoidRootPart.AssemblyAngularVelocity,
			}

			local nextNumber = v27.NextNumber
			local vector = Vector3.new(v27:NextNumber(-20000000, 20000000), v27:NextNumber(10000000, 20000000), nextNumber(v27, -20000000, 20000000))
			local rad = math.rad
			local nextInteger = v27.NextInteger
			local cframe = CFrame.Angles(math.rad(v27:NextInteger(0, 359)), math.rad(v27:NextInteger(0, 359)), rad(nextInteger(v27, 0, 359)))

			if not pcall(function()
				if type(v28) == "function" then
					flag4 = not flag4
					pcall(v28, humanoidRootPart, "NetworkIsSleeping", flag4)
				end

				humanoidRootPart.CFrame = CFrame.new(vector) * cframe
				n = -n
				humanoidRootPart.AssemblyLinearVelocity = Vector3.new(n * 0.05, 0, 0)
				humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
			end) then
				fn9()
			end
		end)

		RunService:UnbindFromRenderStep("MellstroyhookVoidRenderRestore")
		RunService:BindToRenderStep("MellstroyhookVoidRenderRestore", Enum.RenderPriority.Camera.Value - 1, fn9)

		v13:CreateToggle({
			Name = "Void spam",
			State = false,
			Bindable = true,
			BindMode = "Hold",
			Callback = function(arg)
				flag2 = arg == true
				fn11()
			end,
		})

		v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
			flag2 = false
			flag3 = false
			table.clear(tbl5)
			fn10(false)
			RunService:UnbindFromRenderStep("MellstroyhookVoidRenderRestore")
		end
	end

	fn6()
	local tbl5 = { Whitelist = false, DisableVisuals = false, HighPriority = false }
	local tbl6 = {}
	local tbl7 = {}
	local v27 = nil
	local flag = false
	local tbl8 = {}

	local tbl9 = {
		Murder = Color3.fromRGB(255, 0, 0),
		Murderer = Color3.fromRGB(255, 0, 0),
		Sheriff = Color3.fromRGB(0, 0, 255),
	}

	local n = 0

	local function fn7(arg, arg2)
		if not arg then
			return false
		end
		local character = arg.Character
		local backpack = arg:FindFirstChildOfClass("Backpack")
		return character and character:FindFirstChild(arg2) ~= nil or backpack and backpack:FindFirstChild(arg2) ~= nil
	end

	local function fn8(arg)
		local v28 = arg and tbl8[arg.Name]
		if v28 ~= nil then
			return v28
		end

		if fn7(arg, "Knife") then
			return "Murderer"
		end

		if fn7(arg, "Gun") then
			return "Sheriff"
		end
		return nil
	end

	local function fn9(arg)
		return arg and tbl9[fn8(arg)] or nil
	end

	local function fn10(arg)
		n += 1
		table.clear(tbl8)

		if type(arg) == "table" then
			for k, v28 in pairs(arg) do
				if type(k) == "string" and type(v28) == "table" then
					tbl8[k] = v28.Role
				end
			end
		end

		if v27 then
			v27:RefreshColors()
		end
	end

	local function fn11(arg)
		local tbl10 = {}

		for k, v28 in pairs(arg) do
			tbl10[k] = v28
		end

		return tbl10
	end

	local function fn12(arg)
		if not arg then
			return tbl5
		end
		local v28 = tbl6[arg.UserId]

		if not v28 then
			v28 = fn11(tbl5)
			tbl6[arg.UserId] = v28
		end

		return v28
	end

	local function fn13(arg)
		return function(arg2)
			if flag then
				return
			end
			local v28 = v27 and v27:Get()

			if v28 then
				fn12(v28)[arg] = arg2
			end
		end
	end

	local function fn14(arg)
		return arg == "Murder" or arg == "Murderer"
	end

	local function fn15(arg)
		local v28 = fn8(game:GetService("Players").LocalPlayer)
		local v29 = fn8(arg)
		return (v28 == "Team1" or v28 == "Team2") and (v29 == "Team1" or v29 == "Team2") and v28 ~= v29
	end

	local function fn16(arg, arg2)
		local v28 = fn8(arg)
		if fn15(arg) then
			return true
		end

		if arg2 == "Revolver" then
			return fn14(v28)
		end

		if arg2 == "Knife" then
			return v28 == "Sheriff" or v28 == "Hero" or v28 == "Innocent"
		end
		return false
	end

	local mellstroySilentAimState = getgenv().__MellstroySilentAimState

	if type(mellstroySilentAimState) ~= "table" then
		mellstroySilentAimState = {}
		getgenv().__MellstroySilentAimState = mellstroySilentAimState
	end

	mellstroySilentAimState.Enabled = false
	mellstroySilentAimState.SelectedWeapon = "Revolver"
	mellstroySilentAimState.EquippedWeapon = nil
	mellstroySilentAimState.Weapon = "Revolver"
	mellstroySilentAimState.WeaponSettings = { Revolver = false, Knife = false }
	mellstroySilentAimState.MagicKnife = false
	mellstroySilentAimState.Wallbang = false
	mellstroySilentAimState.ForceNoSpread = false
	mellstroySilentAimState.RagebotVisibleCheck = true
	mellstroySilentAimState.LastRewrite = nil
	mellstroySilentAimState.TargetSamples = {}
	mellstroySilentAimState.Ragebot = false
	mellstroySilentAimState.AutoFarmCombat = false
	mellstroySilentAimState.RagebotFOV = 250
	mellstroySilentAimState.KnifeAura = false
	mellstroySilentAimState.KnifeAuraRange = 100
	mellstroySilentAimState.LastKnifeAuraStab = 0
	mellstroySilentAimState.RagebotHitboxes = { Head = true, Torso = true, Arms = true, Legs = true }
	mellstroySilentAimState.HitboxExpansion = { Revolver = 0, Knife = 0 }
	mellstroySilentAimState.LastRagebotShot = nil
	mellstroySilentAimState.LastRagebotFire = 0
	mellstroySilentAimState.RagebotFireInterval = 3.08
	mellstroySilentAimState.RagebotEquipDelay = 0.18
	mellstroySilentAimState.ShotHistory = {}

	mellstroySilentAimState.RecordShot = function(arg)
		if type(arg) ~= "table" then
			return
		end
		local shotHistory = mellstroySilentAimState.ShotHistory
		shotHistory[#shotHistory + 1] = arg

		while #shotHistory > 20 do
			table.remove(shotHistory, 1)
		end
	end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService2 = game:GetService("UserInputService")
	local CollectionService = game:GetService("CollectionService")
	local n2 = 96
	local tbl10 = { "Revolver", "Knife" }

	if mellstroySilentAimState.CantShootSuppressConnection then
		mellstroySilentAimState.CantShootSuppressConnection:Disconnect()
		mellstroySilentAimState.CantShootSuppressConnection = nil
	end

	local function fn17()
		local character = Players.LocalPlayer.Character
		character = character and character:FindFirstChild("Gun")
		character = character and character:FindFirstChild("CantShoot")

		if character and character:IsA("BillboardGui") and character.Enabled then
			character.Enabled = false
		end
	end

	local v28 = tbl:CreateConnection(RunService.PreRender, fn17)
	mellstroySilentAimState.CantShootSuppressConnection = v28
	fn17()

	v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
		v28:Disconnect()

		if mellstroySilentAimState.CantShootSuppressConnection == v28 then
			mellstroySilentAimState.CantShootSuppressConnection = nil
		end
	end

	mellstroySilentAimState.IsFiniteNumber = function(arg)
		return type(arg) == "number" and arg == arg and arg > -math.huge and arg < math.huge
	end

	mellstroySilentAimState.IsFiniteVector3 = function(arg)
		return typeof(arg) == "Vector3" and mellstroySilentAimState.IsFiniteNumber(arg.X) and mellstroySilentAimState.IsFiniteNumber(arg.Y) and mellstroySilentAimState.IsFiniteNumber(arg.Z)
	end

	mellstroySilentAimState.IsFiniteCFrame = function(arg)
		return typeof(arg) == "CFrame" and mellstroySilentAimState.IsFiniteVector3(arg.Position) and mellstroySilentAimState.IsFiniteVector3(arg.RightVector) and mellstroySilentAimState.IsFiniteVector3(arg.UpVector) and mellstroySilentAimState.IsFiniteVector3(arg.LookVector)
	end

	mellstroySilentAimState.GetClosestPointOnPart = function(arg, arg2, arg3)
		if not arg or not arg:IsA("BasePart") or not mellstroySilentAimState.IsFiniteVector3(arg2) then
			return nil
		end
		local v29 = arg.CFrame:PointToObjectSpace(arg2)
		local n3 = arg.Size * 0.5 + Vector3.one * math.max(tonumber(arg3) or 0, 0)
		local clamp = math.clamp
		local z = v29.Z
		local n4 = -n3.Z
		local z2 = n3.Z
		local vector = Vector3.new(math.clamp(v29.X, -n3.X, n3.X), math.clamp(v29.Y, -n3.Y, n3.Y), clamp(z, n4, z2))
		local v30 = arg.CFrame:PointToWorldSpace(vector)
		return mellstroySilentAimState.IsFiniteVector3(v30) and v30 or nil
	end

	mellstroySilentAimState.GetClosestCharacterPoint = function(arg, arg2)
		if not arg or not mellstroySilentAimState.IsFiniteVector3(arg2) then
			return nil
		end
		local huge = math.huge
		local v29 = nil
		local v30 = nil

		for _, child in ipairs(arg:GetChildren()) do
			if child:IsA("BasePart") then
				local v31 = mellstroySilentAimState.GetClosestPointOnPart(child, arg2)
				local magnitude = v31 and (v31 - arg2).Magnitude or math.huge

				if mellstroySilentAimState.IsFiniteNumber(magnitude) and magnitude < huge then
					huge = magnitude
					v29 = v31
					v30 = child
				end
			end
		end

		return v29, v30
	end

	mellstroySilentAimState.GetGunShotOrigin = function()
		local character = Players.LocalPlayer.Character
		character = character and character:FindFirstChild("HumanoidRootPart")
		character = character and character:FindFirstChild("GunRaycastAttachment")
		if not character or not character:IsA("Attachment") then
			return nil
		end
		local worldCFrame = character.WorldCFrame
		return mellstroySilentAimState.IsFiniteCFrame(worldCFrame) and worldCFrame or nil
	end

	mellstroySilentAimState.IsPointVisible = function(arg, arg2, arg3)
		if not arg or not mellstroySilentAimState.IsFiniteVector3(arg2) or not mellstroySilentAimState.IsFiniteVector3(arg3) then
			return false
		end
		local filterDescendantsInstances = { Players.LocalPlayer.Character }

		for _, v29 in ipairs(CollectionService:GetTagged("WeaponPassthrough")) do
			filterDescendantsInstances[#filterDescendantsInstances + 1] = v29
		end

		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.IgnoreWater = true
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		for i = 1, 12 do
			local n3 = arg3 - arg2
			if n3.Magnitude <= 0.05 then
				return true
			end
			local hit = workspace:Raycast(arg2, n3, raycastParams)
			if not hit then
				return true
			end

			if hit.Instance and hit.Instance:IsDescendantOf(arg) then
				return true
			end

			if not hit.Instance or not hit.Instance:IsA("BasePart") or hit.Instance.Transparency < 1 then
				return false
			end
			filterDescendantsInstances[#filterDescendantsInstances + 1] = hit.Instance
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			arg2 = hit.Position + n3.Unit * 0.01
		end

		return false
	end

	mellstroySilentAimState.BuildTeleportSegment = function(arg, arg2, arg3, arg4, arg5)
		if not mellstroySilentAimState.IsFiniteVector3(arg) or not mellstroySilentAimState.IsFiniteVector3(arg2) then
			return nil
		end
		local n3 = arg2 - arg
		local magnitude = n3.Magnitude
		local n4

		if mellstroySilentAimState.IsFiniteNumber(magnitude) and magnitude >= 0.05 then
			n4 = n3 / magnitude
		else
			n4 = nil

			if mellstroySilentAimState.IsFiniteVector3(arg3) then
				local magnitude2 = arg3.Magnitude
				local flag2 = mellstroySilentAimState.IsFiniteNumber(magnitude2) and magnitude2 >= 0.05
				n4 = nil

				if flag2 then
					n4 = arg3 / magnitude2
				end
			end
		end

		if not mellstroySilentAimState.IsFiniteVector3(n4) then
			return nil
		end
		local n5 = arg2 - n4 * (arg4 or 3)
		local n6 = arg2 + n4 * (arg5 or 3)
		if not mellstroySilentAimState.IsFiniteVector3(n5) or not mellstroySilentAimState.IsFiniteVector3(n6) then
			return nil
		end
		local ok, result = pcall(CFrame.lookAt, n5, n6, math.abs(n4.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0))
		if not ok or not mellstroySilentAimState.IsFiniteCFrame(result) then
			return nil
		end
		return result, CFrame.new(n6), n5, n6
	end

	mellstroySilentAimState.BuildRevolverWallbang = function(arg, arg2)
		local cframe = typeof(arg) == "CFrame" and arg or mellstroySilentAimState.IsFiniteVector3(arg) and CFrame.new(arg) or nil
		local position = cframe and cframe.Position
		if not mellstroySilentAimState.IsFiniteCFrame(cframe) or not mellstroySilentAimState.IsFiniteVector3(arg2) then
			return nil
		end
		local magnitude = (arg2 - position).Magnitude
		if not mellstroySilentAimState.IsFiniteNumber(magnitude) or magnitude < 0.05 then
			return nil
		end
		return cframe, CFrame.new(arg2), position, arg2
	end

	mellstroySilentAimState.GetRevolverBlinkOrigin = function(arg, arg2, arg3)
		local position = typeof(arg) == "CFrame" and arg.Position or arg
		if not mellstroySilentAimState.IsFiniteVector3(position) or not mellstroySilentAimState.IsFiniteVector3(arg2) or not arg3 then
			return nil
		end
		local n3 = arg2 - position
		if n3.Magnitude < 0.05 then
			return nil
		end
		local humanoidRootPart = arg3:FindFirstChild("HumanoidRootPart") or arg3.PrimaryPart
		local tbl11 = { n3.Unit }

		if humanoidRootPart then
			tbl11[#tbl11 + 1] = humanoidRootPart.CFrame.LookVector
			tbl11[#tbl11 + 1] = -humanoidRootPart.CFrame.LookVector
			tbl11[#tbl11 + 1] = humanoidRootPart.CFrame.RightVector
			tbl11[#tbl11 + 1] = -humanoidRootPart.CFrame.RightVector
		end

		tbl11[#tbl11 + 1] = Vector3.new(1, 0, 0)
		tbl11[#tbl11 + 1] = -Vector3.new(1, 0, 0)
		tbl11[#tbl11 + 1] = Vector3.new(0, 0, 1)
		tbl11[#tbl11 + 1] = -Vector3.new(0, 0, 1)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.IgnoreWater = true
		raycastParams.FilterDescendantsInstances = { Players.LocalPlayer.Character }

		for _, v29 in ipairs(tbl11) do
			if mellstroySilentAimState.IsFiniteVector3(v29) and v29.Magnitude > 0.05 then
				local unit = v29.Unit

				for _, v30 in ipairs({ 2.25, 1.5, 3 }) do
					local n4 = arg2 - unit * v30
					local hit = workspace:Raycast(n4, arg2 - n4, raycastParams)
					if hit and hit.Instance and hit.Instance:IsDescendantOf(arg3) then
						return CFrame.lookAt(n4, arg2)
					end
				end
			end
		end

		return CFrame.lookAt(arg2 - n3.Unit * 1.5, arg2)
	end

	mellstroySilentAimState.QueueRevolverWallbang = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
		if mellstroySilentAimState.WallbangBlinkBusy or typeof(arg) ~= "Instance" or not arg:IsA("RemoteEvent") or not arg2 or not mellstroySilentAimState.IsFiniteVector3(arg3) then
			return false
		end
		local character = Players.LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		local gunRaycastAttachment = humanoidRootPart and humanoidRootPart:FindFirstChild("GunRaycastAttachment")
		if not humanoid or humanoid.Health <= 0 or not humanoidRootPart or not gunRaycastAttachment or not gunRaycastAttachment:IsA("Attachment") then
			return false
		end
		local upperTorso = arg4

		if not upperTorso or not upperTorso:IsA("BasePart") or not upperTorso:IsDescendantOf(arg2) then
			upperTorso = arg2:FindFirstChild("UpperTorso") or arg2:FindFirstChild("Torso") or arg2:FindFirstChild("HumanoidRootPart")
		end

		local v29 = nil

		if upperTorso and upperTorso:IsA("BasePart") and mellstroySilentAimState.IsFiniteVector3(arg5) then
			v29 = upperTorso.CFrame:PointToObjectSpace(arg5)
		end

		local function fn18()
			if not upperTorso or not upperTorso.Parent or not upperTorso:IsDescendantOf(arg2) then
				return arg3
			end
			local position = v29 and upperTorso.CFrame:PointToWorldSpace(v29) or upperTorso.Position
			local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart") or arg2.PrimaryPart
			humanoidRootPart2 = humanoidRootPart2 and humanoidRootPart2.AssemblyLinearVelocity

			if not mellstroySilentAimState.IsFiniteVector3(humanoidRootPart2) or humanoidRootPart2.Magnitude > 80 then
				humanoidRootPart2 = Vector3.zero
			end

			local getRevolverPredictionTime = mellstroySilentAimState.GetRevolverPredictionTime
			local finalPredictionTime = arg6

			if type(getRevolverPredictionTime) == "function" then
				local ok
				ok, finalPredictionTime = pcall(getRevolverPredictionTime)
				ok = ok and mellstroySilentAimState.IsFiniteNumber(finalPredictionTime)
				local v30 = arg6

				if not ok then
					finalPredictionTime = v30
				end
			end

			local getRevolverLead = mellstroySilentAimState.GetRevolverLead
			local flag2 = type(getRevolverLead) == "function" and getRevolverLead(humanoidRootPart2, finalPredictionTime, arg2)

			if not flag2 then
				flag2 = humanoidRootPart2 * math.clamp(tonumber(finalPredictionTime) or 0, 0, 0.3)
			end

			if type(arg7) == "table" then
				arg7.FinalPredictionTime = finalPredictionTime
				arg7.FinalPingMs = mellstroySilentAimState.NetworkPingMs
				arg7.FinalPingJitterMs = mellstroySilentAimState.NetworkPingJitterMs
			end

			local n3 = position + flag2
			return mellstroySilentAimState.IsFiniteVector3(n3) and n3 or arg3
		end

		arg3 = fn18()
		local v30 = mellstroySilentAimState.GetRevolverBlinkOrigin(gunRaycastAttachment.WorldCFrame, arg3, arg2)
		if not mellstroySilentAimState.IsFiniteCFrame(v30) then
			return false
		end
		mellstroySilentAimState.WallbangBlinkBusy = true

		task.spawn(function()
			local tbl11 = nil
			local cFrame = v30 * gunRaycastAttachment.CFrame:Inverse()
			local flag2 = true
			local connection = nil
			local tbl12

			local function fn19()
				local v31 = tbl12 or tbl11

				if v31 and humanoidRootPart.Parent then
					humanoidRootPart.CFrame = v31.CFrame
					humanoidRootPart.AssemblyLinearVelocity = v31.LinearVelocity
					humanoidRootPart.AssemblyAngularVelocity = v31.AngularVelocity
					flag2 = true
				end
			end

			local function fn20()
				if not humanoidRootPart.Parent or not gunRaycastAttachment.Parent then
					return
				end

				if flag2 then
					tbl12 = {
						CFrame = humanoidRootPart.CFrame,
						LinearVelocity = humanoidRootPart.AssemblyLinearVelocity,
						AngularVelocity = humanoidRootPart.AssemblyAngularVelocity,
					}
				end

				humanoidRootPart.CFrame = cFrame
				humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
				humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				flag2 = false
			end

			local function fn21()
				if connection then
					connection:Disconnect()
					connection = nil
				end

				fn19()
				pcall(RunService.UnbindFromRenderStep, RunService, "MellstroyhookWallbangRenderRestore")
				tbl4:SetSuppressed("WallbangBlink", false)
				mellstroySilentAimState.WallbangBlinkBusy = false
			end

			local ok, result = pcall(function()
				tbl4:SetSuppressed("WallbangBlink", true)

				tbl11 = {
					CFrame = humanoidRootPart.CFrame,
					LinearVelocity = humanoidRootPart.AssemblyLinearVelocity,
					AngularVelocity = humanoidRootPart.AssemblyAngularVelocity,
				}

				tbl12 = tbl11
				pcall(RunService.UnbindFromRenderStep, RunService, "MellstroyhookWallbangRenderRestore")
				RunService:BindToRenderStep("MellstroyhookWallbangRenderRestore", Enum.RenderPriority.Camera.Value - 1, fn19)
				connection = RunService.Heartbeat:Connect(fn20)
				fn20()

				for i = 1, 2 do
					RunService.Heartbeat:Wait()
				end

				if (gunRaycastAttachment.WorldPosition - v30.Position).Magnitude > 0.1 then
					fn20()
				end

				local worldCFrame = gunRaycastAttachment.WorldCFrame
				local v31 = fn18()
				arg:FireServer(worldCFrame, CFrame.new(v31))

				mellstroySilentAimState.LastWallbangBlink = {
					Time = os.clock(),
					OriginPosition = worldCFrame.Position,
					TargetPosition = v31,
					QueuedTargetPosition = arg3,
					RefreshDistance = (v31 - arg3).Magnitude,
					Target = arg2.Name,
				}

				if type(arg7) == "table" then
					arg7.ActualFireTime = os.clock()
					arg7.FinalOriginPosition = worldCFrame.Position
					arg7.FinalAimPosition = v31
					arg7.RefreshDistance = (v31 - arg3).Magnitude
				end

				task.delay(0.5, function()
					if type(arg7) ~= "table" then
						return
					end
					local humanoid2 = arg2 and arg2:FindFirstChildOfClass("Humanoid")
					arg7.HealthAfter = humanoid2 and humanoid2.Health or 0
					arg7.TargetPartAfter = upperTorso and upperTorso.Parent and upperTorso.Position or nil
				end)

				RunService.Heartbeat:Wait()
			end)

			fn21()

			if not ok then
				mellstroySilentAimState.LastWallbangError = tostring(result)
			end
		end)

		return true
	end

	local function fn18(arg)
		if not arg then
			return nil
		end
		return arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart
	end

	mellstroySilentAimState.GetHitboxExpansionPadding = function(arg, arg2)
		if not arg or not arg:IsA("BasePart") then
			return 0
		end
		return math.max(tonumber(arg2) or 0, 0)
	end

	mellstroySilentAimState.RestoreExpandedHitbox = function(arg)
		local expandedHitboxes = mellstroySilentAimState.ExpandedHitboxes
		local v29 = expandedHitboxes and expandedHitboxes[arg]
		if not v29 then
			return
		end
		expandedHitboxes[arg] = nil

		if arg.Parent then
			pcall(function()
				arg.Size = v29.Size
				arg.CanCollide = v29.CanCollide
				arg.CanTouch = v29.CanTouch
				arg.CanQuery = v29.CanQuery
				arg.Massless = v29.Massless
			end)
		end
	end

	mellstroySilentAimState.RestoreAllExpandedHitboxes = function()
		local expandedHitboxes = mellstroySilentAimState.ExpandedHitboxes
		if type(expandedHitboxes) ~= "table" then
			return
		end
		local tbl11 = {}

		for k in pairs(expandedHitboxes) do
			tbl11[#tbl11 + 1] = k
		end

		for _, v29 in ipairs(tbl11) do
			mellstroySilentAimState.RestoreExpandedHitbox(v29)
		end
	end

	if mellstroySilentAimState.HitboxExpansionConnection then
		mellstroySilentAimState.HitboxExpansionConnection:Disconnect()
		mellstroySilentAimState.HitboxExpansionConnection = nil
	end

	if type(mellstroySilentAimState.ExpandedHitboxes) == "table" then
		for k, expandedHitboxe in pairs(mellstroySilentAimState.ExpandedHitboxes) do
			if typeof(k) == "Instance" and k.Parent and type(expandedHitboxe) == "table" then
				pcall(function()
					k.Size = expandedHitboxe.Size
					k.CanCollide = expandedHitboxe.CanCollide
					k.CanTouch = expandedHitboxe.CanTouch
					k.CanQuery = expandedHitboxe.CanQuery
					k.Massless = expandedHitboxe.Massless
				end)
			end
		end
	end

	mellstroySilentAimState.ExpandedHitboxes = {}

	mellstroySilentAimState.UpdateExpandedHitboxes = function()
	end

	v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
		mellstroySilentAimState.RestoreAllExpandedHitboxes()
	end

	local function fn19(arg, arg2)
		if not mellstroySilentAimState.IsFiniteVector3(arg) then
			return Vector3.zero
		end
		local magnitude = arg.Magnitude
		if magnitude > arg2 and magnitude > 0 then
			return arg.Unit * arg2
		end
		return arg
	end

	local function fn20(arg)
		if not mellstroySilentAimState.IsFiniteVector3(arg) then
			return false
		end
		local currentCamera = workspace.CurrentCamera
		if currentCamera and mellstroySilentAimState.IsFiniteCFrame(currentCamera.CFrame) then
			return (arg - currentCamera.CFrame.Position).Magnitude <= 100000
		end
		return arg.Magnitude <= 100000
	end

	local function fn21(arg, arg2)
		arg = arg and mellstroySilentAimState.TargetSamples[arg]
		if arg and mellstroySilentAimState.IsFiniteVector3(arg.StablePosition) then
			return arg.StablePosition
		end
		arg2 = arg2 and arg2.Position
		return fn20(arg2) and arg2 or nil
	end

	local function fn22()
		local now = os.clock()
		local tbl11 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= Players.LocalPlayer then
				local v29 = fn18(player.Character)
				local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")

				if v29 and humanoid and humanoid.Health > 0 then
					tbl11[player] = true
					local position = v29.Position
					local vector = fn20(position)
					local v30 = mellstroySilentAimState.TargetSamples[player]

					if not v30 then
						local tbl12 = { Position = vector and position or nil }
						position = vector and position or nil
						tbl12.StablePosition = position
						tbl12.Time = now
						vector = vector and fn19(v29.AssemblyLinearVelocity, 256) or Vector3.zero
						tbl12.Velocity = vector
						tbl12.Acceleration = Vector3.zero
						mellstroySilentAimState.TargetSamples[player] = tbl12
					elseif vector then
						local n3 = math.max(now - v30.Time, 0.0041666666666666666)
						local n4 = position - (v30.Position or position)
						local n5 = n4 / n3
						local assemblyLinearVelocity = v29.AssemblyLinearVelocity

						if assemblyLinearVelocity.Magnitude < 0.05 and n4.Magnitude <= 32 then
							assemblyLinearVelocity = n5
						end

						if assemblyLinearVelocity.Magnitude > 256 then
							assemblyLinearVelocity = Vector3.zero
						end

						local velocity = v30.Velocity
						local n6 = 1 - math.exp(-16 * n3)
						local v31 = velocity:Lerp(assemblyLinearVelocity, n6)
						v30.Acceleration = v30.Acceleration:Lerp(fn19((v31 - velocity) / n3, 80), n6)
						v30.Velocity = v31
						v30.Position = position
						v30.StablePosition = position
						v30.Time = now
						v30.RejectedPosition = nil
					else
						v30.Velocity = Vector3.zero
						v30.Acceleration = Vector3.zero
						v30.RejectedPosition = position
						v30.RejectedAt = now
					end
				end
			end
		end

		for k in pairs(mellstroySilentAimState.TargetSamples) do
			if not tbl11[k] then
				mellstroySilentAimState.TargetSamples[k] = nil
			end
		end
	end

	if mellstroySilentAimState.TrackingConnection then
		mellstroySilentAimState.TrackingConnection:Disconnect()
	end

	mellstroySilentAimState.TrackingConnection = tbl:CreateConnection(RunService.Heartbeat, fn22)
	fn22()

	local function fn23()
		local ok, result = pcall(function()
			return Players.LocalPlayer:GetNetworkPing()
		end)

		if ok and type(result) == "number" and result == result then
			return math.clamp(result, 0, 0.5)
		end
		return 0.075
	end

	local function getRevolverPredictionTime()
		local now = os.clock()
		local v29 = fn23()
		local n3 = math.clamp(now - (mellstroySilentAimState.LastPingSampleTime or now), 0.0041666666666666666, 0.5)
		local smoothedNetworkPing = mellstroySilentAimState.SmoothedNetworkPing
		local networkPingJitter = mellstroySilentAimState.NetworkPingJitter or 0
		local smoothedNetworkPing2

		if not mellstroySilentAimState.IsFiniteNumber(smoothedNetworkPing) then
			smoothedNetworkPing2 = v29
		else
			local n4 = 1 - math.exp(-6 * n3)
			local n5

			if not (smoothedNetworkPing < v29) then
				n5 = n4
			else
				n5 = math.max(n4, 0.35)
			end

			smoothedNetworkPing2 = smoothedNetworkPing + (v29 - smoothedNetworkPing) * n5
			networkPingJitter += (math.abs(v29 - smoothedNetworkPing) - networkPingJitter) * (1 - math.exp(-4 * n3))
		end

		mellstroySilentAimState.LastPingSampleTime = now
		mellstroySilentAimState.RawNetworkPing = v29
		mellstroySilentAimState.SmoothedNetworkPing = smoothedNetworkPing2
		mellstroySilentAimState.NetworkPingJitter = networkPingJitter
		mellstroySilentAimState.NetworkPingMs = smoothedNetworkPing2 * 1000
		mellstroySilentAimState.NetworkPingJitterMs = networkPingJitter * 1000
		local revolverPredictionTime = math.clamp(smoothedNetworkPing2 * 0.5 + math.min(networkPingJitter * 0.35, 0.025) + 0.016666666666666666, 0.025, 0.3)
		mellstroySilentAimState.RevolverPingFactor = 0.5
		mellstroySilentAimState.RevolverPredictionTime = revolverPredictionTime
		return revolverPredictionTime
	end

	local function getRevolverLead(arg, arg2, arg3)
		if not mellstroySilentAimState.IsFiniteVector3(arg) then
			return Vector3.zero
		end
		local n3 = math.clamp(tonumber(arg2) or 0, 0, 0.3)
		local n4 = arg * n3
		arg3 = arg3 and arg3:FindFirstChildOfClass("Humanoid")

		if arg3 and arg3.FloorMaterial == Enum.Material.Air then
			n4 += Vector3.new(0, -0.5 * workspace.Gravity * n3 * n3, 0)
		end

		local n5 = math.clamp(4 + n3 * 48, 4, 18)

		if n5 < n4.Magnitude then
			n4 = n4.Unit * n5
		end

		return mellstroySilentAimState.IsFiniteVector3(n4) and n4 or Vector3.zero
	end

	mellstroySilentAimState.GetRevolverPredictionTime = getRevolverPredictionTime
	mellstroySilentAimState.GetRevolverLead = getRevolverLead

	local function fn24(arg)
		local currentCamera = workspace.CurrentCamera
		if not currentCamera then
			return nil
		end
		local mouseLocation = UserInputService2:GetMouseLocation()
		local huge = mellstroySilentAimState.RagebotFOV == math.huge and math.huge

		if not huge then
			huge = math.max(tonumber(mellstroySilentAimState.RagebotFOV) or 0, 0)
		end

		local v29 = nil
		local v30 = nil

		for _, player in ipairs(Players:GetPlayers()) do
			if not (player == Players.LocalPlayer or fn12(player).Whitelist or not fn16(player, arg)) then
				local character = player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local v31 = fn18(character)

				if not (not humanoid or humanoid.Health <= 0 or not v31) then
					local v32 = fn21(player, v31)

					if v32 then
						local v33, v34 = currentCamera:WorldToScreenPoint(v32)

						if v34 and v33.Z > 0 then
							local magnitude = (Vector2.new(v33.X, v33.Y) - mouseLocation).Magnitude
							local n3 = math.max(tonumber(mellstroySilentAimState.HitboxExpansion[arg]) or 0, 0)
							local n4 = math.max(v31.Size.X, v31.Size.Y, v31.Size.Z) * 0.5 + n3

							if n4 > 0 then
								local v35 = currentCamera:WorldToScreenPoint(v32 + currentCamera.CFrame.RightVector * n4)

								if v35.Z > 0 then
									magnitude = math.max(0, magnitude - (Vector2.new(v35.X, v35.Y) - Vector2.new(v33.X, v33.Y)).Magnitude)
								end
							end

							if magnitude < huge then
								huge = magnitude
								v29 = player
								v30 = v32
							end
						end
					end
				end
			end
		end

		return v29, v30
	end

	local function fn25(arg)
		local v29 = arg and fn18(arg.Character)
		if not v29 then
			return nil
		end
		local v30 = mellstroySilentAimState.TargetSamples[arg]
		local v31 = fn21(arg, v29)
		local assemblyLinearVelocity = v29.AssemblyLinearVelocity
		assemblyLinearVelocity = mellstroySilentAimState.IsFiniteVector3(assemblyLinearVelocity) and assemblyLinearVelocity or Vector3.zero

		if assemblyLinearVelocity.Magnitude > 80 then
			assemblyLinearVelocity = Vector3.zero
		end

		return v29, assemblyLinearVelocity, v30 and v30.Acceleration or Vector3.zero, v31
	end

	local function fn26(arg)
		local v29, v30, v31, v32 = fn25(arg)
		if not v29 or not v32 then
			return nil
		end
		local character = arg.Character
		local upperTorso = character and (character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("HumanoidRootPart"))
		if not upperTorso or not upperTorso:IsA("BasePart") then
			return nil
		end
		local n3 = v32 + upperTorso.Position - v29.Position
		local v33 = getRevolverPredictionTime()
		local n4 = n3 + getRevolverLead(v30, v33, character)
		if not mellstroySilentAimState.IsFiniteVector3(n4) then
			return nil
		end
		return n4, v33, v30, upperTorso, n3
	end

	local function fn27(arg, arg2)
		if typeof(arg) ~= "Instance" then
			return false
		end
		local parent

		if arg2 == "Knife" then
			parent = arg.Parent and arg.Parent.Parent
		else
			parent = arg.Parent
		end

		if not parent or parent.Name ~= arg2 then
			return false
		end
		local localPlayer = Players.LocalPlayer
		local backpack = localPlayer and localPlayer:FindFirstChildOfClass("Backpack")
		return parent.Parent == localPlayer.Character or parent.Parent == backpack
	end

	local function fn28(arg)
		if arg.Name == "KnifeThrown" and fn27(arg, "Knife") then
			return "Knife"
		end

		if arg.Name == "Shoot" and fn27(arg, "Gun") then
			return "Revolver"
		end
		return nil
	end

	mellstroySilentAimState.Rewrite = function(arg, arg2)
		local v29 = fn28(arg)
		if not v29 then
			return false
		end

		if not (mellstroySilentAimState.Enabled and mellstroySilentAimState.WeaponSettings[v29]) then
			if v29 ~= "Revolver" or not mellstroySilentAimState.ForceNoSpread or arg2.n ~= 2 or not mellstroySilentAimState.IsFiniteCFrame(arg2[1]) then
				return false
			end
			local mouse = Players.LocalPlayer:GetMouse()
			mouse = mouse and mouse.Hit
			if not mellstroySilentAimState.IsFiniteCFrame(mouse) then
				return false
			end
			arg2[2] = CFrame.new(mouse.Position)
			return true, false
		end

		local flag2 = v29 == "Knife"
		mellstroySilentAimState.EquippedWeapon = v29
		local v30, position = fn24(v29)
		if not v30 then
			return false
		end
		local v31 = arg2[1]
		if arg2.n ~= 2 or not mellstroySilentAimState.IsFiniteCFrame(v31) or not mellstroySilentAimState.IsFiniteCFrame(arg2[2]) then
			return false
		end
		local v32 = nil
		local position2 = v31.Position
		local cframe, flag3, flag4, n3, v33, v34, flag5, v35, v36

		if flag2 then
			if mellstroySilentAimState.MagicKnife then
				local v37
				v37, v32 = mellstroySilentAimState.GetClosestCharacterPoint(v30.Character, v31.Position)
				if not v37 or not v32 then
					return false
				end
				position = v32.Position
				local parent = arg.Parent
				local knifeStabbed = parent and parent:FindFirstChild("KnifeStabbed")
				local handleTouched = parent and parent:FindFirstChild("HandleTouched")
				if not knifeStabbed or not knifeStabbed:IsA("RemoteEvent") or not handleTouched or not handleTouched:IsA("RemoteEvent") then
					return false
				end
				cframe = CFrame.new(position)
				knifeStabbed:FireServer()

				task.delay(0.03, function()
					if v32.Parent and handleTouched.Parent then
						handleTouched:FireServer(v32)
					end
				end)

				flag3 = true
				flag4 = true
				n3 = 0
				v33 = position
			else
				if not mellstroySilentAimState.IsFiniteVector3(position) then
					return false
				end
				n3 = math.clamp((position - v31.Position).Magnitude / n2, 0, 2.5)
				flag3 = false
				flag4 = false
				cframe = nil
				v33 = nil
			end

			v34 = nil
			flag5 = false
			v35 = nil
			v36 = v31
		else
			position, n3, v34, v32, v35 = fn26(v30)
			local wallbang = position and mellstroySilentAimState.Wallbang

			if wallbang then
				wallbang = not mellstroySilentAimState.IsPointVisible(v30.Character, v31.Position, v35 or position)
			end

			flag5 = false
			flag3 = false
			flag4 = false
			cframe = nil
			v33 = nil

			if wallbang then
				v36, cframe, position2, v33 = mellstroySilentAimState.BuildRevolverWallbang(v31, position)
				if not v36 or not cframe then
					return false
				end
				flag5 = true
				flag3 = true
			else
				v36 = v31
			end
		end

		if not mellstroySilentAimState.IsFiniteVector3(position) then
			return false
		end
		cframe = cframe or CFrame.new(position)
		v33 = v33 or position
		arg2[1] = v36
		arg2[2] = cframe
		local humanoid = v30.Character and v30.Character:FindFirstChildOfClass("Humanoid")

		mellstroySilentAimState.LastRewrite = {
			Time = os.clock(),
			Weapon = v29,
			Target = v30.Name,
			OriginPosition = v31.Position,
			RemoteOriginPosition = position2,
			AimPosition = position,
			BaseAimPosition = v35,
			RemoteEndpointPosition = v33,
			Hitbox = v32 and v32.Name or nil,
			TargetHealth = humanoid and humanoid.Health or nil,
			FlightTime = n3,
			TargetVelocity = v34,
			ThroughWall = flag3,
		}

		mellstroySilentAimState.LastRewrite.Kind = "manual"
		mellstroySilentAimState.RecordShot(mellstroySilentAimState.LastRewrite)
		if flag5 then
			mellstroySilentAimState.QueueRevolverWallbang(arg, v30.Character, position, v32, v35, n3, mellstroySilentAimState.LastRewrite)
			return true, true
		end
		return true, flag4
	end

	mellstroySilentAimState.TagFeedbackCall = function(arg, arg2)
		local mellstroyFeedback = getgenv().__MellstroyFeedback
		if not mellstroyFeedback or type(mellstroyFeedback.Tag) ~= "function" then
			return
		end

		if typeof(arg) == "Instance" and arg.Name == "HandleTouched" and fn27(arg, "Knife") then
			arg2 = arg2 and arg2[1]
			local model = typeof(arg2) == "Instance" and arg2:FindFirstAncestorOfClass("Model")
			local playerFromCharacter = model and Players:GetPlayerFromCharacter(model)

			if playerFromCharacter then
				mellstroyFeedback:Tag(playerFromCharacter, "Knife")
			end

			return
		end

		local v29 = fn28(arg)
		arg2 = arg2 and arg2[2]
		if not v29 or not mellstroySilentAimState.IsFiniteCFrame(arg2) then
			return
		end
		local position = arg2.Position
		local n3 = 10
		local v30 = nil

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= Players.LocalPlayer then
				local character = player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")

				if humanoid and humanoid.Health > 0 then
					local magnitude = mellstroySilentAimState.GetClosestCharacterPoint(character, position)
					magnitude = magnitude and (magnitude - position).Magnitude

					if magnitude and magnitude < n3 then
						n3 = magnitude
						v30 = player
					end
				end
			end
		end

		if v30 then
			mellstroyFeedback:Tag(v30, v29)
		end
	end

	if not mellstroySilentAimState.HookInstalled then
		local v29 = nil

		local function fn29(arg, ...)
			local v30 = table.pack(...)
			local v31 = getnamecallmethod()
			local flag2 = type(checkcaller) == "function" and checkcaller()
			local flag3 = (mellstroySilentAimState.Enabled or mellstroySilentAimState.ForceNoSpread) and not flag2 and v31 == "FireServer"
			local flag4 = false

			if flag3 then
				local rewrite = mellstroySilentAimState.Rewrite

				if type(rewrite) == "function" then
					local ok, result, result2 = pcall(rewrite, arg, v30)
					flag4 = ok and result2 == true
				end
			end

			if v31 == "FireServer" then
				local tagFeedbackCall = mellstroySilentAimState.TagFeedbackCall

				if type(tagFeedbackCall) == "function" then
					pcall(tagFeedbackCall, arg, v30)
				end
			end

			if flag4 then
				return nil
			end

			if type(setnamecallmethod) == "function" then
				setnamecallmethod(v31)
			end

			return v29(arg, table.unpack(v30, 1, v30.n))
		end

		v29 = hookmetamethod
		v29 = v29(game, "__namecall", newcclosure(fn29))
		mellstroySilentAimState.OldNamecall = v29
		mellstroySilentAimState.HookInstalled = true
	end

	local tbl11 = { Revolver = "rbxassetid://197518111", Knife = "rbxassetid://584555920" }

	local function fn29(arg, arg2, arg3)
		local tbl12 = { State = 1, Open = false, Options = arg2 }
		local tbl13 = {}
		arg.Holder.ScrollingEnabled = false
		arg.Holder.ScrollBarThickness = 0
		arg.Holder.CanvasPosition = Vector2.zero
		local v29 = nil
		local n3 = 0
		local n4 = 0

		local function fn30(arg4, arg5)
			local now = os.clock()
			if v29 == arg4 and now - n3 < 0.75 then
				return
			end
			v29 = arg4
			n3 = now
			arg5()
		end

		local function fn31(arg4, arg5)
			n4 = os.clock()
			fn30(arg4, arg5)
		end

		local Frame = tbl:RenderObject("Frame", {
			Name = "SilentAimWeaponSelector",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = arg.Holder,
			Size = UDim2.new(1, 0, 0, 44),
			ZIndex = 7,
		})

		local Frame2 = tbl:RenderObject("Frame", {
			Name = "MainOutline",
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame,
			Position = UDim2.new(0, 1, 0, 0),
			Size = UDim2.new(1, -2, 0, 44),
			ZIndex = 8,
		})

		local Frame3 = tbl:RenderObject("Frame", {
			Name = "MainFrame",
			BackgroundColor3 = Color3.fromRGB(35, 35, 35),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame2,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 9,
		})

		tbl:RenderObject("Frame", {
			Name = "Selection",
			BackgroundColor3 = arg.Window.Accent,
			BorderSizePixel = 0,
			Parent = tbl:RenderObject("Frame", {
				Name = "SelectionOutline",
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BorderSizePixel = 0,
				Parent = Frame3,
				Position = UDim2.new(0, 29, 0.5, -4),
				Size = UDim2.fromOffset(8, 8),
				ZIndex = 10,
			}),
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 11,
		})

		local TextLabel = tbl:RenderObject("TextLabel", {
			Name = "WeaponName",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(0, 50, 0, 0),
			Size = UDim2.new(1, -145, 1, 0),
			ZIndex = 10,
			Font = "Code",
			Text = "",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 10,
			TextXAlignment = "Left",
		})

		local ImageLabel = tbl:RenderObject("ImageLabel", {
			Name = "WeaponIcon",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(1, -76, 0, 4),
			Size = UDim2.fromOffset(56, 34),
			ZIndex = 10,
			Image = "",
			ImageColor3 = Color3.fromRGB(155, 155, 155),
			ScaleType = Enum.ScaleType.Fit,
		})

		local ImageLabel2 = tbl:RenderObject("ImageLabel", {
			Name = "Arrow",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame3,
			Position = UDim2.new(1, -13, 0.5, -3),
			Size = UDim2.fromOffset(7, 6),
			ZIndex = 10,
			Image = "rbxassetid://8532000591",
			ImageColor3 = Color3.fromRGB(205, 205, 205),
		})

		local TextButton = tbl:RenderObject("TextButton", {
			Name = "SilentAimWeaponSelectorButton",
			Active = true,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Interactable = true,
			Parent = Frame3,
			Size = UDim2.fromScale(1, 1),
			Text = "",
			ZIndex = 12,
		})

		local Frame4 = tbl:RenderObject("Frame", {
			Name = "SilentAimWeaponPopup",
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = arg.Extra,
			Position = UDim2.new(0, 0, 0, 61),
			Size = UDim2.new(1, 0, 0, #arg2 * 34 + 2),
			Visible = false,
			ZIndex = 15,
		})

		local Frame5 = tbl:RenderObject("Frame", {
			Name = "Rows",
			BackgroundColor3 = Color3.fromRGB(28, 28, 28),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = Frame4,
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 16,
		})

		local function fn32()
			for _, child in ipairs(arg.Extra:GetChildren()) do
				if child ~= Frame4 and child:IsA("GuiObject") then
					child.Visible = false
				end
			end
		end

		fn32()
		tbl:CreateConnection(arg.Holder:GetPropertyChangedSignal("AbsoluteCanvasSize"), fn32)
		tbl:CreateConnection(arg.Holder:GetPropertyChangedSignal("CanvasPosition"), fn32)

		for i, v30 in ipairs(arg2) do
			local Frame6 = tbl:RenderObject("Frame", {
				Name = v30,
				BackgroundColor3 = Color3.fromRGB(35, 35, 35),
				BorderSizePixel = 0,
				Parent = Frame5,
				Position = UDim2.new(0, 0, 0, (i - 1) * 34),
				Size = UDim2.new(1, 0, 0, 34),
				ZIndex = 16,
			})

			local Frame7 = tbl:RenderObject("Frame", {
				Name = "SelectionOutline",
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(0, 29, 0.5, -4),
				Size = UDim2.fromOffset(8, 8),
				ZIndex = 17,
			})

			local Frame8 = tbl:RenderObject("Frame", {
				Name = "Selection",
				BackgroundColor3 = Color3.fromRGB(65, 65, 65),
				BorderSizePixel = 0,
				Parent = Frame7,
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 18,
			})

			tbl:RenderObject("TextLabel", {
				Name = "WeaponName",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(0, 50, 0, 0),
				Size = UDim2.new(1, -125, 1, 0),
				ZIndex = 17,
				Font = "Code",
				Text = v30,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 10,
				TextXAlignment = "Left",
			})

			tbl:RenderObject("ImageLabel", {
				Name = "WeaponIcon",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame6,
				Position = UDim2.new(1, -68, 0, 3),
				Size = UDim2.fromOffset(56, 28),
				ZIndex = 17,
				Image = tbl11[v30],
				ImageColor3 = Color3.fromRGB(135, 135, 135),
				ScaleType = Enum.ScaleType.Fit,
			})

			local TextButton2 = tbl:RenderObject("TextButton", {
				Name = "SilentAimWeaponOption" .. v30,
				Active = true,
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Interactable = true,
				Parent = Frame6,
				Size = UDim2.fromScale(1, 1),
				Text = "",
				ZIndex = 19,
			})

			tbl13[i] = { Frame = Frame6, Square = Frame8, Button = TextButton2 }

			tbl:CreateConnection(TextButton2.MouseEnter, function()
				Frame6.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
			end)

			tbl:CreateConnection(TextButton2.MouseLeave, function()
				Frame6.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			end)

			tbl:CreateConnection(TextButton2.Activated, function()
				fn31("Option" .. i, function()
					tbl12:Set(i)
					tbl12:SetOpen(false)
				end)
			end)
		end

		tbl12.Set = function(arg4, state)
			if not arg2[state] then
				return
			end
			tbl12.State = state
			local v30 = arg2[state]
			TextLabel.Text = v30
			ImageLabel.Image = tbl11[v30]

			for i, v31 in ipairs(tbl13) do
				v31.Square.BackgroundColor3 = i == state and arg.Window.Accent or Color3.fromRGB(65, 65, 65)
			end

			arg3(state)
		end

		tbl12.Get = function()
			return tbl12.State
		end

		tbl12.SetOpen = function(arg4, open)
			tbl12.Open = open
			Frame4.Visible = open
			ImageLabel2.Rotation = open and 180 or 0
			Frame3.BackgroundColor3 = open and Color3.fromRGB(42, 42, 42) or Color3.fromRGB(35, 35, 35)
		end

		tbl12.Close = function()
			tbl12:SetOpen(false)
		end

		local function fn33(arg4, arg5)
			local absolutePosition = arg4.AbsolutePosition
			local absoluteSize = arg4.AbsoluteSize
			return arg5.X >= absolutePosition.X and arg5.Y >= absolutePosition.Y and arg5.X <= absolutePosition.X + absoluteSize.X and arg5.Y <= absolutePosition.Y + absoluteSize.Y
		end

		tbl:CreateConnection(TextButton.MouseEnter, function()
			Frame3.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
		end)

		tbl:CreateConnection(TextButton.MouseLeave, function()
			if not tbl12.Open then
				Frame3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			end
		end)

		tbl:CreateConnection(TextButton.Activated, function()
			fn31("Main", function()
				tbl12:SetOpen(not tbl12.Open)
			end)
		end)

		tbl:CreateConnection(UserInputService2.InputBegan, function(arg4)
			if arg4.UserInputType ~= Enum.UserInputType.MouseButton1 and arg4.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			local now = os.clock()
			local v30 = tbl:MouseLocation(arg4)

			task.defer(function()
				if now - 0.1 <= n4 then
					return
				end

				if fn33(TextButton, v30) then
					fn30("Main", function()
						tbl12:SetOpen(not tbl12.Open)
					end)

					return
				end

				if not tbl12.Open then
					return
				end

				for i, v31 in ipairs(tbl13) do
					if fn33(v31.Button, v30) then
						fn30("Option" .. i, function()
							tbl12:Set(i)
							tbl12:SetOpen(false)
						end)

						return
					end
				end

				tbl12:SetOpen(false)
			end)
		end)

		tbl12:Set(1)
		return tbl12
	end

	local v29 = nil
	local v30 = nil
	local flag2 = false
	local flag3 = false

	local function fn30()
		mellstroySilentAimState.Enabled = mellstroySilentAimState.WeaponSettings.Revolver or mellstroySilentAimState.WeaponSettings.Knife
	end

	local v31 = fn29(v10, tbl10, function(arg)
		local v31 = tbl10[arg]
		mellstroySilentAimState.SelectedWeapon = v31
		mellstroySilentAimState.Weapon = v31

		if v29 then
			flag2 = true
			v29:Set(mellstroySilentAimState.WeaponSettings[v31])
			flag2 = false
		end

		if v30 then
			flag3 = true
			v30:Set(mellstroySilentAimState.HitboxExpansion[v31] or 0)
			flag3 = false
		end
	end)

	v29 = v11:CreateToggle({
		Name = "Ativar",
		State = false,
		Configurable = false,
		Callback = function(arg)
			if not flag2 then
				mellstroySilentAimState.WeaponSettings[mellstroySilentAimState.SelectedWeapon] = arg
			end

			fn30()
		end,
	})

	v:RegisterConfigControl({
		Name = "Perfis de armas",
		Page = v2,
		Section = v10,
		Get = function()
			return {
				Selected = mellstroySilentAimState.SelectedWeapon,
				Revolver = mellstroySilentAimState.WeaponSettings.Revolver,
				Knife = mellstroySilentAimState.WeaponSettings.Knife,
				RevolverHitbox = mellstroySilentAimState.HitboxExpansion.Revolver,
				KnifeHitbox = mellstroySilentAimState.HitboxExpansion.Knife,
			}
		end,
		Set = function(arg, arg2)
			if type(arg2) ~= "table" then
				return
			end
			mellstroySilentAimState.WeaponSettings.Revolver = arg2.Revolver == true
			mellstroySilentAimState.WeaponSettings.Knife = arg2.Knife == true
			mellstroySilentAimState.HitboxExpansion.Revolver = math.clamp(tonumber(arg2.RevolverHitbox) or 0, 0, 25)
			mellstroySilentAimState.HitboxExpansion.Knife = math.clamp(tonumber(arg2.KnifeHitbox) or 0, 0, 25)
			v31:Set((arg2.Selected == "Knife" and "Knife" or "Revolver") == "Knife" and 2 or 1)
			fn30()
		end,
	}, { ConfigId = "rage|weapon_profiles" }, "Profile")

	v11:CreateToggle({
		Name = "Ragebot",
		State = false,
		Callback = function(ragebot)
			mellstroySilentAimState.Ragebot = ragebot
		end,
	})

	v11:CreateSlider({
		Name = "Campo de visão",
		State = 250,
		Min = 25,
		Max = 800,
		Decimals = 1,
		Suffix = "px",
		MaxText = "∞",
		Callback = function(arg)
			mellstroySilentAimState.RagebotFOV = arg >= 800 and math.huge or arg
		end,
	})

	local tbl12 = { "Head", "Torso", "Arms", "Legs" }

	v11:CreateMultibox({
		Name = "Áreas de acerto",
		State = { 1, 2, 3, 4 },
		Options = tbl12,
		Minimum = 1,
		Maximum = #tbl12,
		Callback = function(arg)
			for _, v32 in ipairs(tbl12) do
				mellstroySilentAimState.RagebotHitboxes[v32] = false
			end

			for _, v32 in ipairs(arg) do
				local v33 = tbl12[v32]

				if v33 then
					mellstroySilentAimState.RagebotHitboxes[v33] = true
				end
			end
		end,
	})

	v12:CreateToggle({
		Name = "Faca mágica",
		State = false,
		Callback = function(magicKnife)
			mellstroySilentAimState.MagicKnife = magicKnife
		end,
	})

	v30 = v11:CreateSlider({
		Name = "Expandir área de acerto",
		State = 0,
		Min = 0,
		Max = 25,
		Decimals = 1,
		Suffix = "st",
		Configurable = false,
		Callback = function(arg)
			if not flag3 then
				mellstroySilentAimState.HitboxExpansion[mellstroySilentAimState.SelectedWeapon] = arg
			end
		end,
	})

	v12:CreateToggle({
		Name = "Atravessar paredes",
		State = false,
		Callback = function(wallbang)
			mellstroySilentAimState.Wallbang = wallbang
		end,
	})

	v12:CreateToggle({
		Name = "Remover dispersão",
		State = false,
		Callback = function(arg)
			mellstroySilentAimState.ForceNoSpread = arg == true
		end,
	})

	v12:CreateToggle({
		Name = "Verificar visibilidade",
		State = true,
		Callback = function(ragebotVisibleCheck)
			mellstroySilentAimState.RagebotVisibleCheck = ragebotVisibleCheck
		end,
	})

	v12:CreateToggle({
		Name = "Aura da faca",
		State = false,
		Callback = function(knifeAura)
			mellstroySilentAimState.KnifeAura = knifeAura
		end,
	})

	v12:CreateSlider({
		Name = "Alcance da faca",
		State = 100,
		Min = 7,
		Max = 1000,
		Decimals = 1,
		Suffix = "st",
		MaxText = "∞",
		Callback = function(arg)
			mellstroySilentAimState.KnifeAuraRange = arg >= 1000 and math.huge or arg
		end,
	})

	local tbl13 = {
		Head = { "Head" },
		Torso = { "UpperTorso", "LowerTorso", "Torso", "HumanoidRootPart" },
		Arms = {
			"LeftUpperArm",
			"LeftLowerArm",
			"LeftHand",
			"RightUpperArm",
			"RightLowerArm",
			"RightHand",
			"Left Arm",
			"Right Arm",
		},
		Legs = {
			"LeftUpperLeg",
			"LeftLowerLeg",
			"LeftFoot",
			"RightUpperLeg",
			"RightLowerLeg",
			"RightFoot",
			"Left Leg",
			"Right Leg",
		},
	}

	local tbl14 = { Torso = 0, Head = 1, Arms = 2, Legs = 3 }

	local function fn31(arg)
		return fn14(fn8(arg)) or fn15(arg)
	end

	local function fn32()
		local currentCamera = workspace.CurrentCamera
		if not currentCamera then
			return nil
		end
		local mouseLocation = UserInputService2:GetMouseLocation()
		local vector2 = Vector2.new(mouseLocation.X, mouseLocation.Y)
		local v32 = currentCamera:ScreenPointToRay(vector2.X, vector2.Y)
		local origin = v32.Origin
		local unit = v32.Direction.Unit
		local n3 = math.max(tonumber(mellstroySilentAimState.HitboxExpansion.Revolver) or 0, 0)
		local flag4 = mellstroySilentAimState.RagebotFOV == math.huge
		local ragebotFOV = mellstroySilentAimState.RagebotFOV
		local position = mellstroySilentAimState.GetGunShotOrigin()
		position = position and position.Position or origin
		local v33 = nil
		local v34 = nil
		local v35 = nil

		for _, player in ipairs(Players:GetPlayers()) do
			if not (player == Players.LocalPlayer or fn12(player).Whitelist or not fn31(player)) then
				local character = player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")

				if not (not character or not humanoid or humanoid.Health <= 0) then
					local v36 = fn18(character)

					if v36 then
						for k, v37 in pairs(tbl13) do
							if mellstroySilentAimState.RagebotHitboxes[k] then
								for _, v38 in ipairs(v37) do
									local v39 = character:FindFirstChild(v38)

									if v39 and v39:IsA("BasePart") then
										local v40 = mellstroySilentAimState.GetHitboxExpansionPadding(v39, n3)
										local v41

										if flag4 then
											v41 = mellstroySilentAimState.GetClosestPointOnPart(v39, position, v40)
										else
											local n4 = math.max(0, (v39.Position - origin):Dot(unit))
											v41 = nil

											for i = 1, 5 do
												local v42 = mellstroySilentAimState.GetClosestPointOnPart(v39, origin + unit * n4, v40)

												if v42 then
													n4 = math.max(0, (v42 - origin):Dot(unit))
													v41 = v42
													continue
												end

												break
											end
										end

										if v41 then
											local v42 = mellstroySilentAimState.GetClosestPointOnPart(v39, v41)

											if v42 then
												local v43, v44 = currentCamera:WorldToScreenPoint(v41)

												if flag4 or v44 and v43.Z > 0 then
													local n4

													if flag4 then
														n4 = (v36.Position - position).Magnitude * 100 + (tbl14[k] or 10)
													else
														n4 = flag4
													end

													n4 = n4 or (Vector2.new(v43.X, v43.Y) - vector2).Magnitude
													local v45 = v42:Lerp(v39.Position, 0.08)

													if (mellstroySilentAimState.Wallbang or mellstroySilentAimState.AutoFarmCombat or not mellstroySilentAimState.RagebotVisibleCheck or mellstroySilentAimState.IsPointVisible(character, position, v45)) and mellstroySilentAimState.IsFiniteNumber(n4) and mellstroySilentAimState.IsFiniteVector3(v45) and n4 < ragebotFOV then
														ragebotFOV = n4
														v33 = v39
														v34 = player
														v35 = v45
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

		return v33, v34, v35
	end

	tbl:CreateConnection(RunService.Heartbeat, function()
		if not mellstroySilentAimState.Ragebot and not mellstroySilentAimState.AutoFarmCombat then
			return
		end
		local now = os.clock()
		if now - (mellstroySilentAimState.LastRagebotFire or 0) < (mellstroySilentAimState.RagebotFireInterval or 3.08) then
			return
		end
		local v32, v33, v34 = fn32()
		if not v32 or not v33 or not mellstroySilentAimState.IsFiniteVector3(v34) then
			return
		end
		local position = v32.Position
		local v35, v36 = fn25(v33)
		local v37 = getRevolverPredictionTime()
		local finalAimPosition

		if mellstroySilentAimState.IsFiniteVector3(v36) then
			finalAimPosition = position + getRevolverLead(v36, v37, v33.Character)
		else
			finalAimPosition = position
		end

		if not mellstroySilentAimState.IsFiniteVector3(finalAimPosition) then
			return
		end
		local localPlayer = Players.LocalPlayer
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		character = character and character:FindFirstChild("Gun")

		if not character and humanoid then
			mellstroySilentAimState.LastRagebotGun = nil
			mellstroySilentAimState.RagebotGunReadyAt = nil
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			backpack = backpack and backpack:FindFirstChild("Gun")

			if backpack and backpack:IsA("Tool") then
				humanoid:EquipTool(backpack)
			end

			return
		end

		if character ~= mellstroySilentAimState.LastRagebotGun then
			mellstroySilentAimState.LastRagebotGun = character
			mellstroySilentAimState.RagebotGunReadyAt = now + (mellstroySilentAimState.RagebotEquipDelay or 0.18)
			return
		end

		if now < (mellstroySilentAimState.RagebotGunReadyAt or 0) then
			return
		end
		character = character and character:FindFirstChild("Shoot")
		local v38 = mellstroySilentAimState.GetGunShotOrigin(finalAimPosition)
		if not v38 or not character or not character:IsA("RemoteEvent") then
			return
		end
		local wallbang = mellstroySilentAimState.Wallbang or mellstroySilentAimState.AutoFarmCombat
		local v39 = mellstroySilentAimState.IsPointVisible(v33.Character, v38.Position, position)
		if not wallbang and mellstroySilentAimState.RagebotVisibleCheck and not v39 then
			return
		end
		local cframe = CFrame.new(finalAimPosition)
		local position2 = v38.Position
		wallbang = wallbang and not v39
		local flag4 = false
		local v40, v41

		if wallbang then
			v40, cframe, position2, v41 = mellstroySilentAimState.BuildRevolverWallbang(v38, finalAimPosition)
			if not v40 or not cframe then
				return
			end
			flag4 = true
		else
			v40 = v38
			v41 = finalAimPosition
		end

		mellstroySilentAimState.LastRagebotFire = now
		local humanoid2 = v33.Character and v33.Character:FindFirstChildOfClass("Humanoid")

		mellstroySilentAimState.LastRagebotShot = {
			Time = now,
			Target = v33.Name,
			Hitbox = v32.Name,
			RawAimPosition = position,
			OriginPosition = v38.Position,
			RemoteOriginPosition = position2,
			AimPosition = finalAimPosition,
			RemoteEndpointPosition = v41,
			TargetHealth = humanoid2 and humanoid2.Health or nil,
			TargetVelocity = v36,
			PredictionTime = v37,
			PingMs = mellstroySilentAimState.NetworkPingMs,
			PingJitterMs = mellstroySilentAimState.NetworkPingJitterMs,
			ThroughWall = flag4,
		}

		mellstroySilentAimState.LastRagebotShot.Kind = "rage"
		mellstroySilentAimState.RecordShot(mellstroySilentAimState.LastRagebotShot)

		if flag4 then
			mellstroySilentAimState.QueueRevolverWallbang(character, v33.Character, finalAimPosition, v32, position, v37, mellstroySilentAimState.LastRagebotShot)
		else
			mellstroySilentAimState.LastRagebotShot.ActualFireTime = os.clock()
			mellstroySilentAimState.LastRagebotShot.FinalOriginPosition = position2
			mellstroySilentAimState.LastRagebotShot.FinalAimPosition = finalAimPosition
			character:FireServer(v40, cframe)

			task.delay(0.5, function()
				local lastRagebotShot = mellstroySilentAimState.LastRagebotShot
				if not lastRagebotShot or lastRagebotShot.Target ~= v33.Name then
					return
				end
				local humanoid3 = v33.Character and v33.Character:FindFirstChildOfClass("Humanoid")
				lastRagebotShot.HealthAfter = humanoid3 and humanoid3.Health or 0
				lastRagebotShot.TargetPartAfter = v32.Parent and v32.Position or nil
			end)
		end
	end)

	tbl:CreateConnection(RunService.Heartbeat, function()
		if not mellstroySilentAimState.KnifeAura and not mellstroySilentAimState.AutoFarmCombat then
			return
		end
		local now = os.clock()
		if now - (mellstroySilentAimState.LastKnifeAuraStab or 0) < 0.9 then
			return
		end
		local localPlayer = Players.LocalPlayer
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local v32 = fn18(character)
		if not character or not humanoid or humanoid.Health <= 0 or not v32 then
			return
		end
		local knife = character:FindFirstChild("Knife")

		if not knife then
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			backpack = backpack and backpack:FindFirstChild("Knife")

			if backpack and backpack:IsA("Tool") then
				humanoid:EquipTool(backpack)
			end

			return
		end

		local events = knife:FindFirstChild("Events")
		local knifeStabbed = events and events:FindFirstChild("KnifeStabbed")
		local handleTouched = events and events:FindFirstChild("HandleTouched")
		if not knifeStabbed or not knifeStabbed:IsA("RemoteEvent") or not handleTouched or not handleTouched:IsA("RemoteEvent") then
			return
		end
		local tbl15 = {}
		local n3 = math.max(tonumber(mellstroySilentAimState.HitboxExpansion.Knife) or 0, 0)

		for _, player in ipairs(Players:GetPlayers()) do
			if not (player == localPlayer or fn12(player).Whitelist or not fn16(player, "Knife")) then
				local character2 = player.Character
				local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
				local v33 = fn18(character2)

				if humanoid2 and humanoid2.Health > 0 and v33 and (mellstroySilentAimState.AutoFarmCombat or (v33.Position - v32.Position).Magnitude <= mellstroySilentAimState.KnifeAuraRange + n3) then
					tbl15[#tbl15 + 1] = v33
				end
			end
		end

		if #tbl15 == 0 then
			return
		end
		mellstroySilentAimState.LastKnifeAuraStab = now
		knifeStabbed:FireServer()

		task.delay(0.03, function()
			if not mellstroySilentAimState.KnifeAura and not mellstroySilentAimState.AutoFarmCombat or not handleTouched.Parent then
				return
			end

			for _, v33 in ipairs(tbl15) do
				if v33.Parent then
					local mellstroyFeedback = getgenv().__MellstroyFeedback
					local playerFromCharacter = Players:GetPlayerFromCharacter(v33.Parent)

					if mellstroyFeedback and playerFromCharacter and type(mellstroyFeedback.Tag) == "function" then
						mellstroyFeedback:Tag(playerFromCharacter, "Knife")
					end

					handleTouched:FireServer(v33)
				end
			end
		end)
	end)

	local function fn33()
		local TweenService2 = game:GetService("TweenService")
		local MarketplaceService = game:GetService("MarketplaceService")
		local localPlayer = Players.LocalPlayer
		local n3 = 60
		local flag4 = false

		local function fn34(arg)
			local flag5 = arg == true
			if flag5 == flag4 then
				return
			end
			flag4 = flag5
			if type(setfpscap) ~= "function" then
				return
			end

			if flag5 then
				if type(getfpscap) == "function" then
					local ok, result = pcall(getfpscap)

					if ok and type(result) == "number" and result > 0 then
						n3 = result
					end
				end

				pcall(setfpscap, 5)
			else
				pcall(setfpscap, n3)
			end
		end

		local function fn35()
			local v32 = getcustomasset or getsynasset
			local str = index.Folder .. "/fonts/Verdana.ttf"
			local str2 = index.Folder .. "/fonts/Verdana.font.json"
			if type(isfile) ~= "function" or type(writefile) ~= "function" or type(v32) ~= "function" then
				return Font.fromEnum(Enum.Font.Arial)
			end

			if not isfile(str) then
				return Font.fromEnum(Enum.Font.Arial)
			end
			local ok, result = pcall(v32, str)
			if not ok then
				return Font.fromEnum(Enum.Font.Arial)
			end
			local json = game:GetService("HttpService"):JSONEncode({ name = "Verdana", faces = { { name = "Regular", weight = 400, style = "normal", assetId = result } } })
			if not pcall(writefile, str2, json) then
				return Font.fromEnum(Enum.Font.Arial)
			end
			local ok2, result2 = pcall(v32, str2)
			if not ok2 then
				return Font.fromEnum(Enum.Font.Arial)
			end
			local ok3, result3 = pcall(Font.new, result2, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
			return ok3 and result3 or Font.fromEnum(Enum.Font.Arial)
		end

		local v32 = fn35()

		local tbl15 = {
			Enabled = false,
			Aggressive = false,
			NextUpdate = 0,
			OptimizedModels = setmetatable({}, { __mode = "k" }),
			ProfileData = nil,
		}

		local ok, profileData = pcall(function()
			return require(game:GetService("ReplicatedStorage").Modules.ProfileData)
		end)

		if ok and type(profileData) == "table" then
			tbl15.ProfileData = profileData
		end

		tbl15.Overlay = tbl:RenderObject("Frame", {
			Name = "MellstroyMemorySaver",
			Active = false,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Parent = v.ScreenGui,
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.fromScale(1, 1),
			Visible = false,
			ZIndex = 100,
		})

		tbl15.Title = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			FontFace = v32,
			Parent = tbl15.Overlay,
			Position = UDim2.fromScale(0.5, 0.44),
			Size = UDim2.fromOffset(500, 28),
			Text = "LCK Hub | coleta automática",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 18,
			ZIndex = 101,
		})

		tbl15.Balance = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			FontFace = v32,
			Parent = tbl15.Overlay,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(500, 22),
			Text = "saldo atual: ?",
			TextColor3 = Color3.fromRGB(190, 190, 190),
			TextSize = 14,
			ZIndex = 101,
		})

		tbl15.Status = tbl:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			FontFace = v32,
			Parent = tbl15.Overlay,
			Position = UDim2.fromScale(0.5, 0.55),
			Size = UDim2.fromOffset(600, 22),
			Text = "[ desativado ] coleta automática desligada",
			TextColor3 = Color3.fromRGB(150, 150, 150),
			TextSize = 13,
			ZIndex = 101,
		})

		tbl15.GetBalance = function(arg)
			local profileData2 = arg.ProfileData
			profileData2 = profileData2 and profileData2.Materials
			profileData2 = profileData2 and profileData2.Owned
			profileData2 = profileData2 and profileData2.Coins
			return type(profileData2) == "number" and math.floor(profileData2) or nil
		end

		tbl15.StripModel = function(arg, arg2, arg3)
			if not arg2 or not arg2.Parent then
				return false
			end
			arg.OptimizedModels[arg2] = true
			local descendants = arg2:GetDescendants()
			local flag5 = false

			for i = #descendants, 1, -1 do
				local v33 = descendants[i]

				if not (arg3 and (v33 == arg3 or v33:IsDescendantOf(arg3))) and (v33:IsA("BasePart") or v33:IsA("Decal") or v33:IsA("Texture") or v33:IsA("DataModelMesh") or v33:IsA("SurfaceAppearance") or v33:IsA("ParticleEmitter") or v33:IsA("Trail") or v33:IsA("Beam") or v33:IsA("Sound")) then
					flag5 = pcall(v33.Destroy, v33) or flag5
				end
			end

			return flag5
		end

		tbl15.OptimizeVisibleWorld = function(arg)
			if not arg.Enabled then
				return
			end
			local flag5 = false

			for _, child in ipairs(workspace:GetChildren()) do
				local coinContainer = child:FindFirstChild("CoinContainer", true)

				if child.Name == "Lobby" then
					flag5 = arg:StripModel(child, nil) or flag5
				elseif coinContainer then
					flag5 = arg:StripModel(child, coinContainer) or flag5
				end
			end

			if flag5 and type(collectgarbage) == "function" then
				pcall(collectgarbage, "collect")
			end
		end

		tbl15.SetEnabled = function(arg, arg2)
			local enabled = arg2 == true
			if arg.Enabled == enabled then
				return
			end
			arg.Enabled = enabled
			arg.Overlay.Visible = enabled
			pcall(RunService.Set3dRenderingEnabled, RunService, not enabled)

			if enabled then
				arg.NextUpdate = 0
				arg:OptimizeVisibleWorld()
			end
		end

		tbl15.Step = function(arg, arg2, arg3)
			if not arg.Enabled then
				return
			end
			arg.Status.Text = arg3 and arg2 or "[ disabled ] autofarm is off"
			local now = os.clock()
			if now < arg.NextUpdate then
				return
			end
			arg.NextUpdate = now + 0.5
			arg:PurgeGui()
			arg.Balance.Text = "saldo atual: " .. (arg:GetBalance() or "?")
			arg:OptimizeVisibleWorld()
		end

		tbl15.PurgeGui = function(arg)
			if not arg.Aggressive then
				return
			end
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

			if playerGui then
				for _, child in ipairs(playerGui:GetChildren()) do
					pcall(child.Destroy, child)
				end
			end

			local v33 = ipairs
			local StarterGui = game:GetService("StarterGui")

			for _, child in v33(StarterGui:GetChildren()) do
				pcall(child.Destroy, child)
			end

			for _, player in ipairs(Players:GetPlayers()) do
				local character = player.Character

				if character then
					for _, child in ipairs(character:GetChildren()) do
						if child:IsA("Accessory") or child:IsA("Clothing") or child:IsA("ShirtGraphic") or child:IsA("CharacterMesh") then
							pcall(child.Destroy, child)
						end
					end
				end
			end

			if not arg.StaticAssetsPurged then
				arg.StaticAssetsPurged = true
				local descendants = game:GetService("ReplicatedStorage"):GetDescendants()

				for i = #descendants, 1, -1 do
					local v34 = descendants[i]

					if v34:IsA("GuiObject") or v34:IsA("LayerCollector") or v34:IsA("BasePart") or v34:IsA("Decal") or v34:IsA("Texture") or v34:IsA("DataModelMesh") or v34:IsA("SurfaceAppearance") or v34:IsA("ParticleEmitter") or v34:IsA("Trail") or v34:IsA("Beam") or v34:IsA("Sound") or v34:IsA("Animation") then
						pcall(v34.Destroy, v34)
					end
				end
			end

			for _, child in ipairs(v.ScreenGui:GetChildren()) do
				if child ~= arg.Overlay and child ~= arg.PreservedStatus then
					pcall(child.Destroy, child)
				end
			end
		end

		tbl15.EnableOneClick = function(arg, preservedStatus)
			if arg.Aggressive then
				return
			end
			arg.Aggressive = true
			arg.PreservedStatus = preservedStatus

			pcall(function()
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
			end)

			for _, v33 in ipairs({ "Pages", "Keybinds", "KeybindConfig", "ConfigControls", "ConfigControlCounts" }) do
				if type(v[v33]) == "table" then
					table.clear(v[v33])
				end
			end

			arg:PurgeGui()
		end

		local v33 = tbl
		local renderObject = v33.RenderObject

		local textLabel = renderObject(v33, "TextLabel", {
			Name = "MellstroyCoinFarmStatus",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = v32,
			PreserveTextStyle = true,
			Parent = v.ScreenGui,
			Position = UDim2.fromScale(0.5, 0.62),
			Size = UDim2.fromOffset(v.IsMobile and 300 or 440, 20),
			Text = "",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = v.IsMobile and 11 or 13,
			TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
			TextStrokeTransparency = 0,
			TextXAlignment = "Center",
			Visible = false,
			ZIndex = 70,
		})

		local mellstroyCoinFarmState = {
			Enabled = false,
			Generation = 0,
			CurrentMap = nil,
			CurrentTween = nil,
			FinishedRound = false,
			Elite = false,
			BagLimit = 40,
			FallbackCount = 0,
			DisplayCount = 0,
			HasGuiCount = false,
			WaitingLobby = false,
			ResetRequested = false,
			NeedsFirstCoinTeleport = false,
			RoundRoot = nil,
			CombatActive = false,
			LastCombatTransition = 0,
			LobbyRoot = nil,
			LobbyCFrame = nil,
			LobbyAnchored = false,
			TweenSpeed = 48,
			TweenDelay = 0.5,
			IgnoredCoins = setmetatable({}, { __mode = "k" }),
		}

		getgenv().__MellstroyCoinFarmState = mellstroyCoinFarmState

		local function fn36()
			local currentTween = mellstroyCoinFarmState.CurrentTween
			mellstroyCoinFarmState.CurrentTween = nil

			if currentTween then
				pcall(function()
					currentTween:Cancel()
				end)
			end
		end

		local function fn37(arg)
			local combatActive = arg == true

			if mellstroyCoinFarmState.CombatActive ~= combatActive then
				mellstroyCoinFarmState.CombatActive = combatActive
				mellstroyCoinFarmState.LastCombatTransition = os.clock()
			end

			mellstroySilentAimState.AutoFarmCombat = combatActive
			local character = localPlayer.Character
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			character = character and character:FindFirstChild("Gun") ~= nil or backpack and backpack:FindFirstChild("Gun") ~= nil
			tbl4:SetAutomatic(combatActive and not character)
		end

		local function fn38(arg)
			local character = localPlayer.Character
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			return character and character:FindFirstChild(arg) ~= nil or backpack and backpack:FindFirstChild(arg) ~= nil
		end

		local function fn39()
			local lobbyRoot = mellstroyCoinFarmState.LobbyRoot

			if lobbyRoot and lobbyRoot.Parent then
				pcall(function()
					lobbyRoot.Anchored = mellstroyCoinFarmState.LobbyAnchored == true
				end)
			end

			mellstroyCoinFarmState.LobbyRoot = nil
			mellstroyCoinFarmState.LobbyCFrame = nil
			mellstroyCoinFarmState.LobbyAnchored = false
		end

		local function fn40()
			fn36()
			fn37(false)
			mellstroyCoinFarmState.WaitingLobby = true
			mellstroyCoinFarmState.NeedsFirstCoinTeleport = false
			mellstroyCoinFarmState.RoundRoot = nil
		end

		local function fn41()
			if not mellstroyCoinFarmState.Enabled or not mellstroyCoinFarmState.WaitingLobby then
				return
			end
			local character = localPlayer.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			character = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or humanoid.Health <= 0 or not character then
				return
			end

			if mellstroyCoinFarmState.LobbyRoot ~= character then
				fn39()
				mellstroyCoinFarmState.LobbyRoot = character
				mellstroyCoinFarmState.LobbyAnchored = character.Anchored
				mellstroyCoinFarmState.LobbyCFrame = character.CFrame - Vector3.new(0, 12, 0)
			end

			character.Anchored = true
			character.CFrame = mellstroyCoinFarmState.LobbyCFrame
			character.AssemblyLinearVelocity = Vector3.zero
			character.AssemblyAngularVelocity = Vector3.zero
			humanoid:Move(Vector3.zero, false)
		end

		local function fn42()
			textLabel.Visible = mellstroyCoinFarmState.Enabled and not tbl15.Enabled
			if not mellstroyCoinFarmState.Enabled then
				return
			end

			if mellstroyCoinFarmState.WaitingLobby or not mellstroyCoinFarmState.CurrentMap then
				textLabel.Text = "[ sala ] aguardando a próxima rodada"
			elseif not mellstroyCoinFarmState.FinishedRound then
				local bagLimit = mellstroyCoinFarmState.BagLimit
				local bagLimit2 = mellstroyCoinFarmState.BagLimit
				textLabel.Text = string.format("[ %d / %d ] farming coins", math.clamp(math.floor(mellstroyCoinFarmState.DisplayCount), 0, bagLimit), bagLimit2)
			elseif fn38("Knife") or fn14(fn8(localPlayer)) then
				textLabel.Text = "[ ragebot ] eliminando todos"
			else
				textLabel.Text = "[ ragebot ] eliminando o assassino"
			end
		end

		local function fn43()
			for _, child in ipairs(workspace:GetChildren()) do
				if child:FindFirstChild("CoinContainer", true) then
					return child
				end
			end

			return nil
		end

		local function fn44(arg)
			if arg:IsA("BasePart") then
				return arg.CFrame
			end

			if arg:IsA("Model") then
				local ok2, result = pcall(arg.GetPivot, arg)
				return ok2 and result or nil
			end
			local basePart = arg:FindFirstChildWhichIsA("BasePart", true)
			if basePart then
				return basePart.CFrame
			end
			return nil
		end

		local function fn45(arg)
			if not arg or not arg.Parent then
				return false
			end
			local coinVisual = arg:FindFirstChild("CoinVisual", true)
			if not coinVisual then
				return true
			end
			local mainCoin = coinVisual:FindFirstChild("MainCoin", true)
			if mainCoin and mainCoin:IsA("BasePart") then
				return mainCoin.Transparency < 0.95
			end

			for _, descendant in ipairs(coinVisual:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Transparency < 0.95 then
					return true
				end
			end

			return not coinVisual:IsA("BasePart") or coinVisual.Transparency < 0.95
		end

		local function fn46(arg, arg2, arg3)
			arg = arg and arg:FindFirstChild("CoinContainer", true)
			if not arg then
				return nil
			end
			local huge = math.huge
			local v34 = nil
			local v35 = nil

			for _, descendant in ipairs(arg:GetDescendants()) do
				if not (descendant.Name ~= "Coin_Server" or mellstroyCoinFarmState.IgnoredCoins[descendant] or not arg3 and not fn45(descendant)) then
					local v36 = fn44(descendant)

					if v36 then
						local magnitude = (v36.Position - arg2.Position).Magnitude

						if magnitude < huge then
							huge = magnitude
							v34 = descendant
							v35 = v36
						end
					end
				end
			end

			return v34, v35, huge
		end

		local function fn47()
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
			playerGui = playerGui and playerGui:FindFirstChild("MainGUI")
			if not playerGui then
				return nil
			end

			for _, v34 in ipairs({ "Game", "Lobby" }) do
				local coinBags = playerGui:FindFirstChild(v34)
				coinBags = coinBags and coinBags:FindFirstChild("CoinBags")
				coinBags = coinBags and coinBags:FindFirstChild("Container")
				coinBags = coinBags and coinBags:FindFirstChild("Coin")
				coinBags = coinBags and coinBags:FindFirstChild("Coins", true)

				if coinBags and (coinBags:IsA("TextLabel") or coinBags:IsA("TextButton")) then
					local tbl16 = {}

					for match in tostring(coinBags.Text):gmatch("%d+") do
						tbl16[#tbl16 + 1] = tonumber(match)
					end

					if tbl16[1] then
						return tbl16[1], tbl16[2]
					end
				end
			end

			return nil
		end

		local function fn48(currentMap)
			fn36()
			fn39()
			mellstroyCoinFarmState.CurrentMap = currentMap
			mellstroyCoinFarmState.FinishedRound = false
			mellstroyCoinFarmState.FallbackCount = 0
			mellstroyCoinFarmState.DisplayCount = 0
			mellstroyCoinFarmState.HasGuiCount = false
			mellstroyCoinFarmState.WaitingLobby = false
			mellstroyCoinFarmState.ResetRequested = false
			mellstroyCoinFarmState.NeedsFirstCoinTeleport = true
			mellstroyCoinFarmState.RoundRoot = nil
			mellstroyCoinFarmState.IgnoredCoins = setmetatable({}, { __mode = "k" })
			fn37(false)
			fn42()
		end

		local function fn49()
			if mellstroyCoinFarmState.FinishedRound then
				return
			end
			mellstroyCoinFarmState.FinishedRound = true
			fn36()

			if fn8(localPlayer) == "Innocent" and not fn38("Gun") then
				fn40()

				if not mellstroyCoinFarmState.ResetRequested then
					mellstroyCoinFarmState.ResetRequested = true
					local character = localPlayer.Character
					character = character and character:FindFirstChildOfClass("Humanoid")

					if character and character.Health > 0 then
						character.Health = 0
					end
				end

				fn42()
				return
			end

			fn37(true)
			fn42()
		end

		local function fn50()
			local v34, v35 = fn47()

			if type(v35) == "number" and v35 >= 40 then
				mellstroyCoinFarmState.BagLimit = v35
			end

			local displayCount

			if type(v34) == "number" then
				mellstroyCoinFarmState.HasGuiCount = true
				mellstroyCoinFarmState.DisplayCount = math.max(v34, mellstroyCoinFarmState.FallbackCount)
				displayCount = mellstroyCoinFarmState.DisplayCount
			elseif mellstroyCoinFarmState.HasGuiCount then
				mellstroyCoinFarmState.DisplayCount = math.max(mellstroyCoinFarmState.DisplayCount, mellstroyCoinFarmState.FallbackCount)
				displayCount = mellstroyCoinFarmState.DisplayCount
			else
				mellstroyCoinFarmState.DisplayCount = mellstroyCoinFarmState.FallbackCount
				displayCount = mellstroyCoinFarmState.FallbackCount
			end

			if displayCount >= mellstroyCoinFarmState.BagLimit then
				fn49()
				return true
			end
			return false
		end

		local function fn51(arg, arg2, arg3, arg4, arg5, arg6)
			local tween = TweenService2:Create(arg2, TweenInfo.new(math.max(arg5 / math.max(mellstroyCoinFarmState.TweenSpeed, 1), 0.05), Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { CFrame = arg4 })
			mellstroyCoinFarmState.CurrentTween = tween
			local flag5 = false
			local v34 = nil

			local connection = tween.Completed:Connect(function(playbackState)
				v34 = playbackState
				flag5 = true
			end)

			tween:Play()
			local flag6

			while true do
				local flag7 = not flag5 and mellstroyCoinFarmState.Enabled and mellstroyCoinFarmState.Generation == arg6
				flag6 = false

				if flag7 then
					if mellstroyCoinFarmState.CurrentMap ~= arg or not arg2.Parent or arg2.Parent ~= localPlayer.Character then
						tween:Cancel()
						break
					elseif not fn45(arg3) then
						flag6 = (arg2.Position - arg4.Position).Magnitude <= 8
						tween:Cancel()
						break
					else
						RunService.Heartbeat:Wait()
						continue
					end
				end

				break
			end

			connection:Disconnect()

			if mellstroyCoinFarmState.CurrentTween == tween then
				mellstroyCoinFarmState.CurrentTween = nil
			end

			if (flag6 or v34 == Enum.PlaybackState.Completed) and mellstroyCoinFarmState.Enabled and mellstroyCoinFarmState.Generation == arg6 then
				task.wait(0.12)

				if not fn45(arg3) then
					mellstroyCoinFarmState.IgnoredCoins[arg3] = true
					mellstroyCoinFarmState.FallbackCount = mellstroyCoinFarmState.FallbackCount + 1

					if not mellstroyCoinFarmState.HasGuiCount then
						mellstroyCoinFarmState.DisplayCount = mellstroyCoinFarmState.FallbackCount
					end
				end

				task.wait(mellstroyCoinFarmState.TweenDelay)
			end
		end

		local function fn52(arg)
			task.spawn(function()
				local ok2, result = pcall(function()
					return MarketplaceService:UserOwnsGamePassAsync(localPlayer.UserId, 429957)
				end)

				if mellstroyCoinFarmState.Enabled and mellstroyCoinFarmState.Generation == arg and ok2 then
					mellstroyCoinFarmState.Elite = result == true
					mellstroyCoinFarmState.BagLimit = mellstroyCoinFarmState.Elite and 50 or 40
				end
			end)

			while mellstroyCoinFarmState.Enabled and mellstroyCoinFarmState.Generation == arg do
				local v34 = fn43()

				if v34 ~= mellstroyCoinFarmState.CurrentMap then
					if v34 then
						fn48(v34)
					else
						fn36()
						mellstroyCoinFarmState.CurrentMap = nil
						fn40()
					end
				end

				if not v34 and not mellstroyCoinFarmState.WaitingLobby then
					fn40()
				end

				if v34 and not mellstroyCoinFarmState.FinishedRound and not fn50() then
					local character = localPlayer.Character
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					character = character and character:FindFirstChild("HumanoidRootPart")

					if humanoid and humanoid.Health > 0 and character and character:IsA("BasePart") then
						if mellstroyCoinFarmState.RoundRoot ~= character then
							fn36()
							mellstroyCoinFarmState.RoundRoot = character
							mellstroyCoinFarmState.NeedsFirstCoinTeleport = true
						end

						local v35, v36, v37 = fn46(v34, character, mellstroyCoinFarmState.NeedsFirstCoinTeleport)

						if v35 and v36 then
							if mellstroyCoinFarmState.NeedsFirstCoinTeleport then
								mellstroyCoinFarmState.NeedsFirstCoinTeleport = false
								character.Anchored = false
								character.AssemblyLinearVelocity = Vector3.zero
								character.AssemblyAngularVelocity = Vector3.zero
								character.CFrame = v36
								task.wait(0.12)

								if not fn45(v35) then
									mellstroyCoinFarmState.IgnoredCoins[v35] = true
									mellstroyCoinFarmState.FallbackCount = mellstroyCoinFarmState.FallbackCount + 1
									mellstroyCoinFarmState.DisplayCount = math.max(mellstroyCoinFarmState.DisplayCount, mellstroyCoinFarmState.FallbackCount)
								end

								task.wait(mellstroyCoinFarmState.TweenDelay)
							else
								fn51(v34, character, v35, v36, v37, arg)
							end
						else
							task.wait(0.02)
						end
					else
						task.wait(0.15)
					end
				else
					task.wait(0.15)
				end
			end
		end

		local function fn53(arg)
			local enabled = arg == true
			if mellstroyCoinFarmState.Enabled == enabled then
				return
			end
			mellstroyCoinFarmState.Enabled = enabled
			mellstroyCoinFarmState.Generation = mellstroyCoinFarmState.Generation + 1
			fn36()

			if enabled then
				mellstroyCoinFarmState.CurrentMap = nil
				mellstroyCoinFarmState.FinishedRound = false
				mellstroyCoinFarmState.FallbackCount = 0
				mellstroyCoinFarmState.DisplayCount = 0
				mellstroyCoinFarmState.HasGuiCount = false
				mellstroyCoinFarmState.WaitingLobby = false
				mellstroyCoinFarmState.ResetRequested = false
				mellstroyCoinFarmState.NeedsFirstCoinTeleport = false
				mellstroyCoinFarmState.RoundRoot = nil
				fn37(false)
				fn42()
				task.spawn(fn52, mellstroyCoinFarmState.Generation)
			else
				mellstroyCoinFarmState.CurrentMap = nil
				mellstroyCoinFarmState.FinishedRound = false
				mellstroyCoinFarmState.WaitingLobby = false
				mellstroyCoinFarmState.ResetRequested = false
				mellstroyCoinFarmState.NeedsFirstCoinTeleport = false
				mellstroyCoinFarmState.RoundRoot = nil
				fn37(false)
				fn39()
				fn42()
			end
		end

		tbl:CreateConnection(RunService.Heartbeat, function()
			fn41()
			fn42()
			tbl15:Step(textLabel.Text, mellstroyCoinFarmState.Enabled)
		end)

		v14:CreateToggle({ Name = "Ativar", State = false, Bindable = true, BindMode = "Toggle", Callback = fn53 })
		v14:CreateToggle({ Name = "5 FPS", State = false, Callback = fn34 })

		v14:CreateToggle({
			Name = "Economia de memória",
			State = false,
			Bindable = true,
			BindMode = "Toggle",
			Callback = function(arg)
				tbl15:SetEnabled(arg)
				fn42()
			end,
		})

		v14.Settings:CreateSlider({
			Name = "Velocidade de movimento",
			State = 48,
			Min = 10,
			Max = 100,
			Decimals = 1,
			Suffix = "st/s",
			Callback = function(tweenSpeed)
				mellstroyCoinFarmState.TweenSpeed = tweenSpeed
			end,
		})

		v14.Settings:CreateSlider({
			Name = "Atraso entre moedas",
			State = 0.5,
			Min = 0,
			Max = 2,
			Decimals = 0.05,
			Suffix = "s",
			Callback = function(tweenDelay)
				mellstroyCoinFarmState.TweenDelay = tweenDelay
			end,
		})

		local mellstroyAutofarmController = {
			Start = function(arg, arg2)
				tbl15:SetEnabled(true)

				if arg2 then
					tbl15:EnableOneClick(textLabel)
				end

				fn34(true)
				fn53(true)
				fn42()
			end,
			Stop = function()
				fn53(false)
				tbl15:SetEnabled(false)
				fn34(false)
				fn42()
			end,
			IsRunning = function()
				return mellstroyCoinFarmState.Enabled, tbl15.Enabled, flag4
			end,
		}

		getgenv().__MellstroyAutofarmController = mellstroyAutofarmController

		if getgenv().__MellstroyOneClickRequested then
			getgenv().__MellstroyOneClickRequested = nil

			task.defer(function()
				mellstroyAutofarmController:Start(true)
			end)
		end

		v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
			fn53(false)
			fn34(false)
			tbl15:SetEnabled(false)

			if getgenv().__MellstroyAutofarmController == mellstroyAutofarmController then
				getgenv().__MellstroyAutofarmController = nil
			end

			textLabel.Visible = false
		end
	end

	fn33()
	local tbl15 = {}

	local function fn34()
		local character = Players.LocalPlayer.Character
		if not character then
			return nil
		end

		if character:FindFirstChild("Gun") then
			return "Revolver"
		end

		if character:FindFirstChild("Knife") then
			return "Knife"
		end
		return nil
	end

	local function fn35()
		mellstroySilentAimState.EquippedWeapon = fn34()
	end

	local function fn36(arg)
		for _, v32 in ipairs(tbl15) do
			v32:Disconnect()
		end

		table.clear(tbl15)

		if arg then
			tbl15[1] = tbl:CreateConnection(arg.ChildAdded, function(arg2)
				if arg2:IsA("Tool") then
					task.defer(fn35)
				end
			end)

			tbl15[2] = tbl:CreateConnection(arg.ChildRemoved, function(arg2)
				if arg2:IsA("Tool") then
					task.defer(fn35)
				end
			end)
		end

		task.defer(fn35)
	end

	tbl:CreateConnection(Players.LocalPlayer.CharacterAdded, fn36)
	fn36(Players.LocalPlayer.Character)
	local vector = Vector3.new(30000000, 30000000, 30000000)
	local vector2 = Vector3.new(90000000, 90000000, 90000000)

	local tbl16 = {
		Vector3.new(0.5, 0, 0),
		Vector3.new(-0.5, 0, 0),
		Vector3.new(0, 0, 0.5),
		Vector3.new(0, 0, -0.5),
		Vector3.new(0, 0.5, 0),
		Vector3.new(0, -0.5, 0),
	}

	local flag4 = false
	local flag5 = false
	local n3 = 0
	local flag6 = false
	local v32 = nil
	local n4 = 0.066666666666666666
	local n5 = 18
	local n6 = 32
	local n7 = 512
	local n8 = 0.1
	local n9 = 0.2
	local n10 = 3
	local n11 = 35
	local n12 = 50
	local n13 = 40
	local n14 = 80
	local n15 = 100

	local function fn37(arg)
		if not arg then
			return nil
		end
		return arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart
	end

	local function fn38(arg)
		local v33 = fn37(arg)
		if not v33 then
			return nil
		end
		local now = os.clock()

		return {
			Character = arg,
			Root = v33,
			OriginPosition = v33.Position,
			LastPosition = v33.Position,
			LastSampleTime = now,
			StartTime = now,
			BaselineAssemblySpeed = v33.AssemblyLinearVelocity.Magnitude,
			CandidateStartTime = nil,
			CandidateSamples = 0,
			CandidateReason = nil,
		}
	end

	local function fn39(arg, arg2, arg3)
		if not arg2 or not arg2.Parent then
			return true, "target character removed"
		end

		if not arg3 or not arg3.Parent or arg3 ~= arg.Root then
			return true, "target root changed"
		end
		local humanoid = arg2:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health <= 0 then
			return true, "target died"
		end
		local now = os.clock()
		local position = arg3.Position
		local n16 = (position - arg.LastPosition).Magnitude / math.max(now - arg.LastSampleTime, 0.0041666666666666666)
		local magnitude = arg3.AssemblyLinearVelocity.Magnitude
		local magnitude2 = (position - arg.OriginPosition).Magnitude
		arg.LastPosition = position
		arg.LastSampleTime = now
		if now - arg.StartTime < n8 then
			return false
		end
		local candidateReason

		if math.max(120, arg.BaselineAssemblySpeed + n14) <= magnitude then
			candidateReason = "target velocity"
		elseif n16 >= math.max(140, arg.BaselineAssemblySpeed + n15) then
			candidateReason = "target displacement speed"
		else
			local flag7 = magnitude2 >= n12 and n16 >= math.max(50, arg.BaselineAssemblySpeed + n13)
			candidateReason = nil

			if flag7 then
				candidateReason = "target displacement"
			end
		end

		if not arg.CandidateStartTime then
			if candidateReason then
				arg.CandidateStartTime = now
				arg.CandidateSamples = 1
				arg.CandidateReason = candidateReason
			end

			return false
		end

		if not candidateReason and magnitude2 < n11 then
			arg.CandidateStartTime = nil
			arg.CandidateSamples = 0
			arg.CandidateReason = nil
			return false
		end

		arg.CandidateSamples = arg.CandidateSamples + 1
		if now - arg.CandidateStartTime >= n9 and arg.CandidateSamples >= n10 then
			return true, arg.CandidateReason
		end
		return false
	end

	local function fn40(arg)
		local ok, result = pcall(function()
			return arg:GetNetworkPing()
		end)

		ok = ok and type(result) == "number" and result == result
		local n16 = 0.075

		if ok then
			n16 = math.max(result * 2, 0)
		end

		return n16 * 5
	end

	local function fn41(arg)
		return { CFrame = arg, Velocity = nil, SampleTime = os.clock() }
	end

	local function fn42(arg, cFrame, arg2)
		local now = os.clock()
		local n16 = math.max(now - arg.SampleTime, 0.0041666666666666666)
		local n17 = cFrame.Position - arg.CFrame.Position
		local velocity = n17 / n16

		if n17.Magnitude > n6 or velocity.Magnitude > n7 then
			arg.Velocity = Vector3.zero
		elseif arg.Velocity then
			arg.Velocity = arg.Velocity:Lerp(velocity, 1 - math.exp(-n5 * n16))
		else
			arg.Velocity = velocity
		end

		arg.CFrame = cFrame
		arg.SampleTime = now
		local rotation = cFrame.Rotation
		return CFrame.new(cFrame.Position + arg.Velocity * arg2) * rotation
	end

	local function fn43(arg, arg2)
		local now = os.clock()

		return {
			Predictor = fn41(arg.CFrame),
			MaximumLead = fn40(arg2),
			NextLeadUpdate = now + 0.25,
			UseMaximum = false,
			NextEndpointUpdate = now + n4,
		}
	end

	local function fn44()
		local Players2 = game:GetService("Players")
		local character = Players2.LocalPlayer and Players2.LocalPlayer.Character
		local v33 = fn37(character)
		if not v33 then
			return nil
		end

		return {
			Root = v33,
			Humanoid = character:FindFirstChildOfClass("Humanoid"),
			CFrame = v33.CFrame,
			LinearVelocity = v33.AssemblyLinearVelocity,
			AngularVelocity = v33.AssemblyAngularVelocity,
		}
	end

	local function fn45(arg, arg2)
		if not arg or not arg.Root.Parent then
			return
		end
		local root = arg.Root

		if arg2 ~= false and arg.Humanoid and arg.Humanoid.Parent then
			arg.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end

		root.CFrame = arg.CFrame
		root.AssemblyLinearVelocity = arg.LinearVelocity
		root.Velocity = arg.LinearVelocity
		root.AssemblyAngularVelocity = arg.AngularVelocity
		root.RotVelocity = arg.AngularVelocity
	end

	local function fn46(arg, arg2, arg3, arg4, arg5)
		local v33 = arg5 or n3
		if v33 ~= n3 then
			return false, "The fling was cancelled"
		end

		if flag4 then
			return false, "A fling is already running"
		end
		local Players2 = game:GetService("Players")
		local RunService2 = game:GetService("RunService")
		local character = Players2.LocalPlayer and Players2.LocalPlayer.Character
		local v34 = fn37(character)
		local v35 = fn37(arg)
		if not v34 or not v35 or arg == character then
			return false, "The selected player has no valid target character"
		end
		arg4 = arg4 or fn44()
		if not arg4 or arg4.Root ~= v34 then
			return false, "The local character changed during fling"
		end
		local v36 = fn38(arg)
		if not v36 then
			return false, "Unable to initialize the target fling detector"
		end
		arg3 = arg3 or fn43(v35, Players2.LocalPlayer)
		if not arg3 then
			return false, "Unable to initialize target prediction"
		end
		local n16 = os.clock() + math.min(arg2 or 1, 3)
		local flag7 = false
		local str = nil
		local n17 = 0
		local flag8 = false
		local cFrame = nil
		local assemblyLinearVelocity = nil
		local assemblyAngularVelocity = nil
		local humanoid = arg4.Humanoid
		local n18 = 1
		local vector3 = nil
		local tbl17 = {}
		local tbl18 = {}
		local tbl19 = {}

		for _, descendant in ipairs(character:GetDescendants()) do
			if descendant:IsA("BasePart") then
				tbl17[#tbl17 + 1] = descendant
			end
		end

		local function fn47()
			cFrame = v34.CFrame
			assemblyLinearVelocity = v34.AssemblyLinearVelocity
			assemblyAngularVelocity = v34.AssemblyAngularVelocity
			arg4.CFrame = cFrame
			arg4.LinearVelocity = assemblyLinearVelocity
			arg4.AngularVelocity = assemblyAngularVelocity

			for i, v37 in ipairs(tbl17) do
				tbl18[i] = v37.AssemblyLinearVelocity
				tbl19[i] = v37.AssemblyAngularVelocity
			end
		end

		local function fn48()
			if not v34.Parent or not cFrame then
				return
			end
			v34.CFrame = cFrame
			v34.AssemblyLinearVelocity = assemblyLinearVelocity
			v34.Velocity = assemblyLinearVelocity
			v34.AssemblyAngularVelocity = assemblyAngularVelocity
			v34.RotVelocity = assemblyAngularVelocity

			for i, v37 in ipairs(tbl17) do
				if v37.Parent then
					v37.AssemblyLinearVelocity = tbl18[i]
					v37.AssemblyAngularVelocity = tbl19[i]
				end
			end
		end

		local function fn49()
			return cFrame and ((v34.Position - cFrame.Position).Magnitude > 16 or v34.AssemblyLinearVelocity.Magnitude > 512 or v34.AssemblyAngularVelocity.Magnitude > 512)
		end

		local function fn50()
			if not flag8 then
				return
			end
			flag8 = false
			fn48()
		end

		fn47()
		RunService2:UnbindFromRenderStep("MellstroyhookFlingRenderRestore")
		RunService2:BindToRenderStep("MellstroyhookFlingRenderRestore", Enum.RenderPriority.Camera.Value - 1, fn50)
		local v37 = sethiddenproperty
		local flag9 = false
		local flag10 = type(getfflag) == "function" and type(setfflag) == "function"
		local result = nil

		if flag10 then
			local ok
			ok, result = pcall(getfflag, "S2PhysicsSenderRate")
			local v38 = nil

			if ok then
				pcall(setfflag, "S2PhysicsSenderRate", "60")
			else
				result = v38
			end
		end

		local function fn51()
			if type(v37) == "function" and v34.Parent then
				flag9 = not flag9
				pcall(v37, v34, "NetworkIsSleeping", flag9)
			end
		end

		local function fn52()
			if not humanoid or not humanoid.Parent then
				return
			end
			local moveDirection = humanoid.MoveDirection

			if moveDirection.Magnitude < 0.05 or vector3 and (moveDirection - vector3).Magnitude < 0.05 then
				n18 = -n18
				vector3 = Vector3.new(n18, 0, 0)
				humanoid:Move(vector3, false)
			else
				vector3 = nil
			end
		end

		fn52()
		flag4 = true

		local ok, result2 = pcall(function()
			while true do
				if os.clock() < n16 and v33 == n3 then
					RunService2.Heartbeat:Wait()

					if v33 == n3 then
						fn50()

						if vector3 then
							fn48()
							vector3 = nil
						end

						if fn49() then
							fn48()
						end

						if not v34.Parent then
							error("The local character changed during fling")
						end

						if not arg.Parent then
							flag7 = true
							str = "target character removed"
							break
						else
							v35 = fn37(arg)

							if not v35 or not v35.Parent then
								flag7 = true
								str = "target root changed"
								break
							else
								local v38, v39 = fn39(v36, arg, v35)
								flag7 = v38
								str = v39

								if not flag7 then
									local now = os.clock()

									if arg3.NextLeadUpdate <= now then
										arg3.MaximumLead = fn40(Players2.LocalPlayer)
										arg3.NextLeadUpdate = now + 0.25
									end

									if arg3.NextEndpointUpdate <= now then
										local n19 = math.floor((now - arg3.NextEndpointUpdate) / n4) + 1

										if n19 % 2 == 1 then
											arg3.UseMaximum = not arg3.UseMaximum
										end

										arg3.NextEndpointUpdate = arg3.NextEndpointUpdate + n19 * n4
									end

									local v40 = fn42(arg3.Predictor, v35.CFrame, arg3.UseMaximum and arg3.MaximumLead or 0)
									n17 += 1
									local cFrame2 = v40 * CFrame.new(tbl16[n17 % #tbl16 + 1])
									fn47()
									flag8 = true
									fn51()
									v34.CFrame = cFrame2
									v34.AssemblyLinearVelocity = vector
									v34.Velocity = vector
									v34.AssemblyAngularVelocity = vector2
									v34.RotVelocity = vector2
									RunService2.RenderStepped:Wait()
									fn50()
									fn52()
									continue
								end
							end
						end
					end
				end

				break
			end
		end)

		RunService2:UnbindFromRenderStep("MellstroyhookFlingRenderRestore")
		fn50()

		if v33 == n3 then
			local n19 = os.clock() + 1

			while true do
				RunService2.Heartbeat:Wait()

				if v33 ~= n3 then
					break
				else
					if vector3 then
						fn48()
						vector3 = nil
					end

					if fn49() then
						fn48()
					else
						fn47()
					end

					fn51()
					RunService2.RenderStepped:Wait()
					fn48()
					fn52()
					if not (os.clock() >= n19 or not v34.Parent or v33 ~= n3) then
						continue
					end
					break
				end
			end
		end

		if vector3 and humanoid and humanoid.Parent then
			humanoid:Move(Vector3.zero, false)
			vector3 = nil
		end

		fn48()

		if type(v37) == "function" and v34.Parent then
			pcall(v37, v34, "NetworkIsSleeping", false)
		end

		if result ~= nil and type(setfflag) == "function" then
			pcall(setfflag, "S2PhysicsSenderRate", result)
		end

		fn45(arg4, false)

		if ok and not flag7 and not (v33 ~= n3) then
			v35 = fn37(arg)
			flag7 = fn39
			str = v36
			flag7, str = flag7(str, arg, v35)
		end

		flag4 = false
		return ok, result2, flag7, str
	end

	local fn47 = nil
	local n16 = 0

	local function fn48(arg)
		n16 += 1
		local v33 = n16

		if not arg then
			tbl3.Avatar.Image = ""
			tbl3.Title.Text = "Nenhum jogador selecionado"
			tbl3.Title.TextColor3 = Color3.fromRGB(225, 225, 225)
			tbl3.Subtitle.Text = ""
			tbl3.Details.Text = "Selecione um jogador"
			return
		end

		local displayName = arg.DisplayName ~= "" and arg.DisplayName or arg.Name
		local n17 = math.max(0, math.floor(tonumber(arg.AccountAge) or 0))
		local n18 = os.time() - n17 * 86400
		tbl3.Title.Text = arg.Name .. (displayName ~= arg.Name and " (" .. displayName .. ")" or "")
		tbl3.Title.TextColor3 = fn9(arg) or Color3.fromRGB(225, 225, 225)
		tbl3.Subtitle.Text = "ID do usuário: " .. tostring(arg.UserId)
		tbl3.Details.Text = string.format("Account age: %d days\nCreated: %s", n17, os.date("%d %b %Y", n18))
		tbl3.Avatar.Image = ""

		task.spawn(function()
			local ok, image = pcall(function()
				return game:GetService("Players"):GetUserThumbnailAsync(arg.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end)

			if ok and v33 == n16 and arg.Parent then
				tbl3.Avatar.Image = image
			end
		end)
	end

	v27 = v23:CreatePlayerList({
		Height = 420,
		GetPlayerColor = fn9,
		Callback = function(arg)
			fn48(arg)

			if fn47 then
				fn47(arg)
			end
		end,
	})

	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local gameplay = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Gameplay")
	local playerDataChanged = gameplay and gameplay:FindFirstChild("PlayerDataChanged")
	local getCurrentPlayerData = gameplay and gameplay:FindFirstChild("GetCurrentPlayerData")

	if playerDataChanged and playerDataChanged:IsA("RemoteEvent") then
		tbl:CreateConnection(playerDataChanged.OnClientEvent, fn10)
	end

	if getCurrentPlayerData and getCurrentPlayerData:IsA("RemoteFunction") then
		task.spawn(function()
			local v33 = n

			local ok, result = pcall(function()
				return getCurrentPlayerData:InvokeServer()
			end)

			if ok and v33 == n then
				fn10(result)
			end
		end)
	end

	local tbl17 = nil
	local tbl18 = { Unloaded = false }

	local function fn49()
		local flag7 = false
		local n17 = 0
		local v33 = nil
		local n18 = 0
		local obj = setmetatable({}, { __mode = "k" })
		local gunDrop = nil

		local function fn50(arg)
			return arg == "GunDrop" or arg == "DroppedGun"
		end

		local function fn51(arg)
			local localPlayer = Players.LocalPlayer
			local character = localPlayer and localPlayer.Character
			localPlayer = localPlayer and localPlayer:FindFirstChildOfClass("Backpack")
			return character and character:FindFirstChild(arg) or localPlayer and localPlayer:FindFirstChild(arg)
		end

		local function fn52(arg)
			if arg and arg.Parent and fn50(arg.Name) then
				gunDrop = arg
			end

			local v34 = gunDrop
			if not v34 then
				return nil
			end

			if not v34.Parent or not v34:IsDescendantOf(workspace) then
				gunDrop = nil
				return nil
			end
			return v34, v34:IsA("BasePart") and v34 or v34:FindFirstChildWhichIsA("BasePart", true)
		end

		local function fn53()
			if not flag7 or type(firetouchinterest) ~= "function" then
				return nil
			end
			local localPlayer = Players.LocalPlayer
			if not localPlayer or localPlayer:GetAttribute("Alive") ~= true then
				return nil
			end
			local character = localPlayer and localPlayer.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local v34 = fn18(character)
			if not character or not humanoid or humanoid.Health <= 0 or not v34 then
				return nil
			end

			if fn51("Gun") or fn51("Knife") or fn14(fn8(localPlayer)) then
				return nil
			end
			return character, v34
		end

		local function fn54(arg)
			if v33 ~= nil or os.clock() < n18 then
				return
			end
			n18 = os.clock() + 0.2
			local v34, v35 = fn53()
			local v36, v37 = fn52(arg)
			if not v34 or not v35 or not v36 or not v37 or not v37:IsDescendantOf(workspace) then
				return
			end

			if not v37.CanTouch then
				return
			end
			local n19 = obj[v36] or 0
			if n19 >= 4 then
				return
			end
			obj[v36] = n19 + 1
			local v38 = n17
			v33 = v38

			task.spawn(function()
				local parent = flag7 and n17 == v38 and v35.Parent and v37.Parent
				local flag8 = false

				if parent then
					flag8 = pcall(firetouchinterest, v35, v37, 0)
				end

				if flag8 then
					RunService.Heartbeat:Wait()

					if v35.Parent and v37.Parent then
						pcall(firetouchinterest, v35, v37, 1)
					end
				end

				if v33 == v38 then
					v33 = nil
				end
			end)
		end

		tbl:CreateConnection(workspace.DescendantAdded, function(arg)
			if fn50(arg.Name) then
				gunDrop = arg

				if flag7 then
					task.defer(fn54, arg)
				end
			end
		end)

		tbl:CreateConnection(workspace.DescendantRemoving, function(arg)
			if arg == gunDrop or gunDrop and gunDrop:IsDescendantOf(arg) then
				obj[gunDrop] = nil
				gunDrop = nil
			end
		end)

		tbl:CreateConnection(Players.LocalPlayer.CharacterAdded, function()
			n17 += 1
			table.clear(obj)
			n18 = 0
		end)

		tbl:CreateConnection(Players.LocalPlayer:GetAttributeChangedSignal("Alive"), function()
			n17 += 1
			table.clear(obj)
			n18 = 0

			if flag7 and Players.LocalPlayer:GetAttribute("Alive") == true then
				task.defer(fn54, gunDrop)
			end
		end)

		tbl:CreateConnection(RunService.Heartbeat, function()
			if flag7 and gunDrop and not fn51("Gun") then
				fn54(gunDrop)
			end
		end)

		v20:CreateToggle({
			Name = "Pegar arma automaticamente",
			State = false,
			Callback = function(arg)
				n17 += 1
				flag7 = arg
				n18 = 0
				table.clear(obj)

				if arg then
					if not gunDrop or not gunDrop.Parent then
						gunDrop = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
					end

					task.defer(fn54, gunDrop)
				end
			end,
		})

		tbl17 = {
			RemoveJumpCooldown = false,
			RemoveSlowdowns = false,
			JumpPower = false,
			JumpPowerValue = 50,
			AntiTrip = false,
			AntiSit = false,
			AntiFling = false,
			Noclip = false,
			Speed = false,
			SpeedValue = 35,
			SpeedStyle = "Normal",
			SlipperyStopInAir = true,
			Flight = false,
			FlightSpeed = 35,
			AnimationBreaker = false,
			AnimationBreakerLag = 0,
			AnimationBreakerJitter = 0,
			AnimationPlayer = false,
			AnimationPreset = "Sleep",
			AnimationAssetId = "15609995579",
			Spinbot = false,
			SpinbotSpeed = 50,
			NoVoidKill = false,
			ShowChat = false,
			UnlockCameraDistance = false,
		}

		local function fn55()
			local obj2 = setmetatable({}, { __mode = "k" })
			local v34 = nil
			local cFrame = nil
			local n19 = 0
			local n20 = 0

			local function fn56()
				for k, v35 in pairs(obj2) do
					if k and k.Parent then
						pcall(function()
							k.CanCollide = v35.CanCollide
						end)
					end

					obj2[k] = nil
				end
			end

			local function fn57()
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= Players.LocalPlayer and player.Character then
						for _, descendant in ipairs(player.Character:GetDescendants()) do
							if descendant:IsA("BasePart") then
								if not obj2[descendant] then
									obj2[descendant] = { CanCollide = descendant.CanCollide }
								end

								if descendant.CanCollide then
									descendant.CanCollide = false
								end
							end
						end
					end
				end
			end

			local function fn58()
				v34 = nil
				cFrame = nil
				n19 = 0
			end

			tbl:CreateConnection(RunService.Heartbeat, function()
				if not tbl17.AntiFling then
					return
				end

				if flag4 or flag5 then
					fn56()
					return
				end
				local now = os.clock()

				if now - n20 >= 0.1 then
					n20 = now
					fn57()
				end

				if tbl4:IsEnabled() then
					return
				end
				local character = Players.LocalPlayer.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local v35 = fn18(character)
				if not humanoid or humanoid.Health <= 0 or not v35 then
					fn58()
					return
				end
				local magnitude = v35.AssemblyLinearVelocity.Magnitude
				local magnitude2 = v35.AssemblyAngularVelocity.Magnitude

				if magnitude > 225 or magnitude2 > 80 then
					v35.AssemblyLinearVelocity = Vector3.zero
					v35.Velocity = Vector3.zero
					v35.AssemblyAngularVelocity = Vector3.zero
					v35.RotVelocity = Vector3.zero

					if v34 == v35 and cFrame and now - n19 <= 2 then
						v35.CFrame = cFrame
					end

					humanoid.Sit = false
					humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
				elseif magnitude < 75 and magnitude2 < 20 then
					v34 = v35
					cFrame = v35.CFrame
					n19 = now
				end
			end)

			tbl:CreateConnection(Players.LocalPlayer.CharacterAdded, function()
				fn58()
			end)

			v20:CreateToggle({
				Name = "Anti-arremesso",
				State = false,
				Callback = function(antiFling)
					tbl17.AntiFling = antiFling
					fn58()

					if not antiFling then
						fn56()
					end
				end,
			})

			v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
				tbl17.AntiFling = false
				fn58()
				fn56()
			end
		end

		fn55()
		local flag8 = false
		local TextChatService = game:GetService("TextChatService")
		local TeleportService = game:GetService("TeleportService")
		local HttpService = game:GetService("HttpService")
		local flag9 = false
		local fallenPartsDestroyHeight = nil
		local chatWindowConfiguration = nil
		local chatInputBarConfiguration = nil
		local enabled = nil
		local enabled2 = nil
		local flag10 = false
		local enabled3 = nil
		local enabled4 = nil

		pcall(function()
			chatWindowConfiguration = TextChatService.ChatWindowConfiguration
			enabled = chatWindowConfiguration.Enabled
			chatInputBarConfiguration = TextChatService.ChatInputBarConfiguration
			enabled2 = chatInputBarConfiguration.Enabled
		end)

		local humanoid = nil
		local tbl19 = nil
		local tbl20 = {}
		local tbl21 = {}
		local obj2 = setmetatable({}, { __mode = "k" })
		local v34 = nil
		local autoRotate = nil
		local vector3 = Vector3.zero
		local v35 = nil
		local v36 = nil
		local n19 = 0
		local n20 = 0

		local function fn56(arg, arg2)
			local ok, result = pcall(arg.GetStateEnabled, arg, arg2)
			return ok and result or true
		end

		local function fn57(arg, arg2, arg3)
			local v37 = humanoid
			if not v37 or not v37.Parent then
				return
			end

			local ok, result = pcall(function()
				return v37[arg]
			end)

			if ok and result == arg2 then
				return
			end

			if arg3 ~= false and tbl19 and tbl19.OwnedProperties then
				tbl19.OwnedProperties[arg] = true
			end

			local tbl22 = { Humanoid = v37, Value = arg2 }
			local tbl23 = tbl21[arg]

			if not tbl23 then
				tbl23 = {}
				tbl21[arg] = tbl23
			end

			tbl23[#tbl23 + 1] = tbl22

			local function fn58()
				local v38 = tbl21[arg]
				if not v38 then
					return
				end
				local v39 = table.find(v38, tbl22)

				if v39 then
					table.remove(v38, v39)
				end

				if #v38 == 0 then
					tbl21[arg] = nil
				end
			end

			if not pcall(function()
				v37[arg] = arg2
			end) then
				fn58()
				return
			end

			task.delay(0.1, function()
				fn58()
			end)
		end

		local function fn58(arg, arg2, arg3)
			local v37 = humanoid
			local parent = humanoid

			if v37 then
				parent = v37.Parent
			end

			if parent then
				local v38 = fn56(v37, arg)
				if v38 == arg2 then
					return
				end

				if arg3 ~= false and tbl19 and tbl19.StateSnapshots[arg] == nil then
					tbl19.StateSnapshots[arg] = v38
				end

				pcall(v37.SetStateEnabled, v37, arg, arg2)
			end
		end

		local function restoreNoclip()
			for k, v37 in pairs(obj2) do
				if k.Parent then
					pcall(function()
						k.CanCollide = v37
					end)
				end

				obj2[k] = nil
			end
		end

		local function restoreSlippery()
			if v35 and v35.Parent and v36 then
				local assemblyLinearVelocity = v35.AssemblyLinearVelocity
				local vector4 = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
				local vector5 = Vector3.new(v36.X, 0, v36.Z)

				if (vector4 - vector5).Magnitude <= math.max(2, vector5.Magnitude * 0.05) then
					local humanoid2 = v35.Parent and v35.Parent:FindFirstChildOfClass("Humanoid")
					local vector6 = humanoid2 and humanoid2.MoveDirection * humanoid2.WalkSpeed or Vector3.zero

					pcall(function()
						v35.AssemblyLinearVelocity = Vector3.new(vector6.X, assemblyLinearVelocity.Y, vector6.Z)
					end)
				end
			end

			v35 = nil
			v36 = nil
			vector3 = Vector3.zero
		end

		local function fn59(arg)
			for _, descendant in ipairs(arg:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if obj2[descendant] == nil then
						obj2[descendant] = descendant.CanCollide
					end

					descendant.CanCollide = false
				end
			end
		end

		local function restoreSpinbot()
			if v34 and v34.Parent and autoRotate ~= nil then
				pcall(function()
					v34.AutoRotate = autoRotate
				end)
			end

			v34 = nil
			autoRotate = nil
		end

		tbl18.RestoreNoclip = restoreNoclip
		tbl18.RestoreSlippery = restoreSlippery
		tbl18.RestoreSpinbot = restoreSpinbot

		local function fn60()
			for _, v37 in ipairs(tbl20) do
				v37:Disconnect()
			end

			table.clear(tbl20)
			table.clear(tbl21)
		end

		local function fn61(arg)
			if not tbl19 or not tbl19.OwnedProperties[arg] then
				return
			end
			fn57(arg, tbl19[arg], false)
			tbl19.OwnedProperties[arg] = nil
		end

		local function fn62(arg)
			if not tbl19 then
				return
			end
			local v37 = tbl19.StateSnapshots[arg]
			if v37 == nil then
				return
			end
			fn58(arg, v37, false)
			tbl19.StateSnapshots[arg] = nil
		end

		local function fn63()
			if not tbl19 then
				return
			end
			fn61("JumpPower")
			fn61("JumpHeight")
			fn62(Enum.HumanoidStateType.Jumping)
		end

		local function fn64()
			local v37 = humanoid
			if not v37 or not v37.Parent or not tbl19 then
				return
			end

			if tbl17.RemoveSlowdowns and v37.WalkSpeed < 16 then
				fn57("WalkSpeed", 16)
			end

			if tbl17.RemoveJumpCooldown then
				fn58(Enum.HumanoidStateType.Jumping, true)

				if not tbl17.JumpPower and v37.UseJumpPower then
					if v37.JumpPower <= 0 then
						fn57("JumpPower", math.max(tbl19.JumpPower, 50))
					end
				elseif not tbl17.JumpPower and v37.JumpHeight <= 0 then
					fn57("JumpHeight", math.max(tbl19.JumpHeight, 7.2))
				end
			end

			if tbl17.JumpPower then
				if v37.UseJumpPower then
					fn57("JumpPower", tbl17.JumpPowerValue)
				else
					fn57("JumpHeight", tbl17.JumpPowerValue / 7)
				end
			end

			if tbl17.AntiTrip then
				fn58(Enum.HumanoidStateType.FallingDown, false)
				local fallingDown = Enum.HumanoidStateType.FallingDown

				if v37:GetState() == fallingDown then
					v37:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
			end

			if tbl17.AntiSit then
				fn58(Enum.HumanoidStateType.Seated, false)

				if v37.Sit then
					fn57("Sit", false, false)
					v37:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
			end
		end

		local function fn65()
			if humanoid and humanoid.Parent and tbl19 then
				fn61("WalkSpeed")
				fn63()
				fn62(Enum.HumanoidStateType.FallingDown)
				fn62(Enum.HumanoidStateType.Seated)
			end
		end

		local function fn66(arg)
			fn65()
			fn60()
			restoreNoclip()
			restoreSlippery()
			restoreSpinbot()
			humanoid = arg and arg:FindFirstChildOfClass("Humanoid")
			tbl19 = nil
			if not humanoid then
				return
			end
			local v37 = humanoid

			tbl19 = {
				WalkSpeed = v37.WalkSpeed,
				JumpPower = v37.JumpPower,
				JumpHeight = v37.JumpHeight,
				OwnedProperties = {},
				StateSnapshots = {},
			}

			local function fn67(arg2)
				tbl20[#tbl20 + 1] = tbl:CreateConnection(v37:GetPropertyChangedSignal(arg2), function()
					local v38 = v37[arg2]
					local v39 = tbl21[arg2]

					if v39 then
						local v40 = nil

						for i, v41 in ipairs(v39) do
							if v41.Humanoid == v37 and v41.Value == v38 then
								v40 = i
								break
							else
								v40 = nil
							end
						end

						if v40 then
							table.remove(v39, v40)
						end

						if #v39 == 0 then
							tbl21[arg2] = nil
						end

						if v40 then
							return
						end
					end

					if v37 ~= humanoid or not tbl19 then
						return
					end
					tbl19[arg2] = v38
					task.defer(fn64)
				end)
			end

			fn67("WalkSpeed")
			fn67("JumpPower")
			fn67("JumpHeight")
			fn64()
		end

		local v37 = nil
		local v38 = nil
		local n21 = 0

		local tbl22 = {
			Sleep = "rbxassetid://10714360343",
			Floss = "rbxassetid://10714340543",
			Hype = "rbxassetid://10714369624",
		}

		local function fn67()
			if v37 then
				pcall(v37.Stop, v37)
				v37 = nil
			end

			if v38 then
				v38:Destroy()
				v38 = nil
			end
		end

		local function fn68()
			n21 += 1
			fn67()
		end

		local function fn69()
			if tbl17.AnimationPreset ~= "Custom" then
				return tbl22[tbl17.AnimationPreset]
			end
			local v39 = string.gsub(tbl17.AnimationAssetId, "[^%d]", "")
			if #v39 < 7 then
				return nil
			end
			return "rbxassetid://" .. v39
		end

		local function fn70()
			if not tbl17.AnimationPlayer then
				fn68()
				return
			end
			local v39 = fn69()
			if not v39 then
				return
			end
			local character = Players.LocalPlayer.Character
			if not character then
				return
			end
			n21 += 1
			local v40 = n21
			fn67()

			task.spawn(function()
				local n22 = os.clock() + 5

				while not flag8 and v40 == n21 and character == Players.LocalPlayer.Character and not Players.LocalPlayer:HasAppearanceLoaded() and os.clock() < n22 do
					RunService.Heartbeat:Wait()
				end

				if flag8 or v40 ~= n21 or character ~= Players.LocalPlayer.Character then
					return
				end
				local humanoid2 = character:FindFirstChildOfClass("Humanoid")
				if not humanoid2 or humanoid2 ~= humanoid then
					return
				end
				local animator = humanoid2:FindFirstChildOfClass("Animator")

				if not animator then
					animator = Instance.new("Animator")
					animator.Parent = humanoid2
				end

				local animation = Instance.new("Animation")
				animation.AnimationId = v39
				local ok, result = pcall(animator.LoadAnimation, animator, animation)
				if not ok or not result then
					animation:Destroy()
					return
				end

				if flag8 or v40 ~= n21 then
					pcall(result.Stop, result)
					animation:Destroy()
					return
				end

				v38 = animation
				v37 = result
				result:Play()
			end)
		end

		local obj3 = setmetatable({}, { __mode = "k" })
		local obj4 = setmetatable({}, { __mode = "k" })
		local n22 = 0
		local n23 = 0
		local n24 = 0

		local function fn71()
			table.clear(obj3)
			table.clear(obj4)
			n22 = os.clock()
			n23 = n22
			n24 = n22
		end

		local function fn72()
			if not tbl17.AnimationBreaker or not humanoid then
				return
			end
			local now = os.clock()
			if now - n22 < 0.028 then
				return
			end
			n22 = now
			local playingAnimationTracks = humanoid:GetPlayingAnimationTracks()
			local animationBreakerLag = tbl17.AnimationBreakerLag

			if animationBreakerLag > 0 then
				local flag11 = true
				local flag12 = false

				if now - n23 > animationBreakerLag / 150 then
					n23 = now
					flag11 = false
					flag12 = true
				end

				for _, playingAnimationTrack in ipairs(playingAnimationTracks) do
					pcall(function()
						if flag11 then
							playingAnimationTrack.TimePosition = obj3[playingAnimationTrack] or playingAnimationTrack.TimePosition
						else
							obj3[playingAnimationTrack] = playingAnimationTrack.TimePosition + now - n24
						end
					end)
				end

				if flag12 then
					n24 = now
				end
			end

			local n25 = tbl17.AnimationBreakerJitter / 100

			if n25 > 0 then
				for _, playingAnimationTrack in ipairs(playingAnimationTracks) do
					pcall(function()
						local n26 = 0.5 + n25 * 3.75
						playingAnimationTrack.TimePosition = -playingAnimationTrack.TimePosition * (1 + n25 / 4 + math.random() * n26)
					end)
				end
			end

			for _, playingAnimationTrack in ipairs(playingAnimationTracks) do
				pcall(function()
					if playingAnimationTrack.Looped then
						obj4[playingAnimationTrack] = nil
						return
					end
					local v39 = obj4[playingAnimationTrack]

					if not v39 then
						obj4[playingAnimationTrack] = now
					elseif playingAnimationTrack.Length > 0 and now - v39 > playingAnimationTrack.Length then
						playingAnimationTrack:Stop()
						obj4[playingAnimationTrack] = nil
					end
				end)
			end
		end

		local function fn73(enabled5)
			pcall(function()
				if not flag10 then
					enabled3 = chatWindowConfiguration and chatWindowConfiguration.Enabled or nil
					enabled4 = chatInputBarConfiguration and chatInputBarConfiguration.Enabled or nil
					flag10 = true
				end

				if chatWindowConfiguration then
					chatWindowConfiguration.Enabled = enabled5
				end

				if chatInputBarConfiguration then
					chatInputBarConfiguration.Enabled = enabled5
				end
			end)
		end

		local function fn74()
			if not flag10 then
				return
			end

			pcall(function()
				if chatWindowConfiguration and enabled3 ~= nil then
					chatWindowConfiguration.Enabled = enabled3
				end

				if chatInputBarConfiguration and enabled4 ~= nil then
					chatInputBarConfiguration.Enabled = enabled4
				end
			end)

			flag10 = false
			enabled3 = nil
			enabled4 = nil
		end

		local function fn75(arg)
			if arg then
				if not flag9 then
					fallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
					flag9 = true
				end

				pcall(function()
					workspace.FallenPartsDestroyHeight = -9e9
				end)
			elseif flag9 then
				pcall(function()
					workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
				end)

				flag9 = false
				fallenPartsDestroyHeight = nil
			end
		end

		local function fn76()
			local currentCamera = workspace.CurrentCamera
			return flag4 or flag5 or flag6 or currentCamera and currentCamera.CameraType == Enum.CameraType.Scriptable
		end

		local function fn77(arg)
			fn64()

			if not flag4 and not flag5 then
				fn72()
			end

			local v39 = humanoid
			local parent = humanoid

			if v39 then
				parent = v39.Parent
			end

			local v40 = parent and fn18(parent)

			if not v39 or v39.Health <= 0 or not v40 or fn76() then
				restoreNoclip()
				restoreSpinbot()
				restoreSlippery()
				n19 = 0
				n20 = 0
				return
			end

			if tbl17.Noclip then
				fn59(parent)
			else
				restoreNoclip()
			end

			if tbl17.Flight then
				restoreSlippery()
				local currentCamera = workspace.CurrentCamera
				local moveDirection = v39.MoveDirection
				local n25 = UserInputService2:IsKeyDown(Enum.KeyCode.Space) and 1 or 0

				if n25 == 0 and currentCamera then
					local n26 = math.clamp(moveDirection.Magnitude, 0, 1)

					if UserInputService2:IsKeyDown(Enum.KeyCode.W) then
						n25 = currentCamera.CFrame.LookVector.Y * n26
					elseif UserInputService2:IsKeyDown(Enum.KeyCode.S) then
						n25 = -currentCamera.CFrame.LookVector.Y * n26
					end
				end

				v40.AssemblyLinearVelocity = Vector3.new(0, 1.1415926, 0)
				local flightSpeed = tbl17.FlightSpeed
				v40.CFrame = v40.CFrame + Vector3.new(moveDirection.X, n25, moveDirection.Z) * arg * flightSpeed * 50
			elseif tbl17.Speed then
				local vector4 = Vector3.new(v39.MoveDirection.X, 0, v39.MoveDirection.Z)
				local n25 = tbl17.SpeedValue * 16
				local speedStyle = tbl17.SpeedStyle

				if speedStyle == "Slippery" then
					if v35 ~= v40 then
						restoreSlippery()
						v35 = v40
						local assemblyLinearVelocity = v40.AssemblyLinearVelocity
						vector3 = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
					end

					local flag11 = not tbl17.SlipperyStopInAir or v39.FloorMaterial ~= Enum.Material.Air

					if vector4.Magnitude > 0 and flag11 then
						local exponential = Enum.EasingStyle.Exponential
						local out = Enum.EasingDirection.Out
						vector3 = vector3:Lerp(vector4 * arg * n25 * 150, 0.35 * TweenService:GetValue(math.clamp(arg, 0, 1), exponential, out)) * (1 + arg)
					elseif not flag11 then
						vector3 *= math.max(0, 1 - arg * 4)
					end

					local vector5 = Vector3.new(vector3.X, v40.AssemblyLinearVelocity.Y, vector3.Z)
					v40.AssemblyLinearVelocity = vector5
					v36 = vector5
				else
					restoreSlippery()
					v40.CFrame = v40.CFrame + vector4 * arg * n25

					if vector4.Magnitude > 0 and v39.FloorMaterial ~= Enum.Material.Air then
						if speedStyle == "Bhop" then
							v39:ChangeState(Enum.HumanoidStateType.Jumping)
						elseif speedStyle == "Minecraft" and os.clock() >= n20 then
							v39:ChangeState(Enum.HumanoidStateType.Jumping)
							local assemblyLinearVelocity = v40.AssemblyLinearVelocity
							local jumpPower = v39.UseJumpPower and v39.JumpPower or math.sqrt(math.max(0, 2 * workspace.Gravity * v39.JumpHeight))
							local z = assemblyLinearVelocity.Z
							v40.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, math.max(assemblyLinearVelocity.Y * 1.5, jumpPower), z)
							n19 = os.clock() + math.max(jumpPower / 500, 0.05)
							n20 = os.clock() + 0.2
						end
					end

					if speedStyle == "Minecraft" and n19 > 0 and os.clock() >= n19 then
						local assemblyLinearVelocity = v40.AssemblyLinearVelocity
						local z = assemblyLinearVelocity.Z
						v40.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, -math.abs(assemblyLinearVelocity.Y) * 1.1, z)
						n19 = 0
					end
				end
			else
				restoreSlippery()
				n19 = 0
				n20 = 0
			end

			if tbl17.Spinbot then
				if v34 ~= v39 then
					restoreSpinbot()
					v34 = v39
					autoRotate = v39.AutoRotate
				end

				v39.AutoRotate = false
				v40.CFrame = v40.CFrame * CFrame.Angles(0, tbl17.SpinbotSpeed / 3 * arg, 0)
			else
				restoreSpinbot()
			end
		end

		tbl:CreateConnection(Players.LocalPlayer.CharacterAdded, function(arg)
			task.defer(function()
				local humanoid2 = arg:WaitForChild("Humanoid", 5)

				if not flag8 and humanoid2 and arg == Players.LocalPlayer.Character then
					fn66(arg)
					fn70()
				end
			end)
		end)

		local character = Players.LocalPlayer.Character

		if character then
			task.defer(function()
				local humanoid2 = character:WaitForChild("Humanoid", 5)

				if not flag8 and humanoid2 and character == Players.LocalPlayer.Character then
					fn66(character)
					fn70()
				end
			end)
		else
			fn66(nil)
		end

		tbl:CreateConnection(RunService.Heartbeat, fn77)

		v19:CreateToggle({
			Name = "Remover espera do pulo",
			State = false,
			Callback = function(removeJumpCooldown)
				tbl17.RemoveJumpCooldown = removeJumpCooldown

				if not removeJumpCooldown then
					fn63()
				end

				fn64()
			end,
		})

		v19:CreateToggle({
			Name = "Remover lentidão",
			State = false,
			Callback = function(removeSlowdowns)
				tbl17.RemoveSlowdowns = removeSlowdowns

				if not removeSlowdowns then
					fn61("WalkSpeed")
				end

				fn64()
			end,
		})

		v19:CreateToggle({
			Name = "Força do pulo",
			State = false,
			Callback = function(jumpPower)
				tbl17.JumpPower = jumpPower

				if not jumpPower then
					fn63()
				end

				fn64()
			end,
		})

		v19:CreateSlider({
			Name = "Força",
			State = 50,
			Min = 0,
			Max = 1000,
			Decimals = 1,
			Callback = function(jumpPowerValue)
				tbl17.JumpPowerValue = jumpPowerValue
				fn64()
			end,
		})

		v19:CreateToggle({
			Name = "Anti-tropeço",
			State = false,
			Callback = function(antiTrip)
				tbl17.AntiTrip = antiTrip

				if not antiTrip then
					fn62(Enum.HumanoidStateType.FallingDown)
				end

				fn64()
			end,
		})

		v19:CreateToggle({
			Name = "Impedir sentar",
			State = false,
			Callback = function(antiSit)
				tbl17.AntiSit = antiSit

				if not antiSit then
					fn62(Enum.HumanoidStateType.Seated)
				end

				fn64()
			end,
		})

		v19:CreateToggle({
			Name = "Atravessar objetos",
			State = false,
			Callback = function(noclip)
				tbl17.Noclip = noclip

				if not noclip then
					restoreNoclip()
				end
			end,
		})

		v19:CreateToggle({
			Name = "Velocidade",
			State = false,
			Bindable = true,
			Callback = function(speed)
				tbl17.Speed = speed

				if not speed then
					restoreSlippery()
					n19 = 0
					n20 = 0
				end
			end,
		})

		v19:CreateSlider({
			Name = "Valor da velocidade",
			State = 35,
			Min = 0,
			Max = 100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(speedValue)
				tbl17.SpeedValue = speedValue
			end,
		})

		local tbl23 = { "Minecraft", "Slippery", "Normal", "Bhop" }

		v19:CreateDropdown({
			Name = "Estilo de velocidade",
			Options = tbl23,
			State = 3,
			Callback = function(arg)
				restoreSlippery()
				tbl17.SpeedStyle = tbl23[arg] or "Normal"
				n19 = 0
				n20 = 0
			end,
		})

		v19:CreateToggle({
			Name = "Parar no ar",
			State = true,
			Callback = function(slipperyStopInAir)
				tbl17.SlipperyStopInAir = slipperyStopInAir
			end,
		})

		v19:CreateToggle({
			Name = "Voo",
			State = false,
			Bindable = true,
			Callback = function(flight)
				tbl17.Flight = flight

				if flight then
					restoreSlippery()
				end
			end,
		})

		v19:CreateSlider({
			Name = "Velocidade de voo",
			State = 35,
			Min = 1,
			Max = 100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(flightSpeed)
				tbl17.FlightSpeed = flightSpeed
			end,
		})

		local v39 = nil
		local huge = math.huge

		local tbl24 = {
			Min = { "DFIntVoiceChatRollOffMinDistance", "FIntVoiceChatRollOffMinDistance" },
			Max = { "DFIntVoiceChatRollOffMaxDistance", "FIntVoiceChatRollOffMaxDistance" },
		}

		local function fn78(arg, arg2)
			local v40 = setfflag
			local v41 = getfflag
			if type(v40) ~= "function" then
				arg.LegacyRangeApplied = false
				return false
			end
			arg.LegacyFlagOriginals = arg.LegacyFlagOriginals or {}
			local legacyRange = arg2 == math.huge and 100000

			if not legacyRange then
				legacyRange = math.clamp(math.floor((tonumber(arg2) or 500) + 0.5), 80, 99999)
			end

			local n25 = math.max(1, legacyRange - 1)
			local legacyRangeApplied = false

			for k, v42 in pairs(tbl24) do
				local flag11 = k == "Min" and n25 or legacyRange

				for _, v43 in ipairs(v42) do
					if arg.LegacyFlagOriginals[v43] == nil and type(v41) == "function" then
						local ok, result = pcall(v41, v43)

						if ok then
							arg.LegacyFlagOriginals[v43] = tostring(result)
						end
					end

					if pcall(v40, v43, tostring(flag11)) then
						legacyRangeApplied = true
					end
				end
			end

			arg.LegacyRangeApplied = legacyRangeApplied
			arg.LegacyRange = legacyRange
			return legacyRangeApplied
		end

		local function fn79(arg)
			local v40 = setfflag
			if type(v40) ~= "function" or type(arg.LegacyFlagOriginals) ~= "table" then
				return
			end

			for k, legacyFlagOriginal in pairs(arg.LegacyFlagOriginals) do
				pcall(v40, k, legacyFlagOriginal)
			end

			table.clear(arg.LegacyFlagOriginals)
			arg.LegacyRangeApplied = false
		end

		local function fn80()
			if v39 and v39.Running then
				return v39
			end
			local genv = getgenv()
			local mellstroyMicUpVoice = genv.__MellstroyMicUpVoice

			if type(mellstroyMicUpVoice) == "table" and type(mellstroyMicUpVoice.Stop) == "function" then
				pcall(function()
					mellstroyMicUpVoice:Stop()
				end)
			end

			local Players2 = game:GetService("Players")
			local RunService2 = game:GetService("RunService")
			local SoundService = game:GetService("SoundService")
			local VoiceChatInternal = nil

			pcall(function()
				VoiceChatInternal = game:GetService("VoiceChatInternal")
			end)

			local RobloxReplicatedStorage = nil

			pcall(function()
				RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
			end)

			local localPlayer = Players2.LocalPlayer

			local mellstroyMicUpVoice2 = {
				Running = true,
				Connections = {},
				Entries = {},
				Inputs = {},
				Analyzers = {},
				LegacyParticipants = {},
				EmitterCurves = {},
				NextInputRefresh = 0,
				VoiceRadius = huge,
				MaxVisible = 10,
				SpeakingThreshold = 0.0015,
				PeakThreshold = 0.004,
				SignalHoldTime = 1.25,
				VoiceEndGrace = 1.1,
				FadeTime = 2,
			}

			pcall(function()
				mellstroyMicUpVoice2.OriginalSoundListener = table.pack(SoundService:GetListener())
			end)

			v39 = mellstroyMicUpVoice2
			genv.__MellstroyMicUpVoice = mellstroyMicUpVoice2
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "MellstroyGModVoice"
			screenGui.DisplayOrder = 1000000
			screenGui.IgnoreGuiInset = true
			screenGui.ResetOnSpawn = false
			screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			screenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
			mellstroyMicUpVoice2.ScreenGui = screenGui
			local frame = Instance.new("Frame")
			frame.Name = "Alto-falantes"
			frame.AnchorPoint = Vector2.new(1, 0)
			frame.BackgroundTransparency = 1
			frame.Position = UDim2.new(1, -50, 0.13, 0)
			frame.Size = UDim2.new(0, 144, 0.74, 0)
			frame.Parent = screenGui
			local uiListLayout = Instance.new("UIListLayout")
			uiListLayout.FillDirection = Enum.FillDirection.Vertical
			uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
			uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
			uiListLayout.Padding = UDim.new(0, 5)
			uiListLayout.Parent = frame

			local function fn81(arg)
				local flag11 = arg == math.huge

				if not flag11 then
					flag11 = (tonumber(arg) or 0) >= 1000
				end

				if flag11 then
					return { [0] = 1, [25] = 1, [1000] = 1, [99999] = 1, [100000] = 0 }
				end
				local n25 = math.clamp(tonumber(arg) or 500, 80, 999)

				return {
					[0] = 1,
					[25] = 1,
					[80] = 0.95,
					[n25 * 0.35] = 0.8,
					[n25 * 0.65] = 0.52,
					[n25 * 0.85] = 0.26,
					[n25] = 0,
				}
			end

			local function fn82()
				if not mellstroyMicUpVoice2.LegacyListenerTarget then
					return
				end
				mellstroyMicUpVoice2.LegacyListenerTarget = nil
				local originalSoundListener = mellstroyMicUpVoice2.OriginalSoundListener

				pcall(function()
					if type(originalSoundListener) == "table" and originalSoundListener.n then
						SoundService:SetListener(table.unpack(originalSoundListener, 1, originalSoundListener.n))
					else
						SoundService:SetListener(Enum.ListenerType.Camera)
					end
				end)
			end

			local function fn83(arg)
				arg = arg and arg.Character
				local head

				if arg then
					head = arg:FindFirstChild("Head") or arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart
				else
					head = arg
				end

				if not head or not head:IsA("BasePart") then
					fn82()
					return
				end

				if mellstroyMicUpVoice2.LegacyListenerTarget == head then
					return
				end

				if pcall(function()
					SoundService:SetListener(Enum.ListenerType.ObjectPosition, head)
				end) then
					mellstroyMicUpVoice2.LegacyListenerTarget = head
				end
			end

			local function fn84(arg, arg2)
				local alpha = math.clamp(arg2, 0, 1)
				arg.Alpha = alpha
				arg.Frame.BackgroundTransparency = 0.06 + 0.94 * alpha
				arg.Avatar.ImageTransparency = alpha
				arg.Name.TextTransparency = alpha
				arg.Frame.Visible = alpha < 0.995
			end

			local function fn85(arg)
				local v40 = mellstroyMicUpVoice2.Entries[arg]
				if not v40 then
					return
				end
				mellstroyMicUpVoice2.Entries[arg] = nil

				if v40.Frame then
					v40.Frame:Destroy()
				end
			end

			local function fn86(arg)
				local v40 = mellstroyMicUpVoice2.Entries[arg]
				if v40 then
					return v40
				end
				local frame2 = Instance.new("Frame")
				frame2.Name = tostring(arg.UserId)
				frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				frame2.BackgroundTransparency = 1
				frame2.BorderSizePixel = 0
				frame2.ClipsDescendants = true
				frame2.Size = UDim2.fromOffset(144, 24)
				frame2.Visible = false
				frame2.Parent = frame
				local uiCorner = Instance.new("UICorner")
				uiCorner.CornerRadius = UDim.new(0, 2)
				uiCorner.Parent = frame2
				local imageLabel = Instance.new("ImageLabel")
				imageLabel.BackgroundColor3 = Color3.fromRGB(35, 38, 38)
				imageLabel.BorderSizePixel = 0
				imageLabel.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", arg.UserId)
				imageLabel.ImageTransparency = 1
				imageLabel.Position = UDim2.fromOffset(3, 3)
				imageLabel.Size = UDim2.fromOffset(18, 18)
				imageLabel.Parent = frame2
				local textLabel = Instance.new("TextLabel")
				textLabel.BackgroundTransparency = 1
				textLabel.FontFace = v.OverlayFontFace or Font.fromEnum(Enum.Font.Arial)
				textLabel.Text = arg.DisplayName
				textLabel.TextColor3 = Color3.fromRGB(238, 238, 238)
				textLabel.TextSize = 11
				textLabel.TextStrokeTransparency = 1
				textLabel.TextTransparency = 1
				textLabel.TextTruncate = Enum.TextTruncate.AtEnd
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				textLabel.Position = UDim2.fromOffset(27, 0)
				textLabel.Size = UDim2.fromOffset(111, 24)
				textLabel.Parent = frame2

				local tbl25 = {
					Player = arg,
					Frame = frame2,
					Avatar = imageLabel,
					Name = textLabel,
					Alpha = 1,
					LastSpoke = -math.huge,
					FadeStarted = nil,
					SmoothedLevel = 0,
				}

				mellstroyMicUpVoice2.Entries[arg] = tbl25
				return tbl25
			end

			local function fn87(arg)
				local ok, result = pcall(function()
					return arg.Player
				end)

				return ok and result or nil
			end

			local function fn88(descendant)
				if not descendant or not descendant:IsA("AudioDeviceInput") then
					return
				end
				local v40 = fn87(descendant)

				if v40 and v40:IsA("Player") then
					mellstroyMicUpVoice2.Inputs[v40] = descendant
				end
			end

			local function fn89(arg)
				local v40 = mellstroyMicUpVoice2.Inputs[arg]
				if v40 and v40.Parent and fn87(v40) == arg then
					return v40
				end
				mellstroyMicUpVoice2.Inputs[arg] = nil
				local audioDeviceInput = arg:FindFirstChildOfClass("AudioDeviceInput")
				if audioDeviceInput then
					fn88(audioDeviceInput)
					return audioDeviceInput
				end

				for _, descendant in ipairs(arg:GetDescendants()) do
					if descendant:IsA("AudioDeviceInput") and fn87(descendant) == arg then
						fn88(descendant)
						return descendant
					end
				end
			end

			local function fn90()
				for _, player in ipairs(Players2:GetPlayers()) do
					local audioDeviceInput = player:FindFirstChildOfClass("AudioDeviceInput")

					if audioDeviceInput then
						fn88(audioDeviceInput)
					end
				end

				if RobloxReplicatedStorage then
					for _, descendant in ipairs(RobloxReplicatedStorage:GetDescendants()) do
						fn88(descendant)
					end
				end
			end

			local function fn91(arg)
				local ok, result = pcall(function()
					return arg:GetConnectedWires("Output")
				end)

				if not ok or type(result) ~= "table" then
					return {}
				end
				local tbl25 = {}

				for _, v40 in ipairs(result) do
					local targetInstance = nil

					pcall(function()
						targetInstance = v40.TargetInstance
					end)

					if targetInstance then
						tbl25[#tbl25 + 1] = targetInstance
					end
				end

				return tbl25
			end

			local function fn92(arg, arg2)
				local tbl25 = { arg }
				local tbl26 = { [arg] = true }
				local n25 = 1

				while n25 <= #tbl25 and n25 <= 24 do
					local v40 = tbl25[n25]
					n25 += 1

					for _, v41 in ipairs(fn91(v40)) do
						if not tbl26[v41] then
							if v41:IsA(arg2) then
								return v41
							end
							tbl26[v41] = true
							tbl25[#tbl25 + 1] = v41
						end
					end
				end
			end

			local function fn93(arg)
				local v40 = mellstroyMicUpVoice2.Analyzers[arg]
				mellstroyMicUpVoice2.Analyzers[arg] = nil
				if not v40 or not v40.Owned then
					return
				end

				for _, v41 in ipairs({ v40.Wire, v40.Analyzer }) do
					if v41 and v41.Parent then
						pcall(v41.Destroy, v41)
					end
				end
			end

			local function fn94(arg, sourceInstance)
				local v40 = mellstroyMicUpVoice2.Analyzers[arg]
				if v40 and v40.Input == sourceInstance and v40.Analyzer and v40.Analyzer.Parent then
					return v40.Analyzer
				end
				fn93(arg)
				local audioAnalyzer = fn92(sourceInstance, "AudioAnalyzer")
				if audioAnalyzer then
					mellstroyMicUpVoice2.Analyzers[arg] = { Analyzer = audioAnalyzer, Input = sourceInstance, Owned = false }
					return audioAnalyzer
				end
				local audioAnalyzer2 = nil
				local wire = nil

				if not pcall(function()
					audioAnalyzer2 = Instance.new("AudioAnalyzer")
					audioAnalyzer2.Name = "MellstroyVoiceAnalyzer_" .. tostring(arg.UserId)
					audioAnalyzer2.Parent = screenGui
					wire = Instance.new("Wire")
					wire.Name = "MellstroyVoiceWire_" .. tostring(arg.UserId)
					wire.SourceInstance = sourceInstance
					wire.TargetInstance = audioAnalyzer2
					wire.Parent = screenGui
				end) or not audioAnalyzer2 or not wire then
					if wire then
						pcall(wire.Destroy, wire)
					end

					if audioAnalyzer2 then
						pcall(audioAnalyzer2.Destroy, audioAnalyzer2)
					end

					return nil
				end

				mellstroyMicUpVoice2.Analyzers[arg] = { Analyzer = audioAnalyzer2, Input = sourceInstance, Owned = true, Wire = wire }
				return audioAnalyzer2
			end

			local function fn95(arg, arg2)
				arg2 = arg2 and fn92(arg2, "AudioEmitter")
				if arg2 then
					return arg2
				end
				local character2 = arg.Character
				if not character2 then
					return
				end

				for _, descendant in ipairs(character2:GetDescendants()) do
					if descendant:IsA("AudioEmitter") then
						for _, child in ipairs(descendant:GetChildren()) do
							local sourceInstance = child:IsA("Wire") and child.SourceInstance
							if sourceInstance and sourceInstance:IsA("AudioDeviceInput") and sourceInstance.Player == arg then
								return descendant
							end
						end
					end
				end

				return character2:FindFirstChildWhichIsA("AudioEmitter", true)
			end

			local function fn96(arg)
				if not arg or mellstroyMicUpVoice2.EmitterCurves[arg] then
					return
				end

				local ok, result = pcall(function()
					return arg:GetDistanceAttenuation()
				end)

				if not ok then
					return
				end
				mellstroyMicUpVoice2.EmitterCurves[arg] = result

				pcall(function()
					arg:SetDistanceAttenuation(fn81(mellstroyMicUpVoice2.VoiceRadius))
				end)
			end

			local function fn97(arg, arg2)
				if type(arg2) == "table" then
					return tonumber(arg2.userId) or tonumber(arg)
				end
				return tonumber(arg2) or tonumber(arg)
			end

			local function fn98(arg)
				if type(arg) ~= "table" then
					return
				end

				for k, v40 in pairs(arg) do
					local v41 = fn97(k, v40)

					if v41 then
						mellstroyMicUpVoice2.LegacyParticipants[v41] = nil
					end
				end
			end

			local function fn99(arg)
				if type(arg) ~= "table" then
					return
				end
				local now = os.clock()

				for k, v40 in pairs(arg) do
					if type(v40) == "table" then
						local v41 = fn97(k, v40)

						if v41 then
							local tbl25 = mellstroyMicUpVoice2.LegacyParticipants[v41] or {
								Muted = false,
								SignalActive = false,
								Subscribed = true,
								LastSignalActive = -math.huge,
							}

							if v40.isMuted ~= nil or v40.isMutedLocally ~= nil then
								tbl25.Muted = v40.isMuted == true or v40.isMutedLocally == true
							end

							if v40.subscriptionCompleted ~= nil then
								tbl25.Subscribed = v40.subscriptionCompleted ~= false
							end

							if v40.isSignalActive ~= nil then
								tbl25.SignalActive = v40.isSignalActive == true

								if tbl25.SignalActive then
									tbl25.LastSignalActive = now
								end
							end

							tbl25.LastUpdate = now
							mellstroyMicUpVoice2.LegacyParticipants[v41] = tbl25
						end
					end
				end
			end

			local function fn100(...)
				local v40 = table.pack(...)

				if v40.n >= 3 then
					fn98(v40[1])
					fn99(v40[2])
					fn99(v40[3])
				else
					for i = 1, v40.n do
						fn99(v40[i])
					end
				end
			end

			mellstroyMicUpVoice2.SetRadius = function(arg, arg2)
				local num = tonumber(arg2)

				if arg2 == math.huge or num and num >= 1000 then
					arg.VoiceRadius = math.huge
				else
					arg.VoiceRadius = math.clamp(num or 500, 80, 999)
				end

				local v40 = fn81(arg.VoiceRadius)

				for k in pairs(arg.EmitterCurves) do
					if k and k.Parent then
						pcall(function()
							k:SetDistanceAttenuation(v40)
						end)
					end
				end

				fn78(arg, arg.VoiceRadius)
				return arg.VoiceRadius
			end

			local function fn101(deltaTime)
				if not mellstroyMicUpVoice2.Running then
					return
				end
				local now = os.clock()

				if mellstroyMicUpVoice2.NextInputRefresh <= now then
					mellstroyMicUpVoice2.NextInputRefresh = now + 0.75
					fn90()
				end

				local tbl25 = {}

				for _, player in ipairs(Players2:GetPlayers()) do
					if player ~= localPlayer then
						local v40 = fn89(player)
						local n25 = v40 and fn94(player, v40)
						local v41 = mellstroyMicUpVoice2.LegacyParticipants[player.UserId]
						local v42 = v40 and fn95(player, v40)

						if v42 then
							fn96(v42)
						end

						if v40 and n25 or v41 then
							local v43 = fn86(player)
							local n26 = n25 and (tonumber(n25.RmsLevel) or 0) or 0
							n25 = n25 and (tonumber(n25.PeakLevel) or 0) or 0
							local n27 = math.max(n26, n25 * 0.35)
							local flag11 = v41 and v41.Subscribed and not v41.Muted

							if flag11 then
								flag11 = v41.SignalActive

								if not flag11 then
									flag11 = now - (v41.LastSignalActive or -math.huge) <= mellstroyMicUpVoice2.SignalHoldTime
								end
							end

							local n28

							if flag11 then
								n28 = math.max(n27, 0.72)
							else
								n28 = n27
							end

							v43.SmoothedLevel = v43.SmoothedLevel + (n28 - v43.SmoothedLevel) * (1 - math.exp(-18 * deltaTime))
							local flag12 = false

							pcall(function()
								flag12 = v40.Muted == true
							end)

							flag11 = flag11 or not flag12 and (n26 >= mellstroyMicUpVoice2.SpeakingThreshold or n25 >= mellstroyMicUpVoice2.PeakThreshold)

							if flag11 then
								v43.LastSpoke = now
								v43.FadeStarted = nil
							end

							local n29

							if flag11 or now - v43.LastSpoke <= mellstroyMicUpVoice2.VoiceEndGrace then
								v43.FadeStarted = nil
								n29 = 0
							else
								v43.FadeStarted = v43.FadeStarted or v43.LastSpoke + mellstroyMicUpVoice2.VoiceEndGrace
								n29 = math.clamp((now - v43.FadeStarted) / mellstroyMicUpVoice2.FadeTime, 0, 1)
							end

							v43.Frame.BackgroundColor3 = Color3.fromRGB(0, math.floor(math.clamp(v43.SmoothedLevel, 0, 1) * 255), 0)
							fn84(v43, n29)

							if v43.Frame.Visible then
								tbl25[#tbl25 + 1] = v43
							end
						else
							if not v40 then
								fn93(player)
							end

							fn85(player)
						end
					end
				end

				table.sort(tbl25, function(arg, arg2)
					local flag11 = now - arg.LastSpoke <= mellstroyMicUpVoice2.VoiceEndGrace
					if flag11 ~= now - arg2.LastSpoke <= mellstroyMicUpVoice2.VoiceEndGrace then
						return flag11
					end

					if math.abs(arg.SmoothedLevel - arg2.SmoothedLevel) > 0.0001 then
						return arg.SmoothedLevel > arg2.SmoothedLevel
					end
					return arg.LastSpoke > arg2.LastSpoke
				end)

				local n25 = 0

				for _, v40 in ipairs(tbl25) do
					if now - v40.LastSpoke <= mellstroyMicUpVoice2.VoiceEndGrace then
						n25 += 1
					end
				end

				local n26 = math.max(mellstroyMicUpVoice2.MaxVisible, n25)

				for i, v40 in ipairs(tbl25) do
					v40.Frame.LayoutOrder = i

					if n26 < i then
						v40.Frame.Visible = false
					end
				end

				if mellstroyMicUpVoice2.LegacyRangeApplied and #mellstroyMicUpVoice2.EmitterCurves == 0 then
					local player = nil

					for _, v40 in ipairs(tbl25) do
						if now - v40.LastSpoke <= mellstroyMicUpVoice2.VoiceEndGrace then
							player = v40.Player
							break
						else
							player = nil
						end
					end

					if player then
						fn83(player)
					else
						fn82()
					end
				else
					fn82()
				end
			end

			mellstroyMicUpVoice2.Stop = function(arg)
				if not arg.Running then
					return
				end
				arg.Running = false

				for _, connection in ipairs(arg.Connections) do
					pcall(function()
						connection:Disconnect()
					end)
				end

				table.clear(arg.Connections)

				for k, emitterCurve in pairs(arg.EmitterCurves) do
					if k and k.Parent then
						pcall(function()
							k:SetDistanceAttenuation(emitterCurve)
						end)
					end
				end

				table.clear(arg.EmitterCurves)
				fn79(arg)
				fn82()

				for k in pairs(arg.Entries) do
					fn85(k)
				end

				for k in pairs(arg.Analyzers) do
					fn93(k)
				end

				table.clear(arg.Inputs)
				table.clear(arg.LegacyParticipants)

				if arg.ScreenGui then
					arg.ScreenGui:Destroy()
				end

				if genv.__MellstroyMicUpVoice == arg then
					genv.__MellstroyMicUpVoice = nil
				end
			end

			mellstroyMicUpVoice2.Connections[#mellstroyMicUpVoice2.Connections + 1] = RunService2.RenderStepped:Connect(fn101)
			mellstroyMicUpVoice2.Connections[#mellstroyMicUpVoice2.Connections + 1] = game.DescendantAdded:Connect(fn88)

			if VoiceChatInternal then
				if pcall(function()
					mellstroyMicUpVoice2.Connections[#mellstroyMicUpVoice2.Connections + 1] = VoiceChatInternal.ParticipantsStateChanged:Connect(fn100)
				end) then
					pcall(function()
						fn100(VoiceChatInternal:GetParticipants())
					end)
				end
			end

			mellstroyMicUpVoice2.Connections[#mellstroyMicUpVoice2.Connections + 1] = Players2.PlayerRemoving:Connect(function(player)
				mellstroyMicUpVoice2.Inputs[player] = nil
				fn93(player)
				fn85(player)
			end)

			fn90()
			mellstroyMicUpVoice2:SetRadius(huge)
			return mellstroyMicUpVoice2
		end

		local mellstroyGModVoiceApi = {
			SetEnabled = function(arg, arg2)
				if arg2 then
					fn80():SetRadius(huge)
				else
					local v40 = v39
					v39 = nil

					if v40 then
						v40:Stop()
					end
				end
			end,
			SetDistance = function(arg, arg2)
				local num = tonumber(arg2)

				if arg2 == math.huge or num and num >= 1000 then
					huge = math.huge
				else
					huge = math.clamp(num or 500, 80, 999)
				end

				if v39 and v39.Running then
					v39:SetRadius(huge)
				end

				return huge
			end,
		}

		getgenv().__MellstroyGModVoiceApi = mellstroyGModVoiceApi

		v20:CreateToggle({
			Name = "Voz GMod",
			State = false,
			Callback = function(arg)
				mellstroyGModVoiceApi:SetEnabled(arg)
			end,
		})

		v20:CreateSlider({
			Name = "Distância da voz",
			State = 1000,
			Min = 80,
			Max = 1000,
			Decimals = 1,
			Suffix = "st",
			MaxText = "∞",
			Callback = function(arg)
				mellstroyGModVoiceApi:SetDistance(arg)
			end,
		})

		v20:CreateToggle({
			Name = "Mensagens provocativas",
			State = false,
			Callback = function(arg)
				tbl2.TrashTalk = arg == true
			end,
		})

		v20:CreateSlider({
			Name = "Intervalo das mensagens",
			State = 12,
			Min = 5,
			Max = 60,
			Decimals = 1,
			Suffix = "s",
			Callback = function(trashTalkDelay)
				tbl2.TrashTalkDelay = trashTalkDelay
			end,
		})

		table.insert(v.CleanupCallbacks, function()
			mellstroyGModVoiceApi:SetEnabled(false)

			if getgenv().__MellstroyGModVoiceApi == mellstroyGModVoiceApi then
				getgenv().__MellstroyGModVoiceApi = nil
			end
		end)

		v20:CreateToggle({
			Name = "Impedir queda no vazio",
			State = false,
			Callback = function(noVoidKill)
				tbl17.NoVoidKill = noVoidKill
				fn75(noVoidKill)
			end,
		})

		local flag11 = true

		v20:CreateToggle({
			Name = "Mostrar conversa",
			State = enabled == true,
			Callback = function(showChat)
				tbl17.ShowChat = showChat

				if not flag11 then
					fn73(showChat)
				end
			end,
		})

		flag11 = false

		v20:CreateToggle({
			Name = "Liberar distância da câmera",
			State = false,
			Callback = function(unlockCameraDistance)
				tbl17.UnlockCameraDistance = unlockCameraDistance
			end,
		})

		v20:CreateToggle({
			Name = "Interromper animações",
			State = false,
			Callback = function(animationBreaker)
				tbl17.AnimationBreaker = animationBreaker
				fn71()
			end,
		})

		v20:CreateSlider({
			Name = "Atraso da animação",
			State = 0,
			Min = 0,
			Max = 100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(animationBreakerLag)
				tbl17.AnimationBreakerLag = animationBreakerLag
				fn71()
			end,
		})

		v20:CreateSlider({
			Name = "Oscilação da animação",
			State = 0,
			Min = 0,
			Max = 100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(animationBreakerJitter)
				tbl17.AnimationBreakerJitter = animationBreakerJitter
			end,
		})

		v20:CreateToggle({
			Name = "Jogador de animação",
			State = false,
			Callback = function(animationPlayer)
				tbl17.AnimationPlayer = animationPlayer
				fn70()
			end,
		})

		local tbl25 = { "Custom", "Sleep", "Floss", "Hype" }

		v20:CreateDropdown({
			Name = "Animação",
			Options = tbl25,
			State = 2,
			Callback = function(arg)
				tbl17.AnimationPreset = tbl25[arg] or "Sleep"

				if tbl17.AnimationPlayer then
					fn70()
				end
			end,
		})

		v20:CreateTextbox({
			Name = "ID de animação personalizada",
			State = "15609995579",
			Placeholder = "asset id",
			Numeric = true,
			MaxLength = 20,
			Callback = function(animationAssetId)
				tbl17.AnimationAssetId = animationAssetId

				if tbl17.AnimationPlayer and tbl17.AnimationPreset == "Custom" then
					fn70()
				end
			end,
		})

		v20:CreateToggle({
			Name = "Giro automático",
			State = false,
			Callback = function(spinbot)
				tbl17.Spinbot = spinbot

				if not spinbot then
					restoreSpinbot()
				end
			end,
		})

		v20:CreateSlider({
			Name = "Velocidade do giro",
			State = 50,
			Min = 1,
			Max = 100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(spinbotSpeed)
				tbl17.SpinbotSpeed = spinbotSpeed
			end,
		})

		v20:CreateButton({
			Name = "Forçar reinício",
			Callback = function()
				local character2 = Players.LocalPlayer.Character
				character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

				if character2 then
					character2.Health = 0
				end
			end,
		})

		local function fn81()
			local v40 = setclipboard or toclipboard
			if type(v40) ~= "function" then
				warn("[LCK Hub] clipboard function is unavailable")
				return
			end
			v40(string.format("game:GetService(\"TeleportService\"):TeleportToPlaceInstance(%d, \"%s\")", game.PlaceId, game.JobId))
		end

		local flag12 = false

		local function fn82()
			if flag12 then
				return
			end
			flag12 = true

			task.spawn(function()
				local nextPageCursor = nil
				local huge2 = math.huge
				local v40 = nil
				local huge3 = math.huge
				local v41 = nil

				for i = 1, 3 do
					local str = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100"

					if nextPageCursor and nextPageCursor ~= "" then
						str ..= "&cursor=" .. HttpService:UrlEncode(nextPageCursor)
					end

					local ok, result = pcall(function()
						return HttpService:JSONDecode(game:HttpGet(str))
					end)

					if not ok or type(result) ~= "table" then
						break
					else
						local v42 = ipairs
						local data = result.data or {}

						for _, v43 in v42(data) do
							local str2 = tostring(v43.id or "")
							local huge4 = tonumber(v43.playing) or math.huge
							local n25 = tonumber(v43.maxPlayers) or 0
							local huge5 = tonumber(v43.ping) or math.huge

							if str2 ~= "" and str2 ~= game.JobId and huge4 > 0 and huge4 < n25 then
								if huge4 > n25 / 2 and huge5 < huge2 then
									huge2 = huge5
									v40 = str2
								end

								if huge5 < huge3 then
									huge3 = huge5
									v41 = str2
								end
							end
						end

						nextPageCursor = result.nextPageCursor

						if not nextPageCursor or nextPageCursor == "" then
							break
						else
						end
					end
				end

				v40 = v40 or v41
				if flag8 then
					flag12 = false
					return
				end

				if v40 then
					local ok, result = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, v40, Players.LocalPlayer)
					flag12 = false

					if not ok then
						warn("[LCK Hub] server hop failed: " .. tostring(result))
					end
				else
					flag12 = false
					warn("[LCK Hub] no non-full server was found")
				end
			end)
		end

		v20:CreateButton({ Name = "Copiar código para entrar", Callback = fn81 })

		v20:CreateButton({
			Name = "Entrar novamente no servidor",
			Callback = function()
				local ok, result = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, game.JobId, Players.LocalPlayer)

				if not ok then
					warn("[LCK Hub] rejoin failed: " .. tostring(result))
				end
			end,
		})

		v20:CreateButton({ Name = "Trocar de servidor", Callback = fn82 })

		table.insert(v.CleanupCallbacks, function()
			flag8 = true
			tbl18.Unloaded = true
			n3 += 1
			flag5 = false
			n17 += 1
			flag7 = false
			tbl17.RemoveJumpCooldown = false
			tbl17.RemoveSlowdowns = false
			tbl17.JumpPower = false
			tbl17.AntiTrip = false
			tbl17.AntiSit = false
			tbl17.Noclip = false
			tbl17.Speed = false
			tbl17.Flight = false
			tbl17.Spinbot = false
			tbl17.AnimationBreaker = false
			tbl17.AnimationPlayer = false
			tbl17.NoVoidKill = false
			tbl17.ShowChat = false
			tbl17.UnlockCameraDistance = false
			restoreNoclip()
			restoreSlippery()
			restoreSpinbot()
			fn65()
			fn60()
			fn68()
			fn74()
			fn75(false)
		end)
	end

	fn49()
	tbl7.Whitelist = v25:CreateToggle({ Name = "Adicionar à lista permitida", State = false, Configurable = false, Callback = fn13("Whitelist") })
	tbl7.DisableVisuals = v25:CreateToggle({ Name = "Desativar efeitos visuais", State = false, Configurable = false, Callback = fn13("DisableVisuals") })
	tbl7.HighPriority = v25:CreateToggle({ Name = "Prioridade alta", State = false, Configurable = false, Callback = fn13("HighPriority") })

	v26:CreateButton({
		Name = "Teletransportar para",
		Callback = function()
			local v33 = v27:Get()
			if not v33 or v33 == game:GetService("Players").LocalPlayer then
				return
			end

			task.spawn(function()
				local flag7 = false

				local ok, result = pcall(function()
					tbl4:SetSuppressed("PlayerTeleport", true)
					flag7 = true
					local v34 = fn37(game:GetService("Players").LocalPlayer.Character)
					local v35 = fn37(v33.Character)
					if not v34 or not v35 or not v33.Parent then
						return
					end
					v34.CFrame = v35.CFrame * CFrame.new(0, 0, 3.5)
					v34.AssemblyLinearVelocity = Vector3.zero
					v34.Velocity = Vector3.zero
					v34.AssemblyAngularVelocity = Vector3.zero
					v34.RotVelocity = Vector3.zero
					game:GetService("RunService").Heartbeat:Wait()
				end)

				if flag7 then
					tbl4:SetSuppressed("PlayerTeleport", false)
				end

				if not ok then
					warn("[LCK Hub] Teleport to: " .. tostring(result))
				end
			end)
		end,
	})

	fn47 = function(arg)
		local v33 = fn12(arg)
		flag = true
		tbl7.Whitelist:Set(v33.Whitelist)
		tbl7.DisableVisuals:Set(v33.DisableVisuals)
		tbl7.HighPriority:Set(v33.HighPriority)
		flag = false
	end

	v32 = v26:CreateButton({
		Name = "Arremessar selecionado",
		Callback = function()
			local v33 = v27:Get()
			if not v33 or flag4 or flag5 then
				return
			end
			tbl18.RestoreNoclip()
			tbl18.RestoreSlippery()
			tbl18.RestoreSpinbot()
			n3 += 1
			local v34 = n3
			flag5 = true
			local displayName = v33.DisplayName ~= "" and v33.DisplayName or v33.Name

			task.spawn(function()
				if tbl18.Unloaded or v34 ~= n3 then
					flag5 = false
					return
				end
				local v35 = nil
				local flag7 = false
				local flag8 = false

				local ok, result = pcall(function()
					tbl4:SetSuppressed("Fling", true)
					flag8 = true
					local v36 = fn37(v33.Character)
					local v37 = v36 and fn43(v36, game:GetService("Players").LocalPlayer)
					v35 = fn44()
					if not v36 or not v37 or not v35 then
						warn("[LCK Hub] Fling: Unable to initialize target tracking")
						return
					end

					if flag5 and not tbl18.Unloaded and v34 == n3 and v33.Parent and v27:Get() == v33 then
						local character = v33.Character
						if not character then
							return
						end
						v32:SetName("Flinging " .. displayName .. "...")
						local v38, v39, v40 = fn46(character, 3, v37, v35, v34)
						if not v38 then
							warn("[LCK Hub] Fling: " .. tostring(v39))
							return
						end
						flag7 = v40

						if flag7 and not tbl18.Unloaded and v34 == n3 then
							v32:SetName("Flinged " .. displayName)
						end
					end
				end)

				fn45(v35, false)

				if flag8 then
					tbl4:SetSuppressed("Fling", false)
				end

				if flag7 and not tbl18.Unloaded and v34 == n3 then
					local mellstroyFeedback = getgenv().__MellstroyFeedback

					if mellstroyFeedback and type(mellstroyFeedback.Fling) == "function" then
						mellstroyFeedback:Fling(v33)
					end

					task.wait(0.75)
				end

				if not ok then
					warn("[LCK Hub] Fling: " .. tostring(result))
				end

				if v34 == n3 then
					flag5 = false
					v32:SetName("Fling selected")
				end
			end)
		end,
	})

	fn47(v27:Get())

	local function fn50()
		tbl2 = {
			Enabled = false,
			RenderNeutral = true,
			RenderFriendly = true,
			RenderEnemy = true,
			Box = true,
			BoxOutline = true,
			ImageFill = false,
			ImageMode = "Glow",
			ImageTransparency = 0.85,
			HealthBar = false,
			HealthGradient = false,
			HealthTextHideIfFull = false,
			HealthText = false,
			ArmorBar = false,
			ArmorGradient = false,
			ArmorHideIfEmpty = true,
			SmoothBars = false,
			Name = true,
			DisplayName = false,
			Distance = false,
			WeaponText = false,
			WeaponCasing = "Normal",
			WeaponIcon = false,
			Flags = true,
			Skeleton = false,
			Offscreen = true,
			Tracer = false,
			HeadDot = false,
			Highlight = false,
			Chams = false,
			BehindWalls = true,
			HighlightBehindWalls = true,
			ChamsBehindWalls = true,
			HighlightFillTransparency = 0.9,
			HighlightOutlineTransparency = 0.2,
			ChamsTransparency = 0.5,
			Material = false,
			MaterialName = "Neon",
			MaterialTransparency = 0.2,
			HideNametags = false,
			MaxDistance = 1500,
			ArrowSize = 15,
			ArrowRange = 42,
			NeutralColor = Color3.fromRGB(255, 255, 255),
			FriendlyColor = Color3.fromRGB(0, 155, 255),
			EnemyColor = Color3.fromRGB(255, 80, 80),
			BoxColor = Color3.fromRGB(255, 255, 255),
			BoxOutlineColor = Color3.fromRGB(30, 30, 30),
			TextColor = Color3.fromRGB(255, 255, 255),
			HealthColor = Color3.fromRGB(80, 255, 100),
			HealthGradientColor = Color3.fromRGB(105, 205, 255),
			HealthOutlineColor = Color3.fromRGB(30, 30, 30),
			ArmorColor = Color3.fromRGB(0, 155, 255),
			ArmorGradientColor = Color3.fromRGB(105, 205, 255),
			ArmorOutlineColor = Color3.fromRGB(30, 30, 30),
			ChamsColor = Color3.fromRGB(145, 200, 64),
			HighlightFillColor = Color3.fromRGB(0, 0, 0),
			HighlightOutlineColor = Color3.fromRGB(255, 255, 255),
			Radar = false,
			RadarRange = 120,
			Crosshair = false,
			HideCursor = false,
			CrosshairWatermark = true,
			CrosshairWatermarkColor = Color3.fromRGB(145, 200, 64),
			CrosshairWatermarkSize = 13,
			CrosshairColor = Color3.fromRGB(193, 247, 255),
			CrosshairOutlineColor = Color3.fromRGB(15, 15, 15),
			CrosshairLength = 5,
			CrosshairGap = 2,
			CrosshairThickness = 2,
			CrosshairRotation = 0,
			CrosshairAnimation = "None",
			CrosshairAnimationSpeed = 15,
			ShowFOV = false,
			BulletTracers = false,
			BulletTracerColor = Color3.fromRGB(255, 255, 255),
			BulletTracerWidth = 0.08,
			BulletTracerDuration = 1.2,
			BulletTracerFade = true,
			BulletTracerFadeAfter = 0,
			BulletTracerMaterial = Enum.Material.Neon,
			BulletImpacts = false,
			HitMarker = false,
			HitSkeleton = false,
			HitParticle = false,
			FullBright = false,
			NightMode = false,
			RemoveFog = false,
			RemoveSkybox = false,
			DisablePostProcessing = false,
			WorldTime = false,
			WorldTimeValue = 4.5,
			Ambient = false,
			AmbientColor = Color3.fromRGB(128, 128, 128),
			OutdoorAmbientColor = Color3.fromRGB(128, 128, 128),
			Tint = false,
			TintColor = Color3.fromRGB(255, 255, 255),
			Atmosphere = false,
			AtmosphereColor = Color3.fromRGB(255, 255, 255),
			AtmosphereDecay = Color3.fromRGB(120, 120, 120),
			AtmosphereHaze = 1,
			AtmosphereGlare = 0,
			AtmosphereDensity = 0.35,
			AtmosphereOffset = 0,
			FOVChanger = false,
			WorldFOV = 90,
			Zoom = false,
			ZoomFOV = 25,
			Freecam = false,
			FreecamSpeed = 60,
			AspectRatio = false,
			AspectAmount = 12,
			Saturation = 0,
			Contrast = 0,
			Bloom = 0,
			Blur = 0,
			Notifications = true,
			NotificationDuration = 3,
			NotificationSize = 19,
			NotificationColor = Color3.fromRGB(255, 255, 255),
			HitSound = false,
			HitSoundName = "Gamesense",
			HitSoundVolume = 1,
			Healthshot = false,
			HealthshotDuration = 1.5,
			HealthshotColor = Color3.fromRGB(110, 255, 175),
			TrashTalk = false,
			TrashTalkDelay = 12,
			ThirdPerson = false,
		}

		local mouseIconEnabled = UserInputService.MouseIconEnabled
		local flag7 = false

		local function fn51(arg)
			local hideCursor = arg == true
			tbl2.HideCursor = hideCursor

			if hideCursor then
				if not flag7 then
					mouseIconEnabled = UserInputService.MouseIconEnabled
					flag7 = true
				end

				UserInputService.MouseIconEnabled = false
			elseif flag7 then
				UserInputService.MouseIconEnabled = mouseIconEnabled
				flag7 = false
			end
		end

		local function fn52(arg)
			if fn12(arg).HighPriority then
				return "Enemy"
			end
			local v33 = fn8(arg)
			if v33 == "Murder" or v33 == "Murderer" then
				return "Enemy"
			end

			if v33 == "Sheriff" or v33 == "Hero" then
				return "Friendly"
			end
			return "Neutral"
		end

		local function fn53(arg)
			return arg == "Enemy" and tbl2.RenderEnemy or arg == "Friendly" and tbl2.RenderFriendly or arg == "Neutral" and tbl2.RenderNeutral
		end

		local function fn54(arg)
			return arg == "Enemy" and tbl2.EnemyColor or arg == "Friendly" and tbl2.FriendlyColor or tbl2.NeutralColor
		end

		local function fn55(arg)
			if not arg then
				return "-"
			end
			local name = arg.Name
			if tbl2.WeaponCasing == "Uppercase" then
				return string.upper(name)
			end

			if tbl2.WeaponCasing == "Lowercase" then
				return string.lower(name)
			end
			return name
		end

		local ScreenGui = tbl:RenderObject("ScreenGui", {
			Name = "MellstroyVillosusEsp",
			DisplayOrder = 10000,
			Enabled = true,
			IgnoreGuiInset = true,
			SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
			Parent = CoreGui,
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Global,
		})

		local font = Font.fromEnum(Enum.Font.Code)

		local function fn56(arg)
			local v33 = getcustomasset or getsynasset
			if type(isfile) ~= "function" or type(writefile) ~= "function" or type(v33) ~= "function" then
				return font
			end
			local str = index.Folder .. "/fonts"
			local HttpService = game:GetService("HttpService")
			local tbl19 = arg and { arg } or { "TahomaXP", "ProggyTiny" }

			for _, v34 in ipairs(tbl19) do
				local str2 = str .. "/" .. v34 .. ".ttf"
				local str3 = str .. "/" .. v34 .. ".font.json"

				if isfile(str2) then
					local ok, result = pcall(v33, str2)

					if ok then
						local json = HttpService:JSONEncode({
							name = v34,
							faces = { { name = "Regular", weight = 400, style = "normal", assetId = result } },
						})

						if pcall(writefile, str3, json) then
							local ok2, result2 = pcall(v33, str3)

							if ok2 then
								local ok3, result3 = pcall(Font.new, result2, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
								if ok3 then
									return result3
								end
								continue
							end

							continue
						end
					end
				end
			end

			return font
		end

		local v33 = fn56()
		tbl2.CrosshairWatermarkFontFace = fn56("Verdana")
		tbl2.NotificationFontFace = fn56("Verdana-Bold")

		local Frame = tbl:RenderObject("Frame", {
			Name = "MellstroyVisualOverlay",
			Active = false,
			BackgroundTransparency = 1,
			Interactable = false,
			BorderSizePixel = 0,
			Parent = ScreenGui,
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.fromScale(1, 1),
			ZIndex = 50,
		})

		tbl2.SetupFeedback = function()
			local mellstroyFeedback = getgenv().__MellstroyFeedback

			if mellstroyFeedback and type(mellstroyFeedback.Destroy) == "function" then
				pcall(function()
					mellstroyFeedback:Destroy()
				end)
			end

			local TweenService2 = game:GetService("TweenService")
			local SoundService = game:GetService("SoundService")
			local Lighting = game:GetService("Lighting")

			local mellstroyFeedback2 = {
				Unloaded = false,
				Settings = tbl2,
				Marks = setmetatable({}, { __mode = "k" }),
				Watched = setmetatable({}, { __mode = "k" }),
				SoundNames = { "Minecraft", "Gamesense", "Neverlose", "Bameware", "Bubble", "RIFK7", "Rust", "Cod" },
				SoundIds = {
					Minecraft = "rbxassetid://5869422451",
					Gamesense = "rbxassetid://4817809188",
					Neverlose = "rbxassetid://6565370984",
					Bameware = "rbxassetid://6565367558",
					Bubble = "rbxassetid://9102092728",
					RIFK7 = "rbxassetid://9102080552",
					Rust = "rbxassetid://6565371338",
					Cod = "rbxassetid://160432334",
				},
				PulseGeneration = 0,
				LastTrashTalkAt = -math.huge,
				LastTrashTalkIndex = 0,
				TrashTalkMessages = {
					"why sell mm2 godly if u can sell genuine medals",
					"gg (◣_◢)",
					"claude made me this config",
					"ChatGPT, can you generate me a enemy which atleast can kill me.",
					"bem-vindo ao LCK Hub (◣︵◢)",
					"what do you think? you are a legendary? 👑",
					"the winner? well, we will see 👑 (◣_◢)",
					"welcome to the party, show us what you got ツ",
					"justice served (◣︵◢)",
					"paste or get pasted (◣_◢)",
					"hello, how much you bid for your +888?",
					"★彡 removed 彡★",
					"dont test my aa",
					"im not using aa, im looking for penny on the floor (◣◢)",
					"XAXAXAXAXAXA (◣_◢)",
					"👑 whole family in gamesense 👑",
					"👑 o LCK Hub não precisa de atualização (◣_◢) 👑",
					"👑 você foi atingido pelo LCK Hub 👑",
					"quer uma anti-mira como a minha? use o LCK Hub",
					"just know anything can happen",
					"dont be mad you lost, be mad you missed your chance 👑",
					"let my enemies be strong and brave",
					"gg people, lets rock ツ",
					"lamborghini owners only",
					"we didnt know we were making memories, we were just having fun",
					"welcome to class, ready for a lesson?",
					"extra cheese, what else can i get?",
					"its not fraud, its creative accounting",
					"its time to stop trying to be the best and start being the worst",
					"hold the phone",
					"i feel like a monster",
					"self improvement this, self improvement that",
					"the next round is yours",
					"good game",
					"see you next round",
					"you awall first? ok lets fun 🙂 (◣_◢)",
					"you thought you were greatness? give rethought",
					"the winner? well, we will see",
					"welcome to the party, if you would like to stay, show us what you got",
					"dont test me please",
					"my team is ready. go 1x1 2x2 3x3 4x4 5x5",
					"dont troll me, i am radar config :)",
					"if you stay learning, you can never lose",
					"neverlose focus, thats when a legend strikes",
					"you can never lose if you dont take it too serious",
					"welcome to losse",
					"<ur_paste_link>/refund.php",
					"but now you make me config and i maybe give?",
					"if its fight vs nns, well, we know the outcome",
					"god may forgive you but resolver wont",
					"monkey see, monkey do, im a gorilla",
					"when i play mm im playing for win",
					"try to test me? my middle name is genuine pin",
					"you think you won, but after game im driving away for a cheeseburger",
					"life is a game, steam level is how we keep the score",
					"take note my config, i am the semi professor",
					"you listen cardi b? well, i am carder b",
					"you say you want live life with no regret, but go semi vs me?",
					"when you see me, prepare yourself because im about to go beast mode",
					"when life gives you lemons, make lemonade",
					"why touch grass when you can touch configs?",
					"its not about the destination, its about the highlights you make along the way",
					"if you awall me one more time, i am going bananas",
					"do not awall me, i am eating doughnut",
					"pulsehub é um vírus e o LCK Hub é a vacina",
				},
			}

			local v34 = tbl
			local renderObject = v34.RenderObject

			mellstroyFeedback2.NotificationHolder = renderObject(v34, "Frame", {
				Name = "MellstroyNotifications",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame,
				Position = UDim2.fromScale(0.5, 0.63),
				Size = UDim2.fromOffset(v.IsMobile and 420 or 700, 150),
				ZIndex = 80,
			})

			mellstroyFeedback2.NotificationLayout = tbl:RenderObject("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, 2),
				Parent = mellstroyFeedback2.NotificationHolder,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			})

			mellstroyFeedback2.Sound = tbl:RenderObject("Sound", {
				Name = "MellstroyHitSound",
				SoundId = mellstroyFeedback2.SoundIds[tbl2.HitSoundName],
				Volume = tbl2.HitSoundVolume,
				Parent = SoundService,
			})

			mellstroyFeedback2.HealthshotEffect = tbl:RenderObject("ColorCorrectionEffect", {
				Name = "MellstroyHealthshot",
				Brightness = 0,
				Contrast = 0,
				Enabled = false,
				Saturation = 0,
				TintColor = Color3.fromRGB(255, 255, 255),
				Parent = Lighting,
			})

			mellstroyFeedback2.HealthshotFlash = tbl:RenderObject("Frame", {
				Name = "MellstroyHealthshotFlash",
				BackgroundColor3 = tbl2.HealthshotColor,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Parent = Frame,
				Position = UDim2.fromScale(0, 0),
				Size = UDim2.fromScale(1, 1),
				ZIndex = 59,
			})

			mellstroyFeedback2.GetPlayerName = function(arg, arg2)
				if not arg2 then
					return "desconhecido"
				end
				return arg2.DisplayName ~= "" and arg2.DisplayName or arg2.Name
			end

			mellstroyFeedback2.Notify = function(arg, arg2)
				if arg.Unloaded or not tbl2.Notifications then
					return
				end
				local n17 = math.floor(tbl2.NotificationSize or 19)

				if v.IsMobile then
					n17 = math.max(11, math.floor(n17 * 0.72))
				end

				local Frame2 = tbl:RenderObject("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = math.floor(os.clock() * 1000),
					Parent = arg.NotificationHolder,
					Size = UDim2.fromOffset(v.IsMobile and 420 or 700, n17 + 8),
					ZIndex = 81,
				})

				local Frame3 = tbl:RenderObject("Frame", {
					AnchorPoint = Vector2.new(0.5, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = Frame2,
					Position = UDim2.fromScale(0.5, 0),
					Size = UDim2.fromOffset(0, n17 + 6),
					ZIndex = 81,
				})

				tbl:RenderObject("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Padding = UDim.new(0, 0),
					Parent = Frame3,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})

				local TextLabel = tbl:RenderObject("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.NotificationFontFace,
					LayoutOrder = 1,
					Parent = Frame3,
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(0, n17 + 6),
					Text = "LCK Hub",
					TextColor3 = Color3.fromRGB(255, 255, 255),
					TextSize = n17,
					TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
					TextStrokeTransparency = 0.55,
					TextTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 82,
				})

				local TextLabel2 = tbl:RenderObject("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.NotificationFontFace,
					LayoutOrder = 2,
					Parent = Frame3,
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(0, n17 + 6),
					Text = " ~ " .. tostring(arg2),
					TextColor3 = tbl2.NotificationColor,
					TextSize = n17,
					TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
					TextStrokeTransparency = 0.55,
					TextTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 82,
				})

				local v35 = tbl
				local renderObject2 = v35.RenderObject
				local tbl19 = {}
				local colorSequence = ColorSequence.new
				local tbl20 = {}
				local v36 = ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 180, 40))
				local v37 = ColorSequenceKeypoint.new(0.3, Color3.fromRGB(145, 245, 70))
				local v38 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 255, 175))
				local v39 = ColorSequenceKeypoint.new(0.72, Color3.fromRGB(110, 230, 55))
				tbl20[1] = v36
				tbl20[2] = v37
				tbl20[3] = v38
				tbl20[4] = v39

				do
					local values = table.pack(ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 155, 30)))
					table.move(values, 1, values.n, 5, tbl20)
				end

				tbl19.Color = colorSequence(tbl20)
				tbl19.Offset = Vector2.new(-1, 0)
				tbl19.Parent = TextLabel
				tbl19.Rotation = 0
				local tween = TweenService2:Create(renderObject2(v35, "UIGradient", tbl19), TweenInfo.new(1.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Offset = Vector2.new(1, 0) })
				tween:Play()
				TweenService2:Create(TextLabel, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
				TweenService2:Create(TextLabel2, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()

				task.delay(tbl2.NotificationDuration, function()
					if arg.Unloaded or not Frame2.Parent then
						tween:Cancel()
						return
					end
					TweenService2:Create(TextLabel, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 }):Play()
					local tween2 = TweenService2:Create(TextLabel2, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 })
					tween2:Play()
					tween2.Completed:Wait()
					tween:Cancel()

					if Frame2.Parent then
						Frame2:Destroy()
					end
				end)
			end

			mellstroyFeedback2.SendTrashTalk = function(arg)
				if arg.Unloaded or not tbl2.TrashTalk then
					return false
				end
				local now = os.clock()
				if now - arg.LastTrashTalkAt < math.clamp(tonumber(tbl2.TrashTalkDelay) or 12, 5, 60) then
					return false
				end
				local n17 = #arg.TrashTalkMessages
				if n17 == 0 then
					return false
				end
				local lastTrashTalkIndex = math.random(1, n17)

				if n17 > 1 and lastTrashTalkIndex == arg.LastTrashTalkIndex then
					lastTrashTalkIndex = lastTrashTalkIndex % n17 + 1
				end

				local v35 = arg.TrashTalkMessages[lastTrashTalkIndex]
				local flag8 = false
				local TextChatService = game:GetService("TextChatService")

				pcall(function()
					local textChannels = TextChatService:FindFirstChild("TextChannels")

					if textChannels then
						textChannels = textChannels:FindFirstChild("RBXGeneral") or textChannels:FindFirstChildWhichIsA("TextChannel")
					end

					if textChannels then
						textChannels:SendAsync(v35)
						flag8 = true
					end
				end)

				if not flag8 then
					pcall(function()
						local defaultChatSystemChatEvents = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
						defaultChatSystemChatEvents = defaultChatSystemChatEvents and defaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

						if defaultChatSystemChatEvents and defaultChatSystemChatEvents:IsA("RemoteEvent") then
							defaultChatSystemChatEvents:FireServer(v35, "All")
							flag8 = true
						end
					end)
				end

				if flag8 then
					arg.LastTrashTalkAt = now
					arg.LastTrashTalkIndex = lastTrashTalkIndex
				end

				return flag8
			end

			mellstroyFeedback2.NotifyDiscordInvite = function(arg)
				if arg.Unloaded then
					return
				end
				local n17 = math.max(tonumber(tbl2.NotificationDuration) or 3, 6)
				local n18 = math.max(13, math.floor(tbl2.NotificationSize or 19))

				if v.IsMobile then
					n18 = math.max(13, math.floor(n18 * 0.78))
				end

				local n19 = v.IsMobile and 350 or 470
				local n20 = n18 + 20
				local v35 = tbl
				local renderObject2 = v35.RenderObject

				local frame = renderObject2(v35, "Frame", {
					AnchorPoint = Vector2.new(0.5, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = Frame,
					Position = UDim2.new(0.5, 0, 1, v.IsMobile and -64 or -32),
					Size = UDim2.fromOffset(n19, n20),
					ZIndex = 84,
				})

				local Frame2 = tbl:RenderObject("Frame", {
					AnchorPoint = Vector2.new(0.5, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = frame,
					Position = UDim2.new(0.5, 0, 0, 3),
					Size = UDim2.fromOffset(0, n18 + 6),
					ZIndex = 85,
				})

				tbl:RenderObject("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Padding = UDim.new(0, 0),
					Parent = Frame2,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})

				local TextLabel = tbl:RenderObject("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.NotificationFontFace,
					LayoutOrder = 1,
					Parent = Frame2,
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(0, n18 + 6),
					Text = "Entre no servidor do Discord @ ",
					TextColor3 = Color3.fromRGB(255, 255, 255),
					TextSize = n18,
					TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
					TextStrokeTransparency = 1,
					TextTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 86,
				})

				local TextLabel2 = tbl:RenderObject("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = tbl2.NotificationFontFace,
					LayoutOrder = 2,
					Parent = Frame2,
					PreserveTextStyle = true,
					Size = UDim2.fromOffset(0, n18 + 6),
					Text = ".gg/" .. index.DiscordInviteCode,
					TextColor3 = Color3.fromRGB(255, 255, 255),
					TextSize = n18,
					TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
					TextStrokeTransparency = 1,
					TextTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 86,
				})

				local v36 = tbl
				local renderObject3 = v36.RenderObject
				local tbl19 = {}
				local colorSequence = ColorSequence.new
				local tbl20 = {}
				local v37 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70))
				local v38 = ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 205, 70))
				local v39 = ColorSequenceKeypoint.new(0.34, Color3.fromRGB(100, 255, 95))
				local v40 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 235, 255))
				local v41 = ColorSequenceKeypoint.new(0.67, Color3.fromRGB(90, 115, 255))
				local v42 = ColorSequenceKeypoint.new(0.84, Color3.fromRGB(225, 80, 255))
				local new = ColorSequenceKeypoint.new
				local color = Color3.fromRGB
				tbl20[1] = v37
				tbl20[2] = v38
				tbl20[3] = v39
				tbl20[4] = v40
				tbl20[5] = v41
				tbl20[6] = v42

				do
					local values = table.pack(new(1, color(255, 70, 120)))
					table.move(values, 1, values.n, 7, tbl20)
				end

				tbl19.Color = colorSequence(tbl20)
				tbl19.Offset = Vector2.new(-1, 0)
				tbl19.Parent = TextLabel2
				tbl19.Rotation = 0
				local uiGradient = renderObject3(v36, "UIGradient", tbl19)

				local Frame3 = tbl:RenderObject("Frame", {
					AnchorPoint = Vector2.new(0.5, 1),
					BackgroundColor3 = Color3.fromRGB(45, 45, 45),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = frame,
					Position = UDim2.new(0.5, 0, 1, -4),
					Size = UDim2.new(1, -10, 0, 3),
					ZIndex = 85,
				})

				local Frame4 = tbl:RenderObject("Frame", {
					BackgroundColor3 = Color3.fromRGB(145, 200, 64),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Parent = Frame3,
					Position = UDim2.fromScale(0, 0),
					Size = UDim2.fromScale(1, 1),
					ZIndex = 86,
				})

				local tween = TweenService2:Create(uiGradient, TweenInfo.new(1.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Offset = Vector2.new(1, 0) })
				tween:Play()
				TweenService2:Create(TextLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0, TextStrokeTransparency = 0.72 }):Play()
				TweenService2:Create(TextLabel2, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0, TextStrokeTransparency = 0.72 }):Play()
				TweenService2:Create(Frame3, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.2 }):Play()
				TweenService2:Create(Frame4, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play()
				local tween2 = TweenService2:Create(Frame4, TweenInfo.new(n17, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.fromScale(0, 1) })
				tween2:Play()

				task.delay(n17, function()
					if arg.Unloaded or not frame.Parent then
						tween:Cancel()
						tween2:Cancel()
						return
					end

					local tweenInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					local tween3 = TweenService2:Create(TextLabel, tweenInfo, { TextTransparency = 1, TextStrokeTransparency = 1 })
					tween3:Play()
					TweenService2:Create(TextLabel2, tweenInfo, { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
					TweenService2:Create(Frame3, tweenInfo, { BackgroundTransparency = 1 }):Play()
					TweenService2:Create(Frame4, tweenInfo, { BackgroundTransparency = 1 }):Play()
					tween3.Completed:Wait()
					tween:Cancel()
					tween2:Cancel()

					if frame.Parent then
						frame:Destroy()
					end
				end)
			end

			mellstroyFeedback2.PlayHitSound = function(arg)
				if arg.Unloaded or not tbl2.HitSound then
					return
				end
				arg.Sound.SoundId = arg.SoundIds[tbl2.HitSoundName] or arg.SoundIds.Gamesense
				arg.Sound.Volume = tbl2.HitSoundVolume

				pcall(function()
					arg.Sound:Stop()
					arg.Sound.TimePosition = 0
					arg.Sound:Play()
				end)
			end

			mellstroyFeedback2.PulseHealthshot = function(arg)
				if arg.Unloaded or not tbl2.Healthshot then
					return
				end
				arg.PulseGeneration = arg.PulseGeneration + 1
				local pulseGeneration = arg.PulseGeneration
				local healthshotColor = tbl2.HealthshotColor
				local n17 = math.clamp(tonumber(tbl2.HealthshotDuration) or 1.5, 0.1, 10)
				arg.HealthshotEffect.Enabled = true
				arg.HealthshotEffect.Brightness = 0.08
				arg.HealthshotEffect.Contrast = 0.12
				arg.HealthshotEffect.Saturation = 0.32
				arg.HealthshotEffect.TintColor = healthshotColor
				arg.HealthshotFlash.BackgroundColor3 = healthshotColor
				arg.HealthshotFlash.BackgroundTransparency = 0.88
				TweenService2:Create(arg.HealthshotEffect, TweenInfo.new(n17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Color3.fromRGB(255, 255, 255) }):Play()
				TweenService2:Create(arg.HealthshotFlash, TweenInfo.new(n17 * 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play()

				task.delay(n17 + 0.05, function()
					if not arg.Unloaded and pulseGeneration == arg.PulseGeneration then
						arg.HealthshotEffect.Enabled = false
					end
				end)
			end

			mellstroyFeedback2.ConfirmHit = function(arg, arg2)
				if arg.Unloaded or not arg2 or arg2.Confirmed then
					return
				end
				arg2.Confirmed = true
				local v35 = string.lower(arg2.Weapon or "weapon")
				arg:Notify("hit player " .. arg:GetPlayerName(arg2.Player) .. " with " .. v35)
				arg:PlayHitSound()
				arg:PulseHealthshot()
				arg:SendTrashTalk()
			end

			mellstroyFeedback2.Tag = function(arg, arg2, arg3)
				if arg.Unloaded or not arg2 or arg2 == Players.LocalPlayer then
					return
				end
				local character = arg2.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health <= 0 then
					return
				end
				arg.Marks[humanoid] = { Player = arg2, Weapon = arg3, Deadline = os.clock() + (arg3 == "Knife" and 3 or 1.4) }
				if arg.Watched[humanoid] then
					return
				end

				arg.Watched[humanoid] = humanoid.Died:Connect(function()
					local v35 = arg.Marks[humanoid]
					arg.Marks[humanoid] = nil
					arg.Watched[humanoid] = nil
					local flag8

					if v35 then
						local deadline = v35.Deadline
						flag8 = os.clock() <= deadline
					else
						flag8 = v35
					end

					if flag8 then
						arg:ConfirmHit(v35)
					end
				end)
			end

			mellstroyFeedback2.Fling = function(arg, arg2)
				arg:Notify("flinged player " .. arg:GetPlayerName(arg2))
				arg:PlayHitSound()
				arg:PulseHealthshot()
				arg:SendTrashTalk()
			end

			mellstroyFeedback2.Test = function(arg)
				arg:Notify("visual feedback test")
				arg:PlayHitSound()
				arg:PulseHealthshot()
			end

			mellstroyFeedback2.Destroy = function(arg)
				if arg.Unloaded then
					return
				end
				arg.Unloaded = true
				arg.PulseGeneration = arg.PulseGeneration + 1

				for _, v35 in pairs(arg.Watched) do
					pcall(function()
						v35:Disconnect()
					end)
				end

				for _, v35 in ipairs({ arg.Sound, arg.HealthshotEffect, arg.HealthshotFlash, arg.NotificationHolder }) do
					if v35 then
						pcall(v35.Destroy, v35)
					end
				end

				if getgenv().__MellstroyFeedback == arg then
					getgenv().__MellstroyFeedback = nil
				end
			end

			getgenv().__MellstroyFeedback = mellstroyFeedback2

			task.defer(function()
				if not mellstroyFeedback2.Unloaded then
					mellstroyFeedback2:NotifyDiscordInvite()
				end
			end)

			v18:CreateToggle({
				Name = "Notificações",
				State = true,
				Callback = function(arg)
					tbl2.Notifications = arg == true
				end,
			})

			v18:CreateSlider({
				Name = "Tamanho das notificações",
				State = 19,
				Min = 12,
				Max = 26,
				Decimals = 1,
				Suffix = "px",
				Callback = function(notificationSize)
					tbl2.NotificationSize = notificationSize
				end,
			})

			v18:CreateSlider({
				Name = "Duração das notificações",
				State = 3,
				Min = 1,
				Max = 8,
				Decimals = 0.1,
				Suffix = "s",
				Callback = function(notificationDuration)
					tbl2.NotificationDuration = notificationDuration
				end,
			})

			v18:CreateColorpicker({
				Name = "Cor das notificações",
				State = Color3.fromRGB(255, 255, 255),
				Callback = function(notificationColor)
					tbl2.NotificationColor = notificationColor
				end,
			})

			v18:CreateToggle({
				Name = "Som de acerto",
				State = false,
				Callback = function(arg)
					tbl2.HitSound = arg == true
				end,
			})

			v18:CreateDropdown({
				Name = "Som de acerto",
				Options = mellstroyFeedback2.SoundNames,
				State = 2,
				Callback = function(arg)
					tbl2.HitSoundName = mellstroyFeedback2.SoundNames[arg] or "Gamesense"
				end,
			})

			v18:CreateSlider({
				Name = "Volume do som de acerto",
				State = 100,
				Min = 0,
				Max = 500,
				Decimals = 1,
				Suffix = "%",
				Callback = function(arg)
					tbl2.HitSoundVolume = arg / 100
				end,
			})

			v18:CreateToggle({
				Name = "Efeito de vida ao eliminar",
				State = false,
				Callback = function(arg)
					tbl2.Healthshot = arg == true
				end,
			})

			v18:CreateSlider({
				Name = "Duração do efeito de vida",
				State = 1.5,
				Min = 0.25,
				Max = 5,
				Decimals = 0.1,
				Suffix = "s",
				Callback = function(healthshotDuration)
					tbl2.HealthshotDuration = healthshotDuration
				end,
			})

			v18:CreateColorpicker({
				Name = "Cor do efeito de vida",
				State = Color3.fromRGB(110, 255, 175),
				Callback = function(healthshotColor)
					tbl2.HealthshotColor = healthshotColor
				end,
			})

			v18:CreateButton({
				Name = "Testar aviso",
				Callback = function()
					mellstroyFeedback2:Test()
				end,
			})

			v.CleanupCallbacks[#v.CleanupCallbacks + 1] = function()
				mellstroyFeedback2:Destroy()
			end
		end

		tbl2.SetupFeedback()

		local function fn57(arg)
			arg.BorderSizePixel = arg.BorderSizePixel or 0
			arg.Parent = arg.Parent or Frame
			arg.ZIndex = arg.ZIndex or 50
			return tbl:RenderObject("Frame", arg)
		end

		local function fn58(arg, arg2, arg3)
			return tbl:RenderObject("TextLabel", {
				Name = arg,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = arg3 or v33,
				PreserveTextStyle = true,
				Parent = arg2 or Frame,
				Size = UDim2.fromOffset(160, 14),
				Text = "",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 12,
				TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
				TextStrokeTransparency = 0,
				TextXAlignment = "Center",
				Visible = false,
				ZIndex = 54,
			})
		end

		local function fn59(V,g,K,P,M,S)if not S then V.Visible=false;return;end;S=K-g;local _=S.Magnitude;if _<=0.5 then V.Visible=false;return;end;V.AnchorPoint=Vector2.new(0.5,0.5);V.BackgroundColor3=M;V.Position=UDim2.fromOffset((g.X+K.X)*0.5,(g.Y+K.Y)*0.5);if math.abs(S.Y)<0.001 then V.Rotation=0;V.Size=UDim2.fromOffset(_,P);elseif math.abs(S.X)<0.001 then V.Rotation=0;V.Size=UDim2.fromOffset(P,_);else V.Rotation=math.deg(math.atan2(S.Y,S.X));V.Size=UDim2.fromOffset(_,P);end;V.Visible=true;end

		local tbl19 = {
			{ "Head", "UpperTorso" },
			{ "Head", "Torso" },
			{ "UpperTorso", "LowerTorso" },
			{ "Torso", "HumanoidRootPart" },
			{ "UpperTorso", "LeftUpperArm" },
			{ "LeftUpperArm", "LeftLowerArm" },
			{ "LeftLowerArm", "LeftHand" },
			{ "UpperTorso", "RightUpperArm" },
			{ "RightUpperArm", "RightLowerArm" },
			{ "RightLowerArm", "RightHand" },
			{ "LowerTorso", "LeftUpperLeg" },
			{ "LeftUpperLeg", "LeftLowerLeg" },
			{ "LeftLowerLeg", "LeftFoot" },
			{ "LowerTorso", "RightUpperLeg" },
			{ "RightUpperLeg", "RightLowerLeg" },
			{ "RightLowerLeg", "RightFoot" },
			{ "Torso", "Left Arm" },
			{ "Torso", "Right Arm" },
			{ "HumanoidRootPart", "Left Leg" },
			{ "HumanoidRootPart", "Right Leg" },
		}

		local tbl20 = {}

		local function fn60(arg)
			if arg == Players.LocalPlayer or tbl20[arg] then
				return
			end

			local v34 = fn57({
				Name = "Box_" .. arg.Name,
				BackgroundTransparency = 1,
				ClipsDescendants = false,
				Visible = false,
				ZIndex = 51,
			})

			local v35 = fn57({
				Name = "VillosusBoxHolder",
				BackgroundTransparency = 1,
				Parent = v34,
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 52,
			})

			local v36 = fn57({
				Name = "VillosusInnerOutlineHolder",
				BackgroundTransparency = 1,
				Parent = v34,
				Position = UDim2.fromOffset(2, 2),
				Size = UDim2.new(1, -4, 1, -4),
				ZIndex = 51,
			})

			local UIStroke = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.BoxColor,
				Enabled = false,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = v35,
				Thickness = 1,
			})

			local UIStroke2 = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.BoxOutlineColor,
				Enabled = false,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = v34,
				Thickness = 1,
			})

			local UIStroke3 = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.BoxOutlineColor,
				Enabled = false,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = v36,
				Thickness = 1,
			})

			local v37 = fn57({
				Name = "ImageFill",
				BackgroundColor3 = tbl2.EnemyColor,
				BackgroundTransparency = tbl2.ImageTransparency,
				ClipsDescendants = true,
				Parent = v35,
				Size = UDim2.fromScale(1, 1),
				Visible = false,
				ZIndex = 51,
			})

			local new = NumberSequenceKeypoint.new

			local UIGradient = tbl:RenderObject("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 25)),
				}),
				Enabled = false,
				Parent = v37,
				Rotation = 90,
				Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), new(1, 0.7) }),
			})

			local UIStroke4 = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.EnemyColor,
				Enabled = false,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = fn57({
					Name = "ImageGlow",
					BackgroundTransparency = 1,
					Parent = v34,
					Size = UDim2.fromScale(1, 1),
					Visible = false,
					ZIndex = 50,
				}),
				Thickness = 6,
				Transparency = 0.72,
			})

			local v38 = fn57({ Name = "HealthOutline", BackgroundColor3 = Color3.fromRGB(8, 8, 8), Visible = false, ZIndex = 52 })

			local UIStroke5 = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.HealthOutlineColor,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = v38,
				Thickness = 1,
			})

			local v39 = fn57({
				Name = "HealthBackground",
				BackgroundColor3 = Color3.fromRGB(8, 8, 8),
				ClipsDescendants = true,
				Parent = v38,
				Position = UDim2.fromOffset(0, 1),
				Size = UDim2.new(1, 0, 1, -2),
				Visible = true,
				ZIndex = 53,
			})

			local v40 = fn57({
				Name = "Vida",
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = tbl2.HealthColor,
				Parent = v39,
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.fromScale(1, 1),
				Visible = true,
				ZIndex = 54,
			})

			local UIGradient2 = tbl:RenderObject("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, tbl2.HealthGradientColor),
					ColorSequenceKeypoint.new(1, tbl2.HealthColor),
				}),
				Enabled = false,
				Parent = v40,
				Rotation = 90,
			})

			local v41 = fn57({
				Name = "HealthMask",
				BackgroundColor3 = Color3.fromRGB(8, 8, 8),
				Parent = v39,
				Position = UDim2.fromScale(0, 0),
				Size = UDim2.fromScale(1, 0),
				Visible = true,
				ZIndex = 55,
			})

			local v42 = fn57({ Name = "ArmorOutline", BackgroundColor3 = Color3.fromRGB(8, 8, 8), Visible = false, ZIndex = 52 })

			local UIStroke6 = tbl:RenderObject("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = tbl2.ArmorOutlineColor,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Parent = v42,
				Thickness = 1,
			})

			local v43 = fn57({
				Name = "ArmorBackground",
				BackgroundColor3 = Color3.fromRGB(8, 8, 8),
				ClipsDescendants = true,
				Parent = v42,
				Position = UDim2.fromOffset(0, 1),
				Size = UDim2.new(1, 0, 1, -2),
				Visible = true,
				ZIndex = 53,
			})

			local v44 = fn57({
				Name = "Armor",
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = tbl2.ArmorColor,
				Parent = v43,
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.fromScale(1, 1),
				Visible = true,
				ZIndex = 54,
			})

			local UIGradient3 = tbl:RenderObject("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, tbl2.ArmorGradientColor),
					ColorSequenceKeypoint.new(1, tbl2.ArmorColor),
				}),
				Enabled = false,
				Parent = v44,
				Rotation = 90,
			})

			local v45 = fn57({
				Name = "ArmorMask",
				BackgroundColor3 = Color3.fromRGB(8, 8, 8),
				Parent = v43,
				Position = UDim2.fromScale(0, 0),
				Size = UDim2.fromScale(1, 0),
				Visible = true,
				ZIndex = 55,
			})

			local v46 = table.create(#tbl19)

			for i = 1, #tbl19 do
				v46[i] = fn57({ Name = "Skeleton" .. i, BackgroundColor3 = tbl2.EnemyColor, Visible = false, ZIndex = 53 })
			end

			local Highlight = tbl:RenderObject("Highlight", {
				DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
				Enabled = false,
				FillColor = tbl2.ChamsColor,
				FillTransparency = 0.55,
				OutlineColor = tbl2.EnemyColor,
				OutlineTransparency = 0,
				Parent = ScreenGui,
			})

			local v47 = fn57({
				Name = "Radar_" .. arg.Name,
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = tbl2.EnemyColor,
				Size = UDim2.fromOffset(4, 4),
				Visible = false,
				ZIndex = 58,
			})

			tbl:RenderObject("UICorner", { CornerRadius = UDim.new(1, 0), Parent = v47 })

			local v48 = fn57({
				Name = "HeadDot",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = tbl2.EnemyColor,
				Size = UDim2.fromOffset(5, 5),
				Visible = false,
				ZIndex = 54,
			})

			tbl:RenderObject("UICorner", { CornerRadius = UDim.new(1, 0), Parent = v48 })
			local v49 = fn58("HealthText_" .. arg.Name, v38)
			v49.AnchorPoint = Vector2.new(0.5, 0.5)
			v49.Size = UDim2.fromOffset(50, 14)
			v49.ZIndex = 56

			tbl20[arg] = {
				Player = arg,
				Box = v34,
				BoxHolder = v35,
				BoxOutlineHolder = v36,
				BoxStroke = UIStroke,
				BoxOutline = UIStroke2,
				BoxInnerOutline = UIStroke3,
				Fill = v37,
				FillGradient = UIGradient,
				GlowStroke = UIStroke4,
				HealthOutline = v38,
				HealthStroke = UIStroke5,
				HealthBackground = v39,
				Health = v40,
				HealthGradient = UIGradient2,
				HealthMask = v41,
				ArmorOutline = v42,
				ArmorStroke = UIStroke6,
				ArmorBackground = v43,
				Armor = v44,
				ArmorGradient = UIGradient3,
				ArmorMask = v45,
				Name = fn58("Name_" .. arg.Name),
				HealthText = v49,
				Distance = fn58("Distance_" .. arg.Name),
				Weapon = fn58("Weapon_" .. arg.Name),
				Flags = fn58("Flags_" .. arg.Name),
				Arrow = fn58("Arrow_" .. arg.Name, nil, font),
				ToolIcon = tbl:RenderObject("ImageLabel", {
					Name = "ToolIcon_" .. arg.Name,
					BackgroundTransparency = 1,
					Parent = Frame,
					Size = UDim2.fromOffset(40, 16),
					Visible = false,
					ZIndex = 54,
				}),
				Tracer = fn57({ Name = "Tracer_" .. arg.Name, Visible = false, ZIndex = 52 }),
				HeadDot = v48,
				Skeleton = v46,
				Highlight = Highlight,
				RadarDot = v47,
				Materials = {},
				MaterialConnections = {},
				MaterialSignature = nil,
				MaterialCharacter = nil,
				MaterialDirty = true,
				SmoothedHealth = nil,
				SmoothedArmor = nil,
				Humanoid = nil,
				DisplayDistanceType = nil,
			}
		end

		local function fn61(arg)
			local v34 = tbl20[arg]
			if not v34 then
				return
			end

			for _, materialConnection in ipairs(v34.MaterialConnections) do
				materialConnection:Disconnect()
			end

			table.clear(v34.MaterialConnections)

			for k, material in pairs(v34.Materials) do
				if k.Parent then
					k.Material = material.Material
					k.Color = material.Color
					k.Transparency = material.Transparency
					k.Reflectance = material.Reflectance

					if k:IsA("MeshPart") and material.TextureID ~= nil then
						k.TextureID = material.TextureID
					end
				end
			end

			if v34.Humanoid and v34.Humanoid.Parent and v34.DisplayDistanceType then
				v34.Humanoid.DisplayDistanceType = v34.DisplayDistanceType
			end

			for k, v35 in pairs(v34) do
				if typeof(v35) == "Instance" and k ~= "Player" and k ~= "Humanoid" then
					v35:Destroy()
				elseif k == "Skeleton" then
					for _, v36 in ipairs(v35) do
						v36:Destroy()
					end
				end
			end

			tbl20[arg] = nil
		end

		local v34 = fn57({
			Name = "Radar",
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BackgroundTransparency = 0.2,
			BorderColor3 = Color3.fromRGB(80, 80, 80),
			BorderSizePixel = 1,
			Position = UDim2.new(1, -20, 0, 20),
			Size = UDim2.fromOffset(130, 130),
			Visible = false,
			ZIndex = 56,
		})

		local v35 = fn57({
			Name = "RadarCenter",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(145, 200, 64),
			Parent = v34,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(5, 5),
			Visible = true,
			ZIndex = 59,
		})

		tbl:RenderObject("UICorner", { CornerRadius = UDim.new(1, 0), Parent = v35 })

		local v36 = fn57({
			Name = "RagebotFOV",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 55,
		})

		tbl:RenderObject("UICorner", { CornerRadius = UDim.new(1, 0), Parent = v36 })
		tbl:RenderObject("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Parent = v36, Thickness = 1, Transparency = 0.2 })
		local v37 = table.create(4)
		local v38 = table.create(4)

		for i = 1, 4 do
			v38[i] = fn57({
				Name = "CrosshairOutline" .. i,
				BackgroundColor3 = tbl2.CrosshairOutlineColor,
				Visible = false,
				ZIndex = 59,
			})

			v37[i] = fn57({
				Name = "CrosshairLine" .. i,
				BackgroundColor3 = tbl2.CrosshairColor,
				Visible = false,
				ZIndex = 60,
			})
		end

		local CrosshairWatermarkBase = fn58("CrosshairWatermarkBase", nil, tbl2.CrosshairWatermarkFontFace)
		CrosshairWatermarkBase.Text = "LCK"
		CrosshairWatermarkBase.TextColor3 = Color3.fromRGB(235, 235, 235)
		CrosshairWatermarkBase.TextSize = tbl2.CrosshairWatermarkSize
		CrosshairWatermarkBase.TextXAlignment = Enum.TextXAlignment.Left
		CrosshairWatermarkBase.ZIndex = 61
		local CrosshairWatermarkHook = fn58("CrosshairWatermarkHook", nil, tbl2.CrosshairWatermarkFontFace)
		CrosshairWatermarkHook.Text = "hook"
		CrosshairWatermarkHook.TextColor3 = Color3.fromRGB(255, 255, 255)
		CrosshairWatermarkHook.TextSize = tbl2.CrosshairWatermarkSize
		CrosshairWatermarkHook.TextXAlignment = Enum.TextXAlignment.Left
		CrosshairWatermarkHook.ZIndex = 61
		local v39 = tbl
		local renderObject = v39.RenderObject
		local tbl21 = {}
		local colorSequence = ColorSequence.new
		local tbl22 = {}
		local v40 = ColorSequenceKeypoint.new(0, tbl2.CrosshairWatermarkColor)
		local v41 = ColorSequenceKeypoint.new(0.42, tbl2.CrosshairWatermarkColor)
		local v42 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255))
		local v43 = ColorSequenceKeypoint.new(0.58, tbl2.CrosshairWatermarkColor)
		local new = ColorSequenceKeypoint.new
		local crosshairWatermarkColor = tbl2.CrosshairWatermarkColor
		tbl22[1] = v40
		tbl22[2] = v41
		tbl22[3] = v42
		tbl22[4] = v43

		do
			local values = table.pack(new(1, crosshairWatermarkColor))
			table.move(values, 1, values.n, 5, tbl22)
		end

		tbl21.Color = colorSequence(tbl22)
		tbl21.Offset = Vector2.new(-1, 0)
		tbl21.Parent = CrosshairWatermarkHook
		tbl21.Rotation = 0
		local uiGradient = renderObject(v39, "UIGradient", tbl21)

		fn57({
			Name = "AspectLeft",
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			Position = UDim2.fromScale(0, 0),
			Visible = false,
			ZIndex = 70,
		})

		fn57({
			Name = "AspectRight",
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			Position = UDim2.fromScale(1, 0),
			Visible = false,
			ZIndex = 70,
		})

		local Lighting = game:GetService("Lighting")

		local tbl23 = {
			Ambient = Lighting.Ambient,
			OutdoorAmbient = Lighting.OutdoorAmbient,
			Brightness = Lighting.Brightness,
			ClockTime = Lighting.ClockTime,
			FogStart = Lighting.FogStart,
			FogEnd = Lighting.FogEnd,
			GlobalShadows = Lighting.GlobalShadows,
		}

		local tbl24 = {}

		local function fn62(arg)
			if not arg then
				return
			end

			for k, v44 in pairs(arg) do
				Lighting[k] = v44
			end

			table.clear(arg)
		end

		tbl2.AmbientColor = tbl23.Ambient
		tbl2.OutdoorAmbientColor = tbl23.OutdoorAmbient

		local tbl25 = {
			Camera = workspace.CurrentCamera,
			FOV = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70,
			FOVApplied = false,
			ZoomApplied = false,
		}

		local tbl26 = {}
		local ColorCorrectionEffect = tbl:RenderObject("ColorCorrectionEffect", { Name = "MellstroyColorCorrection", Enabled = true, Parent = Lighting })
		local BloomEffect = tbl:RenderObject("BloomEffect", { Name = "MellstroyBloom", Enabled = true, Intensity = 0, Parent = Lighting, Size = 24, Threshold = 1 })
		local BlurEffect = tbl:RenderObject("BlurEffect", { Name = "MellstroyBlur", Enabled = true, Parent = Lighting, Size = 0 })

		local Atmosphere = tbl:RenderObject("Atmosphere", {
			Name = "MellstroyAtmosphere",
			Color = tbl2.AtmosphereColor,
			Decay = tbl2.AtmosphereDecay,
			Density = tbl2.AtmosphereDensity,
			Glare = tbl2.AtmosphereGlare,
			Haze = tbl2.AtmosphereHaze,
			Offset = tbl2.AtmosphereOffset,
		})

		local tbl27 = {}

		local function fn63()
			local fullBright = tbl2.FullBright or tbl2.NightMode

			local tbl28 = {
				Ambient = fullBright or tbl2.Ambient,
				OutdoorAmbient = fullBright or tbl2.Ambient,
				Brightness = fullBright,
				GlobalShadows = fullBright,
				ClockTime = fullBright or tbl2.WorldTime,
				FogStart = tbl2.RemoveFog,
				FogEnd = tbl2.RemoveFog,
			}

			for k, v44 in pairs(tbl28) do
				local v45 = tbl24[k]

				if v44 and v45 == nil then
					tbl24[k] = Lighting[k]
				elseif not v44 and v45 ~= nil then
					Lighting[k] = v45
					tbl24[k] = nil
				end
			end

			if tbl2.FullBright then
				Lighting.Ambient = Color3.fromRGB(255, 255, 255)
				Lighting.OutdoorAmbient = Lighting.Ambient
				Lighting.Brightness = 3
				Lighting.GlobalShadows = false
				Lighting.ClockTime = 14
			elseif tbl2.NightMode then
				Lighting.Ambient = Color3.fromRGB(45, 45, 60)
				Lighting.OutdoorAmbient = Lighting.Ambient
				Lighting.Brightness = 1
				Lighting.GlobalShadows = true
				Lighting.ClockTime = 0
			else
				if tbl2.Ambient then
					Lighting.Ambient = tbl2.AmbientColor
					Lighting.OutdoorAmbient = tbl2.OutdoorAmbientColor
				end

				if tbl2.WorldTime then
					Lighting.ClockTime = tbl2.WorldTimeValue
				end
			end

			if tbl2.RemoveFog then
				Lighting.FogStart = 1000000
				Lighting.FogEnd = 1000000
			end

			ColorCorrectionEffect.Saturation = tbl2.Saturation / 100
			ColorCorrectionEffect.Contrast = tbl2.Contrast / 100
			ColorCorrectionEffect.TintColor = tbl2.Tint and tbl2.TintColor or Color3.fromRGB(255, 255, 255)
			BloomEffect.Intensity = tbl2.Bloom / 10
			BlurEffect.Size = tbl2.Blur

			if tbl2.Atmosphere then
				Atmosphere.Color = tbl2.AtmosphereColor
				Atmosphere.Decay = tbl2.AtmosphereDecay
				Atmosphere.Density = tbl2.AtmosphereDensity
				Atmosphere.Glare = tbl2.AtmosphereGlare
				Atmosphere.Haze = tbl2.AtmosphereHaze
				Atmosphere.Offset = tbl2.AtmosphereOffset
				Atmosphere.Parent = Lighting
			else
				Atmosphere.Parent = nil
			end

			if tbl2.DisablePostProcessing then
				for _, child in ipairs(Lighting:GetChildren()) do
					if child:IsA("PostEffect") and child ~= ColorCorrectionEffect and child ~= BloomEffect and child ~= BlurEffect then
						if tbl26[child] == nil then
							tbl26[child] = child.Enabled
						end

						child.Enabled = false
					end
				end
			else
				for k, v44 in pairs(tbl26) do
					if k.Parent then
						k.Enabled = v44
					end

					tbl26[k] = nil
				end
			end

			if tbl2.RemoveSkybox then
				for _, child in ipairs(Lighting:GetChildren()) do
					if child:IsA("Sky") then
						tbl27[child] = Lighting
						child.Parent = nil
					end
				end
			else
				for k, v44 in pairs(tbl27) do
					k.Parent = v44
					tbl27[k] = nil
				end
			end
		end

		local v44 = nil

		local function fn64()
			local v45 = v44
			local camera = v44

			if v45 then
				camera = v45.Camera
			end

			if camera and v45.Camera.Parent then
				v45.Camera.CameraType = v45.Type
				v45.Camera.CFrame = v45.CFrame
			end

			v44 = nil
		end

		local function fn65(arg)
			for _, materialConnection in ipairs(arg.MaterialConnections) do
				materialConnection:Disconnect()
			end

			table.clear(arg.MaterialConnections)

			for k, material in pairs(arg.Materials) do
				if k.Parent then
					k.Material = material.Material
					k.Color = material.Color
					k.Transparency = material.Transparency
					k.Reflectance = material.Reflectance

					if k:IsA("MeshPart") and material.TextureID ~= nil then
						k.TextureID = material.TextureID
					end
				end

				arg.Materials[k] = nil
			end

			arg.MaterialSignature = nil
			arg.MaterialCharacter = nil
			arg.MaterialDirty = true
		end

		local function fn66(arg, materialCharacter, color)
			if not tbl2.Material then
				fn65(arg)
				return
			end
			local forceField = tbl2.MaterialName == "ForceField" and Enum.Material.ForceField or Enum.Material.Neon
			local concat = table.concat
			local tbl28 = {}
			local materialName = tbl2.MaterialName
			local str = tostring(color)
			local v45 = tostring
			local materialTransparency = tbl2.MaterialTransparency
			tbl28[1] = materialName
			tbl28[2] = str

			do
				local values = table.pack(v45(materialTransparency))
				table.move(values, 1, values.n, 3, tbl28)
			end

			local v46 = concat(tbl28, "|")
			if arg.MaterialCharacter == materialCharacter and arg.MaterialSignature == v46 and not arg.MaterialDirty then
				return
			end
			fn65(arg)
			arg.MaterialCharacter = materialCharacter
			arg.MaterialSignature = v46

			arg.MaterialConnections[1] = materialCharacter.DescendantAdded:Connect(function()
				arg.MaterialDirty = true
			end)

			arg.MaterialConnections[2] = materialCharacter.DescendantRemoving:Connect(function()
				arg.MaterialDirty = true
			end)

			for _, descendant in ipairs(materialCharacter:GetDescendants()) do
				if descendant:IsA("BasePart") then
					arg.Materials[descendant] = {
						Material = descendant.Material,
						Color = descendant.Color,
						Transparency = descendant.Transparency,
						Reflectance = descendant.Reflectance,
						TextureID = descendant:IsA("MeshPart") and descendant.TextureID or nil,
					}

					descendant.Material = descendant.Name == "Head" and Enum.Material.ForceField or forceField
					descendant.Color = color

					if descendant.Transparency < 1 then
						descendant.Transparency = tbl2.MaterialTransparency
					end

					if descendant:IsA("MeshPart") then
						descendant.TextureID = ""
					end
				end
			end

			arg.MaterialDirty = false
		end

		local function fn67(arg, arg2, arg3)
			arg.Box.Visible = false
			arg.BoxStroke.Enabled = false
			arg.BoxOutline.Enabled = false
			arg.BoxInnerOutline.Enabled = false
			arg.GlowStroke.Enabled = false
			arg.HealthOutline.Visible = false
			arg.ArmorOutline.Visible = false
			arg.Name.Visible = false
			arg.HealthText.Visible = false
			arg.Distance.Visible = false
			arg.Weapon.Visible = false
			arg.ToolIcon.Visible = false
			arg.Flags.Visible = false
			arg.Arrow.Visible = false
			arg.Tracer.Visible = false
			arg.HeadDot.Visible = false

			if not arg3 then
				arg.Highlight.Enabled = false
			end

			arg.RadarDot.Visible = false

			for _, v45 in ipairs(arg.Skeleton) do
				v45.Visible = false
			end

			if arg2 then
				fn65(arg)
			end
		end

		local function fn68(arg)
			local attribute = arg:GetAttribute("Armor")
			if type(attribute) == "number" then
				return math.clamp(attribute / 100, 0, 1)
			end
			local bodyEffects = arg:FindFirstChild("BodyEffects")
			bodyEffects = bodyEffects and bodyEffects:FindFirstChild("Armor")
			if bodyEffects and bodyEffects:IsA("NumberValue") then
				return math.clamp(bodyEffects.Value / 100, 0, 1)
			end
			return 0
		end

		local tbl28 = {
			Vector3.new(-1, -1, -1),
			Vector3.new(-1, 1, -1),
			Vector3.new(-1, 1, 1),
			Vector3.new(-1, -1, 1),
			Vector3.new(1, -1, -1),
			Vector3.new(1, 1, -1),
			Vector3.one,
			Vector3.new(1, -1, 1),
		}

		local tbl29 = {
			Head = true,
			Torso = true,
			["Left Arm"] = true,
			["Right Arm"] = true,
			["Left Leg"] = true,
			["Right Leg"] = true,
			UpperTorso = true,
			LowerTorso = true,
			LeftHand = true,
			LeftLowerArm = true,
			LeftUpperArm = true,
			RightHand = true,
			RightLowerArm = true,
			RightUpperArm = true,
			LeftFoot = true,
			LeftLowerLeg = true,
			LeftUpperLeg = true,
			RightFoot = true,
			RightLowerLeg = true,
			RightUpperLeg = true,
		}

		local function fn69(arg)
			local vector3 = nil
			local vector4 = nil

			for _, child in ipairs(arg:GetChildren()) do
				if child:IsA("BasePart") and tbl29[child.Name] then
					local cFrame = child.CFrame
					local size = child.Size
					local position = (cFrame - size * 0.5).Position
					local position2 = (cFrame + size * 0.5).Position

					if vector3 then
						local min = math.min
						local z = vector3.Z
						local z2 = position.Z
						vector3 = Vector3.new(math.min(vector3.X, position.X), math.min(vector3.Y, position.Y), min(z, z2))
						local max = math.max
						local z3 = vector4.Z
						local z4 = position2.Z
						vector4 = Vector3.new(math.max(vector4.X, position2.X), math.max(vector4.Y, position2.Y), max(z3, z4))
					else
						vector3 = position
						vector4 = position2
					end
				end
			end

			if not vector3 then
				return nil
			end
			local n17 = (vector3 + vector4) * 0.5
			local vector5 = Vector3.new(n17.X, n17.Y, vector4.Z)
			return CFrame.new(n17, vector5), vector4 - vector3
		end

		local function fn70(arg, arg2, arg3)
			local n17 = arg3 * 0.5
			local huge = math.huge
			local huge2 = math.huge
			local n18 = -math.huge
			local n19 = -math.huge

			for i = 1, #tbl28 do
				local v45 = arg:WorldToViewportPoint((arg2 + n17 * tbl28[i]).Position)
				huge = math.min(huge, v45.X)
				huge2 = math.min(huge2, v45.Y)
				n18 = math.max(n18, v45.X)
				n19 = math.max(n19, v45.Y)
			end

			local viewportSize = arg.ViewportSize
			local n20 = math.min(huge, viewportSize.X)
			local n21 = math.min(huge2, viewportSize.Y)
			return n20, n21, math.max(n18, 0) - n20, math.max(n19, 0) - n21
		end

		local function fn71(arg)
			for _, child in ipairs(arg:GetChildren()) do
				if child:IsA("Tool") then
					return child
				end
			end

			return nil
		end

		local function fn72(arg, arg2)
			local player = arg.Player
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local v45 = character and fn18(character)

			if humanoid ~= arg.Humanoid then
				if arg.Humanoid and arg.Humanoid.Parent and arg.DisplayDistanceType then
					arg.Humanoid.DisplayDistanceType = arg.DisplayDistanceType
				end

				arg.Humanoid = humanoid
				arg.DisplayDistanceType = humanoid and humanoid.DisplayDistanceType or nil
			end

			if humanoid then
				humanoid.DisplayDistanceType = tbl2.HideNametags and Enum.HumanoidDisplayDistanceType.None or arg.DisplayDistanceType
			end

			local v46 = fn12(player)

			if not (tbl2.Enabled and not v46.DisableVisuals and character and humanoid and v45 and humanoid.Health > 0) then
				arg.Box.Visible = false
				arg.BoxStroke.Enabled = false
				arg.BoxOutline.Enabled = false
				arg.BoxInnerOutline.Enabled = false
				arg.HealthOutline.Visible = false
				arg.ArmorOutline.Visible = false
				arg.Name.Visible = false
				arg.HealthText.Visible = false
				arg.Distance.Visible = false
				arg.Weapon.Visible = false
				arg.ToolIcon.Visible = false
				arg.Flags.Visible = false
				arg.Arrow.Visible = false
				arg.Tracer.Visible = false
				arg.HeadDot.Visible = false
				arg.Highlight.Enabled = false
				arg.RadarDot.Visible = false

				for _, v47 in ipairs(arg.Skeleton) do
					v47.Visible = false
				end

				fn65(arg)
				return
			end

			local magnitude = (arg2.CFrame.Position - v45.Position).Magnitude

			if tbl2.MaxDistance < magnitude then
				arg.Box.Visible = false
				arg.Highlight.Enabled = false
				arg.Arrow.Visible = false
				arg.RadarDot.Visible = false

				for _, v47 in pairs(arg) do
					if typeof(v47) == "Instance" and v47:IsA("GuiObject") then
						v47.Visible = false
					end
				end

				for _, v47 in ipairs(arg.Skeleton) do
					v47.Visible = false
				end

				fn65(arg)
				return
			end

			local enemyColor = fn9(player) or tbl2.EnemyColor
			local head = character:FindFirstChild("Head") or v45
			local v47, v48 = arg2:WorldToViewportPoint(head.Position + Vector3.new(0, 0.8, 0))
			local v49, flag8 = arg2:WorldToViewportPoint(v45.Position - Vector3.new(0, 3.2, 0))
			flag8 = v48 and flag8 and v47.Z > 0 and v49.Z > 0
			arg.Highlight.Adornee = character
			arg.Highlight.Enabled = tbl2.Highlight or tbl2.Chams
			arg.Highlight.FillColor = tbl2.ChamsColor
			arg.Highlight.FillTransparency = tbl2.Chams and 0.35 or 0.7
			arg.Highlight.OutlineColor = enemyColor
			arg.Highlight.OutlineTransparency = tbl2.Highlight and 0 or 1
			arg.Highlight.DepthMode = tbl2.BehindWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded

			if tbl2.Material then
				local forceField = tbl2.MaterialName == "ForceField" and Enum.Material.ForceField or Enum.Material.Neon

				for _, descendant in ipairs(character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if not arg.Materials[descendant] then
							arg.Materials[descendant] = { Material = descendant.Material, Color = descendant.Color }
						end

						descendant.Material = forceField
						descendant.Color = tbl2.ChamsColor
					end
				end
			else
				fn65(arg)
			end

			if not flag8 then
				arg.Box.Visible = false
				arg.HealthOutline.Visible = false
				arg.ArmorOutline.Visible = false
				arg.Name.Visible = false
				arg.HealthText.Visible = false
				arg.Distance.Visible = false
				arg.Weapon.Visible = false
				arg.ToolIcon.Visible = false
				arg.Flags.Visible = false
				arg.Tracer.Visible = false
				arg.HeadDot.Visible = false

				for _, v50 in ipairs(arg.Skeleton) do
					v50.Visible = false
				end

				if tbl2.Offscreen then
					local v50 = arg2:WorldToViewportPoint(v45.Position)
					local n17 = arg2.ViewportSize * 0.5
					local n18 = Vector2.new(v50.X, v50.Y) - n17

					if v50.Z < 0 then
						n18 = -n18
					end

					if n18.Magnitude < 0.001 then
						n18 = Vector2.new(0, -1)
					end

					local n19 = tbl2.ArrowRange / 100
					local n20 = n17 + n18.Unit * math.min(arg2.ViewportSize.X, arg2.ViewportSize.Y) * n19
					arg.Arrow.AnchorPoint = Vector2.new(0.5, 0.5)
					arg.Arrow.Position = UDim2.fromOffset(n20.X, n20.Y)
					arg.Arrow.Rotation = math.deg(math.atan2(n18.Y, n18.X)) + 90
					arg.Arrow.Size = UDim2.fromOffset(tbl2.ArrowSize * 2, tbl2.ArrowSize * 2)
					arg.Arrow.Text = "▲"
					arg.Arrow.TextColor3 = enemyColor
					arg.Arrow.TextSize = tbl2.ArrowSize
					arg.Arrow.Visible = true
				else
					arg.Arrow.Visible = false
				end
			else
				arg.Arrow.Visible = false
				local n17 = math.max(math.abs(v49.Y - v47.Y), 20)
				local n18 = n17 * 0.55
				local n19 = v47.X - n18 * 0.5
				local n20 = math.min(v47.Y, v49.Y)
				arg.Box.Position = UDim2.fromOffset(n19, n20)
				arg.Box.Size = UDim2.fromOffset(n18, n17)
				arg.Box.Visible = tbl2.Box or tbl2.ImageFill
				arg.Fill.BackgroundColor3 = enemyColor
				arg.Fill.BackgroundTransparency = tbl2.ImageFill and tbl2.ImageTransparency or 1
				arg.Fill.Visible = tbl2.Box or tbl2.ImageFill
				arg.GlowStroke.Enabled = false
				arg.BoxStroke.Color = tbl2.BoxColor
				arg.BoxStroke.Enabled = tbl2.Box
				arg.BoxOutline.Color = tbl2.BoxOutlineColor
				arg.BoxOutline.Enabled = tbl2.Box and tbl2.BoxOutline
				arg.BoxInnerOutline.Color = tbl2.BoxOutlineColor
				arg.BoxInnerOutline.Enabled = tbl2.Box and tbl2.BoxOutline
				local n21 = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
				arg.HealthOutline.Position = UDim2.fromOffset(n19 - 6, n20)
				arg.HealthOutline.Size = UDim2.fromOffset(4, n17)
				arg.HealthOutline.Visible = tbl2.HealthBar
				arg.Health.BackgroundColor3 = tbl2.HealthColor
				arg.Health.Position = UDim2.fromOffset(1, n17 - 1)
				arg.Health.Size = UDim2.fromOffset(2, math.max(n17 - 2, 0) * n21)
				local v50 = fn68(character)
				arg.ArmorOutline.Position = UDim2.fromOffset(n19 + n18 + 2, n20)
				arg.ArmorOutline.Size = UDim2.fromOffset(4, n17)
				arg.ArmorOutline.Visible = tbl2.ArmorBar and v50 > 0
				arg.Armor.Position = UDim2.fromOffset(1, n17 - 1)
				arg.Armor.Size = UDim2.fromOffset(2, math.max(n17 - 2, 0) * v50)
				arg.Name.Position = UDim2.fromOffset(v47.X - 80, n20 - 15)
				arg.Name.Text = tbl2.DisplayName and player.DisplayName or player.Name
				arg.Name.TextColor3 = tbl2.TextColor
				arg.Name.Visible = tbl2.Name
				arg.HealthText.Position = UDim2.fromOffset(n19 - 88, n20 + n17 * (1 - n21) - 7)
				arg.HealthText.Text = tostring(math.floor(humanoid.Health))
				arg.HealthText.TextColor3 = tbl2.HealthColor
				arg.HealthText.Visible = tbl2.HealthText
				arg.Distance.Position = UDim2.fromOffset(v47.X - 80, n20 + n17 + 1)
				arg.Distance.Text = tostring(math.floor(magnitude)) .. "m"
				arg.Distance.TextColor3 = tbl2.TextColor
				arg.Distance.Visible = tbl2.Distance
				local knife = fn71(character)
				arg.Weapon.Position = UDim2.fromOffset(v47.X - 80, n20 + n17 + (tbl2.Distance and 14 or 1))
				arg.Weapon.Text = knife and knife.Name or "-"
				arg.Weapon.TextColor3 = tbl2.TextColor
				arg.Weapon.Visible = tbl2.WeaponText
				arg.ToolIcon.Position = UDim2.fromOffset(v47.X - 20, n20 + n17 + 1)
				local toolIcon = arg.ToolIcon

				if knife then
					knife = knife.Name == "Knife" and tbl11.Knife or knife.Name == "Gun" and tbl11.Revolver or ""
				end

				toolIcon.Image = knife or ""
				arg.ToolIcon.ImageColor3 = tbl2.TextColor
				arg.ToolIcon.Visible = tbl2.WeaponIcon and arg.ToolIcon.Image ~= ""
				arg.Flags.Position = UDim2.fromOffset(n19 + n18 + 7, n20)
				arg.Flags.Text = tbl8[player.Name] or ""
				arg.Flags.TextColor3 = enemyColor
				arg.Flags.TextXAlignment = "Left"
				arg.Flags.Visible = tbl2.Flags and arg.Flags.Text ~= ""
				local v51, v52 = arg2:WorldToViewportPoint(head.Position)
				arg.HeadDot.Position = UDim2.fromOffset(v51.X, v51.Y)
				arg.HeadDot.BackgroundColor3 = enemyColor
				arg.HeadDot.Visible = tbl2.HeadDot and v52
				local tracer = tbl2.Tracer
				fn59(arg.Tracer, Vector2.new(arg2.ViewportSize.X * 0.5, arg2.ViewportSize.Y), Vector2.new(v49.X, v49.Y), 1, enemyColor, tracer)

				for i, v53 in ipairs(tbl19) do
					local v54 = character:FindFirstChild(v53[1])
					local v55 = character:FindFirstChild(v53[2])
					local v56 = arg.Skeleton[i]

					if tbl2.Skeleton and v54 and v55 then
						local v57, v58 = arg2:WorldToViewportPoint(v54.Position)
						local v59, v60 = arg2:WorldToViewportPoint(v55.Position)
						fn59(v56, Vector2.new(v57.X, v57.Y), Vector2.new(v59.X, v59.Y), 1, enemyColor, v58 and v60)
					else
						v56.Visible = false
					end
				end
			end

			local character2 = Players.LocalPlayer.Character
			character2 = character2 and fn18(character2)

			if tbl2.Radar and character2 then
				local v50 = character2.CFrame:PointToObjectSpace(v45.Position)
				local n17 = 60 / math.max(tbl2.RadarRange, 1)
				local n18 = Vector2.new(v50.X, v50.Z) * n17

				if n18.Magnitude > 59 then
					n18 = n18.Unit * 59
				end

				arg.RadarDot.Parent = v34
				arg.RadarDot.Position = UDim2.fromOffset(65 + n18.X, 65 + n18.Y)
				arg.RadarDot.BackgroundColor3 = enemyColor
				arg.RadarDot.Visible = true
			else
				arg.RadarDot.Visible = false
			end
		end

		local tbl30 = {}

		local function fn73(arg, arg2)
			local instance = Instance.new(arg)
			local v45 = pairs
			arg2 = arg2 or {}

			for k, v46 in v45(arg2) do
				instance[k] = v46
			end

			return instance
		end

		local tbl31 = {}

		local function fn74(arg, arg2)
			if typeof(arg) ~= "Vector3" or typeof(arg2) ~= "Vector3" then
				return
			end
			local magnitude = (arg2 - arg).Magnitude
			if magnitude ~= magnitude or magnitude < 0.01 then
				return
			end
			local currentCamera = workspace.CurrentCamera
			if not currentCamera then
				return
			end
			local n17 = math.max(tonumber(tbl2.BulletTracerDuration) or 1.2, 0.05)
			local n18 = math.clamp(tonumber(tbl2.BulletTracerFadeAfter) or 0, 0, n17)
			local n19 = math.clamp(tonumber(tbl2.BulletTracerWidth) or 0.08, 0.01, 2)

			local Part = fn73("Part", {
				Name = "MellstroyBulletTracer",
				Anchored = true,
				CanCollide = false,
				CanQuery = false,
				CanTouch = false,
				CastShadow = false,
				Color = tbl2.BulletTracerColor,
				Material = tbl2.BulletTracerMaterial or Enum.Material.Neon,
				Size = Vector3.new(n19, n19, magnitude),
				CFrame = CFrame.lookAt(arg, arg2) * CFrame.new(0, 0, -magnitude / 2),
				Transparency = 0,
				Parent = currentCamera,
			})

			tbl31[Part] = true

			if tbl2.BulletTracerFade then
				local n20 = n17 - n18

				task.delay(n18, function()
					if not Part.Parent then
						return
					end

					if n20 <= 0 then
						Part.Transparency = 1
						return
					end

					pcall(function()
						TweenService:Create(Part, TweenInfo.new(n20, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Transparency = 1 }):Play()
					end)
				end)
			end

			task.delay(n17, function()
				tbl31[Part] = nil

				if Part.Parent then
					Part:Destroy()
				end
			end)

			return Part
		end

		local function fn75(arg)
			local tbl32 = arg or {}

			if tbl32.BorderSizePixel == nil then
				tbl32.BorderSizePixel = 0
			end

			if tbl32.Parent == nil then
				tbl32.Parent = Frame
			end

			if tbl32.ZIndex == nil then
				tbl32.ZIndex = 50
			end

			return fn73("Frame", tbl32)
		end

		local function fn76(arg)
			return fn73("TextLabel", {
				Name = arg,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Font = Enum.Font.Code,
				Parent = Frame,
				Size = UDim2.fromOffset(160, 14),
				Text = "",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 13,
				TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
				TextStrokeTransparency = 0,
				TextXAlignment = Enum.TextXAlignment.Center,
				Visible = false,
				ZIndex = 54,
			})
		end

		local function fn77(arg)
			for _, object in ipairs(arg.Objects) do
				if typeof(object) == "Instance" and object.Parent then
					object:Destroy()
				end
			end
		end

		local function fn78(arg)
			if #arg.Objects > 0 then
				tbl30[#tbl30 + 1] = arg
			end
		end

		local tbl32 = {}

		local function fn79(arg, arg2)
			if tbl32[arg] ~= arg2 then
				return
			end
			tbl32[arg] = nil

			if arg2.HealthConnection then
				arg2.HealthConnection:Disconnect()
			end

			if arg2.DiedConnection then
				arg2.DiedConnection:Disconnect()
			end
		end

		local function fn80(arg, textColor3, arg2)
			local tbl33 = {
				Started = os.clock(),
				Lifetime = 0.8,
				Origin = arg.OriginPosition,
				Aim = arg.AimPosition,
				Color = textColor3,
				Objects = {},
				Skeleton = {},
			}

			if tbl2.HitMarker then
				tbl33.Marker = {}

				for i = 1, 4 do
					local v45 = fn75({
						Name = "HitMarker" .. i,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						Visible = false,
						ZIndex = 63,
					})

					tbl33.Marker[i] = v45
					table.insert(tbl33.Objects, v45)
				end
			end

			if tbl2.HitParticle then
				tbl33.Particle = fn76("HitParticle")
				tbl33.Particle.AnchorPoint = Vector2.new(0.5, 0.5)
				tbl33.Particle.Text = "✦"
				tbl33.Particle.TextColor3 = textColor3
				tbl33.Particle.TextSize = 18
				table.insert(tbl33.Objects, tbl33.Particle)
			end

			if tbl2.HitSkeleton and arg2 then
				for i, v45 in ipairs(tbl19) do
					local v46 = arg2:FindFirstChild(v45[1])
					local v47 = arg2:FindFirstChild(v45[2])

					if v46 and v47 then
						local v48 = fn75({
							Name = "HitSkeletonOutline" .. i,
							BackgroundColor3 = Color3.fromRGB(15, 15, 15),
							Visible = false,
							ZIndex = 62,
						})

						local v49 = fn75({ Name = "HitSkeleton" .. i, BackgroundColor3 = textColor3, Visible = false, ZIndex = 63 })
						tbl33.Skeleton[#tbl33.Skeleton + 1] = { A = v46.Position, B = v47.Position, Outline = v48, Line = v49 }
						table.insert(tbl33.Objects, v48)
						table.insert(tbl33.Objects, v49)
					end
				end
			end

			fn78(tbl33)
		end

		local function fn81(arg, arg2)
			local flag8 = not arg.Target

			if not flag8 then
				flag8 = not (tbl2.HitMarker or tbl2.HitParticle or tbl2.HitSkeleton)
			end

			if flag8 then
				return
			end
			local v45 = Players:FindFirstChild(arg.Target)
			local character = v45 and v45.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local targetHealth = arg.TargetHealth or humanoid.Health
			if humanoid.Health < targetHealth then
				fn80(arg, arg2, character)
				return
			end

			if humanoid.Health <= 0 then
				return
			end
			local v46 = tbl32[humanoid]

			if v46 then
				fn79(humanoid, v46)
			end

			local tbl33 = {}
			tbl32[humanoid] = tbl33

			local function fn82()
				if tbl32[humanoid] ~= tbl33 then
					return
				end
				fn79(humanoid, tbl33)
				fn80(arg, arg2, character)
			end

			tbl33.HealthConnection = humanoid.HealthChanged:Connect(function(health)
				if health < targetHealth then
					fn82()
				end
			end)

			tbl33.DiedConnection = humanoid.Died:Connect(fn82)

			task.delay(1.25, function()
				fn79(humanoid, tbl33)
			end)
		end

		local function fn82(arg)
			local currentCamera = workspace.CurrentCamera
			if not currentCamera or not arg or not arg.AimPosition then
				return
			end
			local enemyColor = tbl2.EnemyColor

			if arg.Target then
				local v45 = Players:FindFirstChild(arg.Target)

				if v45 then
					enemyColor = fn54(fn52(v45))
				end
			end

			local tbl33 = {
				Started = os.clock(),
				Lifetime = 0.8,
				BaseLifetime = 0.8,
				Origin = arg.OriginPosition or currentCamera.CFrame.Position,
				Aim = arg.AimPosition,
				Color = enemyColor,
				Objects = {},
				Skeleton = {},
			}

			if tbl2.BulletTracers then
				fn74(tbl33.Origin, tbl33.Aim)
			end

			if tbl2.BulletImpacts then
				tbl33.Impact = fn73("Part", {
					Name = "MellstroyShotImpact",
					Anchored = true,
					CanCollide = false,
					CanQuery = false,
					CanTouch = false,
					CastShadow = false,
					Color = enemyColor,
					Material = Enum.Material.Neon,
					Parent = workspace,
					Position = tbl33.Aim,
					Shape = Enum.PartType.Ball,
					Size = Vector3.new(0.35, 0.35, 0.35),
				})

				table.insert(tbl33.Objects, tbl33.Impact)
			end

			fn78(tbl33)
			fn81(arg, enemyColor)
		end

		for _, player in ipairs(Players:GetPlayers()) do
			fn60(player)
		end

		tbl:CreateConnection(Players.PlayerAdded, fn60)
		tbl:CreateConnection(Players.PlayerRemoving, fn61)
		tbl:CreateConnection(RunService.PreRender, function(...) end)

		table.insert(v.CleanupCallbacks, function()
			if flag7 then
				UserInputService.MouseIconEnabled = mouseIconEnabled
				flag7 = false
			end

			for _, v45 in pairs(tbl32) do
				if v45.HealthConnection then
					v45.HealthConnection:Disconnect()
				end

				if v45.DiedConnection then
					v45.DiedConnection:Disconnect()
				end
			end

			table.clear(tbl32)

			for i = #tbl30, 1, -1 do
				fn77(tbl30[i])
				tbl30[i] = nil
			end

			for k in pairs(tbl31) do
				tbl31[k] = nil

				if k.Parent then
					k:Destroy()
				end
			end

			for k in pairs(tbl20) do
				fn61(k)
			end

			flag6 = false
			fn64()

			if tbl25.Camera and tbl25.Camera.Parent and tbl25.FOVApplied then
				tbl25.Camera.FieldOfView = tbl25.FOV
			end

			if tbl25.ZoomApplied then
				Players.LocalPlayer.CameraMinZoomDistance = tbl25.MinZoom
				Players.LocalPlayer.CameraMaxZoomDistance = tbl25.MaxZoom
			end

			if tbl24 then
				fn62(tbl24)
				tbl24 = nil
			end

			for k, v45 in pairs(tbl26) do
				if k.Parent then
					k.Enabled = v45
				end
			end

			for k, v45 in pairs(tbl27) do
				k.Parent = v45
			end

			ColorCorrectionEffect:Destroy()
			BloomEffect:Destroy()
			BlurEffect:Destroy()
			Atmosphere:Destroy()
		end)

		local function fn83(arg, arg2)
			return function(arg3)
				tbl2[arg] = arg3

				if arg2 then
					fn63()
				end
			end
		end

		v15:CreateToggle({ Name = "Enabled", State = false, Callback = fn83("Enabled") })

		v15:CreateMultibox({
			Name = "Exibir estados",
			State = { 1, 2, 3 },
			Options = { "Neutral", "Friendly", "Enemy" },
			Minimum = 1,
			Maximum = 3,
			Callback = function(arg)
				tbl2.RenderNeutral = table.find(arg, 1) ~= nil
				tbl2.RenderFriendly = table.find(arg, 2) ~= nil
				tbl2.RenderEnemy = table.find(arg, 3) ~= nil
			end,
		})

		v15:CreateToggle({ Name = "Caixa delimitadora", State = true, Callback = fn83("Box") })
		v15:CreateToggle({ Name = "Contorno da caixa", State = true, Callback = fn83("BoxOutline") })
		v15:CreateToggle({ Name = "Preenchimento da imagem", State = false, Callback = fn83("ImageFill") })

		v15:CreateDropdown({
			Name = "Modo da imagem",
			State = 3,
			Options = { "Fill", "Gradient Fill", "Glow" },
			Callback = function(arg)
				tbl2.ImageMode = arg == 2 and "Gradient Fill" or arg == 3 and "Glow" or "Fill"
			end,
		})

		v15:CreateSlider({
			Name = "Transparência da imagem",
			State = 85,
			Max = 95,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arg)
				tbl2.ImageTransparency = arg / 100
			end,
		})

		v15:CreateToggle({ Name = "Barras suaves", State = true, Callback = fn83("SmoothBars") })
		v15:CreateToggle({ Name = "Texto de vida", State = false, Callback = fn83("HealthText") })
		v15:CreateToggle({ Name = "Ocultar vida cheia", State = false, Callback = fn83("HealthTextHideIfFull") })
		tbl2.ArmorBar = false
		tbl2.ArmorGradient = false
		v15:CreateToggle({ Name = "Name", State = true, Callback = fn83("Name") })
		v15:CreateToggle({ Name = "Nome de exibição", State = false, Callback = fn83("DisplayName") })
		v15:CreateToggle({ Name = "Distância", State = false, Callback = fn83("Distance") })
		v15:CreateToggle({ Name = "Texto da arma", State = false, Callback = fn83("WeaponText") })

		v15:CreateDropdown({
			Name = "Moldura da arma",
			State = 1,
			Options = { "Normal", "Uppercase", "Lowercase" },
			Callback = function(arg)
				tbl2.WeaponCasing = arg == 2 and "Uppercase" or arg == 3 and "Lowercase" or "Normal"
			end,
		})

		v15:CreateToggle({ Name = "Ícone da arma", State = false, Callback = fn83("WeaponIcon") })
		v15:CreateToggle({ Name = "Indicadores de função", State = true, Callback = fn83("Flags") })
		v15:CreateToggle({ Name = "Skeleton", State = false, Callback = fn83("Skeleton") })
		v15:CreateToggle({ Name = "Seta fora do campo de visão", State = true, Callback = fn83("Offscreen") })
		v15:CreateToggle({ Name = "Rastro", State = false, Callback = fn83("Tracer") })
		v15:CreateToggle({ Name = "Ponto na cabeça", State = false, Callback = fn83("HeadDot") })

		v15:CreateSlider({
			Name = "Distância máxima",
			State = 1500,
			Max = 5000,
			Min = 100,
			Decimals = 1,
			Suffix = "m",
			MaxText = "∞",
			Callback = function(arg)
				tbl2.MaxDistance = arg >= 5000 and math.huge or arg
			end,
		})

		v15:CreateSlider({
			Name = "Tamanho da seta",
			State = 15,
			Max = 30,
			Min = 8,
			Decimals = 1,
			Suffix = "px",
			Callback = function(arrowSize)
				tbl2.ArrowSize = arrowSize
			end,
		})

		v15:CreateSlider({
			Name = "Alcance da seta",
			State = 42,
			Max = 48,
			Min = 20,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arrowRange)
				tbl2.ArrowRange = arrowRange
			end,
		})

		v15:CreateColorpicker({
			Name = "Cor neutra",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(neutralColor)
				tbl2.NeutralColor = neutralColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Cor de aliado",
			State = Color3.fromRGB(0, 155, 255),
			Callback = function(friendlyColor)
				tbl2.FriendlyColor = friendlyColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Cor de inimigo",
			State = Color3.fromRGB(255, 80, 80),
			Callback = function(enemyColor)
				tbl2.EnemyColor = enemyColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Caixa delimitadora",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(boxColor)
				tbl2.BoxColor = boxColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Contorno da caixa",
			State = Color3.fromRGB(30, 30, 30),
			Callback = function(boxOutlineColor)
				tbl2.BoxOutlineColor = boxOutlineColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Texto",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(textColor)
				tbl2.TextColor = textColor
			end,
		})

		v15:CreateColorpicker({
			Name = "Vida",
			State = Color3.fromRGB(80, 255, 100),
			Callback = function(healthColor)
				tbl2.HealthColor = healthColor
			end,
		})

		v16:CreateToggle({ Name = "Destaque", State = false, Callback = fn83("Highlight") })
		v16:CreateToggle({ Name = "Realce de modelos", State = false, Callback = fn83("Chams") })
		v16:CreateToggle({ Name = "Destaque através de paredes", State = true, Callback = fn83("HighlightBehindWalls") })
		v16:CreateToggle({ Name = "Realce através de paredes", State = true, Callback = fn83("ChamsBehindWalls") })
		v16:CreateToggle({ Name = "Material do realce", State = false, Callback = fn83("Material") })

		v16:CreateDropdown({
			Name = "Material",
			State = 1,
			Options = { "Neon", "ForceField" },
			Callback = function(arg)
				tbl2.MaterialName = arg == 2 and "ForceField" or "Neon"
			end,
		})

		v16:CreateSlider({
			Name = "Transparência do preenchimento",
			State = 90,
			Max = 100,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arg)
				tbl2.HighlightFillTransparency = arg / 100
			end,
		})

		v16:CreateSlider({
			Name = "Transparência do contorno",
			State = 20,
			Max = 100,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arg)
				tbl2.HighlightOutlineTransparency = arg / 100
			end,
		})

		v16:CreateSlider({
			Name = "Transparência do realce",
			State = 50,
			Max = 100,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arg)
				tbl2.ChamsTransparency = arg / 100
			end,
		})

		v16:CreateSlider({
			Name = "Transparência do material",
			State = 20,
			Max = 100,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(arg)
				tbl2.MaterialTransparency = arg / 100
			end,
		})

		v16:CreateColorpicker({
			Name = "Preenchimento do destaque",
			State = Color3.fromRGB(0, 0, 0),
			Callback = function(highlightFillColor)
				tbl2.HighlightFillColor = highlightFillColor
			end,
		})

		v16:CreateColorpicker({
			Name = "Contorno do destaque",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(highlightOutlineColor)
				tbl2.HighlightOutlineColor = highlightOutlineColor
			end,
		})

		v16:CreateColorpicker({
			Name = "Cor do realce",
			State = Color3.fromRGB(145, 200, 64),
			Callback = function(chamsColor)
				tbl2.ChamsColor = chamsColor
			end,
		})

		v17:CreateToggle({ Name = "Radar", State = false, Callback = fn83("Radar") })

		v17:CreateSlider({
			Name = "Alcance do radar",
			State = 120,
			Max = 500,
			Min = 25,
			Decimals = 1,
			Suffix = "m",
			Callback = function(radarRange)
				tbl2.RadarRange = radarRange
			end,
		})

		v17:CreateToggle({ Name = "Mira", State = false, Callback = fn83("Crosshair") })

		v17:CreateColorpicker({
			Name = "Cor da mira",
			State = Color3.fromRGB(193, 247, 255),
			Callback = function(crosshairColor)
				tbl2.CrosshairColor = crosshairColor

				for i = 1, 4 do
					v37[i].BackgroundColor3 = crosshairColor
				end
			end,
		})

		v17:CreateColorpicker({
			Name = "Contorno da mira",
			State = Color3.fromRGB(15, 15, 15),
			Callback = function(crosshairOutlineColor)
				tbl2.CrosshairOutlineColor = crosshairOutlineColor

				for i = 1, 4 do
					v38[i].BackgroundColor3 = crosshairOutlineColor
				end
			end,
		})

		v17:CreateToggle({ Name = "Ocultar cursor do Roblox", State = false, Callback = fn51 })
		v17:CreateToggle({ Name = "Marca d'água da mira", State = true, Callback = fn83("CrosshairWatermark") })

		v17:CreateColorpicker({
			Name = "Cor da marca d'água",
			State = Color3.fromRGB(145, 200, 64),
			Callback = function(crosshairWatermarkColor2)
				tbl2.CrosshairWatermarkColor = crosshairWatermarkColor2
				local v45 = uiGradient
				local colorSequence2 = ColorSequence.new
				local tbl33 = {}
				local v46 = ColorSequenceKeypoint.new(0, crosshairWatermarkColor2)
				local v47 = ColorSequenceKeypoint.new(0.42, crosshairWatermarkColor2)
				local v48 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255))
				local v49 = ColorSequenceKeypoint.new(0.58, crosshairWatermarkColor2)
				local new2 = ColorSequenceKeypoint.new
				tbl33[1] = v46
				tbl33[2] = v47
				tbl33[3] = v48
				tbl33[4] = v49

				do
					local values = table.pack(new2(1, crosshairWatermarkColor2))
					table.move(values, 1, values.n, 5, tbl33)
				end

				v45.Color = colorSequence2(tbl33)
			end,
		})

		v17:CreateSlider({
			Name = "Tamanho do texto da marca d'água",
			State = 13,
			Max = 22,
			Min = 8,
			Decimals = 1,
			Suffix = "px",
			Callback = function(crosshairWatermarkSize)
				tbl2.CrosshairWatermarkSize = crosshairWatermarkSize
				CrosshairWatermarkBase.TextSize = crosshairWatermarkSize
				CrosshairWatermarkHook.TextSize = crosshairWatermarkSize
			end,
		})

		v17:CreateSlider({
			Name = "Comprimento da mira",
			State = 5,
			Max = 30,
			Min = 1,
			Decimals = 1,
			Suffix = "px",
			Callback = function(crosshairLength)
				tbl2.CrosshairLength = crosshairLength
			end,
		})

		v17:CreateSlider({
			Name = "Espaço da mira",
			State = 2,
			Max = 30,
			Min = 0,
			Decimals = 1,
			Suffix = "px",
			Callback = function(crosshairGap)
				tbl2.CrosshairGap = crosshairGap
			end,
		})

		v17:CreateSlider({
			Name = "Espessura da mira",
			State = 2,
			Max = 4,
			Min = 1,
			Decimals = 1,
			Suffix = "px",
			Callback = function(crosshairThickness)
				tbl2.CrosshairThickness = crosshairThickness
			end,
		})

		v17:CreateSlider({
			Name = "Rotação da mira",
			State = 0,
			Max = 100,
			Min = 0,
			Decimals = 1,
			Suffix = "%",
			Callback = function(crosshairRotation)
				tbl2.CrosshairRotation = crosshairRotation
			end,
		})

		v17:CreateDropdown({
			Name = "Animação da mira",
			State = 1,
			Options = { "None", "Expand", "Spiral", "Glitch", "Ripple" },
			Callback = function(arg)
				tbl2.CrosshairAnimation = ({ "None", "Expand", "Spiral", "Glitch", "Ripple" })[arg] or "None"
			end,
		})

		v17:CreateSlider({
			Name = "Velocidade da animação",
			State = 15,
			Max = 100,
			Min = 1,
			Decimals = 1,
			Suffix = "%",
			Callback = function(crosshairAnimationSpeed)
				tbl2.CrosshairAnimationSpeed = crosshairAnimationSpeed
			end,
		})

		v17:CreateToggle({ Name = "Campo de visão do Ragebot", State = false, Callback = fn83("ShowFOV") })
		v17:CreateToggle({ Name = "Rastros de projéteis", State = false, Callback = fn83("BulletTracers") })

		v17:CreateColorpicker({
			Name = "Cor dos rastros",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(bulletTracerColor)
				tbl2.BulletTracerColor = bulletTracerColor
			end,
		})

		v17:CreateToggle({ Name = "Impactos de projéteis", State = false, Callback = fn83("BulletImpacts") })
		v17:CreateToggle({ Name = "Indicador de acerto", State = false, Callback = fn83("HitMarker") })
		v17:CreateToggle({ Name = "Esqueleto no acerto", State = false, Callback = fn83("HitSkeleton") })
		v17:CreateToggle({ Name = "Partícula no acerto", State = false, Callback = fn83("HitParticle") })
		v17:CreateToggle({ Name = "Ocultar nomes", State = false, Callback = fn83("HideNametags") })
		v18:CreateToggle({ Name = "Brilho máximo", State = false, Callback = fn83("FullBright", true) })
		v18:CreateToggle({ Name = "Modo noturno", State = false, Callback = fn83("NightMode", true) })
		v18:CreateToggle({ Name = "Remover neblina", State = false, Callback = fn83("RemoveFog", true) })
		v18:CreateToggle({ Name = "Remover céu", State = false, Callback = fn83("RemoveSkybox", true) })
		v18:CreateToggle({ Name = "Desativar pós-processamento", State = false, Callback = fn83("DisablePostProcessing", true) })
		v18:CreateToggle({ Name = "Horário do mundo", State = false, Callback = fn83("WorldTime", true) })

		v18:CreateSlider({
			Name = "Valor do horário",
			State = 4.5,
			Max = 24,
			Min = 0,
			Decimals = 0.1,
			Suffix = "h",
			Callback = function(worldTimeValue)
				tbl2.WorldTimeValue = worldTimeValue
				fn63()
			end,
		})

		v18:CreateToggle({ Name = "Iluminação ambiente", State = false, Callback = fn83("Ambient", true) })

		v18:CreateColorpicker({
			Name = "Cor ambiente",
			State = Color3.fromRGB(128, 128, 128),
			Callback = function(ambientColor)
				tbl2.AmbientColor = ambientColor
				fn63()
			end,
		})

		v18:CreateColorpicker({
			Name = "Iluminação externa",
			State = Color3.fromRGB(128, 128, 128),
			Callback = function(outdoorAmbientColor)
				tbl2.OutdoorAmbientColor = outdoorAmbientColor
				fn63()
			end,
		})

		v18:CreateToggle({ Name = "Matiz", State = false, Callback = fn83("Tint", true) })

		v18:CreateColorpicker({
			Name = "Cor da matiz",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(tintColor)
				tbl2.TintColor = tintColor
				fn63()
			end,
		})

		v18:CreateToggle({ Name = "Atmosfera", State = false, Callback = fn83("Atmosphere", true) })

		v18:CreateColorpicker({
			Name = "Cor da atmosfera",
			State = Color3.fromRGB(255, 255, 255),
			Callback = function(atmosphereColor)
				tbl2.AtmosphereColor = atmosphereColor
				fn63()
			end,
		})

		v18:CreateColorpicker({
			Name = "Decaimento da atmosfera",
			State = Color3.fromRGB(120, 120, 120),
			Callback = function(atmosphereDecay)
				tbl2.AtmosphereDecay = atmosphereDecay
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Neblina da atmosfera",
			State = 1,
			Max = 10,
			Min = 0,
			Decimals = 0.01,
			Callback = function(atmosphereHaze)
				tbl2.AtmosphereHaze = atmosphereHaze
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Brilho da atmosfera",
			State = 0,
			Max = 10,
			Min = 0,
			Decimals = 0.01,
			Callback = function(atmosphereGlare)
				tbl2.AtmosphereGlare = atmosphereGlare
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Densidade da atmosfera",
			State = 0.35,
			Max = 1,
			Min = 0,
			Decimals = 0.01,
			Callback = function(atmosphereDensity)
				tbl2.AtmosphereDensity = atmosphereDensity
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Deslocamento da atmosfera",
			State = 0,
			Max = 1,
			Min = 0,
			Decimals = 0.01,
			Callback = function(atmosphereOffset)
				tbl2.AtmosphereOffset = atmosphereOffset
				fn63()
			end,
		})

		v18:CreateToggle({ Name = "Alterar campo de visão", State = false, Callback = fn83("FOVChanger") })

		v18:CreateSlider({
			Name = "Campo de visão",
			State = 90,
			Max = 120,
			Min = 40,
			Decimals = 1,
			Suffix = "°",
			Callback = function(worldFOV)
				tbl2.WorldFOV = worldFOV
			end,
		})

		v18:CreateToggle({ Name = "Zoom", State = false, Callback = fn83("Zoom") })

		v18:CreateSlider({
			Name = "Campo de visão do zoom",
			State = 25,
			Max = 60,
			Min = 5,
			Decimals = 1,
			Suffix = "°",
			Callback = function(zoomFOV)
				tbl2.ZoomFOV = zoomFOV
			end,
		})

		v18:CreateToggle({
			Name = "Câmera livre",
			State = false,
			Callback = function(freecam)
				tbl2.Freecam = freecam
				flag6 = freecam

				if not freecam then
					fn64()
				end
			end,
		})

		v18:CreateSlider({
			Name = "Velocidade da câmera livre",
			State = 60,
			Max = 200,
			Min = 10,
			Decimals = 1,
			Suffix = "m/s",
			Callback = function(freecamSpeed)
				tbl2.FreecamSpeed = freecamSpeed
			end,
		})

		v18:CreateToggle({ Name = "Proporção da tela", State = false, Callback = fn83("AspectRatio") })

		v18:CreateSlider({
			Name = "Barras de proporção",
			State = 12,
			Max = 30,
			Min = 1,
			Decimals = 1,
			Suffix = "%",
			Callback = function(aspectAmount)
				tbl2.AspectAmount = aspectAmount
			end,
		})

		v18:CreateSlider({
			Name = "Saturação",
			State = 0,
			Max = 100,
			Min = -100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(saturation)
				tbl2.Saturation = saturation
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Contraste",
			State = 0,
			Max = 100,
			Min = -100,
			Decimals = 1,
			Suffix = "%",
			Callback = function(contrast)
				tbl2.Contrast = contrast
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Brilho difuso",
			State = 0,
			Max = 10,
			Min = 0,
			Decimals = 1,
			Callback = function(bloom)
				tbl2.Bloom = bloom
				fn63()
			end,
		})

		v18:CreateSlider({
			Name = "Desfoque",
			State = 0,
			Max = 30,
			Min = 0,
			Decimals = 1,
			Callback = function(blur)
				tbl2.Blur = blur
				fn63()
			end,
		})

		v18:CreateToggle({ Name = "Terceira pessoa", State = false, Callback = fn83("ThirdPerson") })
	end

	fn50()
end)

if not ok then
	warn("[LCK Hub] " .. tostring(result))
end