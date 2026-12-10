-- DC-9 GUI Script
-- Copyright 2014 Blamsoft, Inc.
format_version = "1.0"

front = jbox.panel{
	graphics= { main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/gui/Device_Name",
			},
		},
		-- Bypass
		jbox.sequence_fader{
			graphics={
				main_node="/root/gui/Bypass/Bypass/Fader_Bypass/Handle",
			},
			value="/custom_properties/builtin_onoffbypass",
			-- ui_selector_text = "Off"
			-- ui_selector_text = "On"
			-- ui_selector_text = "Bypass"
			-- crossfade = 50 ms
		},
		-- Check LED
		jbox.sequence_meter{
			graphics={
				main_node="/root/gui/Main_Panel/Check_LED",
			},
			value="/custom_properties/check_led",
			-- ui_name = "Check LED"
			-- min = 0
			-- max = 1
			-- decimals = 0
			-- rt_owner = true
		},
		-- Knobs
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Tone_Knob",
				boundaries={left=-14, right=14, bottom=-18, top=14},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value="/custom_properties/tone",
			-- ui_name = "Tone"
			-- short_ui_name = "Tone"
			-- shortest_ui_name = "Tone"
			-- min = 0
			-- max = 11
			-- default = 5.5
			-- decimals = 1
			-- iir = 0.99
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Drive_Knob",
				boundaries={left=-14, right=14, bottom=-18, top=14},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value="/custom_properties/drive",
			-- ui_name = "Drive"
			-- short_ui_name = "Drive"
			-- shortest_ui_name = "Drv"
			-- min = 0
			-- max = 11
			-- default = 5.5
			-- decimals = 1
			-- iir = 0.99
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Mix_Knob",
				boundaries={left=-14, right=14, bottom=-18, top=14},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value="/custom_properties/mix",
			-- ui_name = "Mix"
			-- short_ui_name = "Mix"
			-- shortest_ui_name = "Mix"
			-- min = 0
			-- max = 11
			-- default = 11.0
			-- decimals = 1
			-- iir = 0.99
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Level_Knob",
				boundaries={left=-14, right=14, bottom=-18, top=14},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value="/custom_properties/level",
			-- ui_name = "Level"
			-- short_ui_name = "Level"
			-- shortest_ui_name = "Levl"
			-- min = 0
			-- max = 11
			-- default = 7.5
			-- decimals = 1
			-- iir = 0.99
		},
	},
}

back = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/Device_Name",
			},
		},
		-- Connections
		jbox.audio_input_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_In_L",
			},
			socket = "/audio_inputs/audio_in_l",
			-- ui_name = "Audio Input Left"
		},
		jbox.audio_input_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_In_R",
			},
			socket = "/audio_inputs/audio_in_r",
			-- ui_name = "Audio Input Right"
		},
		jbox.audio_output_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_Out_L",
			},
			socket = "/audio_outputs/audio_out_l",
			-- ui_name = "Audio Output Left"
		},
		jbox.audio_output_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_Out_R",
			},
			socket = "/audio_outputs/audio_out_r",
			-- ui_name = "Audio Output Right"
		},
		jbox.cv_input_socket{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Tone",
			},
			socket = "/cv_inputs/cv_in_tone",
			-- ui_name = "CV Input Tone"
			-- value = "/custom_properties/tone"
		},
		jbox.cv_trim_knob{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Tone_Trim",
			},
			socket = "/cv_inputs/cv_in_tone",
		},
		jbox.cv_input_socket{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Drive",
			},
			socket = "/cv_inputs/cv_in_drive",
			-- ui_name = "CV Input Drive"
			-- value = "/custom_properties/drive"
		},
		jbox.cv_trim_knob{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Drive_Trim",
			},
			socket = "/cv_inputs/cv_in_drive",
		},
		jbox.cv_input_socket{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Level",
			},
			socket = "/cv_inputs/cv_in_level",
			-- ui_name = "CV Input Level"
			-- value = "/custom_properties/level"
		},
		jbox.cv_trim_knob{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Level_Trim",
			},
			socket = "/cv_inputs/cv_in_level",
		},
		jbox.cv_input_socket{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Mix",
			},
			socket = "/cv_inputs/cv_in_mix",
			-- ui_name = "CV Input Mix"
			-- value = "/custom_properties/mix"
		},
		jbox.cv_trim_knob{
			graphics={
				main_node="/root/Sockets/CV_Sockets/CV_In_Mix_Trim",
			},
			socket = "/cv_inputs/cv_in_mix",
		},
		-- Switches
		jbox.sequence_fader{
			graphics={
				main_node="/root/Switches/Quality_Switch_Fader",
				boundaries={left=-11, right=11, bottom=-4, top=4},
			},
			value = "/custom_properties/quality",
			orientation = "horizontal",
			inset1 = 1.4,
			inset2 = 1.4,
			handle_size_mm = 5.2,
			-- ui_name = "Quality"
			-- default = 2
			-- ui_selector_text = "Supersaver"
			-- ui_selector_text = "Conservative"
			-- ui_selector_text = "Normal"
			-- ui_selector_text = "Splurge"
			-- midi_cc = none
			-- crossfade = 50 ms
		},
		-- Placeholder
		jbox.placeholder{
			graphics={
				main_node="/root/Placeholder",
			},
		},
	}
}

folded_front = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/gui/Device_Name",
			},
		},
		-- Bypass
		jbox.sequence_fader{
			graphics={
				main_node="/root/gui/Bypass/Bypass/Fader_Bypass/Handle",
			},
			value="/custom_properties/builtin_onoffbypass",
		},
	}
}

folded_back = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/Device_Name",
			},
		},
	},
	cable_origin = { main_node="/root/Cable_Origin" }
}


































































