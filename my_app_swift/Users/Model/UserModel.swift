//
//  UserModel.swift
//  my_app_swift
//
//  Created by An Pham Ngoc on 8/31/25.
//

import Foundation

struct RandomUserResponse: Codable {
	let results: [RandomUser]
}

struct RandomUser: Codable, Identifiable {
	let id = UUID()
	let name: Name
	let email: String
	let location: Location
	let picture: Picture
	
	struct Name: Codable {
		let title: String
		let first: String
		let last: String
		
		var fullName: String { "\(title) \(first) \(last)" }
	}
	
	struct Location: Codable {
		let country: String
	}
	
	struct Picture: Codable {
		let large: String
		let medium: String
		let thumbnail: String
	}
}
