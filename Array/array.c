class ArrayList:
    def __init__(self, max_size=10):
        self.max_size = max_size
        self.data = [None] * max_size
        self.size = 0
    
    def is_empty(self):
        return self.size == 0
    
    def is_full(self):
        return self.size == self.max_size
    
    def traverse(self):
        if self.is_empty():
            print("Array is empty")
            return
        
        print("Array: [", end="")
        for i in range(self.size):
            print(self.data[i], end=", " if i < self.size-1 else "")
        print("]")
    
    def insert_at_end(self, value):
        if self.is_full():
            print("Array is full!")
            return
        
        self.data[self.size] = value
        self.size += 1
        print(f"Added {value} at end")
    
    def insert_at_position(self, value, position):
        if self.is_full():
            print("Array is full!")
            return
        
        if position < 0 or position > self.size:
            print(f"Invalid position! Must be 0 to {self.size}")
            return
        
        for i in range(self.size - 1, position - 1, -1):
            self.data[i + 1] = self.data[i]
        
        self.data[position] = value
        self.size += 1
        print(f"Inserted {value} at position {position}")
    
    def delete_from_position(self, position):
        if self.is_empty():
            print("Array is empty!")
            return
        
        if position < 0 or position >= self.size:
            print(f"Invalid position! Must be 0 to {self.size-1}")
            return
        
        deleted = self.data[position]
        
        for i in range(position, self.size - 1):
            self.data[i] = self.data[i + 1]
        
        self.size -= 1
        print(f"Deleted {deleted} from position {position}")
        return deleted

def main():
    print("Creating array with max size 5")
    arr = ArrayList(5)
    
    print("\n1. Testing insert at end:")
    arr.insert_at_end(10)
    arr.insert_at_end(20)
    arr.insert_at_end(30)
    arr.traverse()
    
    print("\n2. Testing insert at position 1:")
    arr.insert_at_position(15, 1)
    arr.traverse()
    
    print("\n3. Testing delete from position 2:")
    arr.delete_from_position(2)
    arr.traverse()
    
    print("\n4. Testing edge cases:")
    print(f"Is empty? {arr.is_empty()}")
    print(f"Is full? {arr.is_full()}")
    
    print("\n5. Adding more to test full array:")
    arr.insert_at_end(40)
    arr.insert_at_end(50)
    arr.traverse()
    print(f"Now is full? {arr.is_full()}")
    
    print("\n6. Try to add to full array (fails):")
    arr.insert_at_end(60)
    

if __name__ == "__main__":
    main()