.PHONY: validate

validate:
	docker run --rm -v "$(CURDIR):/work" -w /work python:3.13-alpine python -c "import json,pathlib; [json.loads(p.read_text()) for p in pathlib.Path('.').rglob('*.json')]; print('JSON documents valid')"
