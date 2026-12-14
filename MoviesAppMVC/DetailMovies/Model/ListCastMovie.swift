import Foundation


struct ListCastMovie: Decodable {
    let id : Int
    let cast : [MovieCastModel]
}
