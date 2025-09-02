//
//  NavigationDrawer.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 9/1/25.
//
import SwiftUI

struct NavigationDrawer: View {
	@State var selectedTab = "History"
	@State var showMenu: Bool = false
	@Namespace var animation
	init() {
		UITabBar.appearance().isHidden = true
	}
	var body: some View {
		ZStack {
			Color.black
				.ignoresSafeArea()
			
			ScrollView(getReact().height<750 ? .vertical : .init(), showsIndicators:false, content: {
				NDMenu(selectedTab: $selectedTab)
			})
			
			ZStack{
				
				Color.white
					.opacity(0.5)
					.cornerRadius(showMenu ? 15 : 0)
					.shadow(color: Color.black.opacity(0.07), radius: 5, x:-5, y: 0)
					.offset(x: showMenu ? -25 : 0)
					.padding(.vertical, 30)
	
				Color.white
					.opacity(0.4)
					.cornerRadius(showMenu ? 15 : 0)
					.shadow(color: Color.black.opacity(0.07), radius: 5, x:-5, y: 0)
					.offset(x: showMenu ? -50 : 0)
					.padding(.vertical,60)
				
				Screens(selectedTab: $selectedTab)
					.cornerRadius(showMenu ? 15 : 0)
					
			}
			.scaleEffect(showMenu ? 0.84 : 1)
			.offset(x: showMenu ? getReact().width - 150 : 0)
			.ignoresSafeArea()
			.overlay(
				Button(action: {
					withAnimation(.spring()){
						self.showMenu.toggle()
					}
				}, label: {
					VStack(spacing: 5){
						Capsule()
							.fill(showMenu ? Color.white: Color.primary)
							.frame(width: 30, height: 3)
							.rotationEffect(.init(degrees: showMenu ? -50 : 0))
							.offset(x: showMenu ? 2:0, y: showMenu ? 9 : 0)
						
						VStack(spacing: 5){
							Capsule()
								.fill(showMenu ? Color.white : Color.primary) .frame(width: 30, height: 3)
		 
							// Moving Up when clicked...
							Capsule()
								.fill(showMenu ? Color.white: Color.primary) .frame(width: 30, height: 3)
								.offset(y: showMenu ? -8 : 0)
						}
						.rotationEffect(.init(degrees: showMenu ? 50 : 0))
					}
					
				})
				.padding()
				
				,alignment: .topLeading
					
			)
		}
	}
}

