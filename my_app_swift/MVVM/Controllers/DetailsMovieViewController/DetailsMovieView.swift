//
//  DetailsMovieView.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/31/25.
//

import SwiftUI
import SDWebImage


struct SDWebImageView: UIViewRepresentable {
	let url: URL?

	func makeUIView(context: Context) -> UIImageView {
		let imageView = UIImageView()
		imageView.contentMode = .scaleAspectFit
		imageView.clipsToBounds = true
		return imageView
	}

	func updateUIView(_ uiView: UIImageView, context: Context) {
		if let url = url {
			uiView.sd_setImage(with: url, placeholderImage: UIImage(systemName: "photo"))
		} else {
			uiView.image = UIImage(systemName: "photo")
		}
	}
}

struct DetailsMovieView: View {
	var viewModel: DetailsMovieViewModel
	   
	   let horizontalPadding: CGFloat = 10
	   
	   var body: some View {
		   ScrollView(.vertical, showsIndicators: false) {
			   LazyVStack(alignment: .leading, spacing: 16) {
				   
				   SDWebImageView(url: viewModel.movieImage)
					   .scaledToFill()
					   .frame(width: UIScreen.main.bounds.width - horizontalPadding*2, height: 300)
					   .clipped()
					   .cornerRadius(12)
					   .shadow(radius: 5)
					   .padding(.top, 20)
				   
				   Text(viewModel.movieTitle)
					   .font(.title)
					   .fontWeight(.bold)
					   .frame(maxWidth: .infinity, alignment: .leading)
				   
				   Text(viewModel.movieDescription)
					   .font(.body)
					   .foregroundColor(.secondary)
					   .multilineTextAlignment(.leading)
					   .frame(maxWidth: .infinity, alignment: .leading)
			   }
			   .padding(.horizontal, horizontalPadding)
			   .padding(.top, 10)
		   }
		   .navigationTitle("Movie Details")
		   .navigationBarTitleDisplayMode(.inline)
	   }
}
