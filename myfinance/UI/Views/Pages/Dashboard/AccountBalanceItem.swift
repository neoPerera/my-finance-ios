//
//  DashboardAccountBalanceView.swift
//  myfinance
//

import SwiftUI

// MARK: - Model
struct AccountBalanceItem: Identifiable, Codable {
    let id = UUID()
    let account_name: String
    let account_balance: Double
}

// MARK: - Main View
struct DashboardAccountBalanceView: View {
    @State private var isLoading = true
    @State private var balances: [AccountBalanceItem] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("Account Balance")
                .font(.title2)
                .bold()
                .padding(.horizontal)

            if isLoading {
                // Skeleton loading placeholders
                VStack(spacing: 12) {
                    ForEach(0..<3) { _ in
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 60)
                            .shimmer()
                    }
                }
                .padding()
            } else {
                ForEach(balances) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(item.account_name) Balance (LKR)")
                            .font(.headline)

                        AnimatedNumber(value: item.account_balance)
                            .font(.title3.bold())
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                    .shadow(radius: 1)
                    .padding(.horizontal)
                }
            }
        }
        .onAppear {
            loadData()
        }
    }

    // MARK: - Fake Load (Test Only)
    func loadData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.balances = [
                AccountBalanceItem(account_name: "Main Account", account_balance: 45000),
                AccountBalanceItem(account_name: "Savings", account_balance: 180000),
                AccountBalanceItem(account_name: "Cash", account_balance: 3500)
            ]
            self.isLoading = false
        }
    }
}

// MARK: - Animated Number (CountUp-like)
struct AnimatedNumber: View {
    var value: Double
    @State private var animatedValue: Double = 0

    var body: some View {
        Text(animatedValue, format: .number.precision(.fractionLength(2)))
            .onAppear {
                withAnimation(.easeOut(duration: 1.0)) {
                    animatedValue = value
                }
            }
    }
}

// MARK: - Shimmer Modifier
struct Shimmer: ViewModifier {
    @State private var phase: CGFloat = -200

    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(
                    gradient: Gradient(colors: [.clear, .white.opacity(0.45), .clear]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .offset(x: phase)
                .blendMode(.overlay)
                .mask(content)
            )
            .onAppear {
                withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                    phase = 300
                }
            }
    }
}

extension View {
    func shimmer() -> some View {
        modifier(Shimmer())
    }
}

// MARK: - Preview
struct DashboardAccountBalanceView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardAccountBalanceView()
    }
}
