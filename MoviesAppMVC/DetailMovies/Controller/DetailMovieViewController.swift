import Foundation
import UIKit


class DetailMovieViewController: UIViewController {
        
    var mainDetail: DetailMovieView { view.self as! DetailMovieView }
    var apiDetail =  ApiDetailMovie()
    var id: Int
    
    init(id: Int) {
        self.id = id
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        view = DetailMovieView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getDetailMovie()
    }
    
    private func getDetailMovie(){
        Task {
            do {
                let data = try await apiDetail.detailMovie(id: id)
                let cast = try await apiDetail.castMovie(id: id)
                mainDetail.configure(data)
                mainDetail.cards(cast)
                print(cast)
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    
    
    
}
