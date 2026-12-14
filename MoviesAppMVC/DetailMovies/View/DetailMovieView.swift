import Foundation
import UIKit
import Kingfisher


class DetailMovieView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    var cardsDetails: [MovieCastModel] = []
    var castConllectionViewDataSurce : CastConllectionViewDataSurce!
    
    let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = .init(width: 120, height: 170)
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(
            top: 5,
            left: 5,
            bottom: 5,
            right: 5
        )
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        return collectionView
    }()
    
    let img: UIImageView = {
        let img = UIImageView()
        img.contentMode = .scaleAspectFill
        img.clipsToBounds = true
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()
    
    let imgMovie : UIImageView = {
        let img = UIImageView()
        img.clipsToBounds = true
        img.layer.cornerRadius = 10
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()
    
    let titleMovie : UILabel = {
        let label = UILabel()
        label.numberOfLines = 3
        label.font = .systemFont(ofSize: 24, weight: .heavy, width: .condensed)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let titleOverview : UILabel = {
        let label = UILabel()
        label.numberOfLines = 12
        label.font = .systemFont(ofSize: 16, weight: .medium, width: .condensed)
        label.textColor = .systemGray2
        label.textAlignment = .justified
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let titleIdiom: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .medium, width: .condensed)
        label.textColor = .black
        label.textAlignment = .justified
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let titleDuration: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .medium, width: .condensed)
        label.textColor = .black
        label.textAlignment = .justified
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let titleDate: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .medium, width: .condensed)
        label.textColor = .black
        label.textAlignment = .justified
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupView(){
        addSubview(img)
        addSubview(imgMovie)
        addSubview(titleMovie)
        addSubview(titleOverview)
        addSubview(titleIdiom)
        addSubview(titleDuration)
        addSubview(titleDate)
        addSubview(collectionView)
        
         castConllectionViewDataSurce = CastConllectionViewDataSurce(
             collectionView: collectionView
         )
         collectionView.dataSource = castConllectionViewDataSurce
         collectionView.register(CastListView.self,forCellWithReuseIdentifier: "CastListView")
        
        NSLayoutConstraint.activate([
            img.topAnchor.constraint(equalTo: topAnchor),
            img.leadingAnchor.constraint(equalTo: leadingAnchor),
            img.trailingAnchor.constraint(equalTo: trailingAnchor),
            img.heightAnchor.constraint(equalToConstant: 200),
            
            imgMovie.topAnchor.constraint(equalTo: img.bottomAnchor, constant: 30),
            imgMovie.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            imgMovie.heightAnchor.constraint(equalToConstant: 300),
            imgMovie.widthAnchor.constraint(equalToConstant: 200),
            
            titleMovie.topAnchor.constraint(equalTo: img.bottomAnchor, constant: 20),
            titleMovie.leadingAnchor.constraint(equalTo: imgMovie.trailingAnchor, constant: 20),
            titleMovie.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            titleOverview.topAnchor.constraint(equalTo: titleMovie.bottomAnchor, constant: 10),
            titleOverview.leadingAnchor.constraint(equalTo: imgMovie.trailingAnchor, constant: 20),
            titleOverview.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -10),
            
            
            titleIdiom.topAnchor.constraint(equalTo: imgMovie.bottomAnchor, constant: 5),
            titleIdiom.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            
            titleDuration.topAnchor.constraint(equalTo: titleIdiom.bottomAnchor, constant: 5),
            titleDuration.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            
            titleDate.topAnchor.constraint(equalTo: titleDuration.bottomAnchor, constant: 5),
            titleDate.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
    
            collectionView.topAnchor.constraint(equalTo: titleDate.bottomAnchor, constant:  5),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor)
            
        ])
        
        
    }
    
    func configure(_ model: DetailMovie){
        self.img.kf.setImage(with: URL(string: "https://image.tmdb.org/t/p/w300/" + model.backdrop_path ))
        self.imgMovie.kf.setImage(with: URL(string: "https://image.tmdb.org/t/p/w300/" + model.poster_path ))
        self.titleMovie.text = model.original_title
        self.titleOverview.text = model.overview
        self.titleIdiom.text = "- Language: " + model.original_language
        self.titleDuration.text = "- Duration movie: " + String(model.runtime) + " minutes"
        self.titleDate.text = "- Release date: " + model.release_date
    }
    
    func cards(_ model: [MovieCastModel]){
        castConllectionViewDataSurce.set(cardsDetails: model)
    }
    
}
