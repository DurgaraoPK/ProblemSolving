//
//  StringReverse.swift
//
//
//  Created by Durgarao on 25/10/25.
//


public struct StringReverse {
    
    public init () {}
    
    public func strReverse(str: String)-> String {
        var charArr:[Character] = Array(str)
        var start: Int = 0
        var end: Int = str.count-1
        
        while start <= end {
            let temp = charArr[start]
            charArr[start] = charArr[end]
            charArr[end] = temp
            
            start += 1
            end -= 1
        }
        
        return String(charArr)
    }
    
    public func strReverse2(str: String)-> String {
        var result = ""
        
        for char in str {
            result = "\(char)" + result
        }
        
        return result
    }
    
    
    public  func toggle(char: String)-> String{
        var result = ""
        for chr in char {
            if let value = chr.asciiValue {
                let newchar = Character(UnicodeScalar(value ^ 32))
                result.append(newchar)
            }
        }
        
        return result
    }
    
    public  func toggleChar(str: String)-> String{
        var resultStr = ""
        
        for char in str {
            if let value = char.asciiValue, let min = Character("a").asciiValue, let max = Character("z").asciiValue, value >= min && value <= max {
                let newchar = Character(UnicodeScalar(value - 32))
                resultStr.append(newchar)
            }else if let value = char.asciiValue, let min = Character("A").asciiValue, let max = Character("Z").asciiValue, value >= min && value <= max {
                let newchar = Character(UnicodeScalar(value + 32))
                resultStr.append(newchar)
            }
            
        }
        return resultStr
    }
    
    public func sortString(str: String)-> String {
        
        var result = ""
        var freq:[Int] = Array(repeating: 0, count: 26)
        
        for chr in str {
            if let ascii = chr.asciiValue {
                freq[Int(ascii) - 97] += 1
            }
        }
        
        for i in stride(from: 0, to: 26, by: 1){
            let value = freq[i]
            let char = Character(UnicodeScalar( 97 + i)!)
            
            for _ in stride(from: 0, to: value, by: 1){
                result.append(char)
            }
        }
        
        return result
    }
    
}

/// Testing
//print(StringReverse().strReverse(str: "durga"))
//print(StringReverse().strReverse2(str: "durga"))
//print(StringReverse().sortString(str: "abachsgdaa"))

