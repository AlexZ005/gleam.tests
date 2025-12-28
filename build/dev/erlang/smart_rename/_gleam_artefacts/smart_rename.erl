-module(smart_rename).
-compile([no_auto_import, nowarn_unused_vars, nowarn_unused_function, nowarn_nomatch, inline]).
-define(FILEPATH, "src/smart_rename.gleam").
-export([main/0]).

-file("src/smart_rename.gleam", 20).
-spec run_animation(integer()) -> any().
run_animation(Frame) ->
    Header = [{clear, all},
        {move_to, 10, 2},
        {set_foreground_color, magenta},
        {print, <<"--- GLEAM REAL-TIME MONITOR ---"/utf8>>}],
    Drops = begin
        _pipe = gleam@list:map(
            gleam@list:range(1, 15),
            fun(I) ->
                X = I * 5,
                Y = ((Frame + I) rem 20) + 4,
                [{move_to, X, Y},
                    {set_foreground_color, green},
                    {print, erlang:integer_to_binary(gleam@int:random(2))}]
            end
        ),
        lists:append(_pipe)
    end,
    etch@stdout:execute(lists:append(Header, Drops)),
    gleam_erlang_ffi:sleep(100),
    case Frame < 100 of
        true ->
            run_animation(Frame + 1);

        false ->
            run_animation(0)
    end.

-file("src/smart_rename.gleam", 9).
-spec main() -> any().
main() ->
    etch@stdout:execute(
        [enter_raw, enter_alternate_screen, hide_cursor, {clear, all}]
    ),
    run_animation(0).
