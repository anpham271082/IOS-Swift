//
//  History.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 9/2/25.
//
import SwiftUI

struct HistoryItem: Identifiable {
	let id = UUID()
	let title: String
	let subtitle: String
	let icon: String
	let date: String
}

struct History: View {
	@Namespace private var animation
	@State private var selectedItem: HistoryItem? = nil
	@State private var showDetail: Bool = false
	
	private let historyItems: [HistoryItem] = [
		HistoryItem(title: "Watched Movie", subtitle: "Inception", icon: "film.fill", date: "Aug 30, 2025"),
		HistoryItem(title: "Downloaded File", subtitle: "Project Report.pdf", icon: "doc.fill", date: "Aug 28, 2025"),
		HistoryItem(title: "Purchased Item", subtitle: "AirPods Pro", icon: "cart.fill", date: "Aug 25, 2025"),
		HistoryItem(title: "Visited Place", subtitle: "New York City", icon: "mappin.and.ellipse", date: "Aug 20, 2025")
	]
	
	var body: some View {
		NavigationView {
			ZStack {
				// Background
				LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
							   startPoint: .topLeading,
							   endPoint: .bottomTrailing)
					.ignoresSafeArea()
				
				ScrollView {
					VStack(spacing: 20) {
						ForEach(historyItems) { item in
							HistoryRow(item: item, animation: animation)
								.onTapGesture {
									withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
										selectedItem = item
										showDetail = true
									}
								}
						}
					}
					.padding()
				}
				.navigationTitle("History")
				.navigationBarTitleDisplayMode(.large)
				
			}
		}
	}
}

// MARK: - History Row
struct HistoryRow: View {
	let item: HistoryItem
	var animation: Namespace.ID
	
	var body: some View {
		HStack(spacing: 16) {
			Image(systemName: item.icon)
				.font(.system(size: 28))
				.foregroundColor(.white)
				.padding()
				.background(Color.blue.gradient, in: Circle())
				.matchedGeometryEffect(id: "icon\(item.id)", in: animation)
			
			VStack(alignment: .leading, spacing: 4) {
				Text(item.title)
					.font(.headline)
					.foregroundColor(.primary)
					.matchedGeometryEffect(id: "title\(item.id)", in: animation)
				
				Text(item.subtitle)
					.font(.subheadline)
					.foregroundColor(.secondary)
					.matchedGeometryEffect(id: "subtitle\(item.id)", in: animation)
			}
			
			Spacer()
			
			Text(item.date)
				.font(.caption)
				.foregroundColor(.gray)
				.matchedGeometryEffect(id: "date\(item.id)", in: animation)
		}
		.padding()
		.background(
			RoundedRectangle(cornerRadius: 16)
				.fill(.ultraThinMaterial)
				.shadow(radius: 4)
		)
		.matchedGeometryEffect(id: "background\(item.id)", in: animation)
	}
}

