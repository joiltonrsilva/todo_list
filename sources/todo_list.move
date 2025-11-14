
/// Module: todo_list
module todo_list::todo_list;

/// import std modules
use std::string::String;

/// define struct TodoList
public struct TodoList has key, store {
    id: UID,
    items: vector<String>
}

/// create new todo list
public fun new(ctx: &mut TxContext){
    let list = TodoList {
        id: object::new(ctx),
        items: vector[]
    };

    transfer::transfer(list, tx_context::sender(ctx));
}

/// add item to todo list
public fun add_item(list: &mut TodoList, item: String){
    list.items.push_back(item);
}

/// remove item from todo list
public fun remove(list: &mut TodoList, index: u64){
   list.items.remove(index);
}

/// delete todo list
public fun delete(list: TodoList){
    let TodoList { id, items: _} = list;
    id.delete()
}



