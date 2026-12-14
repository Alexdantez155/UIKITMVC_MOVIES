import Foundation
import UIKit

class DetailMovieModalCoordinator: Coordinator {
    
    let id: Int
    var viewController: UIViewController?
    
    init(viewController: UIViewController? , id: Int) {
        self.viewController = viewController
        self.id = id
    }
    
    func start() {
        let movieDetailViewController = DetailMovieViewController(id: id)
        if let sheet  = movieDetailViewController.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.selectedDetentIdentifier = .medium
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 20
        }
        viewController?.present(movieDetailViewController, animated: true)
    }
    
    
}
