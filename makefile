.PHONY: all client light-client
all: client light-client

client:
	make -C client all
light-client:
	make -C light-client all
