-- EngineConfig.lua
-- 国际象棋 AI 参数中心

local Config = {}

Config.Level = 5

Config.ThinkTime = 3

Config.Mode = "平衡"

Config.AdvancedAnalysis = true


function Config.SetLevel(value)
	Config.Level = math.clamp(value,1,10)
end


function Config.SetThinkTime(value)
	Config.ThinkTime = math.max(value,1)
end


function Config.SetMode(value)
	Config.Mode = value
end


function Config.SetAdvanced(value)
	Config.AdvancedAnalysis = value
end


function Config.Get()
	return {
		Level = Config.Level,
		ThinkTime = Config.ThinkTime,
		Mode = Config.Mode,
		AdvancedAnalysis = Config.AdvancedAnalysis
	}
end


return Config
