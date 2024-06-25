
all: $(patsubst %.ts,%.yaml,$(wildcard recipes/*.ts))
recipes/%.yaml: recipes/%.ts
	deno run $< > $@
