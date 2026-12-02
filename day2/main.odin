package day2

import fmt "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Color :: enum {
	Red,
	Orange,
	Yellow,
	Green,
	Blue,
	Violet,
}

Waypoint :: struct {
	color:      Color,
}

main :: proc() {
	waypoints := [6]Waypoint {
		{color = .Red},
		{color = .Orange},
		{color = .Yellow},
		{color = .Green},
		{color = .Blue},
		{color = .Violet},
	}
	current_waypoint := waypoints[0]
	distance: u64 = 0
	bytes, err := os.read_entire_file("input.txt", context.allocator)
	assert(err == nil, "could not read file")
	defer delete(bytes, context.allocator)
	str_data := string(bytes)

	for character, index in str_data {

		// fmt.printfln("%v: %v", index, character)
	}


}
