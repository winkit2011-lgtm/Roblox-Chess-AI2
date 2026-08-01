-- Main.lua
-- 国际象棋 AI 系统启动入口

print("======================")
print(" 国际象棋 AI 系统启动 ")
print("======================")


-- 加载配置

local Config = require("EngineConfig")


local settings = Config.Get()


print("AI等级:", settings.Level)
print("思考时间:", settings.ThinkTime, "秒")
print("模式:", settings.Mode)


-- 系统状态

local System = {}

System.Config = Config



function System.Start()

	print("----------------------")
	print("Chess AI Ready")
	print("----------------------")


	local setting = Config.Get()


	print("当前AI等级:", setting.Level)
	print("当前模式:", setting.Mode)


end



System.Start()


return System
