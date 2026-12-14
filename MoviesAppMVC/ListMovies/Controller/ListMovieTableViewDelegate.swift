import Foundation
import UIKit

protocol ListMovieDelegateProtocol: AnyObject {
    func didSelectMovie(at index: Int)
}


class ListMovieTableViewDelegate: NSObject, UITableViewDelegate {
    
    weak var delegate: ListMovieDelegateProtocol?
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        300
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        delegate?.didSelectMovie(at: indexPath.row)
    }
}
