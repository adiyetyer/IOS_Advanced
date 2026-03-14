import SwiftUI

struct ContentView: View {
    
    let gameNames = ["Minecraft", "Stardew Valley", "Zelda: BotW", "The Last of Us", "Elden Ring", "Dark Souls", "GTA V", "Cyberpunk 2077"]
    
    let gameIcons = ["cube.fill", "sun.max.fill", "leaf.fill", "cross.fill", "crown.fill", "flame.fill", "car.fill", "bolt.fill"]
    
    let gameDescriptions = [
        "Mine stuff and build whatever you want",
        "Farming game but actually really fun",
        "Open world Zelda, you can climb everything",
        "Super sad story but one of the best games ever",
        "Dark Souls but even bigger and harder",
        "Really hard RPG, you will die a lot",
        "Steal cars and do missions in a huge city",
        "Cool futuristic game set in Night City"
    ]
    
    @State var currentGame = 0
    @State var isFavorite = false
    @State var timesPressed = 0
    
    var body: some View {
        VStack(spacing: 16) {
            
            Spacer()
            
            Image(systemName: gameIcons[currentGame])
                .font(.system(size: 80))
                .foregroundColor(.indigo)
                .padding(.bottom, 8)
            
            Text(gameNames[currentGame])
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text(gameDescriptions[currentGame])
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
            
            Divider()
                .padding(.horizontal, 30)
            
            Button {
                isFavorite.toggle()
            } label: {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(isFavorite ? .red : .gray)
                    .font(.title2)
            }
            
            Button("Pick a random game") {
                currentGame = Int.random(in: 0..<gameNames.count)
                isFavorite = false
                timesPressed += 1
            }
            .buttonStyle(.borderedProminent)
            .tint(.indigo)
            
            if timesPressed > 0 {
                Text("You've picked \(timesPressed) times")
                    .foregroundColor(.gray)
                    .font(.footnote)
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
