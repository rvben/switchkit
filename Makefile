.PHONY: build release test lint fmt check clean update-deps release-patch release-minor release-major

build:
	cargo build

release:
	cargo build --release

test:
	cargo nextest run

lint:
	cargo fmt -- --check
	cargo clippy --all-targets -- -D warnings

fmt:
	cargo fmt

check: lint test

clean:
	cargo clean

update-deps:
	upd --apply --max-bump minor --lang rust,actions

release-patch:
	vership bump patch

release-minor:
	vership bump minor

release-major:
	vership bump major

.PHONY: prepare-dependency-ci
prepare-dependency-ci:
	cargo install --locked --version 0.9.143 cargo-nextest
