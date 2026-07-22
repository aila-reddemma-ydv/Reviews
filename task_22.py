'''Q1. Breadth First Search (BFS)
Consider the following graph.
A
/ | \
B C D
/ \ \
E F G
Tasks
1. Represent the graph using an adjacency list.
2. Implement BFS using a Queue.
3. Traverse starting from node A.
4. Print the traversal order.
Expected Output
A B C D E F 

from collections import deque

graph= {
    "A":["B","C","D"],
    "B":["E","F"],
    "C":["G"],
    "D":[],
    "E":[],
    "F":[],
    "G":[]
}

def bfs(graph,start):

    visit=set()
    queue = deque([start])
    visit.add(start)

    while queue:
        node = queue.popleft()
        print(node, end=" ")

        for n in graph[node]:
            if n not in visit:
                visit.add(n)
                queue.append(n)

    print("\n")
    
bfs(graph,"A")'''


class TreeNode:
    def __init__(self, data):
        self.data = data
        self.left = None
        self.right = None


root = TreeNode(1)

root.left = TreeNode(2)
root.right = TreeNode(3)

root.left.left = TreeNode(4)
root.left.right = TreeNode(5)

root.right.left = TreeNode(6)
root.right.right = TreeNode(7)

from collections import deque

def level_order(root):

    if root is None:
        return

    queue = deque()

    queue.append(root)

    while queue:

        node = queue.popleft()

        print(node.data,end=" ")

        if node.left:
            queue.append(node.left)

        if node.right:
            queue.append(node.right)
    print("\n")
level_order(root)
