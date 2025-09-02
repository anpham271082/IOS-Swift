//
//  Home.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/30/25.
//
import SwiftUI

struct MainTabbar: View {
	@State private var selectedMovie: Movie? = nil
	@State private var selectedDemo: DemoItem? = nil
	
	@Binding var activeTabbar: Tabbar
	@State private var tabShapePosition : CGPoint = .zero
	@Namespace private var animation
	init(activeTabbar: Binding<Tabbar>) {
		   self._activeTabbar = activeTabbar   // <- gán Binding
		   UITabBar.appearance().isHidden = true
	   }
	var body: some View {
		NavigationStack {
			VStack {
				TabView(selection: $activeTabbar) {
					MVVMWrapper(selectedMovie: $selectedMovie)
						.tag(Tabbar.mvvm)
					UsersView().tag(Tabbar.users)
					HeroAnimation().tag(Tabbar.photos)
					AnimationsView().tag(Tabbar.animations)
					
				}
				CustomTabBar()
			}
			.coordinateSpace(name: "TabbarArea")
			.navigationDestination(item: $selectedMovie) { movie in
				DetailsMovieView(viewModel: DetailsMovieViewModel(movie: movie))
			}
		}
	}
	
	@ViewBuilder
	func CustomTabBar(_ tint: Color = Color("Purple"), _ inactiveTint: Color = Color("Purple")) ->
	some View {
		HStack(alignment:.bottom, spacing: 0) {
			ForEach(Tabbar.allCases, id: \.rawValue) {
				TabbarItem(
					tint: tint,
					inactiveTint: inactiveTint,
					tabbar: $0,
					animation: animation,
					activeTabbar: $activeTabbar,
					position: $tabShapePosition
				)
			}
		}
		.padding(.horizontal, 15)
		.padding(.vertical, 10)
		.background(content: {
			TabbarShape(midpoint: tabShapePosition.x)
				.fill(.white)
				.ignoresSafeArea()
				.shadow(color: tint.opacity(0.2), radius: 5, x:0, y: -5)
				.blur(radius: 1)
				.padding(.top, 25)
		})
		.animation(.interactiveSpring (response: 0.6, dampingFraction: 0.7, blendDuration: 0.7), value: activeTabbar)
	}
	
	
}
 
struct TabbarItem: View {
	var tint: Color
	var inactiveTint: Color
	var tabbar: Tabbar
	var animation: Namespace.ID
	@Binding var activeTabbar: Tabbar
	@Binding var position: CGPoint
	@State private var tabPosition: CGPoint = .zero
	var body: some View {
		VStack(spacing: 5) {
			Image (systemName: tabbar.systemImage)
				.font(.title2)
				.foregroundColor(activeTabbar == tabbar ? .white : inactiveTint)
				.frame(width: activeTabbar == tabbar ? 58: 35, height:activeTabbar == tabbar ? 58: 35)
				.background {
					if activeTabbar == tabbar {
						Circle()
							.fill(tint.gradient)
							.matchedGeometryEffect(id: "ACTIVETAB", in: animation)
					}
				}
			
			Text(tabbar.rawValue)
				.font(.caption)
				.foregroundColor(activeTabbar == tabbar ? tint : .gray)
		}
		.frame(maxWidth: .infinity)
		.contentShape (Rectangle())
		.viewPosition(completion: { rect in
			tabPosition.x = rect.midX
			if activeTabbar==tabbar {
				position.x = rect.midX
				print("Active tabbar = \(activeTabbar.rawValue), position.x = \(position.x)")

			}
		})
		.onTapGesture {
			activeTabbar = tabbar
			
			withAnimation(.interactiveSpring (response: 0.6, dampingFraction: 0.7, blendDuration: 0.7)) {
				position.x = tabPosition.x
			}
		}
	}
}
