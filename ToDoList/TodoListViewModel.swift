//
//  TodoListViewModel.swift
//  ToDoList
//
//  Created by Mishra, Aviral on 11/09/25.
//

import Foundation


final class TodoListViewModel{
    
    var items: [TodoItem] = []
    
    var onUpdate: (() -> Void)?
    
    func numberOfItems() -> Int {
        return items.count
    }
    
    func item(at Index: Int) -> TodoItem? {
        
        guard Index >= 0 && Index < items.count else {
            return nil
        }
        
        return items[Index]
    }
    
    
    func addItem(title: String) {
        
        guard !title.isEmpty else{
            return
        }
        
        let newItem = TodoItem(title: title)
        
        items.insert(newItem, at: 0)
        onUpdate?()
        
    }
    
    func deleteItem(withId id: UUID) {
        
        if let index = items.firstIndex(where: {$0.id == id}) {
            
            items.remove(at: index)
            onUpdate?()
        }
    }
    
}
