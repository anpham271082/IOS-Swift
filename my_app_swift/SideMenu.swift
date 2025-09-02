import SwiftUI

struct SideMenu: View {
	@Binding var currentTabbar: Tabbar
	@Namespace var animation
	var body: some View {
		VStack {
			HStack (spacing: 15) {
				Image("Strasbourg")
					.resizable()
					.aspectRatio(contentMode: .fill)
					.frame(width: 45, height: 45)
					.clipShape(Circle())
				Text("An Pham")
					.font(.title2.bold())
					.foregroundColor(.white)
			}  
			.padding(.top, 60)
			.hLeading()
			
			ScrollView(.vertical, showsIndicators: false) {
				VStack(alignment: .leading, spacing: 25) {
					CustomMenuButton(icon: "house", tabbar: .mvvm)
					CustomMenuButton(icon: "person.3", tabbar: .users)
					CustomMenuButton(icon: "photo.on.rectangle.angled", tabbar: .photos)
					CustomMenuButton(icon: "shuffle", tabbar: .animations)
					Spacer()
				}
				.padding()
				.padding(.top, 25)
				.frame(width: getReact().width / 2, alignment: .leading)
				.hLeading()
			}
		}
		.padding(.leading, 10)
		.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
		.background(
			Color.gray.opacity(0.4)
		)
	}
	
	@ViewBuilder
	func CustomMenuButton(icon: String, tabbar: Tabbar) -> some View {
			Button {
				withAnimation(.spring()) {
					currentTabbar = tabbar
				}
			} label: {
				HStack (spacing: 12) {
					Image(systemName: icon)
						.font(.title3)
						.frame(width: currentTabbar == tabbar ? 48 : nil, height: 48)
						.foregroundColor(currentTabbar == tabbar ? Color("Purple"): Color.white)
						.background(
							ZStack {
								if currentTabbar == tabbar {
									Color.white
										.clipShape(Circle())
										.matchedGeometryEffect(id: "TABCIRCLE", in: animation)
								}
							}
						)
					
					Text(tabbar.rawValue)
						.font(.callout)
						.fontWeight(.semibold)
						.foregroundColor(currentTabbar == tabbar ? Color.black: Color.white)
				}
				.padding(.trailing, 18)
				.background(
					ZStack {
						if currentTabbar == tabbar {
							Color("Purple")
								.clipShape(Capsule())
								.matchedGeometryEffect(id: "TABCAPSULE", in: animation)
						}
					}
				)
			}
			.offset(x: currentTabbar == tabbar ? 15 : 0)
		}
}
