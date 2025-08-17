//
//  SearchView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import UIKit

class SearchView: UIView {
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var loadingView: UIView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var emptyStateView: UIView!
    @IBOutlet weak var emptyStateLabel: UILabel!
    @IBOutlet weak var emptyStateImageView: UIImageView!
    
    // MARK: - Additional UI Elements
    private var initialStateView: UIView?
    private var initialStateLabel: UILabel?
    private var initialStateImageView: UIImageView?
    
    func setupView() {
        setupTableView()
        setupEmptyState()
        setupLoadingView()
        setupInitialState()
        applyTheme()
    }
    
    private func setupTableView() {
        //
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 16, right: 0)
        tableView.keyboardDismissMode = .onDrag
        
        //
        SearchSectionCell.register(with: tableView)
    }
    
    private func setupEmptyState() {
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateImageView.image = UIImage(systemName: "magnifyingglass.circle")
        emptyStateImageView.contentMode = .scaleAspectFit
        emptyStateImageView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 64, weight: .light)
        emptyStateView.isHidden = true
    }
    
    private func setupLoadingView() {
        activityIndicator.style = .large
        loadingView.isHidden = true
    }
    
    private func setupInitialState() {
        //
        initialStateView = UIView()
        guard let initialStateView = initialStateView else { return }
        
        containerView.addSubview(initialStateView)
        initialStateView.translatesAutoresizingMaskIntoConstraints = false
        
        //
        initialStateImageView = UIImageView()
        guard let initialStateImageView = initialStateImageView else { return }
        initialStateImageView.image = UIImage(systemName: "text.magnifyingglass")
        initialStateImageView.contentMode = .scaleAspectFit
        initialStateImageView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 72, weight: .ultraLight)
        
        //
        initialStateLabel = UILabel()
        guard let initialStateLabel = initialStateLabel else { return }
        initialStateLabel.text = "Start typing to search for podcasts, articles, and books"
        initialStateLabel.textAlignment = .center
        initialStateLabel.numberOfLines = 0
        
        //
        let stackView = UIStackView(arrangedSubviews: [initialStateImageView, initialStateLabel])
        stackView.axis = .vertical
        stackView.spacing = UIConstants.Spacing.extraLarge
        stackView.alignment = .center
        
        initialStateView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        //
        NSLayoutConstraint.activate([
            initialStateView.topAnchor.constraint(equalTo: containerView.topAnchor),
            initialStateView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            initialStateView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            initialStateView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            
            stackView.centerXAnchor.constraint(equalTo: initialStateView.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: initialStateView.centerYAnchor),
            stackView.leadingAnchor.constraint(greaterThanOrEqualTo: initialStateView.leadingAnchor, constant: UIConstants.Spacing.huge),
            stackView.trailingAnchor.constraint(lessThanOrEqualTo: initialStateView.trailingAnchor, constant: -UIConstants.Spacing.huge),
            
            initialStateImageView.heightAnchor.constraint(equalToConstant: 72),
            initialStateImageView.widthAnchor.constraint(equalToConstant: 72)
        ])
        
        initialStateView.isHidden = false
    }
    
    // MARK: - State Management
    
    func showLoading() {
        loadingView.isHidden = false
        activityIndicator.startAnimating()
        tableView.isHidden = true
        emptyStateView.isHidden = true
        initialStateView?.isHidden = true
    }
    
    func hideLoading() {
        loadingView.isHidden = true
        activityIndicator.stopAnimating()
        tableView.isHidden = false
    }
    
    func showEmptyState(for searchQuery: String) {
        emptyStateView.isHidden = false
        tableView.isHidden = true
        initialStateView?.isHidden = true
        
        if searchQuery.isEmpty {
            emptyStateLabel.text = "Enter a search term to find content"
            emptyStateImageView.image = UIImage(systemName: "magnifyingglass")
        } else {
            emptyStateLabel.text = "No results found for \"\(searchQuery)\"\n\nTry adjusting your search terms"
            emptyStateImageView.image = UIImage(systemName: "magnifyingglass.circle")
        }
    }
    
    func hideEmptyState() {
        emptyStateView.isHidden = true
        tableView.isHidden = false
        initialStateView?.isHidden = true
    }
    
    func showInitialState() {
        initialStateView?.isHidden = false
        tableView.isHidden = true
        emptyStateView.isHidden = true
        loadingView.isHidden = true
        activityIndicator.stopAnimating()
    }
    
    // MARK: - Theme Management
    
    private func applyTheme() {
        let theme = ThemeManager.shared.currentTheme
        
        //
        containerView.backgroundColor = UIColor(theme.colors.background)
        
        //
        tableView.backgroundColor = UIColor(theme.colors.background)
        tableView.separatorColor = UIColor(theme.colors.secondaryText).withAlphaComponent(0.3)
        
        //
        loadingView.backgroundColor = UIColor(theme.colors.background)
        activityIndicator.color = UIColor(theme.colors.primary)
        
        //
        emptyStateView.backgroundColor = UIColor(theme.colors.background)
        emptyStateLabel.font = theme.typography.headline.uiKit
        emptyStateLabel.textColor = UIColor(theme.colors.secondaryText)
        emptyStateImageView.tintColor = UIColor(theme.colors.secondaryText)
        
        // 
        initialStateView?.backgroundColor = UIColor(theme.colors.background)
        initialStateLabel?.font = theme.typography.body.uiKit
        initialStateLabel?.textColor = UIColor(theme.colors.secondaryText)
        initialStateImageView?.tintColor = UIColor(theme.colors.secondaryText)
    }
}
