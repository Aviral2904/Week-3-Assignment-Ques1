//
//  TodoItem.swift
//  ToDoList
//
//  Created by Mishra, Aviral on 10/09/25.
//
import Foundation

struct TodoItem {
    
    let id: UUID
    var title: String
    let dateCreated: Date
    
    init(title: String){
        
        self.id = UUID()
        self.title = title
        self.dateCreated = Date()
    }
    
}
