-- DC-9 Overdrive Properties Script
-- Copyright 2013 Blamsoft, Inc.
format_version = "1.0"

custom_properties = jbox.property_set{
    document_owner = {
        properties = {
            tone = jbox.number{
                property_tag = 200,
                default = 0.5,
                ui_name = jbox.ui_text("Tone"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 11,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            drive = jbox.number{
                property_tag = 201,
                default = 0.5,
                ui_name = jbox.ui_text("Drive"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 11,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            mix = jbox.number{
                property_tag = 202,
                default = 1,
                ui_name = jbox.ui_text("Mix"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 11,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            level = jbox.number{
                property_tag = 203,
                default = 0.681818181818182,
                ui_name = jbox.ui_text("Level"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 11,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            quality = jbox.number{
                property_tag = 204,
                default = 2,
                steps = 4,
                ui_name = jbox.ui_text("Quality"),
                ui_type = jbox.ui_selector{
                    jbox.ui_text("Supersaver"),
                    jbox.ui_text("Conservative"),
                    jbox.ui_text("Normal"),
                    jbox.ui_text("Splurge"),
                },
            },
        },
    },
    rtc_owner = {
        properties = {
            instance = jbox.native_object{
                property_tag = 205,
                default = {"Instance", {}}
            },
        }
    },
    rt_owner = {
        properties = {
            check_led = jbox.number{
                property_tag = 206,
                default = 0,
                ui_name = jbox.ui_text("Check LED"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 1,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=0},
                    },
                },
            },
        }
    }
}

midi_implementation_chart = {
    midi_cc_chart = {
        [4]  = "/custom_properties/tone",
        [5]  = "/custom_properties/drive",
        [7]  = "/custom_properties/mix",
        [8]  = "/custom_properties/level",
    }
}

remote_implementation_chart = {
    ["/custom_properties/tone"] = { internal_name = "Tone", short_ui_name = jbox.ui_text("Tone"), shortest_ui_name = jbox.ui_text("Tone")},
    ["/custom_properties/drive"] = { internal_name = "Drive", short_ui_name = jbox.ui_text("Drive"), shortest_ui_name = jbox.ui_text("Drv")},
    ["/custom_properties/mix"] = { internal_name = "Mix", short_ui_name = jbox.ui_text("Mix"), shortest_ui_name = jbox.ui_text("Mix")},
    ["/custom_properties/level"] = { internal_name = "Level", short_ui_name = jbox.ui_text("Level"), shortest_ui_name = jbox.ui_text("Levl")},
}

ui_groups = {
}

audio_inputs = {
    audio_in_l = jbox.audio_input{
        ui_name = jbox.ui_text("Audio Input Left")
    },
    audio_in_r = jbox.audio_input{
        ui_name = jbox.ui_text("Audio Input Right")
    },
}

audio_outputs = {
    audio_out_l = jbox.audio_output{
        ui_name = jbox.ui_text("Audio Output Left")
    },
    audio_out_r = jbox.audio_output{
        ui_name = jbox.ui_text("Audio Output Right")
    },
}

cv_inputs = {
    cv_in_tone = jbox.cv_input{
        ui_name = jbox.ui_text("CV Input Tone")
    },
    cv_in_drive = jbox.cv_input{
        ui_name = jbox.ui_text("CV Input Drive")
    },
    cv_in_level = jbox.cv_input{
        ui_name = jbox.ui_text("CV Input Level")
    },
    cv_in_mix = jbox.cv_input{
        ui_name = jbox.ui_text("CV Input Mix")
    },
}

cv_outputs = {
}

jbox.add_stereo_audio_routing_pair{
    left = "/audio_inputs/audio_in_l",
    right = "/audio_inputs/audio_in_r",
}

jbox.add_stereo_audio_routing_pair{
    left = "/audio_outputs/audio_out_l",
    right = "/audio_outputs/audio_out_r",
}

jbox.add_stereo_effect_routing_hint{
    type = "true_stereo",
    left_input = "/audio_inputs/audio_in_l",
    right_input = "/audio_inputs/audio_in_r",
    left_output = "/audio_outputs/audio_out_l",
    right_output = "/audio_outputs/audio_out_r",
}

jbox.add_stereo_audio_routing_target{
    signal_type = "normal",
    left = "/audio_inputs/audio_in_l",
    right = "/audio_inputs/audio_in_r",
    auto_route_enable = true,
}

jbox.add_stereo_audio_routing_target{
    signal_type = "normal",
    left = "/audio_outputs/audio_out_l",
    right = "/audio_outputs/audio_out_r",
    auto_route_enable = true,
}

jbox.set_effect_auto_bypass_routing {
    {"/audio_inputs/audio_in_l", "/audio_outputs/audio_out_l"},
    {"/audio_inputs/audio_in_r", "/audio_outputs/audio_out_r"},
}


