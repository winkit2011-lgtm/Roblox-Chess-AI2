-- MoveController.lua
-- 国际象棋走法执行模块


local Controller = {}



-- 执行移动

function Controller.Move(board, move)


	if not move then

		print("没有可执行的走法")

		return false

	end



	local fromX = move.from[1]
	local fromY = move.from[2]

	local toX = move.to[1]
	local toY = move.to[2]



	local piece = board[fromX][fromY]


	if not piece then

		print("起点没有棋子")

		return false

	end



	-- 移动棋子

	board[toX][toY] = piece

	board[fromX][fromY] = nil



	print(
		"移动完成:",
		fromX,
		fromY,
		"->",
		toX,
		toY
	)



	return true

end



return Controller
