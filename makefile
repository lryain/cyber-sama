.PHONY: client-assets clean
client-assets: client/menu/book/book_1.svg

clean:
	rm client/menu/book/book_*.svg

client/menu/book/book_1.svg:
	@echo Downloading recipe book...
	@mkdir -p client/menu/book
	@curl -L https://s.metamuffin.org/static/undercooked/book.svg.tar.zst | tar -xC client/menu/book
