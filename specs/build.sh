#! bin/bash

rm specs/specs_book.html
pandoc --webtex specs/*.md > specs/specs_book.html
