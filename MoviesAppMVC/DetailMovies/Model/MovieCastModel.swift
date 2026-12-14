import Foundation


struct MovieCastModel: Decodable {
    
    let name: String
    let known_for_department: String
    let profile_path: String?
    let character: String
    
}
