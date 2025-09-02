import SwiftUI

struct ContentView: View {
	@EnvironmentObject private var vm: NavigationState
	init() {
		UITabBar.appearance().isHidden = true
	}
	var body: some View {
		NavigationStack {
			ZStack(alignment: .leading) {
				
				SideMenu(currentTabbar: $vm.currentTabbar)
				
				CustomTabView(currentTabbar: $vm.currentTabbar, showMenu: $vm.showMenu)
					.cornerRadius(vm.showMenu ? 25 : 0)
					.rotation3DEffect(.init(degrees: vm.showMenu ? -15 : 0), axis: (x: 0, y: 1, z: 0), anchor: .trailing)
					.offset(x: vm.showMenu ? getReact().width / 2-50 : 0)
					.ignoresSafeArea()
				if vm.showMenu {
					Color.black.opacity(0.001)
						.frame(width: getReact().width / 2 + 50, height: getReact().height) // chỉ phủ phần content
						.offset(x: getReact().width / 2 )
						.onTapGesture {
							withAnimation(.spring()) {
								vm.showMenu = false
							}
						}
				}
			}
			.preferredColorScheme(.dark)
		}
	}
}

