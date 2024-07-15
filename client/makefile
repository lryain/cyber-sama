.PHONY: assets clean all
all: assets
assets: menu/book/book_1.webp

clean:
	rm -f menu/book/book_*.webp

menu/book/book_1.webp:
	@echo Downloading recipe book...
	@mkdir -p menu/book
	@curl -L https://s.metamuffin.org/static/hurrycurry/book.webp.tar.zst | tar -xC menu/book
