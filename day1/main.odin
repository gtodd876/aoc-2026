package day1

import "core:os"
import "core:strings"
import "core:strconv"
import fmt "core:fmt"
import "core:slice"

main :: proc() {
	result : int = 1
    ids := make(map[int]int)
    defer(delete(ids))
    top_three : [3]int = {0, 0, 0}

	bytes, err := os.read_entire_file("input.txt", context.allocator)
	assert(err == nil, "could not read file")
	defer delete(bytes, context.allocator)

	str_data := string(bytes)
	for line in strings.split_lines_iterator(&str_data) {
		number, ok := strconv.parse_int(line)
		if number in ids  {
			ids[number] += 1
		} else {
			ids[number] = 1
		}
	}
	Frequency :: struct {
		number: int,
        count: int
	}

	number_counts : [dynamic]Frequency

	for number, count in ids {
		append(&number_counts, {number, count})
	}

	slice.sort_by(number_counts[:], proc(a: Frequency, b: Frequency) -> bool { return a.count < b.count}) // part 1 a.count > b.count
	fmt.printfln("number: %d, count: %d", number_counts[0].number, number_counts[0].count)
	fmt.printfln("number: %d, count: %d", number_counts[1].number, number_counts[1].count)
	fmt.printfln("number: %d, count: %d", number_counts[2].number, number_counts[2].count)
	fmt.printfln("Result is %v", number_counts[0].number * number_counts[1].number * number_counts[2].number)
}