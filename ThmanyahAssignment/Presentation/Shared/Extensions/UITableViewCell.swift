//
//  UITableViewCell+.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 08/03/2022.
//

import UIKit

extension UITableViewCell {
    public static var reuseIdentifier: String {
        return String(describing: self)
    }
    
    public static var bundle: Bundle {
        return Bundle(for: self)
    }
    
    public static var nib: UINib {
        return UINib(nibName:  self.reuseIdentifier, bundle: self.bundle)
    }
    
    public static func register(with tableView: UITableView) {
        tableView.register(nib, forCellReuseIdentifier: reuseIdentifier)
    }
}
