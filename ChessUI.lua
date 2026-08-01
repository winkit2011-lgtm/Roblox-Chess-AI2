-- ChessUI.lua
-- 国际象棋 AI 中文控制面板


local UI = {}


local Config = require("EngineConfig")



function UI.Show()


	print("======================")
	print("   国际象棋 AI 控制台")
	print("======================")


	local setting = Config.Get()


	print("当前 AI 等级:", setting.Level)

	print("思考时间:",
		setting.ThinkTime,
		"秒"
	)

	print("当前模式:",
		setting.Mode
	)


	print("高级分析:",
		setting.AdvancedAnalysis
			and "开启"
			or "关闭"
	)


	print("======================")


end





-- 设置 AI 等级

function UI.SetAILevel(level)


	Config.SetLevel(level)


	print(
		"AI等级已调整:",
		level
	)


end




-- 设置思考时间

function UI.SetThinkTime(time)


	Config.SetThinkTime(time)


	print(
		"思考时间:",
		time,
		"秒"
	)


end





-- 设置模式

function UI.SetMode(mode)


	Config.SetMode(mode)


	print(
		"模式:",
		mode
	)


end





-- 开关高级分析

function UI.SetAdvanced(enable)


	Config.SetAdvanced(enable)


	print(
		"高级分析:",
		enable
	)


end




return UI
