import Foundation
import UIKit


final class ApiDetailMovie {
    
    func detailMovie(id: Int) async throws -> DetailMovie  {
        
        guard let url = URL(string: "https://api.themoviedb.org/3/movie/\(id)?api_key=049e48f2938c7eb891e5c524d4aaded4") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(DetailMovie.self, from: data)
    
    }
    
    func castMovie(id: Int) async throws -> [MovieCastModel] {
        guard let url = URL(string: "https://api.themoviedb.org/3/movie/\(id)/credits?api_key=049e48f2938c7eb891e5c524d4aaded4") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response =  try JSONDecoder().decode(ListCastMovie.self, from: data)
        return response.cast
    }
    
}
