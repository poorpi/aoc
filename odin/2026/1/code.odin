package aoc

import "core:fmt"
import "core:strconv"
import "core:strings"
import "core:slice"
import "../../utils"

TestCase :: struct {
    data: string,
    result: int,
}

part_1 :: proc(s: string) -> int {
    res := 0
    m := make(map[int]int)
    defer delete(m)
    for line in strings.split_lines(s) {
        item, ok := strconv.parse_int(line)
        if item in m {
            m[item] += 1
        } else {
            m[item] = 1
        }
    }
    Item :: struct {
        id: int,
        count: int,
    }
    items := make([dynamic]Item)
    defer delete(items)
    for k, v in m {
        append(&items, Item{k, v})
    }
    slice.sort_by(items[:], proc(i, j: Item) -> bool{
        return i.count > j.count
    })
    return items[0].id * items[1].id * items[2].id
}

part_2 :: proc(s: string) -> int {
    res := 0
    m := make(map[int]int)
    defer delete(m)
    for line in strings.split_lines(s) {
        item, ok := strconv.parse_int(line)
        if item in m {
            m[item] += 1
        } else {
            m[item] = 1
        }
    }
    Item :: struct {
        id: int,
        count: int,
    }
    items := make([dynamic]Item)
    defer delete(items)
    for k, v in m {
        append(&items, Item{k, v})
    }
    slice.sort_by(items[:], proc(i, j: Item) -> bool{
        return i.count < j.count
    })
    return items[0].id * items[1].id * items[2].id
}

main :: proc() {
    data := utils.get_data(#file)

    // p1
    tests := [?]TestCase{
        TestCase{"""
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
""", 186276},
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
        TestCase{"""
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
""", 193050},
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
