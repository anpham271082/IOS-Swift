//
//  MainViewController.swift
//  MovieDetailsMVVM
//
//  Created by Sajjad Sarkoobi on 26.06.2022.
//
import SwiftUI
import UIKit
protocol MovieSelectionDelegate: AnyObject {
	func didSelectMovie(_ movie: Movie)
}

// SwiftUI wrapper
struct MVVMWrapper: UIViewControllerRepresentable {
	@Binding var selectedMovie: Movie?
	
	func makeUIViewController(context: Context) -> MainViewController {
		let vc = MainViewController()
		vc.delegate = context.coordinator
		return vc
	}
	
	func updateUIViewController(_ uiViewController: MainViewController, context: Context) {}
	
	func makeCoordinator() -> Coordinator {
		Coordinator(self)
	}
	
	class Coordinator: NSObject, MovieSelectionDelegate {
		var parent: MVVMWrapper
		init(_ parent: MVVMWrapper) {
			self.parent = parent
		}
		
		func didSelectMovie(_ movie: Movie) {
			parent.selectedMovie = movie
		}
	}
}
class MainViewController: UIViewController {

    //IBOutlets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    //ViewModel
    var viewModel: MainViewModel = MainViewModel()
    
    //Variables:
    var moviesDataSource: [MovieTableCellViewModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        configView()
        bindViewModel()
    }
    
    func configView() {
        self.title = "Top Trending Movies"
        self.view.backgroundColor = .systemBackground
        
        self.setupTableView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel.getData()
    }
    
    func bindViewModel() {
        viewModel.isLoadingData.bind { [weak self] isLoading in
            guard let isLoading = isLoading else {
                return
            }
            DispatchQueue.main.async {
                if isLoading {
                    self?.activityIndicator.startAnimating()
                } else {
                    self?.activityIndicator.stopAnimating()
                }
            }
        }
        
        viewModel.movies.bind { [weak self] movies in
            guard let self = self,
                  let movies = movies else {
                return
            }
            self.moviesDataSource = movies
            self.reloadTableView()
        }
    }
    
	weak var delegate: MovieSelectionDelegate?
    func openDetails(movieId: Int) {
        guard let movie = viewModel.retriveMovie(withId: movieId) else {
            return
        }
		delegate?.didSelectMovie(movie)
    }
}
