//
//  Untitled.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/31/25.
//

import Foundation
import Combine

class APIService {
	static let shared = APIService()
	
	func fetchUsers() -> AnyPublisher<[RandomUser], Error> {
		let urlString = "https://randomuser.me/api/?results=10"
		guard let url = URL(string: urlString) else {
			return Fail(error: URLError(.badURL))
				.eraseToAnyPublisher()
		}
		
		return URLSession.shared.dataTaskPublisher(for: url)
			.map { $0.data }
			.decode(type: RandomUserResponse.self, decoder: JSONDecoder())
			.map { $0.results }
			.receive(on: RunLoop.main)
			.eraseToAnyPublisher()
	}
}
