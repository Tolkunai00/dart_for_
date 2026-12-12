class Node {
  int value;
  Node? next;

  Node(this.value);
}

void main() {
  Node head = Node(10);
  head.next = Node(20);
  head.next!.next = Node(30);
  head.next!.next!.next = Node(40);

  // Удаляем второй узел
  head.next = head.next!.next;

  // Выводим список
  Node? cur = head;

  while (cur != null) {
    print(cur.value);
    cur = cur.next;
  }
}