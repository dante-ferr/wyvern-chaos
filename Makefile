.PHONY: previews help

help:
	@echo "make previews  - regenerate docs/ images from the sprite PNGs (needs uv)"

previews:
	uv run --with pillow tools/make_previews.py
