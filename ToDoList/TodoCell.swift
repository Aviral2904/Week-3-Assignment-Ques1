//
//  TodoCell.swift
//  ToDoList
//
//  Created by Mishra, Aviral on 11/09/25.
//

import UIKit


class TodoCell: UITableViewCell{
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var deleteButton: UIButton!
    
    var onDeleteUpdate: (() -> Void)?
    
    
    @IBAction func deleteTapped(_ sender: UIButton) {
        
        onDeleteUpdate?()
    }
}
