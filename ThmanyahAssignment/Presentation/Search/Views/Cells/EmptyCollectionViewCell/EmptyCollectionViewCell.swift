//
//  EmptyCollectionViewCell.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import UIKit

class EmptyCollectionViewCell: UICollectionViewCell {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        applyTheme()
    }
    
    // MARK: - Theme Management
    
    private func applyTheme() {
        let theme = ThemeManager.shared.currentTheme
        backgroundColor = UIColor(theme.colors.background)
    }
}


//MARK: - Helper Methods
extension EmptyCollectionViewCell {
    public static func dequeue(from collectionView: UICollectionView, for indexPath: IndexPath) -> EmptyCollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: self.reuseIdentifier, for: indexPath) as! EmptyCollectionViewCell
        return cell
    }
}
