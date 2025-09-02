//
//  Drawer.swift
//  NavigationDrawer
//
//  Created by recherst on 2021/8/28.
//

import SwiftUI

struct NDMenu: View {
	@Binding var selectedTab :String
	@Namespace var animation
	var body: some View {
		VStack(alignment: .leading, spacing: 15,
			content: {
			Image("p1")
				.resizable()
				.aspectRatio(contentMode: .fill)
				.frame(width: 70, height: 70)
				.cornerRadius(10)
				.padding(.top, 50)
			
			VStack(alignment: .leading, spacing: 6, content: {
				Text("An Pham")
					.font(.title)
					.fontWeight(.heavy)
					.foregroundColor(.white)
			})
			
			VStack(alignment: .leading, spacing: 10){
				TabButton(image: "clock", title: "History", selectedTab: $selectedTab, animation: animation)
				
				TabButton(image: "bell", title: "Notifications", selectedTab: $selectedTab, animation: animation)
				
				TabButton(image: "gearshape", title: "Settings", selectedTab: $selectedTab, animation: animation)
			}
			.padding(.leading, -15)
			.padding(.top, 50)
			
			Spacer()
			
			VStack(alignment: .leading, spacing: 6, content: {
				TabButton(image:
							"rectangle.righthalf.inset.fill.arrow.right", title: "Log out", selectedTab: .constant(""), animation: animation)
				.padding(.leading,-15)

				Text("App Version : 1.0")
					.font(.caption)
					.fontWeight(.semibold)
					.foregroundColor(.white)
					.opacity(0.6)
			})
		})
		.padding()
		.frame(maxWidth:.infinity, maxHeight: .infinity, alignment: .topLeading )
    }
}
