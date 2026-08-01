-- ChessRules.lua
-- 国际象棋规则核心


local Rules = {}



-- 获取棋子移动方向

local Directions = {

	Rook = {
		{1,0},
		{-1,0},
		{0,1},
		{0,-1}
	},


	Bishop = {
		{1,1},
		{1,-1},
		{-1,1},
		{-1,-1}
	},


	Queen = {
		{1,0},
		{-1,0},
		{0,1},
		{0,-1},
		{1,1},
		{1,-1},
		{-1,1},
		{-1,-1}
	}

}



-- 判断位置是否在棋盘内

function Rules.IsInside(x,y)

	return x>=1 and x<=8 and y>=1 and y<=8

end



-- 生成基础走法

function Rules.GetMoves(board,x,y)


	local piece = board[x][y]

	if not piece then
		return {}
	end


	local moves = {}


	-- 车/象/后

	local dirs = Directions[piece.Type]


	if dirs then

		for _,dir in pairs(dirs) do


			local nx = x + dir[1]
			local ny = y + dir[2]


			while Rules.IsInside(nx,ny) do


				if board[nx][ny] == nil then

					table.insert(
						moves,
						{
							from={x,y},
							to={nx,ny}
						}
					)


				else

					break

				end


				nx += dir[1]
				ny += dir[2]

			end


		end

	end



	return moves

end



return Rules
