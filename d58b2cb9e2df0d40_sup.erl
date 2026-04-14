-module(d58b2cb9e2df0d40_sup).

-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

-define(SERVER, ?MODULE).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%%====================================================================
%% Supervisor callbacks
%%====================================================================

init(_Args) ->
    SupFlags = #{
        strategy => one_for_one,
        intensity => 5,
        period => 10
    },

    %% Example child specification - customize as needed
    ChildSpecs = [
        %% Example worker:
        %% #{
        %%     id => worker_name,
        %%     start => {worker_module, start_link, []},
        %%     restart => permanent,
        %%     shutdown => 5000,
        %%     type => worker,
        %%     modules => [worker_module]
        %% },
        
        %% Example supervisor:
        %% #{
        %%     id => child_supervisor,
        %%     start => {child_supervisor, start_link, []},
        %%     restart => permanent,
        %%     shutdown => infinity,
        %%     type => supervisor,
        %%     modules => [child_supervisor]
        %% }
    ],

    {ok, {SupFlags, ChildSpecs}}.

%%====================================================================
%% Internal functions
%%====================================================================
