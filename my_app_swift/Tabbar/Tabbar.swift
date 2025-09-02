enum Tabbar: String, CaseIterable, Equatable {
	case mvvm = "MVVM"
	case users = "Users"
	case photos = "Photos"
	case animations = "Animations"
	var systemImage: String {
		switch self {
		case .mvvm:
			return "house"
		case .users:
			return "person.3"
		case .photos:
			return "photo.on.rectangle.angled"
		case .animations:
			return "shuffle"
		}
	}
	var index: Int {
		return Tabbar.allCases.firstIndex(of: self) ?? 0
	}
}

