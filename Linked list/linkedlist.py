class Node:
    def __init__(self, data):
        self.data = data
        self.next = None

class LinkedList:
    def __init__(self):
        self.head = None
        self.size = 0
    
    def is_empty(self):
        return self.head is None
    
    def get_size(self):
        return self.size
    
    def traverse(self):
        if self.is_empty():
            print("List is empty")
            return
        
        current = self.head
        print("List elements: ", end="")
        while current:
            print(current.data, end=" → ")
            current = current.next
        print("None")
    
    def insert_at_beginning(self, data):
        new_node = Node(data)
        new_node.next = self.head
        self.head = new_node
        self.size += 1
        print(f"Inserted {data} at beginning")
    
    def insert_at_end(self, data):
        new_node = Node(data)
        
        if self.is_empty():
            self.head = new_node
        else:
            current = self.head
            while current.next:
                current = current.next
            current.next = new_node
        
        self.size += 1
        print(f"Inserted {data} at end")
    
    def insert_at_position(self, data, position):
        if position < 1 or position > self.size + 1:
            print(f"Invalid position. Valid positions: 1 to {self.size + 1}")
            return
        
        if position == 1:
            self.insert_at_beginning(data)
        else:
            new_node = Node(data)
            current = self.head
            prev = None
            
            for _ in range(1, position):
                prev = current
                current = current.next
            
            prev.next = new_node
            new_node.next = current
            
            self.size += 1
            print(f"Inserted {data} at position {position}")
    
    def delete_from_beginning(self):
        if self.is_empty():
            print("List is empty. Cannot delete.")
            return
        
        deleted_data = self.head.data
        self.head = self.head.next
        self.size -= 1
        print(f"Deleted {deleted_data} from beginning")
        return deleted_data
    
    def delete_from_end(self):
        if self.is_empty():
            print("List is empty. Cannot delete.")
            return
        
        if self.head.next is None: 
            deleted_data = self.head.data
            self.head = None
        else:
            current = self.head
            prev = None
            
            while current.next:
                prev = current
                current = current.next
            
            deleted_data = current.data
            prev.next = None
        
        self.size -= 1
        print(f"Deleted {deleted_data} from end")
        return deleted_data
    
    def delete_from_position(self, position):
        if self.is_empty():
            print("List is empty. Cannot delete.")
            return
        
        if position < 1 or position > self.size:
            print(f"Invalid position. Valid positions: 1 to {self.size}")
            return
        
        if position == 1:
            return self.delete_from_beginning()
        else:
            current = self.head
            prev = None
            
            for _ in range(1, position):
                prev = current
                current = current.next
            
            deleted_data = current.data
            prev.next = current.next
            self.size -= 1
            
            print(f"Deleted {deleted_data} from position {position}")
            return deleted_data
    
    def search(self, data):
        if self.is_empty():
            return -1
        
        current = self.head
        position = 1
        
        while current:
            if current.data == data:
                return position
            current = current.next
            position += 1
        
        return -1 

def main():
    ll = LinkedList()
    
    while True:
        print("\n=== Linked List Operations ===")
        print("1. Insert at beginning")
        print("2. Insert at end")
        print("3. Insert at position")
        print("4. Delete from beginning")
        print("5. Delete from end")
        print("6. Delete from position")
        print("7. Traverse list")
        print("8. Search element")
        print("9. Check if empty")
        print("10. Get size")
        print("0. Exit")
        
        try:
            choice = int(input("Enter your choice: "))
            
            if choice == 0:
                print("Exiting program. Goodbye!")
                break
            elif choice == 1:
                data = int(input("Enter value to insert: "))
                ll.insert_at_beginning(data)
            elif choice == 2:
                data = int(input("Enter value to insert: "))
                ll.insert_at_end(data)
            elif choice == 3:
                data = int(input("Enter value to insert: "))
                position = int(input("Enter position: "))
                ll.insert_at_position(data, position)
            elif choice == 4:
                ll.delete_from_beginning()
            elif choice == 5:
                ll.delete_from_end()
            elif choice == 6:
                position = int(input("Enter position to delete: "))
                ll.delete_from_position(position)
            elif choice == 7:
                ll.traverse()
            elif choice == 8:
                data = int(input("Enter value to search: "))
                pos = ll.search(data)
                if pos != -1:
                    print(f"Element found at position {pos}")
                else:
                    print("Element not found")
            elif choice == 9:
                if ll.is_empty():
                    print("List is empty")
                else:
                    print("List is not empty")
            elif choice == 10:
                print(f"List size: {ll.get_size()}")
            else:
                print("Invalid choice. Please try again.")
                
        except ValueError:
            print("Invalid input. Please enter a number.")

if __name__ == "__main__":
    main()