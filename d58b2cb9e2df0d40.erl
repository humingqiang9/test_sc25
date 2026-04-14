-module(d58b2cb9e2df0d40).

-behaviour(application).

-export([start/2, stop/1]).
-export([start_link/0]).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%====================================================================
%% application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    case d58b2cb9e2df0d40_sup:start_link() of
        {ok, Pid} ->
            {ok, Pid};
        Error ->
            Error
    end.

stop(_State) ->
    ok.

%%====================================================================
%% Internal functions
%%====================================================================
