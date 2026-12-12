import SwiftUI

struct DashboardView: View {
    @State private var selectedGame: GameProfile = .freeFire
    @State private var selectedTab = 0

    private let accent = Color(red: 0.91, green: 0.20, blue: 0.23)

    var body: some View {
        ZStack {
            Color(red: 0.045, green: 0.05, blue: 0.065).ignoresSafeArea()

            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        header
                        hero
                        gameSelector
                        quickTools
                        footer
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 14)
                    .padding(.bottom, 28)
                }

                bottomBar
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("RED SHADOW")
                    .font(.system(size: 19, weight: .black, design: .rounded))
                    .tracking(2.2)
                    .foregroundStyle(.white)
                Text("GAMING COMPANION")
                    .font(.system(size: 9, weight: .semibold))
                    .tracking(2.4)
                    .foregroundStyle(.white.opacity(0.42))
            }

            Spacer()

            Image(systemName: "person.crop.circle")
                .font(.system(size: 25, weight: .light))
                .foregroundStyle(.white.opacity(0.82))
                .padding(10)
                .background(Color.white.opacity(0.055), in: Circle())
        }
    }

    private var hero: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 25)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.19, green: 0.075, blue: 0.09),
                            Color(red: 0.085, green: 0.075, blue: 0.095),
                            Color(red: 0.075, green: 0.08, blue: 0.10)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Circle()
                .fill(accent.opacity(0.13))
                .frame(width: 190, height: 190)
                .blur(radius: 35)
                .offset(x: 205, y: -38)

            VStack(alignment: .leading, spacing: 13) {
                HStack(spacing: 7) {
                    Circle().fill(accent).frame(width: 6, height: 6)
                    Text("YOUR TRAINING SPACE")
                        .font(.system(size: 9, weight: .bold))
                        .tracking(1.8)
                        .foregroundStyle(.white.opacity(0.62))
                }

                Text("PLAY WITH\nPRECISION.")
                    .font(.system(size: 31, weight: .black, design: .rounded))
                    .tracking(-0.7)
                    .lineSpacing(-1)
                    .foregroundStyle(.white)

                Text("Train smarter. Track your progress.")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.white.opacity(0.56))

                HStack(spacing: 8) {
                    Image(systemName: "scope")
                        .font(.system(size: 11, weight: .bold))
                    Text("EXPLORE TRAINING")
                        .font(.system(size: 9, weight: .heavy))
                        .tracking(1.1)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 11)
                .background(accent, in: Capsule())
                .padding(.top, 3)
            }
            .padding(22)
        }
        .frame(height: 238)
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .overlay(RoundedRectangle(cornerRadius: 25).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private var gameSelector: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("GAME PROFILES", detail: "SELECT A PROFILE")

            HStack(spacing: 11) {
                ForEach(GameProfile.allCases) { game in
                    let isSelected = selectedGame == game
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            selectedGame = game
                        }
                    } label: {
                        HStack(spacing: 11) {
                            Image(systemName: game.symbol)
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(isSelected ? accent : .white.opacity(0.68))
                                .frame(width: 37, height: 37)
                                .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 11))

                            VStack(alignment: .leading, spacing: 4) {
                                Text(game.rawValue)
                                    .font(.system(size: 10, weight: .heavy))
                                    .tracking(0.6)
                                    .foregroundStyle(.white)
                                Text(game.subtitle)
                                    .font(.system(size: 9, weight: .medium))
                                    .foregroundStyle(.white.opacity(0.42))
                            }
                            Spacer(minLength: 0)
                            if isSelected {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 14))
                                    .foregroundStyle(accent)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            isSelected ? accent.opacity(0.105) : Color.white.opacity(0.035),
                            in: RoundedRectangle(cornerRadius: 16)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(isSelected ? accent.opacity(0.65) : .white.opacity(0.07), lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var quickTools: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("QUICK ACCESS", detail: "YOUR TOOLS")

            VStack(spacing: 9) {
                ToolRow(
                    icon: "scope",
                    title: "Aim Trainer",
                    subtitle: "Reaction and target practice",
                    accent: accent
                )
                ToolRow(
                    icon: "slider.horizontal.3",
                    title: "Sensitivity Lab",
                    subtitle: "Save and compare game settings",
                    accent: accent
                )
                ToolRow(
                    icon: "chart.bar.xaxis",
                    title: "Performance",
                    subtitle: "Review your training progress",
                    accent: accent
                )
            }
        }
    }

    private func sectionHeading(_ title: String, detail: String) -> some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.system(size: 11, weight: .heavy))
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.9))
            Spacer()
            Text(detail)
                .font(.system(size: 8, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(.white.opacity(0.32))
        }
    }

    private var footer: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("RED SHADOW")
                    .font(.system(size: 9, weight: .black))
                    .tracking(1.8)
                    .foregroundStyle(.white.opacity(0.55))
                Text("Independent gaming companion • Version 1.0")
                    .font(.system(size: 9))
                    .foregroundStyle(.white.opacity(0.3))
            }
            Spacer()
            Text("BETA")
                .font(.system(size: 8, weight: .heavy))
                .tracking(1)
                .foregroundStyle(accent)
                .padding(.horizontal, 9)
                .padding(.vertical, 6)
                .background(accent.opacity(0.12), in: Capsule())
        }
        .padding(.top, 3)
    }

    private var bottomBar: some View {
        HStack {
            tabItem(icon: "square.grid.2x2.fill", title: "HOME", index: 0)
            Spacer()
            tabItem(icon: "scope", title: "TRAIN", index: 1)
            Spacer()
            tabItem(icon: "chart.bar", title: "STATS", index: 2)
            Spacer()
            tabItem(icon: "gearshape", title: "SETTINGS", index: 3)
        }
        .padding(.horizontal, 28)
        .padding(.top, 13)
        .padding(.bottom, 9)
        .background(Color(red: 0.065, green: 0.07, blue: 0.085))
        .overlay(alignment: .top) {
            Rectangle().fill(.white.opacity(0.07)).frame(height: 1)
        }
    }

    private func tabItem(icon: String, title: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 16, weight: .semibold))
                Text(title).font(.system(size: 8, weight: .heavy)).tracking(0.7)
            }
            .foregroundStyle(selectedTab == index ? accent : .white.opacity(0.38))
        }
        .buttonStyle(.plain)
    }
}

private struct ToolRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let accent: Color

    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(accent)
                .frame(width: 42, height: 42)
                .background(accent.opacity(0.10), in: RoundedRectangle(cornerRadius: 13))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(.white.opacity(0.42))
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white.opacity(0.3))
        }
        .padding(12)
        .background(Color.white.opacity(0.035), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.055), lineWidth: 1))
    }
}
