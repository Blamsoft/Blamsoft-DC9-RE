-- DC-9 Overdrive Main
-- Copyright 2013 Blamsoft, Inc.
format_version = "1.0"

sample_rate_setup = {
	native = {
		22050,
		44100,
		48000,
		88200,
		96000,
		192000
	}
}

rt_input_setup = {
	notify = {
		"/environment/*",
		"/transport/play_pos",
		"/transport/tempo",
		"/transport/request_reset_audio",
		"/custom_properties/*",
        "/audio_inputs/audio_in_l/*",
        "/audio_inputs/audio_in_r/*",
        "/audio_outputs/audio_out_l/*",
        "/audio_outputs/audio_out_r/*",
        "/cv_inputs/cv_in_tone/*",
        "/cv_inputs/cv_in_drive/*",
        "/cv_inputs/cv_in_level/*",
        "/cv_inputs/cv_in_mix/*",
	}
}

-- user_code
rtc_bindings = {
	{ source = "/custom_properties/quality", dest = "/global_rtc/audio_out_latency" },
}

global_rtc = {
	audio_out_latency = function (source_property_path, new_value)
        jbox.store_property("/audio_outputs/audio_out_l/dsp_latency", 12);
		jbox.store_property("/audio_outputs/audio_out_r/dsp_latency", 12);
	end,
}


