import UIKit

class ViewController: UIViewController {
    
    let apiClient = apiClientMovies()
    var mainView : ListViewMovie { view.self as! ListViewMovie }
    var tableViewDataSurce : ListMovieTableViewDataSource?
    var tableViewDelegate : ListMovieTableViewDelegate?
    //Coordinator
    var detailMovieModalCoordinator : DetailMovieModalCoordinator?
    
    override func loadView() {
        
        view = ListViewMovie()
        tableViewDelegate = ListMovieTableViewDelegate()
        tableViewDataSurce = ListMovieTableViewDataSource(tableView: mainView.tableView)
        mainView.tableView.dataSource = tableViewDataSurce
        mainView.tableView.delegate = tableViewDelegate
        
        tableViewDelegate?.delegate = self
        
    }
        
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .white
        loadMovies()
    }
    
    @MainActor
    private func loadMovies(){
        Task {
            let movies = await apiClient.getMovies()
            tableViewDataSurce?.set(movies: movies)
        }
    }
    
}

extension ViewController: ListMovieDelegateProtocol {
    
    func didSelectMovie(at index: Int) {
        guard let movie = tableViewDataSurce?.movies[index] else {
            return
        }
        let coordinator = DetailMovieModalCoordinator(viewController: self, id: movie.id)
        detailMovieModalCoordinator = coordinator
        coordinator.start()
    }

}



