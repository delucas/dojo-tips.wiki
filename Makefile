.PHONY: serve

# Gollum muestra solo lo commiteado.
serve:
	docker run --rm -p 4567:4567 -v "$(CURDIR)":/wiki gollumwiki/gollum:master

# Publica los cambios que ya estén commiteados.
publish!:
	git push origin master