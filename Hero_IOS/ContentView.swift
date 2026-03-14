import SwiftUI

// MARK: - Content View

struct ContentView: View {

    @StateObject private var viewModel = HeroViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    if viewModel.isLoading {
                        // MARK: Loading State
                        ProgressView("Loading hero...")
                            .padding(.top, 60)

                    } else if let message = viewModel.errorMessage {
                        // MARK: Error State
                        VStack(spacing: 12) {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.largeTitle)
                                .foregroundStyle(.red)
                            Text(message)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.top, 60)

                    } else if let hero = viewModel.hero {
                        // MARK: Hero Card
                        HeroCardView(hero: hero)

                    } else {
                        // MARK: Empty State
                        VStack(spacing: 12) {
                            Image(systemName: "person.fill.questionmark")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                            Text("Tap the button to discover a random hero!")
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, 60)
                    }

                    // MARK: Randomize Button
                    Button {
                        Task {
                            await viewModel.fetchRandomHero()
                        }
                    } label: {
                        Label("Randomize!", systemImage: "shuffle")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .padding(.horizontal)
                    .disabled(viewModel.isLoading)
                }
                .padding(.bottom, 24)
            }
            .navigationTitle("Hero Randomizer")
        }
    }
}

// MARK: - Hero Card View

struct HeroCardView: View {
    let hero: Hero

    var body: some View {
        VStack(spacing: 16) {

            // MARK: 1. Hero Image
            AsyncImage(url: URL(string: hero.images.lg)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(height: 280)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(height: 280)
                        .clipped()
                case .failure:
                    Image(systemName: "person.crop.rectangle")
                        .font(.system(size: 60))
                        .foregroundStyle(.secondary)
                        .frame(height: 280)
                @unknown default:
                    EmptyView()
                }
            }
            .cornerRadius(16)
            .padding(.horizontal)

            // MARK: 2. Hero Name
            Text(hero.name)
                .font(.largeTitle)
                .bold()

            // MARK: 3. Full Name
            if !hero.biography.fullName.isEmpty {
                Text(hero.biography.fullName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Divider().padding(.horizontal)

            // MARK: Powerstats (attributes 4–9)
            VStack(alignment: .leading, spacing: 10) {
                Text("Power Stats")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                StatRow(label: "Intelligence", value: hero.powerstats.intelligence)
                StatRow(label: "Strength",     value: hero.powerstats.strength)
                StatRow(label: "Speed",        value: hero.powerstats.speed)
                StatRow(label: "Durability",   value: hero.powerstats.durability)
                StatRow(label: "Power",        value: hero.powerstats.power)
                StatRow(label: "Combat",       value: hero.powerstats.combat)
            }
            .padding(.horizontal)

            Divider().padding(.horizontal)

            // MARK: Details (attributes 10–14)
            VStack(alignment: .leading, spacing: 8) {
                Text("Details")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                InfoRow(label: "Gender",           value: hero.appearance.gender)
                InfoRow(label: "Race",             value: hero.appearance.race ?? "Unknown")
                InfoRow(label: "Eye Color",        value: hero.appearance.eyeColor)
                InfoRow(label: "Hair Color",       value: hero.appearance.hairColor)
                InfoRow(label: "Publisher",        value: hero.biography.publisher ?? "Unknown")
                InfoRow(label: "Alignment",        value: hero.biography.alignment.capitalized)
                InfoRow(label: "First Appearance", value: hero.biography.firstAppearance)
                InfoRow(label: "Occupation",       value: hero.work.occupation)
            }
            .padding(.horizontal)
        }
    }
}

// MARK: - Stat Row

struct StatRow: View {
    let label: String
    let value: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(label)
                    .font(.subheadline)
                Spacer()
                Text("\(value)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            ProgressView(value: Double(value), total: 100)
                .tint(.blue)
        }
    }
}

// MARK: - Info Row

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(width: 130, alignment: .leading)
            Text(value)
                .font(.subheadline)
            Spacer()
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
