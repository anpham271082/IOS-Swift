//
//  Screens.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 9/2/25.
//

//
//  NavigationDrawer.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 9/1/25.
//
import SwiftUI

struct Screens: View {
	@Binding var selectedTab: String
	init(selectedTab: Binding<String>) {
		   self._selectedTab = selectedTab   // <- gán Binding
		   UITabBar.appearance().isHidden = true
	   }
	var body: some View {
		TabView(selection: $selectedTab){
			History()
				.tag("History")
			Notifications()
				.tag( "Notifications")
			Settings()
				.tag( "Settings")
		}
	}
}


struct Notifications: View {
	var body: some View{
		NavigationView{
			ZStack {
				Color.gray.ignoresSafeArea()
				Text("Notifications")
					.font(.largeTitle)
					.fontWeight(.heavy)
					.foregroundColor(.black)
					.navigationTitle("Notifications")
			}
		}
	}
}
struct Settings: View {
	var body: some View{
		NavigationView{
			ZStack {
				Color.gray.ignoresSafeArea()
				Text("Settings")
					.font(.largeTitle)
					.fontWeight(.heavy)
					.foregroundColor(.black)
					.navigationTitle("Settings")
			}
		}
	}
}
