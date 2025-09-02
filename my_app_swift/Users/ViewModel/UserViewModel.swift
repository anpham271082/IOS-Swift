//
//  Untitled.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/31/25.
//

import Foundation
import Combine

class UserViewModel: ObservableObject {
	@Published var users: [RandomUser] = []
	@Published var isLoading = false
	@Published var errorMessage: String? = nil
	
	private var cancellables = Set<AnyCancellable>()
	
	func fetchUsers() {
		isLoading = true
		errorMessage = nil
		
		APIService.shared.fetchUsers()
			.sink { completion in
				self.isLoading = false
				switch completion {
				case .failure(let error):
					self.errorMessage = error.localizedDescription
				case .finished:
					break
				}
			} receiveValue: { users in
				self.users = users
			}
			.store(in: &cancellables)
	}
}
