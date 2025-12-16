.PHONY: compile_nif clean

ERL_INCLUDE := $(shell erl -eval 'io:format("~s", [code:root_dir()])' -noshell -s init stop)/usr/include
EXT := $(shell case "$$(uname -s)" in Darwin) echo "dylib" ;; *) echo "so" ;; esac)

compile_nif:
	@mkdir -p priv
	@case "$$(uname -s)" in \
		Darwin) \
			gcc -dynamiclib -undefined dynamic_lookup -o priv/wait_nif.dylib c_src/wait_nif.c -I$(ERL_INCLUDE) && \
			ln -sf wait_nif.dylib priv/wait_nif.so ;; \
		*) \
			gcc -shared -fPIC -o priv/wait_nif.so c_src/wait_nif.c -I$(ERL_INCLUDE) ;; \
	esac
	@echo "Compiled NIF successfully"

clean:
	rm -f priv/wait_nif.so priv/wait_nif.dylib priv/wait_nif.dll
