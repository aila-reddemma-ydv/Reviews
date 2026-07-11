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
A B C D E F G'''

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
    
bfs(graph,"A")