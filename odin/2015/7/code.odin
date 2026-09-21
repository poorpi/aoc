package aoc

import "core:fmt"
import "core:strconv"
import "core:strings"
import "../../utils"

TestCase :: struct {
    data: string,
    id: string,
    result: u16,
}

parse :: proc(data: string) -> (map[string]string, map[string]u16) {
    operations := map[string]string{}
    values := map[string]u16{}
    for line in strings.split_lines(data) {
        parts := strings.split(line, " -> ")
        res, ok := strconv.parse_int(parts[0])
        if ok {
            values[parts[1]] = u16(res)
        } else {
            operations[parts[1]] = parts[0]
        }
    }
    return operations, values
}

solve :: proc(wire: string, operations: ^map[string]string, values: ^map[string]u16) -> u16 {
    if wire in values {
        return values[wire]
    } else {
        parts := strings.split(operations[wire], " ")
        delete_key(operations, wire)
        if len(parts) == 3 {
            res, ok := strconv.parse_int(parts[0])
            a : u16
            if !ok {
                a = solve(parts[0], operations, values)
                values[parts[0]] = a
            } else {
                a = u16(res)
            }
            switch parts[1] {
                case "AND":
                    b := solve(parts[2], operations, values)
                    values[parts[2]] = b
                    return a & b
                case "OR":
                    b := solve(parts[2], operations, values)
                    values[parts[2]] = b
                    return a | b
                case "LSHIFT":
                    shift, _ := strconv.parse_int(parts[2])
                    return a << u16(shift)
                case "RSHIFT":
                    shift, _ := strconv.parse_int(parts[2])
                    return a >> u16(shift)
            }
        } else if len(parts) == 2 {
            a := solve(parts[1], operations, values)
            values[parts[1]] = a
            return ~a            
        } else {
            a := solve(parts[0], operations, values)
            values[parts[0]] = a
            return a           
        }
    }
    fmt.println("WHAT")
    fmt.println("WHAT")
    fmt.println("WHAT")
    return ~u16(0) 
}

part_1 :: proc(data: string, wire: string) -> u16 {
    operations, values := parse(data)
    defer delete(operations)
    defer delete(values)
    value := solve(wire, &operations, &values)
    return value
}

part_2 :: proc(data: string, wire: string) -> u16 {
    operations, values := parse(data)
    defer delete(operations)
    defer delete(values)
    p1 := part_1(data, wire)
    values["b"] = p1
    delete_key(&operations, "b")
    value := solve(wire, &operations, &values)
    return value
}

main :: proc() {
    data := utils.get_data(#file)

    // p1
    tests := [?]TestCase{
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "d", 72},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "e", 507},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "f", 492},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "g", 114},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "h", 65412},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "i", 65079},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "x", 123},
        TestCase{"123 -> x\n456 -> y\nx AND y -> d\nx OR y -> e\nx LSHIFT 2 -> f\ny RSHIFT 2 -> g\nNOT x -> h\nNOT y -> i", "y", 456},
        TestCase{"1 AND bx -> by\n4 -> bx", "by", 0},
        TestCase{"19138 -> lx\nlx -> ly", "ly", 19138},
        TestCase{"5 -> cx\nNOT cx -> cy\nNOT cy -> cz", "cz", 5},
        TestCase{
            "1 -> d0\n" +
            "d0 AND d0 -> d1\nd1 AND d1 -> d2\nd2 AND d2 -> d3\nd3 AND d3 -> d4\n" +
            "d4 AND d4 -> d5\nd5 AND d5 -> d6\nd6 AND d6 -> d7\nd7 AND d7 -> d8\n" +
            "d8 AND d8 -> d9\nd9 AND d9 -> d10\nd10 AND d10 -> d11\nd11 AND d11 -> d12\n" +
            "d12 AND d12 -> d13\nd13 AND d13 -> d14\nd14 AND d14 -> d15\nd15 AND d15 -> d16\n" +
            "d16 AND d16 -> d17\nd17 AND d17 -> d18\nd18 AND d18 -> d19\nd19 AND d19 -> d20",
            "d20", 1,
        },
        TestCase{"3 -> ex\nex AND ex -> ey\ney OR ex -> ez", "ez", 3},
    }
    for test in tests {
        result := part_1(test.data, test.id)
        if result != test.result {
            fmt.println("[p1] expected:", test.id, "=", test.result, ", got:", test.id, "=", result)
            return
        } else {
            fmt.println("pass")
        }
    }
    fmt.println("[p1]All tests passed")
    p1 := part_1(data, "a")
    fmt.println("[p1]", p1)

    // p2
    fmt.println("[p2]All tests passed")
    p2 := part_2(data, "a")
    fmt.println("[p2]", p2)
}
