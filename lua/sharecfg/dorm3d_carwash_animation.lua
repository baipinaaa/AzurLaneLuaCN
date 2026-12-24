pg = pg or {}
pg.dorm3d_carwash_animation = rawget(pg, "dorm3d_carwash_animation") or setmetatable({
	__name = "dorm3d_carwash_animation"
}, confNEO)
pg.dorm3d_carwash_animation.all = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	99,
	101,
	102,
	104,
	105,
	106,
	107,
	108,
	109,
	110,
	111,
	112,
	199,
	301,
	302,
	303,
	304,
	305,
	306,
	307,
	308,
	311,
	312,
	320,
	399
}
pg.base = pg.base or {}
pg.base.dorm3d_carwash_animation = {}

(function ()
	pg.base.dorm3d_carwash_animation[1] = {
		mood_value_plus = 10,
		anim_r = "XC1_idle_fb01_R",
		hidden_reaction = "",
		anim_l = "XC1_idle_fb01_L",
		extra_item = "",
		anim = "",
		id = 1,
		collider = {
			"Pelvis Collider",
			""
		},
		gun_type = {
			3
		}
	}
	pg.base.dorm3d_carwash_animation[2] = {
		mood_value_plus = 11,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC1_idle_fb02",
		id = 2,
		collider = {
			"RightChestAssistA01",
			"R UpperArm Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider"
		},
		gun_type = {
			1
		}
	}
	pg.base.dorm3d_carwash_animation[3] = {
		mood_value_plus = 9,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC1_idle_fb03",
		id = 3,
		collider = {
			"L Thigh1 Collider",
			"L Thigh2 Collider",
			"R Thigh1 Collider",
			"R Thigh2 Collider"
		},
		gun_type = {
			2
		}
	}
	pg.base.dorm3d_carwash_animation[4] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 4,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_79902_TSZS-1",
			sceneAB = "dorm3d/character/naximofu_db/timeline/xiche_79902_tszs-1/xiche_79902_tszs-1_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2
		}
	}
	pg.base.dorm3d_carwash_animation[5] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb01",
		id = 5,
		collider = {
			"Pelvis Collider",
			"LeftChestAssistA01",
			"R UpperArm Collider",
			"Spine1 Collider",
			"Spine Collider"
		},
		gun_type = {
			1
		}
	}
	pg.base.dorm3d_carwash_animation[6] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb02",
		id = 6,
		collider = {
			"Pelvis Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider",
			"Spine Collider",
			"L Thigh1 Collider"
		},
		gun_type = {
			2
		}
	}
	pg.base.dorm3d_carwash_animation[7] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb03",
		id = 7,
		collider = {
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"R Calf1 Collider",
			"R Calf2 Collider"
		},
		gun_type = {
			1,
			2
		}
	}
	pg.base.dorm3d_carwash_animation[8] = {
		mood_value_plus = 11,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb04",
		id = 8,
		collider = {
			"Pelvis Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider",
			"Spine Collider"
		},
		gun_type = {
			3
		}
	}
	pg.base.dorm3d_carwash_animation[9] = {
		mood_value_plus = 9,
		anim_r = "XC3_idle_CW_fb01_R",
		hidden_reaction = "",
		anim_l = "XC3_idle_CW_fb01_L",
		extra_item = "",
		anim = "",
		id = 9,
		collider = {
			"Pelvis Collider",
			"Spine Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[10] = {
		mood_value_plus = 0,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC3_idle_CN_fb01",
		id = 10,
		collider = {
			"R Hand Collider"
		},
		gun_type = {}
	}
	pg.base.dorm3d_carwash_animation[11] = {
		mood_value_plus = 0,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC3_idle_CN_fb02",
		id = 11,
		collider = {
			"LeftChestAssistA01"
		},
		gun_type = {}
	}
	pg.base.dorm3d_carwash_animation[12] = {
		mood_value_plus = 8,
		anim_r = "XC3_idle_CW_fb01_R",
		hidden_reaction = "",
		anim_l = "XC3_idle_CW_fb01_L",
		extra_item = "",
		anim = "",
		id = 12,
		collider = {
			"RightChestAssistA01",
			"LeftChestAssistA01",
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"L Thigh1 Collider",
			"L Thigh2 Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[99] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 99,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_79902_TSZS-2",
			sceneAB = "dorm3d/character/naximofu_db/timeline/xiche_79902_tszs-2/xiche_79902_tszs-2_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2
		}
	}
	pg.base.dorm3d_carwash_animation[101] = {
		mood_value_plus = 10,
		anim_r = "XC1_idle_fb01_R",
		hidden_reaction = "",
		anim_l = "XC1_idle_fb01_L",
		extra_item = "",
		anim = "",
		id = 101,
		collider = {
			"Pelvis Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[102] = {
		mood_value_plus = 11,
		anim_r = "",
		anim_l = "",
		id = 102,
		extra_item = "",
		anim = "",
		collider = {
			"RightChestAssistA01",
			"R UpperArm Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_20707_XC1_idle_fb02",
			sceneAB = "dorm3d/character/yuanchou_db/timeline/xiche_20707_xc1_idle_fb02/xiche_20707_xc1_idle_fb02_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[104] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 104,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_20707_TSZS-1",
			sceneAB = "dorm3d/character/yuanchou_db/timeline/xiche_20707_tszs-1/xiche_20707_tszs-1_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[105] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb01",
		id = 105,
		collider = {
			"Pelvis Collider",
			"Spine1 Collider",
			"Spine Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[106] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb02",
		id = 106,
		collider = {
			"LeftChestAssistA01",
			"Spine3 Collider",
			"Spine2 Collider",
			"RightChestAssistA01"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[107] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb03",
		id = 107,
		collider = {
			"R Forearm Collider",
			"R UpperArm Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[108] = {
		mood_value_plus = 11,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb04",
		id = 108,
		collider = {
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"R Calf1 Collider",
			"R Calf2 Collider",
			"R UpperArm Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[109] = {
		mood_value_plus = 9,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC3_idle_fb01",
		id = 109,
		collider = {
			"Spine Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[110] = {
		mood_value_plus = 0,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC4_idle_fb01",
		id = 110,
		collider = {
			"R Thigh1 Collider"
		},
		gun_type = {}
	}
	pg.base.dorm3d_carwash_animation[111] = {
		mood_value_plus = 8,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC3_idle_fb01",
		id = 111,
		collider = {
			"Spine Collider",
			"Pelvis Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[112] = {
		mood_value_plus = 8,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC3_idle_fb02-start",
		id = 112,
		collider = {
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"L Thigh1 Collider",
			"L Thigh2 Collider",
			"R Calf2 Collider",
			"R Calf1 Collider",
			"L Calf2 Collider",
			"L Calf1 Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[199] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 199,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_20707_TSZS-2",
			sceneAB = "dorm3d/character/yuanchou_db/timeline/xiche_20707_tszs-2/xiche_20707_tszs-2_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[301] = {
		mood_value_plus = 10,
		anim_r = "XC1_idle_fb01_R",
		hidden_reaction = "",
		id = 301,
		anim_l = "XC1_idle_fb01_L",
		anim = "",
		collider = {
			"Pelvis Collider"
		},
		gun_type = {
			1,
			3
		},
		extra_item = {
			"dorm3d/furniture/prefabs/pay_carwash/pre_db_cloth_xc",
			"XC1_idle_fb01_L-bu",
			"XC1_idle_fb01_R-bu"
		}
	}
	pg.base.dorm3d_carwash_animation[302] = {
		mood_value_plus = 11,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "",
		id = 302,
		collider = {
			"RightChestAssistA01",
			"R UpperArm Collider",
			"Spine3 Collider",
			"Spine2 Collider",
			"Spine1 Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[303] = {
		mood_value_plus = 9,
		anim_r = "",
		hidden_reaction = "",
		id = 303,
		anim_l = "",
		anim = "XC1_idle_fb02",
		collider = {
			"L Thigh1 Collider",
			"L Thigh2 Collider",
			"R Thigh1 Collider",
			"R Thigh2 Collider"
		},
		gun_type = {
			2
		},
		extra_item = {
			"dorm3d/furniture/prefabs/pay_carwash/pre_db_cloth_xc",
			"XC1_idle_fb02-bu"
		}
	}
	pg.base.dorm3d_carwash_animation[304] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 304,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_10710_TSZS-1",
			sceneAB = "dorm3d/character/yuekecheng2_db/timeline/xiche_10710_tszs-1/xiche_10710_tszs-1_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[305] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb01",
		id = 305,
		collider = {
			"Pelvis Collider",
			"Spine1 Collider",
			"Spine Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[306] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb02",
		id = 306,
		collider = {
			"LeftChestAssistA01",
			"Spine3 Collider",
			"Spine2 Collider",
			"RightChestAssistA01"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[307] = {
		mood_value_plus = 10,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb03",
		id = 307,
		collider = {
			"R Forearm Collider",
			"R UpperArm Collider"
		},
		gun_type = {
			1,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[308] = {
		mood_value_plus = 11,
		anim_r = "",
		hidden_reaction = "",
		anim_l = "",
		extra_item = "",
		anim = "XC2_idle_fb04",
		id = 308,
		collider = {
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"R Calf1 Collider",
			"R Calf2 Collider",
			"R UpperArm Collider"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
	pg.base.dorm3d_carwash_animation[311] = {
		mood_value_plus = 8,
		anim_r = "",
		hidden_reaction = "",
		id = 311,
		anim_l = "",
		anim = "XC3_idle_fb01-CW",
		collider = {
			"Spine Collider",
			"Pelvis Collider"
		},
		gun_type = {
			1,
			3
		},
		extra_item = {
			"dorm3d/furniture/prefabs/pay_carwash/pre_db_cloth_xc",
			"XC3_idle_fb01-CW-bu"
		}
	}
	pg.base.dorm3d_carwash_animation[312] = {
		mood_value_plus = 8,
		anim_r = "",
		hidden_reaction = "",
		id = 312,
		anim_l = "",
		anim = "XC3_idle_fb02-CW",
		collider = {
			"R Thigh1 Collider",
			"R Thigh2 Collider",
			"L Thigh1 Collider",
			"L Thigh2 Collider",
			"R Calf2 Collider",
			"R Calf1 Collider",
			"L Calf2 Collider",
			"L Calf1 Collider"
		},
		gun_type = {
			1,
			2,
			3
		},
		extra_item = {
			"dorm3d/furniture/prefabs/pay_carwash/pre_db_cloth_xc",
			"XC3_idle_fb02-CW-bu"
		}
	}
	pg.base.dorm3d_carwash_animation[320] = {
		mood_value_plus = 0,
		anim_r = "",
		hidden_reaction = "",
		id = 320,
		anim_l = "",
		anim = "XC3_idle_fb03_CN",
		collider = {
			"R Thigh1 Collider"
		},
		gun_type = {},
		extra_item = {
			"dorm3d/furniture/prefabs/pay_carwash/pre_db_cloth_xc",
			"XC3_idle_fb03_CN-bu"
		}
	}
	pg.base.dorm3d_carwash_animation[399] = {
		mood_value_plus = -10,
		anim_r = "",
		anim_l = "",
		id = 399,
		extra_item = "",
		anim = "",
		collider = {
			"Head Collider"
		},
		hidden_reaction = {
			sceneName = "XiChe_10710_TSZS-2",
			sceneAB = "dorm3d/character/yuekecheng2_db/timeline/xiche_10710_tszs-2/xiche_10710_tszs-2_scene",
			enter = "white",
			exit = "black"
		},
		gun_type = {
			1,
			2,
			3
		}
	}
end)()
