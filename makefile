.PHONY: client-assets clean
client-assets: client/menu/book/book_1.webp

clean:
	rm client/menu/book/book_*.webp

client/menu/book/book_1.webp:
	@echo Downloading recipe book...
	@mkdir -p client/menu/book
	@curl -L https://s.metamuffin.org/static/hurrycurry/book.webp.tar.zst | tar -xC client/menu/book
