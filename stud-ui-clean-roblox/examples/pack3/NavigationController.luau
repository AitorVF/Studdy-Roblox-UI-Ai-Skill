--!strict
-- Minimal visual navigation example; connect game-specific actions separately.
local GuiService = game:GetService("GuiService")
local activeBindings: {[Instance]: () -> ()} = {}

return function(navigation: Instance, panels: {[string]: GuiObject}): () -> ()
	local previous = activeBindings[navigation]
	if previous then previous() end

	local connections: {RBXScriptConnection} = {}
	local enabledByController: {GuiButton} = {}
	local selectableByController: {GuiButton} = {}
	local bound = true
	local function show(target: GuiObject?)
		for _, panel in pairs(panels) do
			panel.Visible = (panel == target)
		end
	end

	local function connect(button: GuiButton, callback: () -> ())
		if not button.Active then
			button.Active = true
			table.insert(enabledByController, button)
		end
		if not button.Selectable then
			button.Selectable = true
			table.insert(selectableByController, button)
		end
		table.insert(connections, button.Activated:Connect(function()
			if bound then callback() end
		end))
	end

	local function disconnect()
		if not bound then return end
		bound = false
		activeBindings[navigation] = nil
		for _, connection in connections do
			connection:Disconnect()
		end
		for _, button in enabledByController do
			button.Active = false
		end
		for _, button in selectableByController do
			if GuiService.SelectedObject == button then
				GuiService.SelectedObject = nil
			end
			button.Selectable = false
		end
		table.clear(connections)
		table.clear(enabledByController)
		table.clear(selectableByController)
	end
	activeBindings[navigation] = function()
		disconnect()
		show(nil)
	end
	table.insert(connections, navigation.Destroying:Connect(disconnect))

	for _, button in navigation:GetChildren() do
		if button:IsA("GuiButton") and panels[button.Name] then
			connect(button, function()
				local panel = panels[button.Name]
				show(if panel and not panel.Visible then panel else nil)
			end)
		end
	end
	local panelsWithCloseBinding: {[GuiObject]: boolean} = {}
	for _, panel in pairs(panels) do
		if panelsWithCloseBinding[panel] then continue end
		panelsWithCloseBinding[panel] = true
		local header = panel:FindFirstChild("Header")
		local container = header and header:FindFirstChild("Container")
		local close = container and container:FindFirstChild("Close")
		if close and close:IsA("GuiButton") then
			connect(close, function() show(nil) end)
		end
	end
	show(nil)

	return disconnect
end
