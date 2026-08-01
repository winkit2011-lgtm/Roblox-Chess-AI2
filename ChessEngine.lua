-- ChessEngine.lua
-- 国际象棋 AI 核心


local Engine = {}


local Rules = require("ChessRules")
local Config = require("EngineConfig")



local Values = {

	Pawn = 100,
	Knight = 320,
	Bishop = 330,
	Rook = 500,
	Queen = 900,
	King = 20000

}



-- 评估棋盘

function Engine.Evaluate(board)


	local score = 0


	for x=1,8 do

		for y=1,8 do


			local piece = board[x][y]


			if piece then


				local value =
					Values[piece.Type] or 0


				if piece.Color == "White" then

					score += value

				else

					score -= value

				end


			end

		end

	end


	return score

end





-- 复制棋盘

local function Clone(board)


	local new={}


	for x=1,8 do

		new[x]={}

		for y=1,8 do

			new[x][y]=board[x][y]

		end

	end


	return new

end





-- 模拟走法

local function ApplyMove(board,move)


	local copy = Clone(board)


	copy[move.to[1]][move.to[2]]
		=
	copy[move.from[1]][move.from[2]]


	copy[move.from[1]][move.from[2]]=nil


	return copy

end





-- Minimax

local function Search(board,depth,maximizing)


	if depth==0 then

		return Engine.Evaluate(board),nil

	end



	local bestMove=nil



	local color


	if maximizing then

		color="White"

	else

		color="Black"

	end



	local moves={}



	for x=1,8 do

		for y=1,8 do


			local piece=board[x][y]


			if piece and piece.Color==color then


				local list=
					Rules.GetMoves(board,x,y)


				for _,m in pairs(list) do

					table.insert(moves,m)

				end


			end


		end

	end




	if maximizing then


		local best=-math.huge


		for _,move in pairs(moves) do


			local newBoard=
				ApplyMove(board,move)


			local score=
				Search(
					newBoard,
					depth-1,
					false
				)


			if score>best then

				best=score
				bestMove=move

			end

		end


		return best,bestMove



	else


		local best=math.huge


		for _,move in pairs(moves) do


			local newBoard=
				ApplyMove(board,move)


			local score=
				Search(
					newBoard,
					depth-1,
					true
				)


			if score<best then

				best=score
				bestMove=move

			end

		end


		return best,bestMove


	end

end





-- 对外接口

function Engine.GetBestMove(board)


	local setting =
		Config.Get()



	local depth =
		setting.Level



	local _,move =
		Search(
			board,
			depth,
			true
		)


	return move

end



return Engine
