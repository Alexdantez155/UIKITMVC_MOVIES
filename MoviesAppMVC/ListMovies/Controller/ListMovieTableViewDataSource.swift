import Foundation
import UIKit

class ListMovieTableViewDataSource: NSObject, UITableViewDataSource {

    
    
    private var tableView : UITableView
    private(set) var movies : [Movies] = [] {
        didSet{
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
        }
    }
    
    init(tableView: UITableView, movies: [Movies] = []) {
        self.tableView = tableView
        self.movies = movies
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieListCellView", for: indexPath) as! MovieListCellView
        let model = movies[indexPath.row]
        cell.configure(model)
        return cell
    }
    
    func set(movies: [Movies]){
        self.movies = movies
    }
    
}
