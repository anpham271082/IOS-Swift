//
//  MenuButton.swift
//  NavigationDrawer
//
//  Created by recherst on 2021/8/28.
//

import SwiftUI

struct TabButton: View {
	var image: String
    var title: String
    
    @Binding var selectedTab: String
    var animation: Namespace.ID

    var body: some View {
        Button(action: {
			withAnimation(.spring()){
				selectedTab = title
			}
		}, label: {
            HStack(spacing: 15) {
                Image(systemName: image)
                    .font(.title2)
					.frame(width: 30)
					.foregroundColor(selectedTab == title ? Color.black : .white)
                Text(title)
					.fontWeight(.semibold)
					.foregroundColor(selectedTab == title ? Color.black : .white)

            }
			
			.padding(.vertical, 12)
			.padding(.horizontal, 10)
			.frame(maxWidth: getReact().width-200, alignment: .leading)
			
			.background(
				ZStack{
					if selectedTab == title {
						Color.white
							.opacity(selectedTab == title ? 1 : 0)
							.clipShape(CustomCorners(corners: [.topRight, .bottomRight], radius: 12))
							.matchedGeometryEffect(id: "TAB_BUTTON", in: animation)

					}
				}
			)
        })
    }
}
