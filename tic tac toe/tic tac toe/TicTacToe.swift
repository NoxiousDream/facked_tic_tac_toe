import Foundation

class TicTacToe {
    var board: [[Character]]
    let size: Int
    var currentPlayer: Player
    
    init(size: Int) {
        self.size = size
        self.board = Array(repeating: Array(repeating: " ", count: size), count: size)
        self.currentPlayer = .X
    }
    
    func printBoard() {
        
        print("   │" + (0..<size).map { " \($0+1) " }.joined(separator: "│"), terminator: "│\n")
        print(String(repeating: "───$", count: size).replacingOccurrences(of: "$", with: "┼") + "───┤")
        
        for (i, row) in board.enumerated() {
            print(" \(i+1) │" + row.map { " \($0) " }.joined(separator: "│"), terminator: "│\n")
            if i != size - 1 {
                print(String(repeating: "───$", count: size).replacingOccurrences(of: "$", with: "┼") + "───┤")
            } else {
                print(String(repeating: "───$", count: size).replacingOccurrences(of: "$", with: "┴") + "───┘")
            }
        }
        print()
    }
    
    func makeMove(row: Int, col: Int, player: Player) -> Bool {
        guard row >= 0 && row < size && col >= 0 && col < size else { return false }
        guard board[row][col] == " " else { return false }
        board[row][col] = player.rawValue
        return true
    }
    
    func checkWin(player: Player) -> Bool {
        let p = player.rawValue
        
        
        for i in 0..<size {
            if board[i].allSatisfy({ $0 == p }) { return true }
            if (0..<size).allSatisfy({ board[$0][i] == p }) { return true }
        }
        
        if (0..<size).allSatisfy({ board[$0][$0] == p }) { return true }
        
        if (0..<size).allSatisfy({ board[$0][size - 1 - $0] == p }) { return true }
        
        return false
    }
    
    func isBoardFull() -> Bool {
        return board.allSatisfy { row in row.allSatisfy { $0 != " " } }
    }
    
    func getAvailableMoves() -> [(Int, Int)] {
        var moves: [(Int, Int)] = []
        for i in 0..<size {
            for j in 0..<size {
                if board[i][j] == " " {
                    moves.append((i, j))
                }
            }
        }
        return moves
    }
    
    func switchPlayer() {
        currentPlayer = (currentPlayer == .X) ? .O : .X
    }
    
    
    func minimax(depth: Int, isMaximizing: Bool, aiPlayer: Player, humanPlayer: Player) -> Int {
        if checkWin(player: aiPlayer) { return 10 - depth }
        if checkWin(player: humanPlayer) { return depth - 10 }
        if isBoardFull() { return 0 }
        
        let moves = getAvailableMoves()
        
        if isMaximizing {
            var bestScore = Int.min
            for move in moves {
                board[move.0][move.1] = aiPlayer.rawValue
                let score = minimax(depth: depth + 1, isMaximizing: false, aiPlayer: aiPlayer, humanPlayer: humanPlayer)
                board[move.0][move.1] = " "
                bestScore = max(bestScore, score)
            }
            return bestScore
        } else {
            var bestScore = Int.max
            for move in moves {
                board[move.0][move.1] = humanPlayer.rawValue
                let score = minimax(depth: depth + 1, isMaximizing: true, aiPlayer: aiPlayer, humanPlayer: humanPlayer)
                board[move.0][move.1] = " "
                bestScore = min(bestScore, score)
            }
            return bestScore
        }
    }
    
    func getBestMove(aiPlayer: Player, humanPlayer: Player) -> (Int, Int)? {
        var bestScore = Int.min
        var bestMove: (Int, Int)?
        let moves = getAvailableMoves()
        
        for move in moves {
            board[move.0][move.1] = aiPlayer.rawValue
            let score = minimax(depth: 0, isMaximizing: false, aiPlayer: aiPlayer, humanPlayer: humanPlayer)
            board[move.0][move.1] = " "
            if score > bestScore {
                bestScore = score
                bestMove = move
            }
        }
        return bestMove
    }
}
