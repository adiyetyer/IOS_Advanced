import SwiftUI

// MARK: - Data Model

struct FavoriteItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let emoji: String
    var isFavorite: Bool = false
}

// MARK: - Row View

struct ItemRow: View {
    let item: FavoriteItem
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Text(item.emoji)
                .font(.title2)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.title)
                    .font(.body)
                    .fontWeight(.medium)
                Text(item.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button(action: onToggle) {
                Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(item.isFavorite ? .red : .gray)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Content View

struct ContentView: View {

    // MARK: Action Movies
    @State private var actionMovies: [FavoriteItem] = [
        FavoriteItem(title: "The Dark Knight", subtitle: "Christopher Nolan · 2008", emoji: "🦇"),
        FavoriteItem(title: "Mad Max: Fury Road", subtitle: "George Miller · 2015", emoji: "🚗"),
        FavoriteItem(title: "John Wick", subtitle: "Chad Stahelski · 2014", emoji: "🔫"),
        FavoriteItem(title: "Die Hard", subtitle: "John McTiernan · 1988", emoji: "🏢"),
        FavoriteItem(title: "Mission: Impossible", subtitle: "Brian De Palma · 1996", emoji: "💣"),
        FavoriteItem(title: "Gladiator", subtitle: "Ridley Scott · 2000", emoji: "⚔️"),
        FavoriteItem(title: "Top Gun: Maverick", subtitle: "Joseph Kosinski · 2022", emoji: "✈️"),
        FavoriteItem(title: "The Matrix", subtitle: "The Wachowskis · 1999", emoji: "💊"),
        FavoriteItem(title: "Heat", subtitle: "Michael Mann · 1995", emoji: "🏙️"),
        FavoriteItem(title: "Avengers: Endgame", subtitle: "Russo Brothers · 2019", emoji: "🦾")
    ]

    // MARK: Comedy Movies
    @State private var comedyMovies: [FavoriteItem] = [
        FavoriteItem(title: "The Grand Budapest Hotel", subtitle: "Wes Anderson · 2014", emoji: "🏨"),
        FavoriteItem(title: "Superbad", subtitle: "Greg Mottola · 2007", emoji: "🎉"),
        FavoriteItem(title: "Home Alone", subtitle: "Chris Columbus · 1990", emoji: "🏠"),
        FavoriteItem(title: "Bridesmaids", subtitle: "Paul Feig · 2011", emoji: "💒"),
        FavoriteItem(title: "The Nice Guys", subtitle: "Shane Black · 2016", emoji: "🕵️"),
        FavoriteItem(title: "Groundhog Day", subtitle: "Harold Ramis · 1993", emoji: "🦔"),
        FavoriteItem(title: "Knives Out", subtitle: "Rian Johnson · 2019", emoji: "🔪"),
        FavoriteItem(title: "Game Night", subtitle: "John Francis Daley · 2018", emoji: "🎲"),
        FavoriteItem(title: "The Other Guys", subtitle: "Adam McKay · 2010", emoji: "👮"),
        FavoriteItem(title: "Clue", subtitle: "Jonathan Lynn · 1985", emoji: "🕯️")
    ]

    // MARK: Sci-Fi Movies
    @State private var scifiMovies: [FavoriteItem] = [
        FavoriteItem(title: "Interstellar", subtitle: "Christopher Nolan · 2014", emoji: "🪐"),
        FavoriteItem(title: "Dune", subtitle: "Denis Villeneuve · 2021", emoji: "🏜️"),
        FavoriteItem(title: "Arrival", subtitle: "Denis Villeneuve · 2016", emoji: "🛸"),
        FavoriteItem(title: "Blade Runner 2049", subtitle: "Denis Villeneuve · 2017", emoji: "🤖"),
        FavoriteItem(title: "2001: A Space Odyssey", subtitle: "Stanley Kubrick · 1968", emoji: "🌌"),
        FavoriteItem(title: "Inception", subtitle: "Christopher Nolan · 2010", emoji: "🌀"),
        FavoriteItem(title: "Ex Machina", subtitle: "Alex Garland · 2014", emoji: "🧬"),
        FavoriteItem(title: "Everything Everywhere", subtitle: "Daniels · 2022", emoji: "🥢"),
        FavoriteItem(title: "Edge of Tomorrow", subtitle: "Doug Liman · 2014", emoji: "⏱️"),
        FavoriteItem(title: "Annihilation", subtitle: "Alex Garland · 2018", emoji: "🌿")
    ]

    // MARK: Horror Movies
    @State private var horrorMovies: [FavoriteItem] = [
        FavoriteItem(title: "Hereditary", subtitle: "Ari Aster · 2018", emoji: "👁️"),
        FavoriteItem(title: "Get Out", subtitle: "Jordan Peele · 2017", emoji: "🪑"),
        FavoriteItem(title: "The Shining", subtitle: "Stanley Kubrick · 1980", emoji: "🪓"),
        FavoriteItem(title: "Midsommar", subtitle: "Ari Aster · 2019", emoji: "🌸"),
        FavoriteItem(title: "A Quiet Place", subtitle: "John Krasinski · 2018", emoji: "🤫"),
        FavoriteItem(title: "It Follows", subtitle: "David Robert Mitchell · 2014", emoji: "👣"),
        FavoriteItem(title: "The Witch", subtitle: "Robert Eggers · 2015", emoji: "🐐"),
        FavoriteItem(title: "Sinister", subtitle: "Scott Derrickson · 2012", emoji: "📽️"),
        FavoriteItem(title: "Us", subtitle: "Jordan Peele · 2019", emoji: "✂️"),
        FavoriteItem(title: "Alien", subtitle: "Ridley Scott · 1979", emoji: "👽")
    ]

    var totalFavorites: Int {
        (actionMovies + comedyMovies + scifiMovies + horrorMovies)
            .filter(\.isFavorite).count
    }

    var totalItems: Int {
        actionMovies.count + comedyMovies.count + scifiMovies.count + horrorMovies.count
    }

    var body: some View {
        NavigationStack {
            List {
                // MARK: Action Section
                Section("🎬 Action") {
                    ForEach($actionMovies) { $item in
                        ItemRow(item: item) { item.isFavorite.toggle() }
                    }
                }

                // MARK: Comedy Section
                Section("😂 Comedy") {
                    ForEach($comedyMovies) { $item in
                        ItemRow(item: item) { item.isFavorite.toggle() }
                    }
                }

                // MARK: Sci-Fi Section
                Section("🚀 Sci-Fi") {
                    ForEach($scifiMovies) { $item in
                        ItemRow(item: item) { item.isFavorite.toggle() }
                    }
                }

                // MARK: Horror Section
                Section("👻 Horror") {
                    ForEach($horrorMovies) { $item in
                        ItemRow(item: item) { item.isFavorite.toggle() }
                    }
                }

                // MARK: Footer Counter
                Section {
                    HStack {
                        Label("Total Movies", systemImage: "film.stack")
                        Spacer()
                        Text("\(totalItems)")
                            .foregroundStyle(.secondary)
                    }
                    HStack {
                        Label("Favorited", systemImage: "heart.fill")
                            .foregroundStyle(.red)
                        Spacer()
                        Text("\(totalFavorites)")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("My Favorite Movies")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
