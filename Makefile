all:push

push: FORCE
	git add . && git commit -m "update" && git push

FORCE:
