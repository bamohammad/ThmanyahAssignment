//
//  SquareCardCell.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import UIKit

// MARK: - SquareCardCollectionViewCell

class SquareCardCell: UICollectionViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var avatar: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var durationView: UIView!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var createdAt: UILabel!
    @IBOutlet weak var playIconImageView: UIImageView!
    
    
    // MARK: - Properties

    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
        applyTheme()
    }

    // MARK: - Configuration

    func setup(with viewModel: SquareCardCellVMProtocol) {
        titleLabel.text = viewModel.title
        durationLabel.text = viewModel.duration
        createdAt.text = viewModel.createdAt
        avatar.setImage(with: viewModel.avatar)
        
    }


    // MARK: - Private Methods

    private func setupUI() {
        backgroundColor = .clear

        // 
        titleLabel.numberOfLines = 1
        titleLabel.lineBreakMode = .byTruncatingTail

        //
        durationLabel.numberOfLines = 1
        durationLabel.lineBreakMode = .byTruncatingTail
        
        //
        createdAt.numberOfLines = 1
        createdAt.lineBreakMode = .byTruncatingTail
        
        //
        avatar.cornerRadius = UIConstants.CornerRadius.medium
        avatar.contentMode = .scaleAspectFill
        avatar.clipsToBounds = true
        
        //
        durationView.cornerRadius = UIConstants.CornerRadius.medium

    }
}

// MARK: - Theme Management
extension SquareCardCell {
    private func applyTheme() {
        let theme = ThemeManager.shared.currentTheme
        
        //
        titleLabel.font = theme.typography.body.uiKit
        titleLabel.textColor = UIColor(theme.colors.text)
        
        //
        durationLabel.font = theme.typography.durationText.uiKit
        durationLabel.textColor = UIColor(theme.colors.text)
        
        //
        createdAt.font = theme.typography.caption.uiKit
        createdAt.textColor = UIColor(theme.colors.secondaryText)
        
        //
        durationView.backgroundColor = UIColor(theme.colors.cardBackground)
        
        //
        playIconImageView?.tintColor = UIColor(theme.colors.text)
    }
}
