return {
	init_effect = "",
	name = "",
	time = 0,
	color = "red",
	picture = "",
	desc = "舰载机装备效率提高",
	stack = 1,
	id = 61200,
	icon = 61200,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddProficiency",
			trigger = {
				"onAttach"
			},
			arg_list = {
				number = 0.05,
				label = {
					"CV"
				}
			}
		}
	}
}
