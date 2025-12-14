//
//  HomeView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel
    @State private var showSidebar: Bool = false

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .topLeading) {

                // ------------------------------
                // MAIN CONTENT
                // ------------------------------
                HomeContentView(viewModel: viewModel, isSidebarOpen: showSidebar)
                    .edgesIgnoringSafeArea(.bottom)
                    .disabled(showSidebar)
                    .allowsHitTesting(!showSidebar)
                    .blur(radius: showSidebar ? 2 : 0)
                    .zIndex(0)

                // ------------------------------
                // DIM OVERLAY WHEN SIDEBAR OPEN
                // ------------------------------
                if showSidebar {
                    Color.black.opacity(0.25)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation { showSidebar = false }
                        }
                        .transition(.opacity)
                        .zIndex(2)
                }

                // ------------------------------
                // SIDEBAR
                // ------------------------------
                HomeSidebarView(viewModel: viewModel) {
                    withAnimation { showSidebar = false }
                }
                .frame(width: 280)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .offset(x: showSidebar ? 0 : -320)
                .animation(.easeInOut(duration: 0.25), value: showSidebar)
                .zIndex(3)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { withAnimation { showSidebar.toggle() } }) {
                        Image(systemName: "line.horizontal.3")
                            .font(.title2.weight(.medium))
                            .foregroundColor(.primary)
                    }
                }
            }
            .onAppear {
                Task { await viewModel.fetchMenu() }
            }
        }
    }
}

