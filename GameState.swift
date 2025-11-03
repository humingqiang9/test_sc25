enum GameState {
    case waiting
    case playing(playerName: String, score: Int)
    case gameOver(winner: String, finalScore: Int)
    case paused(reason: String)
}