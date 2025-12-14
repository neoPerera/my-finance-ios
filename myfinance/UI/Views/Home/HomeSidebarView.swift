import SwiftUI

struct HomeSidebarView: View {
    @ObservedObject var vm: HomeViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer().frame(height: 100)
            
            ForEach(MenuItem.allCases) { item in
                Button(action: { vm.selectMenu(item) }) {
                    HStack {
                        Image(systemName: item.icon)
                        Text(item.rawValue)
                            .font(.headline)
                    }
                    .padding()
                    .foregroundColor(vm.selectedMenu == item ? .blue : .primary)
                    .background(vm.selectedMenu == item ? Color(UIColor.systemGray5) : Color.clear)
                }
            }
            
            Spacer()
            
            Button(action: { vm.logout() }) {
                HStack {
                    Image(systemName: "arrowshape.turn.up.left.fill")
                    Text("Logout")
                        .font(.headline)
                }
                .padding()
                .foregroundColor(.red)
            }
            .padding(.bottom, 30)
        }
        .frame(width: 250)
        .frame(maxHeight: .infinity, alignment: .top)
        .background(Color(UIColor.systemBackground))
        .offset(x: vm.showSidebar ? 0 : -250)
        .shadow(radius: 5)
    }
}
