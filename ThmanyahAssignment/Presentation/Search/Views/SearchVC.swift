//
//  SearchVC.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Combine
import SwiftUI
import UIKit

class SearchVC: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet weak var contentView: SearchView!

    // MARK: - Properties

    private var viewModel: SearchViewModel!
    private var cancellables = Set<AnyCancellable>()
    private var refreshControl: UIRefreshControl = .init()
    var dismissAction: (() -> Void)?

    private lazy var searchController: UISearchController = {
        let sc = UISearchController(searchResultsController: nil)
        sc.obscuresBackgroundDuringPresentation = false
        sc.searchBar.placeholder = "Search"
        sc.searchBar.autocapitalizationType = .none
        sc.searchBar.searchTextField.backgroundColor = .systemGray6
        sc.searchBar.searchTextField.leftView?.tintColor = .systemGray
        sc.searchBar.delegate = self
        return sc
    }()

    private var isInitialLoad = true

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        applyTheme()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if isInitialLoad {
            //
            contentView.showInitialState()
            isInitialLoad = false
        }
    }

    override func viewIsAppearing(_: Bool) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.searchController.searchBar.becomeFirstResponder()
        }
    }

    class func create(viewModel: SearchViewModel) -> SearchVC {
        let storyboard = UIStoryboard(name: "Search", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "SearchVC") as! SearchVC
        vc.viewModel = viewModel
        return vc
    }
}

// MARK: - Private Methods

extension SearchVC {
    private func setupUI() {
        contentView.setupView()
        contentView.tableView.dataSource = self
        contentView.tableView.delegate = self
        contentView.tableView.refreshControl = refreshControl
        setupNavigationBar()
        setupCellCallbacks()
        bind()
    }

    private func setupNavigationBar() {
        navigationItem.title = "البحث"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        navigationItem.largeTitleDisplayMode = .never
        definesPresentationContext = true

        //
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationItem.hidesSearchBarWhenScrolling = false

        //
        searchController.hidesNavigationBarDuringPresentation = false
        searchController.searchBar.searchBarStyle = .prominent

        //
        searchController.searchBar.showsCancelButton = true
    }

    private func setupCellCallbacks() {
        // This will be set for each cell in cellForRowAt
    }

    private func bind() {
        bindViewModel()
        bindRefreshControl()
    }

    private func bindViewModel() {
        viewModel.$state
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.handleStateChange(state)
            }
            .store(in: &cancellables)
    }

    private func bindRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
    }

    private func handleStateChange(_ state: Loadable<SearchResult>) {
        switch state {
        case .loading:
            if !refreshControl.isRefreshing, !searchController.searchBar.text!.isEmpty {
                contentView.showLoading()
            }
        case let .loaded(results):
            contentView.hideLoading()
            refreshControl.endRefreshing()

            if results.sections.isEmpty {
                contentView.showEmptyState(for: searchController.searchBar.text ?? "")
            } else {
                contentView.hideEmptyState()
                contentView.tableView.reloadData()
            }
        case let .failed(error):
            contentView.hideLoading()
            refreshControl.endRefreshing()
            print(error.localizedDescription)
        case .idle:
            contentView.showInitialState()
        }
    }

    @objc private func refreshData() {
        performCurrentSearch()
    }

    private func performCurrentSearch() {
        let currentQuery = searchController.searchBar.text ?? ""
        viewModel.updateSearchQuery(currentQuery)
    }

    private func clearSearchAndStay() {
        searchController.searchBar.text = ""
        viewModel.clearSearch()
    }

    // MARK: - Theme Management

    private func applyTheme() {
        let theme = ThemeManager.shared.currentTheme
        
        //
        view.backgroundColor = UIColor(theme.colors.background)
        
        //
        navigationController?.navigationBar.backgroundColor = UIColor(theme.colors.background)
        navigationController?.navigationBar.barTintColor = UIColor(theme.colors.primary)
        navigationController?.navigationBar.tintColor = UIColor(theme.colors.primary)
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: UIColor(theme.colors.text)
        ]
        
        //
        searchController.searchBar.backgroundColor = UIColor(theme.colors.background)
        searchController.searchBar.barTintColor = UIColor(theme.colors.primary)
        searchController.searchBar.tintColor = UIColor(theme.colors.primary)
        
        //
//        contentView.backgroundColor = UIColor(theme.colors.background)
    }

    // MARK: - Cell Interaction Handlers

    private func handleItemSelection(sectionId: UUID, itemIndex: Int) {
        guard let section = viewModel.searchResults.first(where: { $0.id == sectionId }),
              itemIndex < section.items.count else {
            return
        }

        print("Selected item at index \(itemIndex) in section \(section.title)")
    }

    private func handleMoreButtonTap(sectionId: UUID) {
        guard let section = viewModel.searchResults.first(where: { $0.id == sectionId }) else {
            return
        }
        print("Show more for section: \(section.title)")
    }
}

// MARK: - UITableViewDataSource

extension SearchVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.searchResults.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SearchSectionCell.reuseIdentifier, for: indexPath) as! SearchSectionCell
        let searchResult = viewModel.searchResults[indexPath.row]

        cell.setup(with: searchResult)

        cell.didSelectItem = { [weak self] sectionId, itemIndex in
            self?.handleItemSelection(sectionId: sectionId, itemIndex: itemIndex)
        }

        cell.didTapMore = { [weak self] sectionId in
            self?.handleMoreButtonTap(sectionId: sectionId)
        }

        return cell
    }
}

// MARK: - UITableViewDelegate

extension SearchVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

// MARK: - UISearchBarDelegate

extension SearchVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.updateSearchQuery(searchText)
    }

    func searchBarCancelButtonClicked(_: UISearchBar) {
        dismissAction?()
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        if let text = searchBar.text {
            viewModel.updateSearchQuery(text)
        }
    }

    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.showsCancelButton = true
    }
}
