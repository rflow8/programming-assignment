import java.util.Scanner;

class Node {
    int data;
    Node next;
    
    public Node(int data) {
        this.data = data;
        this.next = null;
    }
}

public class LinkedList {
    private Node head;
    
    public LinkedList() {
        head = null;
    }
    
    public void insertAtEnd(int value) {
        Node newNode = new Node(value);
        
        if(head == null) {
            head = newNode;
        } else {
            Node current = head;
            while(current.next != null) {
                current = current.next;
            }
            current.next = newNode;
        }
        System.out.println("Inserted " + value + " at end");
    }
    
    public void deleteFromPosition(int position) {
        if(head == null) {
            System.out.println("List is empty");
            return;
        }
        
        if(position == 0) {
            System.out.println("Deleted " + head.data + " from position 0");
            head = head.next;
            return;
        }
        
        Node current = head;
        Node prev = null;
        int count = 0;
        
        while(current != null && count < position) {
            prev = current;
            current = current.next;
            count++;
        }
        
        if(current == null) {
            System.out.println("Position " + position + " not found");
            return;
        }
        
        System.out.println("Deleted " + current.data + " from position " + position);
        prev.next = current.next;
    }
    
    public void display() {
        if(head == null) {
            System.out.println("List is empty");
            return;
        }
        
        Node current = head;
        System.out.print("List: ");
        while(current != null) {
            System.out.print(current.data + " -> ");
            current = current.next;
        }
        System.out.println("NULL");
    }
    
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        LinkedList list = new LinkedList();
        int choice, value, position;
        
        do {
            System.out.println("\n=== Linked List Operations ===");
            System.out.println("1. Insert at end");
            System.out.println("2. Delete from position");
            System.out.println("3. Display list");
            System.out.println("4. Exit");
            System.out.print("Enter your choice: ");
            choice = scanner.nextInt();
            
            switch(choice) {
                case 1:
                    System.out.print("Enter value: ");
                    value = scanner.nextInt();
                    list.insertAtEnd(value);
                    break;
                    
                case 2:
                    System.out.print("Enter position (0 for first): ");
                    position = scanner.nextInt();
                    list.deleteFromPosition(position);
                    break;
                    
                case 3:
                    list.display();
                    break;
                    
                case 4:
                    System.out.println("Exiting...");
                    break;
                    
                default:
                    System.out.println("Invalid choice!");
            }
        } while(choice != 4);
        
        scanner.close();
    }
}