.PHONY: build

target ?= main.odin
out := $(subst ., , $(target))

build:
	@odin build $(target) -file -out:bin/$(word 1, $(out))
