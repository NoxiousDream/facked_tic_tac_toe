import Foundation


func getIntInput(prompt: String, min: Int, max: Int) -> Int {
    while true {
        print(prompt, terminator: "")
        if let input = readLine(), let num = Int(input), num >= min && num <= max {
            return num
        }
        print("Пожалуйста, введите целое число от \(min) до \(max).")
    }
}

func getGameMode() -> Bool {
    print("\nВыберите режим игры:")
    print("1. Человек vs Человек")
    print("2. Человек vs Компьютер")
    let choice = getIntInput(prompt: "Ваш выбор (1 или 2): ", min: 1, max: 2)
    return choice == 2
}

func getBoardSize() -> Int {
    return getIntInput(prompt: "\nВведите размер поля (от 3 до 6): ", min: 3, max: 6)
}

func playGame() {
    let size = getBoardSize()
    let isAI = getGameMode()
    let game = TicTacToe(size: size)
    
    print("\nИгра началась! Игрок 'X' ходит первым.")
    if isAI { print("Вы играете за 'X', компьютер — за 'O'.") }
    print("Текущее поле (\(size)x\(size)):\n")
    
    while true {
        game.printBoard()
        
        var row: Int, col: Int
        
        if isAI && game.currentPlayer == .O {
            print("Ход компьютера...")
            if let move = game.getBestMove(aiPlayer: .O, humanPlayer: .X) {
                row = move.0
                col = move.1
                let computer = game.makeMove(row: row, col: col, player: .O)
                assert(computer)
                print("Компьютер поставил 'O' в (\(row), \(col))")
            }
        } else {
            let playerSymbol = game.currentPlayer.rawValue
            repeat {
                row = getIntInput(prompt: "Игрок \(playerSymbol): введите строку (1-\(size)): ", min: 1, max: size)
                col = getIntInput(prompt: "Игрок \(playerSymbol): введите столбец (1-\(size)): ", min: 1, max: size)
            } while !game.makeMove(row: row-1, col: col-1, player: game.currentPlayer)
        }
        
        if game.checkWin(player: game.currentPlayer) {
            game.printBoard()
            if isAI && game.currentPlayer == .O {
                print("Компьютер победил! 🤖")
            } else {
                let playerNum = (game.currentPlayer == .X) ? 1 : 2
                print("Игрок \(playerNum) победил! 🎉")
            }
            break
        }
        
        if game.isBoardFull() {
            game.printBoard()
            print("Ничья! 🤝")
            break
        }
        
        game.switchPlayer()
    }
}


func main() {
    repeat {
        playGame()
        print("\nХотите сыграть ещё раз?")
        print("1. Да")
        print("2. Нет")
        let again = getIntInput(prompt: "Ваш выбор: ", min: 1, max: 2)
        if again == 2 { break }
    } while true
    print("Спасибо за игру! 👋")
}


main()
