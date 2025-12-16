#include <erl_nif.h>
#include <unistd.h>
#include <stdio.h>

static ERL_NIF_TERM wait_10_seconds(ErlNifEnv* env, int argc, const ERL_NIF_TERM argv[])
{
    printf("Before sleeping...\n");

    // Sleep for 10 seconds
    sleep(10);

    printf("After sleeping...\n");

    // Return :ok atom
    return enif_make_atom(env, "ok");
}

static ErlNifFunc nif_funcs[] = {
    {"wait_10_seconds", 0, wait_10_seconds, ERL_NIF_DIRTY_JOB_IO_BOUND}
};

ERL_NIF_INIT(Elixir.DynamicSup.WaitNif, nif_funcs, NULL, NULL, NULL, NULL)
