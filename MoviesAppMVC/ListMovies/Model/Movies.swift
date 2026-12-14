import Foundation

struct Movies: Decodable {
    let id: Int
    let title: String
    let originalLanguage: String
    let overview: String
    let popularity: Double
    let posterPath: String?
    let releaseDate: String

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case originalLanguage = "original_language"
        case overview
        case popularity
        case posterPath = "poster_path"
        case releaseDate = "release_date"
    }
}

