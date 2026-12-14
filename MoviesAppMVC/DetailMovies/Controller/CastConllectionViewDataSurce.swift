import Foundation
import UIKit
import Kingfisher

class CastConllectionViewDataSurce: NSObject, UICollectionViewDataSource {
    
    private var collectionView : UICollectionView
    private(set) var cardsDetails : [MovieCastModel] = [] {
        didSet{
            DispatchQueue.main.async {
                self.collectionView.reloadData()
            }
        }
    }
    
    init(collectionView: UICollectionView, cardsDetails: [MovieCastModel] = []) {
        self.collectionView = collectionView
        self.cardsDetails = cardsDetails
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        cardsDetails.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CastListView", for: indexPath) as! CastListView
        let model = cardsDetails[indexPath.row]
        cell.getData(model)
        return cell
    }
    
    func set(cardsDetails: [MovieCastModel]){
        self.cardsDetails = cardsDetails
    }
    
    
}
