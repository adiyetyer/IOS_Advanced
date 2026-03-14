import Foundation
import Combine

// MARK: - ViewModel

@MainActor
class HeroViewModel: ObservableObject {

    @Published var hero: Hero?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    func fetchRandomHero() async {
        isLoading = true
        errorMessage = nil

        let randomId = Int.random(in: 1...731)
        let urlString = "https://akabab.github.io/superhero-api/api/id/\(randomId).json"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL."
            isLoading = false
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            hero = try JSONDecoder().decode(Hero.self, from: data)
        } catch {
            errorMessage = "Could not load hero. Check your connection and try again."
        }

        isLoading = false
    }
}
