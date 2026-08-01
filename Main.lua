-- Main.lua
-- 国际象棋 AI 系统启动


print("========================")
print(" 国际象棋 AI 系统启动 ")
print("========================")



local Config = require("EngineConfig")

local UI = require("ChessUI")

local Engine = require("ChessEngine")

local Controller = require("MoveController")



print("模块加载完成")



-- 显示当前设置

UI.Show()



-- 系统对象

local ChessSystem = {}



ChessSystem.Config = Config

ChessSystem.UI = UI

ChessSystem.Engine = Engine

ChessSystem.Controller = Controller





-- 开始分析棋局

function ChessSystem.Analyze(board)


	print("AI正在分析...")


	local move =
		Engine.GetBestMove(board)



	if move then


		print(
			"最佳走法:",
			move.from[1],
			move.from[2],
			"->",
			move.to[1],
			move.to[2]
		)


		return move


	else

		print("没有找到走法")

	end


end




print("Chess AI Ready")



return ChessSystem
