//
//  LongestSubString.swift
//  
//
//  Created by Durgarao on 25/10/25.
//


public struct LongestSubString {
    
    public init() {}
    public  func lengthOfLongestSubstring(_ s: String) -> Int {
        var hash: [Character: Int] = [:]  // Stores the latest index of each character
        var maxLength = 0                 // Result
        var left = 0
        var right = 0
        let strArray: [Character] = Array(s)
        
        while (right <= s.count-1){
            if hash.contains(where: {$0.key == strArray[right]}){
                left = hash[strArray[right]]! + 1
                hash[strArray[right]] = right
            }
            maxLength = max(maxLength, right - left + 1)
            hash[strArray[right]] = right
            right += 1
        }
        
        
        return maxLength
    }
    
}

/// Testing
//print(LongestSubString().lengthOfLongestSubstring("abcabcbb"))
