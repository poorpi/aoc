package aoc

import "core:fmt"
import "core:strings"
import "core:slice"
import "../../utils"

TestCase :: struct {
    data: string,
    result: int,
}

pattern :: "roygbv"

part_1 :: proc(s: string) -> int {
    res := 0
    cur := 0
    for c in s {
        next_index := strings.index_rune(pattern, c)
        offset := next_index - cur
        if offset <= 0 {
            offset += len(pattern)
        }
        res += offset
        cur = next_index
    }
    return res
}
/*
r o y g b v

o -> d
y -> e
g -> f
b -> g
v -> h
r -> i
*/

rearrange :: proc(s: string) -> string {
    ss := s
    ok : bool
    ss, ok = strings.replace_all(ss, "o", "d")
    ss, ok = strings.replace_all(ss, "y", "e")
    ss, ok = strings.replace_all(ss, "g", "f")
    ss, ok = strings.replace_all(ss, "b", "g")
    ss, ok = strings.replace_all(ss, "v", "h")
    ss, ok = strings.replace_all(ss, "r", "i")
    chars := transmute([]u8)strings.clone(ss)
    slice.reverse_sort(chars)
    ss = string(chars)
    ss, ok = strings.replace_all(ss, "i", "r")
    ss, ok = strings.replace_all(ss, "h", "v")
    ss, ok = strings.replace_all(ss, "g", "b")
    ss, ok = strings.replace_all(ss, "f", "g")
    ss, ok = strings.replace_all(ss, "e", "y")
    ss, ok = strings.replace_all(ss, "d", "o")
    return ss
}

part_2 :: proc(s: string) -> int {
    ss := rearrange(s)
    res := 0
    cur := 0
    for c in ss {
        next_index := strings.index_rune(pattern, c)
        offset := next_index - cur
        if offset <= 0 {
            offset += len(pattern)
        }
        res += offset
        cur = next_index
    }
    return res
}

main :: proc() {
    data := utils.get_data(#file)

    // p1
    tests := [?]TestCase{
        TestCase{"roygbv", 11},
        TestCase{"vbgyor", 30},
        TestCase{"vvvvvv", 35},
    }
    for test in tests {
        result := part_1(test.data)
        if result != test.result {
            fmt.println("[p1] for", test.data, "expected:", test.result, "got:", result)
            return
        }
    }
    p1 := part_1(data)
    fmt.println("[p1]", p1)

    // p2
    tests2 := [?]TestCase{
        TestCase{"vrvbvg", 33},
        TestCase{"groovyyoyo", 55},
        TestCase{"roygbvroygbvroygbv", 103},
    }
    for test in tests2 {
        result := part_2(test.data)
        if result != test.result {
            fmt.println("[p2] for", test.data, "expected:", test.result, "got:", result)
            return
        }
    }
    p2 := part_2(data)
    fmt.println("[p2]", p2)
}
