import SwiftUI

/// Member home. Layout follows the minimalistic CRM-dashboard reference:
/// greeting header + avatar, a primary "active meeting" card, a stat grid,
/// and an upcoming-meeting card. Data is wired to Supabase in the next step;
/// values here are placeholders.
struct DashboardView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                activeMeetingCard
                statsGrid
                upcomingCard
            }
            .padding(Theme.pad)
            .padding(.bottom, 24)
        }
        .background(Theme.bg.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Welcome back")
                    .font(.subheadline)
                    .foregroundStyle(Theme.secondaryText)
                Text("Hey, Member 👋")
                    .font(.system(.title2, design: .rounded).weight(.bold))
                    .foregroundStyle(Theme.primaryText)
            }
            Spacer()
            Circle()
                .fill(Theme.accentSoft)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundStyle(Theme.accent)
                )
        }
        .padding(.top, 8)
    }

    private var activeMeetingCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Label("Live now", systemImage: "dot.radiowaves.left.and.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.success)
                    Spacer()
                }
                Text("No active meeting")
                    .font(.system(.title3, design: .rounded).weight(.semibold))
                    .foregroundStyle(Theme.primaryText)
                Text("When your club starts a meeting, join the timer, vote, and submit evaluations from here.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.secondaryText)
                Button { } label: { Text("Browse meetings") }
                    .buttonStyle(PrimaryButtonStyle())
            }
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 14) {
            StatCard(icon: "mic.fill", value: "0", label: "Speeches", tint: Theme.accent)
            StatCard(icon: "trophy.fill", value: "0", label: "Wins", tint: Theme.warning)
            StatCard(icon: "checkmark.seal.fill", value: "0", label: "Evaluations", tint: Theme.success)
            StatCard(icon: "calendar", value: "0", label: "Attended", tint: Theme.accent)
        }
    }

    private var upcomingCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 12) {
                Text("Upcoming")
                    .font(.system(.headline, design: .rounded))
                    .foregroundStyle(Theme.primaryText)
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Theme.accentSoft)
                        .frame(width: 46, height: 46)
                        .overlay(Image(systemName: "calendar").foregroundStyle(Theme.accent))
                    VStack(alignment: .leading, spacing: 3) {
                        Text("No meetings scheduled")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(Theme.primaryText)
                        Text("Join or create a club to get started")
                            .font(.caption)
                            .foregroundStyle(Theme.secondaryText)
                    }
                    Spacer()
                }
            }
        }
    }
}
