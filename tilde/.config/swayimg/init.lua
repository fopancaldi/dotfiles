swayimg.viewer.default_scale = "fit"
swayimg.viewer.on_key("q", function()
	swayimg.exit()
end)
swayimg.viewer.text = {
	["topleft"] = { "{name}" },
	["topright"] = { "{list.index} of {list.total}" },
	["bottomleft"] = { "{scale}" },
}
