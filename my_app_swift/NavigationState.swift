import SwiftUI

class NavigationState: ObservableObject {
	@Published var currentTabbar: Tabbar = .mvvm
	@Published var showMenu: Bool = false
}
