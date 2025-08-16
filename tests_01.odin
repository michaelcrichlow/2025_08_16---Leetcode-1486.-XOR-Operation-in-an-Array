package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(xor_operation_01(5, 0))
    print(xor_operation_01(4, 3))
    print(xor_operation_01(1000, 123))

    // OUTPUT:
    // 8
    // 8
    // 2096
}

/*
Leetcode 1486. XOR Operation in an Array

You are given an integer n and an integer start.

Define an array nums where nums[i] = start + 2 * i (0-indexed) and n == nums.length.

Return the bitwise XOR of all elements of nums.

 
Example 1:

Input: n = 5, start = 0
Output: 8
Explanation: Array nums is equal to [0, 2, 4, 6, 8] where (0 ^ 2 ^ 4 ^ 6 ^ 8) = 8.
Where "^" corresponds to bitwise XOR operator.

Example 2:

Input: n = 4, start = 3
Output: 8
Explanation: Array nums is equal to [3, 5, 7, 9] where (3 ^ 5 ^ 7 ^ 9) = 8.


Constraints:

    1 <= n <= 1000
    0 <= start <= 1000
    n == nums.length
*/

// function signature:
// def xorOperation(self, n: int, start: int) -> int:


// simple, 'first way I thought of' solution
// Average Time in Debug Build:      9956 ns
// Average Time in Optimized Build:  1276 ns
xor_operation_00 :: proc(n: int, start: int) -> int {
    local_array := make([dynamic]int, n)
    defer delete(local_array)

    for i in 0 ..< n {
        local_array[i] = start + 2 * i
    }

    res := 0
    for i in 0 ..< n {
        res ~= local_array[i]
    }

    return res
}

// better, more efficient solution
// Average Time in Debug Build:      1501 ns
// Average Time in Optimized Build:    21 ns
xor_operation_01 :: proc(n: int, start: int) -> int {
    res := 0
    for i in 0 ..< n {
        res ~= start + 2 * i
    }
    return res
}


// another solution - constant time
// Average Time in Debug Build:      1497 ns
// Average Time in Optimized Build:    21 ns
xor_operation_02 :: proc(n: int, start: int) -> int {
    xor_to :: proc(x: int) -> int {
        switch x % 4 {
            case 0: return x
            case 1: return 1
            case 2: return x + 1
            case 3: return 0
        }
        return 0 // fallback, though unreachable
    }

    a := start >> 1
    result := xor_to(a + n - 1) ~ xor_to(a - 1)
    return result << 1
}

