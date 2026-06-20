import SwiftUI

/// Tab shell. Dashboard / Clubs / Profile. Clubs & Profile get their real
/// screens in the next Phase 1 step.
struct MainTabView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        TabView {
            NavigationStack { DashboardView() }
                .tabItem { Label("Home", systemImage: "house.fill") }

            NavigationStack {
                placeholder("Clubs", "person.3.fill", "Search, create and join clubs")
                    .navigationTitle("Clubs")
            }
            .tabItem { Label("Clubs", systemImage: "person.3.fill") }

            NavigationStack { ProfileScreen() }
                .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .tint(Theme.accent)
    }

    private func placeholder(_ title: String, _ icon: String, _ subtitle: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 44))
                .foregroundStyle(Theme.accent)
            Text(title).font(.system(.title2, design: .rounded).weight(.bold))
            Text(subtitle).font(.subheadline).foregroundStyle(Theme.secondaryText)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.bg.ignoresSafeArea())
    }
}

/// Minimal profile screen with sign-out for now.
private struct ProfileScreen: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                Circle()
                    .fill(Theme.accentSoft)
                    .frame(width: 84, height: 84)
                    .overlay(Image(systemName: "person.fill").font(.system(size: 34)).foregroundStyle(Theme.accent))
                    .padding(.top, 8)
                Text("My Profile")
                    .font(.system(.title3, design: .rounded).weight(.semibold))
                    .foregroundStyle(Theme.primaryText)
                Card {
                    Button(role: .destructive) {
                        Task { await authVM.signOut() }
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Sign out")
                            Spacer()
                        }
                        .foregroundStyle(Theme.danger)
                    }
                }
            }
            .padding(Theme.pad)
        }
        .background(Theme.bg.ignoresSafeArea())
        .navigationTitle("Profile")
    }
}
