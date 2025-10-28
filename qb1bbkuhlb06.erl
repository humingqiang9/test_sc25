%% Randomly named file containing the OTP application supervision tree
%% This file contains the complete structure of a basic OTP application with supervisor and worker

-module(qb1bbkuhlb06).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% Application callback functions
start(_StartType, _StartArgs) ->
    start_link().

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor callbacks
init([]) ->
    % Define child specifications
    ChildSpecs = [
        ?CHILD(example_worker, worker)
    ],
    % Set supervision strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.