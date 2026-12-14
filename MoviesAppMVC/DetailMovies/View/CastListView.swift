import Foundation
import UIKit
import Kingfisher


class CastListView: UICollectionViewCell {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        castList()
    }

    required init?(coder: NSCoder) {
       super.init(coder: coder)
    }
    
    private let blurView: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemUltraThinMaterialDark)
        let view = UIVisualEffectView(effect: blur)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        return view
    }()


    let myActor : UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 10, weight: .heavy, width: .condensed)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let myImage : UIImageView = {
        let img = UIImageView()
        img.contentMode = .scaleAspectFit
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()
    
    private let character: UILabel = {
        let label = UILabel()
        label.numberOfLines = 2
        label.font = .systemFont(ofSize: 10, weight: .heavy, width: .condensed)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    
    func castList() {

        contentView.addSubview(blurView)
        contentView.addSubview(myImage)
        contentView.addSubview(myActor)
        contentView.addSubview(character)

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.15
        layer.shadowRadius = 8
        layer.shadowOffset = CGSize(width: 0, height: 4)

        contentView.layer.cornerRadius = 16
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor.white.withAlphaComponent(0.20).cgColor
        contentView.clipsToBounds = true

        NSLayoutConstraint.activate([

            blurView.topAnchor.constraint(equalTo: contentView.topAnchor),
            blurView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            blurView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),

            myImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            myImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            myImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            myImage.heightAnchor.constraint(equalToConstant: 110),

            myActor.topAnchor.constraint(equalTo: myImage.bottomAnchor, constant: 8),
            myActor.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            myActor.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5),

            character.topAnchor.constraint(equalTo: myActor.bottomAnchor, constant: 5),
            character.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            character.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5)
        ])
    }
    
    func getData(_ model : MovieCastModel){
        self.myActor.text = "Actor: " + model.name
        self.character.text = "Character: " + model.character
        let imageURL: URL

        if let profilePath = model.profile_path,
           !profilePath.isEmpty {
            imageURL = URL(
                string: "https://image.tmdb.org/t/p/w200\(profilePath)"
            )!
        } else {
            imageURL = URL(
                string: "https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png"
            )!
        }

        self.myImage.kf.setImage(with: imageURL)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()

        myImage.kf.cancelDownloadTask()
        myImage.image = nil
        myActor.text = nil
        character.text = nil
    }
    
    
    
}
