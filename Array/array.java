import java.util.Scanner;

public class Array {
    private int[] arr;
    private int size;
    private final int MAX_SIZE = 100;
    
    public Array() {
        arr = new int[MAX_SIZE];
        size = 0;
    }
    
    public void insertAtEnd(int value) {
        if(size < MAX_SIZE) {
            arr[size] = value;
            size++;
            System.out.println("Inserted " + value + " at end");
        } else {
            System.out.println("Array is full!");
        }
    }
    
    public void insertAtPosition(int value, int position) {
        if(position < 0 || position > size) {
            System.out.println("Invalid position!");
        } else if(size >= MAX_SIZE) {
            System.out.println("Array is full!");
        } else {
            // Shift elements
            for(int i = size; i > position; i--) {
                arr[i] = arr[i-1];
            }
            arr[position] = value;
            size++;
            System.out.println("Inserted " + value + " at position " + position);
        }
    }
    
    public void deleteFromPosition(int position) {
        if(size == 0) {
            System.out.println("Array is empty!");
        } else if(position < 0 || position >= size) {
            System.out.println("Invalid position!");
        } else {
            System.out.println("Deleted " + arr[position] + " from position " + position);
            
            // Shift elements
            for(int i = position; i < size-1; i++) {
                arr[i] = arr[i+1];
            }
            size--;
        }
    }
    
    public void display() {
        if(size == 0) {
            System.out.println("Array is empty");
        } else {
            System.out.print("Array: ");
            for(int i = 0; i < size; i++) {
                System.out.print(arr[i] + " ");
            }
            System.out.println();
        }
    }
    
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        Array array = new Array();
        int choice, value, position;
        
        do {
            System.out.println("\n=== Array Operations ===");
            System.out.println("1. Insert at end");
            System.out.println("2. Insert at position");
            System.out.println("3. Delete from position");
            System.out.println("4. Display array");
            System.out.println("5. Exit");
            System.out.print("Enter your choice: ");
            choice = scanner.nextInt();
            
            switch(choice) {
                case 1:
                    System.out.print("Enter value: ");
                    value = scanner.nextInt();
                    array.insertAtEnd(value);
                    break;
                    
                case 2:
                    System.out.print("Enter position: ");
                    position = scanner.nextInt();
                    System.out.print("Enter value: ");
                    value = scanner.nextInt();
                    array.insertAtPosition(value, position);
                    break;
                    
                case 3:
                    System.out.print("Enter position: ");
                    position = scanner.nextInt();
                    array.deleteFromPosition(position);
                    break;
                    
                case 4:
                    array.display();
                    break;
                    
                case 5:
                    System.out.println("Exiting...");
                    break;
                    
                default:
                    System.out.println("Invalid choice!");
            }
        } while(choice != 5);
        
        scanner.close();
    }
}