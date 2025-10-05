//
//  TodoListViewController.swift
//  ToDoList
//
//  Created by Mishra, Aviral on 11/09/25.
//
import UIKit

class TodoListViewController: UIViewController {
    
    @IBOutlet private weak var tableView: UITableView!
    private var viewModel = TodoListViewModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "To Do List(MVVM)"
        
        
            navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        
         tableView.dataSource = self
        viewModel.onUpdate = { [weak self] in
            self?.tableView.reloadData()
            
        }
    }
    
    @objc private func addTapped() {
        let alert = UIAlertController(title: "New To Do", message: "Enter Task", preferredStyle: .alert)
        
        alert.addTextField { tf in tf.placeholder = "Enter Task"
            
        }
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        alert.addAction(UIAlertAction(title: "Add", style: .default, handler: { [weak self] _ in
            
            guard let text = alert.textFields?.first?.text else { return }
            self?.viewModel.addItem(title: text)
        }))
        
        present(alert, animated: true)
        
    }
    
    private func confirmDelete(itemId: UUID) {
        
        let alert = UIAlertController(title: "Delete Item", message: "Are you sure you want to delete this item?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: {
            [weak self] _ in self?.viewModel.deleteItem(withId: itemId)
        }))
        present(alert, animated: true)
        
    }
    
    
}

extension TodoListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return viewModel.items.count}
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TodoCell", for: indexPath) as? TodoCell,
              
                let item = viewModel.item(at: indexPath.row) else{
            return UITableViewCell()
            
        }
        
        cell.titleLabel.text = item.title
        cell.onDeleteUpdate = { [weak self] in
            self?.confirmDelete(itemId: item.id)
        }
        
        return cell
    }
}

