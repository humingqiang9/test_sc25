%% OTP Application Supervisor Tree
%% This module represents a complete OTP application supervision tree
-module(otp_supervisor_tree_12345).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Helper macro for declaring children
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================
init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker processes - in a real application these would be actual modules
        % ?CHILD(example_worker, worker),
        % ?CHILD(another_example_worker, worker)
    ],
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.

%% An OTP application supervision tree typically includes:
%% 1. An application module (behaviour application) - controls start/stop of the app
%% 2. A supervisor module (behaviour supervisor) - manages child processes
%% 3. Worker modules (gen_server, gen_fsm, gen_event, etc.) - does the actual work
%%
%% The supervisor uses a strategy to manage child processes:
%% - one_for_one: if a child dies, only that child is restarted
%% - one_for_all: if a child dies, all children are terminated and restarted
%% - rest_for_one: if a child dies, the failed child and all children started after it are restarted
%% - simple_one_for_one: a simplified one_for_one for managing dynamic numbers of identical workers