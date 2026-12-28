.PHONY: bumbailiff checks clean credo deploy deps-audit dialyzer setup sobelow test unit-test update-deps
all: compile checks test docs bumbailiff
setup:
	mix deps.get
	mix ecto.setup
clean:
	MIX_ENV=test mix clean
	rm -rf priv/static/assets/*
deep-clean:
	rm -rf _build deps priv/static/assets
checks: format credo sobelow deps-audit dialyzer
format:
	mix format --check-formatted
credo:
	mix credo
sobelow:
	mix sobelow --config
deps-audit:
	mix hex.audit
bumbailiff:
	./bumbailiff
compile:
	mix compile --warnings-as-errors
dialyzer:
	mix dialyzer --format dialyxir
test:
	MIX_ENV=test mix compile --warnings-as-errors
	mix coveralls.html --warnings-as-errors
docs:
	mix docs
outdated:
	mix hex.outdated
update-deps:
	mix deps.update --all
release-local:
	mix assets.deploy
	mix release
release:
	rm -rf _build/prod/ytd*.tar.gz
	MIX_ENV=prod mix do compile + esbuild default --minify + assets.deploy + phx.digest + release
