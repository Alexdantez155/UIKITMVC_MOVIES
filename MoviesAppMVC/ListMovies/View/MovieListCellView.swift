import Foundation
import UIKit
import Kingfisher

class MovieListCellView: UITableViewCell {
    
    private var labelTitle : UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold, width: .condensed)
        label.numberOfLines = 4
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let movieImageView: UIImageView = {
        let movieView = UIImageView()
        movieView.contentMode = .scaleAspectFit
        movieView.translatesAutoresizingMaskIntoConstraints = false
        return movieView
    }()
    
    private let movieDescription: UILabel = {
        let label = UILabel()
        label.numberOfLines = 6
        label.font = .systemFont(ofSize: 12, weight: .regular, width: .standard)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupViews(){
        addSubview(labelTitle)
        addSubview(movieImageView)
        addSubview(movieDescription)

        NSLayoutConstraint.activate([
            movieImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            movieImageView.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            movieImageView.heightAnchor.constraint(equalToConstant: 300),
            movieImageView.widthAnchor.constraint(equalToConstant: 150),
            movieImageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            labelTitle.leadingAnchor.constraint(equalTo: movieImageView.trailingAnchor, constant: 10),
            labelTitle.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            labelTitle.topAnchor.constraint(equalTo: movieImageView.topAnchor, constant: 24),
            
            
            movieDescription.leadingAnchor.constraint(equalTo: movieImageView.trailingAnchor, constant: 20),
            movieDescription.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            movieDescription.topAnchor.constraint(equalTo: labelTitle.bottomAnchor, constant: 8),
            
            
        ])
    }
    
    func configure(_ model: Movies){
        self.labelTitle.text = model.title
        self.movieDescription.text = model.overview
        self.movieImageView.kf.setImage(with: URL(string: "https://image.tmdb.org/t/p/w200/" + model.posterPath!))
    }
}
