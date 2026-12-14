import Foundation
import UIKit


class apiClientMovies {
    
    private let token = "049e48f2938c7eb891e5c524d4aaded4"
    
    
    func getMovies() async -> [Movies] {
        guard let url = URL(string: "https://api.themoviedb.org/3/movie/popular?api_key=\(token)") else {
            return []
        }
        
        do{
            let (data , _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(ListMovies.self,from: data)
            print(response)
            return response.results
        } catch {
            print("Error in URL")
            return []
        }

    }
    
}
