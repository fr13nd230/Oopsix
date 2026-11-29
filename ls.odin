package main

import "core:fmt"
import "core:os"
import "core:path/filepath"
import "core:strings"
import "core:text/regex"

main :: proc() {
	path := "."
	hidden := `^\.[^.].*$`

	re, err := regex.create(hidden)
	if err != nil {
		fmt.printfln("Program failed at regex pattern creation")
		return
	}
	defer regex.destroy(re)

	if len(os.args) > 1 {
		path = os.args[1]
	}

	// simple implementation for now, open path walk it
	w := os.walker_create(path)
	defer os.walker_destroy(&w)

	for info in os.walker_walk(&w) {
		if p, err := os.walker_error(&w); err != nil {
			fmt.printfln("error: %v while accessing: %v", err, p)
			continue
		}

		// TODO: ingore this if -a flag is set, hidden files/folders ignored by default in ls
		cap, ok := regex.match(re, info.name)
		if ok {
			defer regex.destroy_capture(cap)
			os.walker_skip_dir(&w)
			continue
		}


		fmt.printfln("%v", info.name)
		// TODO: print different fils/folders in different colors
	}

	return
}
