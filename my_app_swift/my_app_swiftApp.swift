//
//  my_app_swiftApp.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/30/25.
//

import SwiftUI

@main
struct my_app_swiftApp: App {
	@StateObject var vm: NavigationState = NavigationState()
	var body: some Scene {
		WindowGroup {
			ContentView()
				.environmentObject(vm)
		}
	}
}
