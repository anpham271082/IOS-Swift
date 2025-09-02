//
//  Untitled.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/31/25.
//

// ContentView.swift
import SwiftUI

struct UsersView: View {
	@StateObject private var viewModel = UserViewModel()
	@Namespace private var animation
	@State private var selectedUser: RandomUser? = nil
	@State private var showDetail = false

	var body: some View {
		ZStack {
			Color.black.edgesIgnoringSafeArea(.all)

			ScrollView {
				LazyVStack(spacing: 20) {
					ForEach(viewModel.users) { user in
						UserCardView(user: user, animation: animation)
							.onTapGesture {
								withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
									selectedUser = user
									showDetail = true
								}
							}
							.padding(.horizontal)
					}
				}
				.padding(.top)
			}

			if let user = selectedUser, showDetail {
				UserDetailView(user: user, animation: animation, showDetail: $showDetail)
					.zIndex(2)
					.transition(.opacity)
			}
		}
		.onAppear {
			viewModel.fetchUsers()
		}
	}
}

struct UserCardView: View {
	let user: RandomUser
	var animation: Namespace.ID

	var body: some View {
		HStack(spacing: 15) {
			AsyncImage(url: URL(string: user.picture.large)) { image in
				image.resizable().scaledToFill()
			} placeholder: {
				Color.gray.opacity(0.3)
			}
			.frame(width: 80, height: 80)
			.clipShape(Circle())
			.shadow(radius: 5)
			.matchedGeometryEffect(id: "\(user.id)-image", in: animation)

			VStack(alignment: .leading, spacing: 5) {
				Text(user.name.fullName)
					.font(.headline)
					.foregroundColor(.white)
					.matchedGeometryEffect(id: "\(user.id)-name", in: animation)
				Text(user.email)
					.font(.subheadline)
					.foregroundColor(.white.opacity(0.8))
					.matchedGeometryEffect(id: "\(user.id)-email", in: animation)
			}
			Spacer()
		}
		.padding()
		.background(
			RoundedRectangle(cornerRadius: 20)
				.fill(LinearGradient(colors: [Color.gray.opacity(0.4), Color.gray.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing))
				.shadow(color: .purple.opacity(0.3), radius: 10, x: 0, y: 2)
		)
	}
}
struct UserDetailView: View {
	let user: RandomUser
	var animation: Namespace.ID
	@Binding var showDetail: Bool

	var body: some View {
		ZStack(alignment: .topTrailing) {
			Color.black.edgesIgnoringSafeArea(.all)

			ScrollView {
				VStack(spacing: 20) {
					AsyncImage(url: URL(string: user.picture.large)) { image in
						image.resizable().scaledToFill()
					} placeholder: {
						Color.gray.opacity(0.3)
					}
					.frame(width: 200, height: 200)
					.clipShape(Circle())
					.shadow(radius: 10)
					.matchedGeometryEffect(id: "\(user.id)-image", in: animation)
					.padding(.top, 50)

					Text(user.name.fullName)
						.font(.largeTitle)
						.fontWeight(.bold)
						.foregroundColor(.white)
						.matchedGeometryEffect(id: "\(user.id)-name", in: animation)

					Text(user.email)
						.font(.title3)
						.foregroundColor(.white.opacity(0.9))
						.matchedGeometryEffect(id: "\(user.id)-email", in: animation)

					Text("Country: \(user.location.country)")
						.font(.title3)
						.foregroundColor(.white.opacity(0.8))

					Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum vitae ligula non ipsum fermentum aliquet.")
						.foregroundColor(.white.opacity(0.8))
						.padding()
						.background(Color.white.opacity(0.1))
						.cornerRadius(15)
						.padding(.horizontal)
				}
			}

			Button {
				withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
					showDetail = false
				}
			} label: {
				Image(systemName: "xmark.circle.fill")
					.font(.system(size: 30))
					.foregroundColor(.white)
					.padding()
			}
		}
	}
}
