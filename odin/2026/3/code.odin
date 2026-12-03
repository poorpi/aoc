package aoc

import "core:fmt"
import "core:strings"
import "../../utils"

TestCase :: struct {
    data: string,
    result: int,
}

part_1 :: proc(s: string) -> int {
    res := 0
    lines := strings.split_lines(s)
    for line, row in lines {
        for c, col in line {
            if c != '#' {
                continue
            }
            tl := col
            for cc, ccol in line[tl+1:] {
                if cc != '#' {
                    continue
                }
                tr := col + ccol + 1
                d := tr - tl
                if row + d >= len(lines) {
                    continue
                }
                if lines[row+d][tl] == '#' && lines[row+d][tr] == '#' {
                    res += 1
                }
            }
        }
    }
    return res
}

part_2 :: proc(s: string) -> int {
    res := 0
    lines := strings.split_lines(s)
    len_v := len(lines)
    len_h := len(lines[0])
    for line, row in lines {
        for c, col in line {
            if c != '#' {
                continue
            }
            h1 := col
            v1 := row
            for lline, rrow in lines[v1:] {
                for cc, ccol in lline[h1:] {
                    if rrow == 0 && ccol == 0 {
                        continue
                    }
                    if cc != '#' {
                        continue
                    }

                    dh := ccol
                    dv := rrow
                    if dh <= 0 || dv < 0 {
                        continue
                    }
                    v3, h3 := v1 + dv + dh, h1 + dh - dv
                    v4, h4 := v1 + dh     , h1 - dv
                    if (
                        v3 > 0 && v3 < len_v &&
                        h3 >= 0 && h3 < len_h &&
                        lines[v3][h3] == '#' &&
                        v4 >= 0 && v4 < len_v &&
                        h4 >= 0 && h4 < len_h &&
                        lines[v4][h4] == '#'
                    ) {
                        res += 1
                    }
                }
            }
        }
    }
    return res
}

main :: proc() {
    data := utils.get_data(#file)

    // p1
    tests := [?]TestCase{
        TestCase{"""
#...#
.....
.....
.....
#...#
""", 1},
        TestCase{"""
.#..#
.....
.....
.#..#
.....
""", 1},
        TestCase{"""
.....
.....
.##..
.##..
.....
""", 1},
        TestCase{"""
#.###
.##.#
##.##
.#.#.
.##.#
""", 1},
        TestCase{"""
#..#
.##.
.##.
#..#
""", 2},
        TestCase{"""
#...#
.....
..#.#
.....
#.#.#
""", 2},
        TestCase{"""
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
""", 2},
        TestCase{"""
.##..
.##.#
.....
#.##.
..##.
""", 2},
        TestCase{"""
#.#.#
.....
#.#.#
.....
#.#.#
""", 5},
        TestCase{"""
#####
#####
#####
#####
#####
""", 30},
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
#...#
.....
.....
.....
#...#
""", 1},
        TestCase{"""
.#...
....#
.....
#....
...#.
""", 1},
        TestCase{"""
..#..
.....
#...#
.....
..#..
""", 1},
        TestCase{"""
....#..
.......
#......
.......
......#
.......
..#....
""", 1},
        TestCase{"""
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
""", 6},
        TestCase{"""
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
""", 6},
        TestCase{"""
#.###
.##.#
##.##
.#.#.
.##.#
""", 5},
        TestCase{"""
#######
#######
#######
#######
#######
#######
#######
""", 196},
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
