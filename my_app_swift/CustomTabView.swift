//
//  ContentView.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/30/25.
//

import SwiftUI
struct CustomTabView: View {
	@Binding var currentTabbar: Tabbar
	@Binding var showMenu: Bool
	var body: some View {
		VStack {
			HStack {
				Button {
					withAnimation(.spring()) {
						showMenu = true
					}
				} label: {
					Image(systemName: "line.3.horizontal.decrease")
						.font(.title.bold())
						.foregroundColor(.white)
				}
				.opacity(showMenu ? 0 : 1)
				Spacer()
			}
			.overlay(
				Text(currentTabbar.rawValue)
					.font(.title2.bold())
					.foregroundColor(.purple)
			)
			.padding([.horizontal, .top])
			.padding(.bottom, 8)
			.padding(.top, getSafeArea().top)
			
			TabView(selection: $currentTabbar) {
				MainTabbar(activeTabbar: $currentTabbar)
									.tag(Tabbar.mvvm)
									.preferredColorScheme(.light)
			}
		}
		.disabled(showMenu)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.overlay(
			Button {
				withAnimation(.spring()) {
				showMenu = false
			   }
			} label: {
				Image(systemName: "xmark")
					.font(.title.bold())
					.foregroundColor(.white)
			}
			.padding(.top, getSafeArea().top + 16)
			.padding(.leading, 16)
			.opacity(showMenu ? 1 : 0)
			, alignment: .topLeading
		)
		
		.background(
			Color.black
		)
	}
}
