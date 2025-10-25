//
//  Palindrom.swift
//  
//
//  Created by Durgarao on 25/10/25.
//


public struct Palindrom {
    
    public init(){}
    
    // Longest Palindrom from the given string
    func expandPalindrom(str: String, start: Int, end: Int)-> Int {
        let arrStr: [Character] = Array(str)
        var p1 = start
        var p2 = end
        while p1 >= 0 && p2 <= str.count-1 && arrStr[p1] ==  arrStr[p2] {
            p1 -= 1
            p2 += 1
        }
        return p2 - p1 - 1
    }
    
    public func longestPalindrom(str: String)-> Int {
        var answer = -1
        
        // for even length
        for i in stride(from: 0, to: str.count-1, by: 1){
            answer = max(expandPalindrom(str: str, start: i, end: i), answer)
        }
        
        // for odd Length
        for i in stride(from: 0, to: str.count-1, by: 1){
            answer = max(answer, expandPalindrom(str: str, start: i, end: i+1))
        }
        
        return answer
    }
}

/// Testing

//print(Palindrom().longestPalindrom(str: "abacabafff"))
