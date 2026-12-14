import Foundation


struct ListMovies : Decodable {
    let page: Int
    let results : [Movies]
}
