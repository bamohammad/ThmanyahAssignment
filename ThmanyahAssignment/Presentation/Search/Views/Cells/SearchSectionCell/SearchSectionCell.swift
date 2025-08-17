//
//  SearchSectionCell.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import UIKit

// MARK: - SearchSectionCell

class SearchSectionCell: UITableViewCell {
    @IBOutlet var titleLabel: UILabel!
    @IBOutlet var collectionView: UICollectionView!
    @IBOutlet var moreButton: UIButton!

    // MARK: - Properties

    private var viewModel: SearchSectionCellVMProtocol?

    var didSelectItem: ((_ sectionId: UUID, _ itemIndex: Int) -> Void)?
    var didTapMore: ((_ id: UUID) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupView()
        applyTheme()
    }

    func setup(with viewModel: SearchSectionCellVMProtocol) {
        self.viewModel = viewModel
        titleLabel.text = viewModel.title
        collectionView.reloadData()
    }

    private func setupView() {
        //
        titleLabel.numberOfLines = 1
        titleLabel.lineBreakMode = .byTruncatingTail
        
        //
        setupCollectionView()
    }
    
    private func setupCollectionView() {
        //
        SquareCardCell.register(with: collectionView)
        EmptyCollectionViewCell.register(with: collectionView)
        
        //
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        
        //
//        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
//            layout.scrollDirection = .horizontal
//            layout.minimumLineSpacing = UIConstants.Spacing.medium
//            layout.minimumInteritemSpacing = UIConstants.Spacing.small
//            layout.sectionInset = UIEdgeInsets(
//                top: 0,
//                left: UIConstants.Spacing.large,
//                bottom: 0,
//                right: UIConstants.Spacing.large
//            )
//            
//            //
//            let itemHeight = collectionView.frame.height > 0 ? collectionView.frame.height - UIConstants.Spacing.large : 200
////            layout.itemSize = CGSize(width: itemHeight * 0.5, height: itemHeight)
//        }
    }
    

    @IBAction func moreButtonAction(_: Any) {
        guard let id = viewModel?.id else { return }
        didTapMore?(id)
    }
    
    // MARK: - Theme Management
    
    private func applyTheme() {
        let theme = ThemeManager.shared.currentTheme
        
        //
        backgroundColor = UIColor(theme.colors.background)
        
        //
        titleLabel.font = theme.typography.largeTitle.uiKit
        titleLabel.textColor = UIColor(theme.colors.text)
        
        //
        moreButton.setTitleColor(UIColor(theme.colors.text), for: .normal)
        moreButton.tintColor = UIColor(theme.colors.text)
        moreButton.titleLabel?.font = theme.typography.subheadline.uiKit
    }
}

// MARK: UICollectionViewDelegate

extension SearchSectionCell: UICollectionViewDelegate {
    func collectionView(_: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let id = viewModel?.id else { return }
        
        if let cell = collectionView.cellForItem(at: indexPath) {
            UIView.animate(withDuration: 0.1, animations: {
                cell.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            }) { _ in
                UIView.animate(withDuration: 0.1) {
                    cell.transform = CGAffineTransform.identity
                }
            }
        }
        
        didSelectItem?(id, indexPath.item)
    }
    
    func collectionView(_ collectionView: UICollectionView, didHighlightItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) {
            UIView.animate(withDuration: 0.1) {
                cell.alpha = 0.8
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didUnhighlightItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) {
            UIView.animate(withDuration: 0.1) {
                cell.alpha = 1.0
            }
        }
    }
}

// MARK: UICollectionViewDataSource

extension SearchSectionCell: UICollectionViewDataSource {
    func collectionView(_: UICollectionView, numberOfItemsInSection _: Int) -> Int {
        return viewModel?.items.count ?? 0
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: SquareCardCell.reuseIdentifier, for: indexPath) as? SquareCardCell,
              let item = viewModel?.items[indexPath.item] else {
            return EmptyCollectionViewCell.dequeue(from: collectionView, for: indexPath)
        }
        
        cell.setup(with: item)
        return cell
    }
}

// MARK: UICollectionViewDelegateFlowLayout

extension SearchSectionCell: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let height = collectionView.frame.height
        return CGSize(width: height * 0.6, height: height - UIConstants.Spacing.large)
    }
}


