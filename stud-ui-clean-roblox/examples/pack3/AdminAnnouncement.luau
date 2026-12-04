--!strict
local mountOffline = require(script.Parent.Main_Offline)
local mountBackpack = require(script.Parent.Main_Backpack)

type Icons = { Get: (string) -> string, FlatMap: {[string]: string}? }

local function setLabel(label: TextLabel, text: string)
	local face = label.InnerText :: TextLabel
	label.Text = text
	face.Text = text
end

return function(source: Instance, icons: Icons): Frame
	-- Both examples sanitize image assets and remove scripts before returning the clones.
	local panel = mountOffline(source, nil, icons) :: Frame
	local backpack = mountBackpack(source, nil, icons)
	local main = panel.Main :: Frame
	local header = panel.Header :: Frame
	local headerFace = header.Container :: Frame
	local title = headerFace.Text :: TextLabel
	local icon = headerFace.Icon :: ImageLabel
	local close = headerFace.Close :: TextButton
	local label = main.Title :: TextLabel
	local send = main.Buttons.Claim :: TextButton
	local message = backpack.Main.Search :: TextBox

	panel.Name = "Panel"
	panel.Size = UDim2.new(1, -32, 1, -24)
	panel.UIAspectRatioConstraint:Destroy()
	local limits = Instance.new("UISizeConstraint")
	limits.MaxSize = Vector2.new(550, 324)
	limits.Parent = panel

	header.Size = UDim2.new(1, 0, 0, 66)
	local headerStuds = headerFace.Texture.Studs :: ImageLabel
	headerStuds.TileSize = UDim2.new(0, 30, 0.48, 0)
	title.Size = UDim2.new(1, -118, 0.77, 0)
	title.Position = UDim2.fromScale(0.50, 0.51)
	setLabel(title, "Panel de admin")
	icon.Image = icons.Get("UI/Message Box/Message Box Outline")
	if icon.Image == "" then
		warn("[Pack3] No Gvesster icon for the announcement editor")
	end
	icon.Size = UDim2.fromOffset(64, 64)
	icon.Position = UDim2.new(0, 18, 0.5, 0)
	close.Size = UDim2.fromOffset(44, 44)
	close.Position = UDim2.new(1, -30, 0.5, 0)
	close.AutoButtonColor = false

	main.Size = UDim2.new(1, 0, 1, -66)
	main.ClipsDescendants = false
	local body = Instance.new("ScrollingFrame")
	body.Name = "Body"
	body.BackgroundTransparency = 1
	body.BorderSizePixel = 0
	body.Position = UDim2.fromOffset(3, 3)
	body.Size = UDim2.new(1, -6, 1, -6)
	body.CanvasSize = UDim2.fromOffset(0, 246)
	body.ScrollingDirection = Enum.ScrollingDirection.Y
	body.ScrollBarThickness = 4
	body.ScrollBarImageColor3 = Color3.fromRGB(255, 234, 0)
	body.Parent = main
	local content = Instance.new("Frame")
	content.Name = "Content"
	content.BackgroundTransparency = 1
	content.Size = UDim2.new(1, 0, 0, 246)
	content.Parent = body

	label.Name = "FieldLabel"
	label.AnchorPoint = Vector2.new(0, 0)
	label.Position = UDim2.fromOffset(16, 10)
	label.Size = UDim2.new(1, -108, 0, 29)
	label.TextXAlignment = Enum.TextXAlignment.Left
	local fieldFace = label.InnerText :: TextLabel
	fieldFace.TextXAlignment = Enum.TextXAlignment.Left
	setLabel(label, "Anuncio global")
	label.Parent = content

	message.Name = "Message"
	message.Icon:Destroy()
	message.AnchorPoint = Vector2.new(0, 0)
	message.Position = UDim2.fromOffset(16, 48)
	message.Size = UDim2.new(1, -32, 0, 96)
	message.Text = ""
	message.PlaceholderText = "Escribe el mensaje para todos los servidores..."
	message.PlaceholderColor3 = Color3.fromRGB(212, 212, 212)
	message.MultiLine = true
	message.ClearTextOnFocus = false
	message.TextScaled = false
	message.TextSize = 17
	message.TextWrapped = true
	message.TextXAlignment = Enum.TextXAlignment.Left
	message.TextYAlignment = Enum.TextYAlignment.Top
	local padding = message.UIPadding :: UIPadding
	padding.PaddingTop = UDim.new(0, 9)
	padding.PaddingBottom = UDim.new(0, 9)
	padding.PaddingLeft = UDim.new(0, 10)
	padding.PaddingRight = UDim.new(0, 10)
	message.Parent = content
	backpack:Destroy()

	local count = Instance.new("TextLabel")
	count.Name = "Count"
	count.AnchorPoint = Vector2.new(1, 0.5)
	count.BackgroundTransparency = 1
	count.FontFace = message.FontFace
	count.TextColor3 = Color3.new(1, 1, 1)
	count.TextSize = 15
	count.Text = "0 / 140"
	count.TextXAlignment = Enum.TextXAlignment.Right
	count.Size = UDim2.fromOffset(78, 25)
	count.Position = UDim2.new(1, -16, 0, 23)
	count.Parent = content

	local status = count:Clone()
	status.Name = "Status"
	status.AnchorPoint = Vector2.new(0, 0)
	status.Position = UDim2.fromOffset(16, 147)
	status.Size = UDim2.new(1, -32, 0, 38)
	status.Text = ""
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.TextWrapped = true
	status.Parent = content

	send.Name = "Send"
	send.AnchorPoint = Vector2.new(0, 0)
	send.Position = UDim2.fromOffset(16, 191)
	send.Size = UDim2.new(1, -32, 0, 47)
	send.AutoButtonColor = false
	send.Interactable = false
	send.Text = "Enviar anuncio"
	send.TextTransparency = 1
	local sendFace = send.Container :: Frame
	local sendStuds = sendFace.Texture.Studs :: ImageLabel
	sendStuds.TileSize = UDim2.new(0, 52, 1, 0)
	setLabel(sendFace.Text :: TextLabel, send.Text)
	send.Parent = content

	main.Buttons:Destroy()
	main.Earned:Destroy()
	return panel
end
