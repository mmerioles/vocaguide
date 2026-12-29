.PHONY: setup run test lint

setup:
	swift package resolve

run:
	./scripts/bundle.sh
	open build/Vocabuild.app

test:
	swift test --parallel

lint:
	swift format lint --strict --recursive Package.swift Sources Tests
