-- Top HUD version 2: clone the corresponding Pack 3 template and apply Gvesster icons.
local Pack3 = require(script.Parent.Pack3)
return function(source, parent, Icons)
	return Pack3.Clone(source, "HUD", "TopV2", parent, Icons)
end
