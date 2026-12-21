import SwiftUI

private let lime = Color(red: 0.70, green: 1.0, blue: 0.12)
private let ink = Color(red: 0.035, green: 0.055, blue: 0.075)

struct ContentView: View {
    @State private var selected = "Home"
    @State private var showFloating = true
    @State private var showQuickMenu = false

    private let tabs = ["Home", "Heroes", "Combat", "Skins", "Stats", "Account"]

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ink.ignoresSafeArea()
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        if selected == "Home" { home }
                        else { section(for: selected) }
                    }
                    .padding(20)
                    .padding(.bottom, 90)
                }
                bottomBar
            }
            if showFloating {
                Button { withAnimation(.spring(response: 0.32)) { showQuickMenu.toggle() } } label: {
                    Image(systemName: showQuickMenu ? "xmark" : "leaf.fill")
                        .font(.system(size: 21, weight: .bold))
                        .foregroundStyle(ink)
                        .frame(width: 58, height: 58)
                        .background(lime, in: Circle())
                        .shadow(color: lime.opacity(0.35), radius: 18, y: 5)
                }
                .padding(.trailing, 20)
                .padding(.bottom, 88)
                .accessibilityLabel("LEMON quick menu")
            }
            if showQuickMenu {
                VStack(alignment: .leading, spacing: 12) {
                    Text("LEMON QUICK MENU").font(.caption.bold()).foregroundStyle(lime)
                    ForEach(["Heroes", "Combat", "Skins", "Stats"], id: \.self) { item in
                        Button(item) { selected = item; showQuickMenu = false }
                            .foregroundStyle(.white)
                    }
                }
                .padding(18)
                .background(Color(red: 0.08, green: 0.12, blue: 0.14), in: RoundedRectangle(cornerRadius: 18))
                .overlay(RoundedRectangle(cornerRadius: 18).stroke(lime.opacity(0.5), lineWidth: 1))
                .padding(.trailing, 20)
                .padding(.bottom, 158)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: "leaf.fill").foregroundStyle(lime)
                Text("LEMON").font(.system(size: 23, weight: .black, design: .rounded)).tracking(2)
            }
            Spacer()
            Text("FREE EDITION")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(lime)
                .padding(.horizontal, 10).padding(.vertical, 7)
                .background(lime.opacity(0.12), in: Capsule())
        }
        .padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 16)
    }

    private var home: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("WELCOME BACK").font(.caption.bold()).tracking(2).foregroundStyle(lime)
                Text("Your game companion.").font(.system(size: 29, weight: .bold, design: .rounded))
                Text("Guides, collections and personal stats in one place.")
                    .font(.subheadline).foregroundStyle(.white.opacity(0.58))
            }
            .padding(20).frame(maxWidth: .infinity, alignment: .leading)
            .background(LinearGradient(colors: [Color(red: 0.12, green: 0.20, blue: 0.16), Color(red: 0.07, green: 0.10, blue: 0.12)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 24))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(lime.opacity(0.22), lineWidth: 1))

            HStack {
                stat("APP STATUS", "READY", "checkmark.circle.fill")
                stat("LICENSE", "NOT REQUIRED", "lock.open.fill")
            }
            Text("FEATURES").font(.caption.bold()).tracking(2).foregroundStyle(lime)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                feature("Hero Library", "Browse hero roles and abilities", "person.3.fill", "Heroes")
                feature("Create Combat", "Build manual combo guides", "point.3.connected.trianglepath.dotted", "Combat")
                feature("Skin Gallery", "Explore skin information", "sparkles", "Skins")
                feature("Match Statistics", "Track your own records", "chart.bar.fill", "Stats")
            }
            Text("LEMON is a standalone companion app. It does not connect to or modify Mobile Legends.")
                .font(.footnote).foregroundStyle(.white.opacity(0.42))
                .padding(.top, 4)
        }
    }

    private func stat(_ title: String, _ value: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon).foregroundStyle(lime)
            Text(title).font(.system(size: 9, weight: .bold)).foregroundStyle(.white.opacity(0.5))
            Text(value).font(.system(size: 13, weight: .bold)).foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 17))
    }

    private func feature(_ title: String, _ subtitle: String, _ icon: String, _ target: String) -> some View {
        Button { selected = target } label: {
            VStack(alignment: .leading, spacing: 11) {
                Image(systemName: icon).font(.title2).foregroundStyle(lime)
                Text(title).font(.headline).foregroundStyle(.white)
                Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.5)).multilineTextAlignment(.leading)
            }
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
            .padding(15)
            .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 18))
            .overlay(RoundedRectangle(cornerRadius: 18).stroke(.white.opacity(0.07), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder private func section(for name: String) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(name.uppercased()).font(.caption.bold()).tracking(2).foregroundStyle(lime)
            Text(sectionTitle(name)).font(.largeTitle.bold())
            Text(sectionDescription(name)).foregroundStyle(.white.opacity(0.58))
            if name == "Heroes" {
                ForEach(["Ling · Assassin", "Franco · Tank", "Browse all heroes · 6 roles"], id: \.self) { row in infoRow(row, "person.fill") }
            } else if name == "Combat" {
                infoRow("Create a manual combo sequence", "plus.circle.fill")
                infoRow("Skill order and timing notes", "list.number")
                infoRow("Save your strategy guides", "bookmark.fill")
            } else if name == "Skins" {
                infoRow("Skin catalogue and preview cards", "sparkles")
                infoRow("Owned / wishlist tracking", "heart.fill")
            } else if name == "Stats" {
                infoRow("Personal match log", "chart.bar.fill")
                infoRow("Win rate calculator", "percent")
                infoRow("Demo rankings — illustrative only", "trophy.fill")
            } else {
                infoRow("Edition: Free · No license key", "lock.open.fill")
                infoRow("Build: 1.0.0 · iOS", "iphone")
                infoRow("Standalone companion app", "leaf.fill")
            }
            Text("Demo content only. No game injection, automation, hidden-player ESP, paid-skin unlocking or stat spoofing.")
                .font(.footnote).foregroundStyle(.white.opacity(0.4)).padding(.top, 12)
        }
    }

    private func infoRow(_ text: String, _ icon: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(lime).frame(width: 24)
            Text(text).font(.subheadline)
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundStyle(.white.opacity(0.35))
        }
        .padding(16).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 14))
    }

    private func sectionTitle(_ name: String) -> String {
        ["Heroes":"Hero Library", "Combat":"Create Combat", "Skins":"Skin Gallery", "Stats":"Match Statistics", "Account":"App & Account"][name] ?? name
    }
    private func sectionDescription(_ name: String) -> String {
        ["Heroes":"Explore hero roles, skills and manual strategy notes.", "Combat":"Create and save your own manual combo guides.", "Skins":"Browse information and keep a personal wishlist.", "Stats":"Record and review your own match performance.", "Account":"LEMON runs in free mode. No license key or sign-in is required."][name] ?? ""
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.self) { tab in
                Button { selected = tab } label: {
                    VStack(spacing: 5) {
                        Image(systemName: tabIcon(tab)).font(.system(size: 16, weight: .semibold))
                        Text(tab).font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(selected == tab ? lime : .white.opacity(0.42))
                    .frame(maxWidth: .infinity).padding(.vertical, 11)
                }
            }
        }
        .background(Color(red: 0.055, green: 0.075, blue: 0.085))
        .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.08)).frame(height: 1) }
    }
    private func tabIcon(_ tab: String) -> String {
        ["Home":"house.fill", "Heroes":"person.3.fill", "Combat":"bolt.fill", "Skins":"sparkles", "Stats":"chart.bar.fill", "Account":"person.crop.circle"][tab] ?? "circle"
    }
}
