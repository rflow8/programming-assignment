#include <stdio.h>
#include <stdlib.h>

struct Node {
    int data;
    struct Node* next;
};

struct Node* createNode(int value) {
    struct Node* newNode = (struct Node*)malloc(sizeof(struct Node));
    newNode->data = value;
    newNode->next = NULL;
    return newNode;
}

void displayList(struct Node* head) {
    if(head == NULL) {
        printf("List is empty\n");
        return;
    }
    
    struct Node* current = head;
    printf("List: ");
    while(current != NULL) {
        printf("%d -> ", current->data);
        current = current->next;
    }
    printf("NULL\n");
}

void insertAtEnd(struct Node** head, int value) {
    struct Node* newNode = createNode(value);
    
    if(*head == NULL) {
        *head = newNode;
    } else {
        struct Node* current = *head;
        while(current->next != NULL) {
            current = current->next;
        }
        current->next = newNode;
    }
    printf("Inserted %d at end\n", value);
}

void deleteFromPosition(struct Node** head, int position) {
    if(*head == NULL) {
        printf("List is empty\n");
        return;
    }
    
    struct Node* temp = *head;
    
    if(position == 0) {
        *head = temp->next;
        printf("Deleted %d from position %d\n", temp->data, position);
        free(temp);
        return;
    }
    
    struct Node* prev = NULL;
    for(int i = 0; temp != NULL && i < position; i++) {
        prev = temp;
        temp = temp->next;
    }
    
    if(temp == NULL) {
        printf("Position %d not found\n", position);
        return;
    }
    
    prev->next = temp->next;
    printf("Deleted %d from position %d\n", temp->data, position);
    free(temp);
}

int main() {
    struct Node* head = NULL;
    int choice, value, position;
    
    do {
        printf("\n=== Linked List Operations ===\n");
        printf("1. Insert at end\n");
        printf("2. Delete from position\n");
        printf("3. Display list\n");
        printf("4. Exit\n");
        printf("Enter your choice: ");
        scanf("%d", &choice);
        
        switch(choice) {
            case 1:
                printf("Enter value: ");
                scanf("%d", &value);
                insertAtEnd(&head, value);
                break;
                
            case 2:
                if(head == NULL) {
                    printf("List is empty\n");
                } else {
                    printf("Enter position (0 for first): ");
                    scanf("%d", &position);
                    deleteFromPosition(&head, position);
                }
                break;
                
            case 3:
                displayList(head);
                break;
                
            case 4:
                printf("Exiting...\n");
                break;
                
            default:
                printf("Invalid choice!\n");
        }
    } while(choice != 4);
    
    return 0;
}