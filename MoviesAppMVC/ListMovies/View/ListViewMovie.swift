import Foundation
import UIKit

class ListViewMovie: UIView {
    
    let labelHeader : UILabel = {
        let label = UILabel()
        label.text = "CineCalidad"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints =  false
        return label
    }()
    
    let tableView : UITableView = {
        let tableView = UITableView()
        tableView.register(MovieListCellView.self, forCellReuseIdentifier: "MovieListCellView")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    func setup(){
        addSubview(labelHeader)
        addSubview(tableView)
        NSLayoutConstraint.activate([

            labelHeader.topAnchor.constraint(equalTo: layoutMarginsGuide.topAnchor),
            labelHeader.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            tableView.topAnchor.constraint(equalTo: labelHeader.bottomAnchor, constant: 20),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
}
