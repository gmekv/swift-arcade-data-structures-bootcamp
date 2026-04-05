import UIKit
// LeetCode problem 189 — "Rotate Array.


/// O(n) both space and time
//let A = [3,8,9,7,6]
//let B = 3
//
//func solution(A: [Int], K: Int) -> [Int] {
//    
//    let arrayCount = A.count
//    var result = Array(repeating: 0, count: arrayCount)
//    
//    for i in 0..<arrayCount {
//        let difference = arrayCount - i
//        var newIndex = 0
//        
//        if difference > K {
//            newIndex = i + K
//        } else {
//            newIndex = K - difference
//        }
//        
//        result[newIndex] = A[i]     // place element at its new position
//    }
//    
//    return result
//}
//
//print(solution(A: A, K: B))


//The in-place reversal approach — O(1) space

//func solution(A: [Int], K: Int) -> [Int] {
//    var arr = A
//    let count = arr.count
//    let k = K % count  // handle cases where K >= count
//    
//    // step 1 — reverse entire array
//    reverse(&arr, from: 0, to: count - 1)
//    
//    // step 2 — reverse first K elements
//    reverse(&arr, from: 0, to: k - 1)
//    
//    // step 3 — reverse remaining elements
//    reverse(&arr, from: k, to: count - 1)
//    
//    return arr
//}
//
//func reverse(_ arr: inout [Int], from: Int, to: Int) {
//    var left = from
//    var right = to
//    while left < right {
//        arr.swapAt(left, right)  // O(1) — just two writes at known addresses
//        left += 1
//        right -= 1
//    }
//}


//func solution(A: [Int], K: Int) -> [Int] {
//    guard !A.isEmpty else {return []}
//    guard K > 0 else {return A}
//    var result = A
//    for i in 1...K {
//        result = rotateRightOnce(A: result)
//    }
//    return result
//}
//
//func rotateRightOnce(A: [Int]) -> [Int] {
//    var newArray = Array<Int>(repeating: 0, count: A.count)
//    for i in 0..<A.count - 1 {
//         newArray[i + 1] = A[i]
//    }
//    newArray[0] = A.last!
//    
//    return newArray
//}
// 

//class Solution {
//    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
//        var seen = [Int: Int]()
//        for i in 0..<nums.count {
//            var difference = target - nums[i]
//            
//            if let j = seen[difference] {
//                  return [j, i]
//              }
//            
//            seen[nums[i]] = i
//                        }
//            return []
//}}


//class Solution {
//    func isPalindrome(_ x: Int) -> Bool {
//        var member = String(x)
//        let reversed = String(member.reversed())
//        return member == reversed ? true : false
//    }
//}

//class Solution {
//    func romanToInt(_ s: String) -> Int {
//        
//    }
//}


//func solution(_ S: String) -> String {
//    var digits = [Character]()
//    var result = ""
//    
//    for char in S {
//        if char.isNumber {
//            digits.append(char)
//        }
//        
//        for i in 0...digits.count {
//            result.append(digits[i])
//            if (i + 1) % 3 == 0 && i != digits.count - 1 {
//                result.append("-")
//            }
//        }
//    }
//    return result
//}
//
//print(solution("123457"))
//


/// Linked List
 
//class Node {
//    var data: Int
//    var next: Node?
//    
//    init(data: Int, next: Node? = nil) {
//        self.data = data
//        self.next = next
//    }
//}
//
//class LinkList {
//    private var head: Node?
//    
//    func addFront(_ data: Int) {
//        let newNode = Node(data: data)
//        newNode.next = head
//        head = newNode
//    }
//    
//    func getFirst() -> Int? {
//        if head == nil {
//            return nil
//        }
//        return head!.data
//    }
//    
//    func addBack(_  data: Int) {
//        let newNode = Node(data: data)
//        if head == nil {
//            head = newNode
//            return
//        }
//        var node = head!
//        while(node.next != nil) {
//            node = node.next!
//        }
//        node.next = newNode
//    }
//    
//    func getLast() -> Int? {
//        guard var node = head else {
//            print("Head is nil")
//            return nil
//        }
//        
//        while node.next != nil {
//            node = node.next!
//        }
//        
//        return node.data
//    }
//    
//    func insert(position: Int, data: Int) {
//        if position == 0 {
//            addFront(data)
//            return
//        }
//        let newNode = Node(data: data)
//        var currentNode = head
//        for _ in 0..<position - 1 {
//            currentNode = currentNode?.next!
//        }
//        newNode.next = currentNode?.next
//        currentNode?.next = newNode
//    }
//    
//    func deleteFirst() {
//        head = head?.next
//    }
//    
//    func deleteLast() {
//        var nextNode = head
//        var previousNode: Node?
//        while(nextNode?.next != nil) {
//            previousNode = nextNode
//            nextNode = nextNode?.next
//        }
//        previousNode?.next = nil
//    }
//    
//    func delete(at Position: Int) {
//        var nextNode = head
//        var previousNode: Node?
//        
//        if head == nil {
//            return
//        }
//        
//        if Position == 0 {
//            deleteFirst()
//            return
//        }
//        for _ in 0..<Position {
//            previousNode = nextNode
//            nextNode = nextNode?.next
//        }
//        previousNode?.next = nextNode?.next
//    }
//    
//    var isEmpty: Bool {
//        return head == nil
//    }
//    
//    func clear() {
//        head = nil
//    }
//}
//
//
// let linkedList = LinkList()
//linkedList.addFront(3)
//linkedList.addFront(2)
//linkedList.addFront(1)
//
//
//func length(_ head: Node?) -> Int {
//    var count = 0
//    var current = head
//    
//    while current != nil {
//        count += 1
//        current = current?.next
//    }
//    
//    return count
//}
//
///// merge point
/////
//
//func fingMergeBrute(headA: Node?, headB: Node?) -> Int? {
//    let m = length(headA)
//    let n = length(headB)
//    
//    var currentA = headA
//    
//    for _ in 0...m-1 {
//        var currentB = headB
//        for _ in 0...n - 1 {
//            let A = currentA?.data
//            let B = currentB?.data
//            
//            print("A \(A ?? 0)")
//        }
//        
//        currentA = currentA?.next
//    }
//    
//    return nil
//}
//
//
//class Stack<T> {
//    private var array: [T] = []
//    func push(_ item: T) {
//        array.append(item)
//    }
//    func pop() -> T? {
//        array.popLast()
//    }
//    func peek() -> T? {
//        array.last
//    }
//    
//    var isEmpty: Bool {
//        array.isEmpty
//    }
//    var count: Int {
//        array.count
//    }
//}
//
//class Queue<T> {
//    
//    private var array: [T] = []
//    func enqueue(_ item: T) {
//        array.append(item)
//    }
//    
//    func deque() -> T? {
//        if isEmpty {
//            return nil
//        } else {
//            return array.removeFirst()
//        }
//    }
//    
//    var isEmpty: Bool {
//        return array.isEmpty
//    }
//    
//    func peek() -> T? {
//        return array.first
//    }
//}
//
//func solutionQueueRight(A: [Int], K: Int) -> [Int] {
//    guard !A.isEmpty else {return []}
//    guard K > 0 else {return A}
//    var result = A
//    
//    for _ in 1...K {
//        let last = result.last!
//        result.insert(last, at: 0)
//        result.removeLast()
//    }
//    return result
//}
//
//func solutionQueueLeft(A: [Int], K: Int) -> [Int] {
//    guard !A.isEmpty else {return []}
//    guard K > 0 else {return A}
//    
//    var result  = A
//    
//    for _ in 1...K {
//        let first = result.first!
//        result.insert(first, at: A.count)
//        result.removeFirst()
//    }
//    return result
//}
//
//func solutionReverseString(_ text: String) -> String {
//    var chars = Array(text)
//    var left = 0
//    var right = chars.count - 1
//    
//    while left < right {
//        chars.swapAt(left, right)
//        left += 1
//        right -= 1
//    }
//    
//    return String(chars)
//}
//
//func solutionReverseString2(_ text: String) -> String {
//    var chars = Array(text)
//    var result = [String]()
//    for c in chars {
//        result.append(String(c))
//    }
//    
//    for i in 0..<result.count {
//        chars[i] = Character(result.popLast()!)
//    }
//    return String(chars)
//}
//
//
//func isBalanced(s: String) -> String {
//    var stack = [Character]()
//    
//    for char in s {
//        switch char {
//        case "(", "{", "[":
//            stack.append(char)
//            
//        case ")":
//            if stack.isEmpty || stack.removeLast() != "(" {
//                return "NO"
//            }
//            
//        case "}":
//            if stack.isEmpty || stack.removeLast() != "{" {
//                return "NO"
//            }
//            
//        case "]":
//            if stack.isEmpty || stack.removeLast() != "[" {
//                return "NO"
//            }
//            
//        default:
//            continue
//        }
//    }
//    
//    return stack.isEmpty ? "YES" : "NO"
//}
//
//let stringsAreHashable = "abc".hashValue
//
//
////// HASH TABLE
//
//
//struct GridPoint {
//    var x: Int
//    var y: Int
//    
//    var hashValue: Int {
//        return x.hashValue ^ y.hashValue &* 16777619
//    }
//}
//
//  let mainBase = GridPoint(x: 131, y: 541)
//mainBase.hashValue
//
//
//// Linked List
// 
//class HashEntry {
//    var key: String
//    var valye: String
//    var next: HashEntry?
//    
//    
//    init(key: String, valye: String) {
//        self.key = key
//        self.valye = valye
//    }
//}
//
//class HashTable {
//    private static let initialSize = 256
//    private var entries = Array<HashEntry?>(repeating: nil, count: initialSize)
//    
//}


//// BST

class Node {
    
    var key: Int = 0
    var left: Node?
    var right: Node?
    
    init(key: Int) {
        self.key = key
    }
    
    var min: Node {
        if left == nil {
            return self
        } else {
            return left!.min
        }
    }
}

class BST {
    var root: Node?
    
    func insert(key: Int) {
        root = insertItem(root, key)
    }
    
    private func insertItem(_ node: Node?, _ key: Int) -> Node {
        
        guard let node = node else {
            let node = Node(key: key)
            return node
        }
        
        if key < node.key {
            node.left = insertItem(node.left, key)
        }
        if key > node.key {
            node.right = insertItem(node.right, key)
        }
        return node;
    }
    
    
    func find(key: Int) -> Int? {
        guard let root = root else { return nil }
        guard let node = find(root, key) else { return nil }
        
        return node.key
    }
    
    private func find(_ node: Node?, _ key: Int) -> Node? {
        guard let node = node else { return nil }
        
        if node.key == key {
            return node
        } else if key < node.key {
            return find(node.left, key)
        } else if key > node.key {
            return find(node.right, key)
        }
        return nil
    }
    
    
    func findMin() -> Int {
        guard let root = root else { return 0 }
        return findMin(root).key;
    }
    
    private func findMin(_ node: Node) -> Node {
        return node.min;
        return node.min;
    }
    
    func delete(key: Int) {
        guard let _ = root else { return }
        root = delete(&root, key);
    }
    
    private func delete(_  node: inout Node?, _ key: Int) -> Node? {
        guard let nd = node else { return nil }
        
        if key < nd.key {
            nd.left = delete(&nd.left, key)
        } else if key > nd.key {
            nd.right = delete(&nd.right, key)
        } else {
            
            if nd.left == nil && nd.right == nil {
                return nil
            }
            
            else if nd.left == nil {
                return nd.right
            }
            else if nd.right == nil {
                return nd.left
            }
            
            else {
                let minRight = findMin(nd.right!)
                
                nd.key = minRight.key
                
                nd.right = delete(&nd.right, nd.key)
            }
        }
        
        return nd
    }
    //
    func prettyPrint() {
        // Hard code print for tree depth = 3
        let rootLeftKey = root?.left == nil ? 0 : root?.left?.key
        let rootRightKey = root?.right == nil ? 0 : root?.right?.key
        
        var rootLeftLeftKey = 0
        var rootLeftRightKey = 0
        
        if root?.left != nil {
            rootLeftLeftKey = root?.left?.left == nil ? 0 : root?.left?.left?.key as! Int
            rootLeftRightKey = root?.left?.right == nil ? 0 : root?.left?.right?.key as! Int
        }
        
        var rootRightLeftKey = 0
        var rootRightRightKey = 0
        
        if root?.right != nil {
            rootRightLeftKey = root?.right?.left == nil ? 0 : root?.right?.left?.key as! Int
            rootRightRightKey = root?.right?.right == nil ? 0 : root?.right?.right?.key as! Int
        }
        
        let str = """
                      \(root!.key)
                    /  \\
                   \(rootLeftKey!)    \(rootRightKey!)
                  / \\  / \\
                 \(rootLeftLeftKey)  \(rootLeftRightKey) \(rootRightLeftKey)   \(rootRightRightKey)
        """
        
        print(str)
    }

    func printInOrderTravseral() { inOrderTraversal(node: root) }
    
    func inOrderTraversal(node: Node?) {
        guard let node = node else { return }
        inOrderTraversal(node: node.left)
        print(node.key) // root
        inOrderTraversal(node: node.right)
    }
    
    func printPreOrderTravseral() { preOrderTraversal(node: root) }
    
    func preOrderTraversal(node: Node?) {
        guard let node = node else { return }
        print(node.key) // root
        preOrderTraversal(node: node.left)
        preOrderTraversal(node: node.right)
    }

    func printPostOrderTravseral() { postOrderTraversal(node: root) }
    
    func postOrderTraversal(node: Node?) {
        guard let node = node else { return }
        postOrderTraversal(node: node.left)
        postOrderTraversal(node: node.right)
        print(node.key)     }
    
    
    func isBST(_ root: Node?) -> Bool {
        return isBST(root, min: nil, max: nil)
    }

    private func isBST(_ node: Node?, min: Int?, max: Int?) -> Bool {
        guard let node = node else { return true }
        
        if let min = min, node.key <= min { return false }
        if let max = max, node.key >= max { return false }
        
        return isBST(node.left, min: min, max: node.key) &&
               isBST(node.right, min: node.key, max: max)
    }
    
    
}


