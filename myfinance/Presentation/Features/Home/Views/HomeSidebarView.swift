//
//  HomeSidebarView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct HomeSidebarView: View {
    @ObservedObject var viewModel: HomeViewModel
    var onMenuSelect: (() -> Void)?

    var body: some View {
        ZStack {
            // Blurred background full height
            VisualEffectBlurView(style: .systemMaterial)
                .ignoresSafeArea()
                .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)

            VStack(spacing: 0) {
                // --- FIX: NON-SCROLLABLE HEADER ---
                VStack(spacing: 12) {
                    // Logo
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: "banknote.fill")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    }
                    
                    Text("MyFinance")
                        .font(.title.bold())
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                }
                .padding(.top, 50)
                .padding(.bottom, 24)
                .frame(maxWidth: .infinity)
                .background(Color.clear)

                // --- SCROLLABLE MENU ITEMS ---
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading…")
                        .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        .padding()
                    Spacer()
                } else {
                    ScrollView(.vertical, showsIndicators: true) {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(viewModel.nestedMenuItems) { item in
                                NestedSidebarMenuItem(
                                    item: item,
                                    viewModel: viewModel,
                                    onMenuSelect: onMenuSelect
                                )
                            }

                            Spacer(minLength: 20)
                        }
                        .padding(.horizontal, 8)
                    }
                }

                // --- STICKY LOGOUT ---
                SidebarMenuItem(
                    item: MenuItem(
                        id: "logout",
                        name: "Logout",
                        menuId: nil,
                        icon: "arrowshape.turn.up.left.fill",
                        link: "",
                        component: "",
                        isMenu: true,
                        isActive: true
                    ),
                    isSelected: false,
                    color: .red
                ) {
                    viewModel.logout()
                    onMenuSelect?()
                }
                .padding(.horizontal, 8)
                .padding(.bottom, 30)
            }
        }
        .frame(width: 280)
        .frame(maxHeight: .infinity)
        .contentShape(Rectangle())
        .zIndex(2)
    }
}

struct NestedSidebarMenuItem: View {
    let item: NestedMenuItem
    @ObservedObject var viewModel: HomeViewModel
    var onMenuSelect: (() -> Void)?
    
    @State private var isExpanded: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if item.isParent {
                // Parent item with children - expandable
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle()
                    }
                } label: {
                    HStack(spacing: 16) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.gray.opacity(0.1))
                                .frame(width: 40, height: 40)
                            
                            Image(systemName: MenuIconMapper.iconForMenuName(item.name))
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                        
                        Text(item.name)
                            .font(.body.weight(.medium))
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.secondary)
                            .rotationEffect(.degrees(isExpanded ? 90 : 0))
                            .animation(.easeInOut(duration: 0.2), value: isExpanded)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)
                    .contentShape(Rectangle())
                }
                .buttonStyle(PlainButtonStyle())
                
                // Children items
                if isExpanded {
                    VStack(alignment: .leading, spacing: 2) {
                        ForEach(item.children) { child in
                            NestedSidebarMenuItem(
                                item: child,
                                viewModel: viewModel,
                                onMenuSelect: onMenuSelect
                            )
                            .padding(.leading, 32)
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            } else {
                // Leaf item - selectable menu item
                let isSelected = viewModel.selectedMenuId == item.id
                let mappedIcon = MenuIconMapper.iconForMenuItem(
                    component: item.component,
                    name: item.name,
                    providedIcon: item.icon
                )
                SidebarMenuItem(
                    item: MenuItem(
                        id: item.id,
                        name: item.name,
                        menuId: nil,
                        icon: mappedIcon,
                        link: item.link,
                        component: item.component,
                        isMenu: item.isMenu,
                        isActive: item.isActive
                    ),
                    isSelected: isSelected,
                    color: .blue,
                    isNested: true
                ) {
                    viewModel.selectMenu(item)
                    onMenuSelect?()
                }
            }
        }
    }
}

struct SidebarMenuItem: View {
    let item: MenuItem
    let isSelected: Bool
    var color: Color = .blue
    var isNested: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: isNested ? 8 : 10)
                        .fill(isSelected ? color.opacity(0.2) : (isNested ? Color.gray.opacity(0.08) : Color.gray.opacity(0.1)))
                        .frame(width: isNested ? 32 : 40, height: isNested ? 32 : 40)
                    
                    Image(systemName: MenuIconMapper.iconForMenuItem(
                        component: item.component,
                        name: item.name,
                        providedIcon: item.icon
                    ))
                        .font(.system(size: isNested ? 16 : 18, weight: isSelected ? .semibold : .regular))
                        .foregroundColor(isSelected ? color : (isNested ? .secondary : .primary))
                        .imageScale(.medium)
                }

                Text(item.name)
                    .font(.system(size: isNested ? 14 : 16, weight: isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? color : (isNested ? .secondary : .primary))

                Spacer()
                
                if isSelected {
                    Circle()
                        .fill(color)
                        .frame(width: 6, height: 6)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, isNested ? 10 : 12)
            .padding(.horizontal, isNested ? 12 : 16)
            .contentShape(Rectangle())
            .background(
                RoundedRectangle(cornerRadius: isNested ? 12 : 14)
                    .fill(isSelected ? color.opacity(0.1) : Color.clear)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

