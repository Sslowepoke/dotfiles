-- Input configuration

hl.config({
	input = {
		-- sensitivity = -0.4,
		accel_profile = "flat",

		kb_layout="us,rs,rs",
		kb_variant=",latin,",
		kb_options="grp:alt_shift_toggle",

		touchpad = {
			natural_scroll = true,
			scroll_factor = 0.4,
		},


	},
	-- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
	-- cursor = {
	--     no_hardware_cursors = 1,
	-- },
})

hl.device({
    name = "logitech-usb-optical-mouse",
    sensitivity = -0.6,
    accel_profile = "adaptive",
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
