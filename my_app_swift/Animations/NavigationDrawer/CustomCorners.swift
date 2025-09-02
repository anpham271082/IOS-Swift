//
//  CustomCorners.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 9/1/25.
//

import SwiftUI

struct CustomCorners: Shape {
	var corners: UIRectCorner
	var radius: CGFloat
	func path(in rect: CGRect) -> Path {
		let path = UIBezierPath(
			roundedRect: rect,
			byRoundingCorners: corners,
			cornerRadii: CGSize(width: radius, height: radius)
		)
		return Path(path.cgPath)
	}
}
