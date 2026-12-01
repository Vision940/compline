MIRROR_BASH := $(shell echo ~/mirror-bash)
translate:
	zig translate-c \
		-DHAVE_CONFIG_H \
		-I$(MIRROR_BASH) \
		-I$(MIRROR_BASH)/include \
		-I$(MIRROR_BASH)/builtins \
		-I$(MIRROR_BASH)/lib \
		-I$(MIRROR_BASH)/lib/readline \
		-I$(MIRROR_BASH)/lib/sh \
		-I$(MIRROR_BASH)/examples/loadables \
		compline.c > converted.zig
