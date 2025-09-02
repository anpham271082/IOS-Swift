import SwiftUI

struct CardFlipView: View {
	@State private var flipped = false

	var body: some View {
		VStack {
			Spacer()

			FlipCard(
				isFlipped: $flipped,
				front: {
					CardFaceView(
						title: "Front",
						subtitle: "Tap to see back",
						icon: "sparkles",
						colors: [Color.blue.opacity(0.8), Color.blue]
					)
				},
				back: {
					CardFaceView(
						title: "Back",
						subtitle: "Amazing details here!",
						icon: "star.fill",
						colors: [Color.orange.opacity(0.85), Color.red]
					)
				}
			)
			.frame(width: 280, height: 380)
			.onTapGesture {
				withAnimation(.easeInOut(duration: 0.8)) {
					flipped.toggle()
				}
			}

			Spacer()
			Text("Tap card to flip")
				.font(.title2)
				.foregroundColor(.secondary)
		}
		.padding()
	}
}

struct FlipCard<Front: View, Back: View>: View {
	@Binding var isFlipped: Bool
	var front: () -> Front
	var back: () -> Back

	init(isFlipped: Binding<Bool>, @ViewBuilder front: @escaping () -> Front, @ViewBuilder back: @escaping () -> Back) {
		self._isFlipped = isFlipped
		self.front = front
		self.back = back
	}

	var body: some View {
		ZStack {
			front()
				.opacity(isFlipped ? 0.0 : 1.0)
				.rotation3DEffect(.degrees(isFlipped ? 180 : 0),
								  axis: (x: 0, y: 1, z: 0),
								  perspective: 0.6)

			back()
				.opacity(isFlipped ? 1.0 : 0.0)
				.rotation3DEffect(.degrees(isFlipped ? 0 : -180),
								  axis: (x: 0, y: 1, z: 0),
								  perspective: 0.6)
		}
		.animation(.easeInOut(duration: 0.8), value: isFlipped)
		.shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 6)
		.cornerRadius(25)
	}
}

struct CardFaceView: View {
	let title: String
	let subtitle: String
	let icon: String
	let colors: [Color]

	var body: some View {
		ZStack {
			// Gradient background
			RoundedRectangle(cornerRadius: 25)
				.fill(LinearGradient(
					gradient: Gradient(colors: colors),
					startPoint: .topLeading,
					endPoint: .bottomTrailing
				))
				.shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)

			VStack(spacing: 12) {
				Image(systemName: icon)
					.font(.system(size: 40))
					.foregroundColor(.white)
					.shadow(radius: 5)

				Text(title)
					.font(.system(size: 34, weight: .bold, design: .rounded))
					.foregroundColor(.white)
					.shadow(radius: 4)

				Text(subtitle)
					.font(.system(size: 18, weight: .medium, design: .rounded))
					.foregroundColor(.white.opacity(0.85))
			}
			.padding()
		}
	}
}
