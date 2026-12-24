return {
	fadeOut = 1.5,
	dialogbox = 2,
	hideRecord = true,
	mode = 2,
	alpha = 0,
	id = "DORM3DTOUCH23022",
	hideSkip = true,
	hideAuto = true,
	placeholder = {
		"dorm3d"
	},
	scripts = {
		{
			side = 2,
			actorName = 10710,
			nameColor = "#FFFFFF",
			hidePaintObj = true,
			dir = 1,
			say = "偶尔在这里站久一点，也会有种拿不定主意的感觉。",
			voice = "event:/dorm/drom3d_YorktownII_ik_furniture1_tone2/drom3d_YorktownII_ik_furniture1_tone2",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			},
			dispatcher = {
				name = STORY_EVENT.TEST,
				data = {
					op_list = {
						{
							param = "Play",
							name = "FFIK_closet01_idle02_fb01",
							time = 0,
							type = "action",
							skip = true
						},
						{
							id = 5001,
							name = "FFIK_closet01_idle02_fb01_CG",
							type = "item_action"
						},
						{
							skip = true,
							name = "Face_shy_start",
							type = "action"
						},
						{
							skip = false,
							time = 1.5,
							type = "wait"
						}
					}
				},
				callbackData = {
					hideUI = false,
					name = STORY_EVENT.TEST_DONE
				}
			}
		}
	}
}
