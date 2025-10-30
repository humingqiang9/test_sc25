-module(gen_server_example).
-behaviour(gen_server).

%% API
-export([start_link/1, increment/1, decrement/1, reset/1, get_count/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {count = 0}).

%%%===================================================================
%%% API
%%%===================================================================

start_link(InitialCount) ->
    gen_server:start_link(?MODULE, InitialCount, []).

increment(Pid) ->
    gen_server:call(Pid, increment).

decrement(Pid) ->
    gen_server:call(Pid, decrement).

reset(Pid) ->
    gen_server:call(Pid, reset).

get_count(Pid) ->
    gen_server:call(Pid, get_count).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init(InitialCount) ->
    {ok, #state{count = InitialCount}}.

handle_call(increment, _From, State) ->
    NewCount = State#state.count + 1,
    {reply, NewCount, State#state{count = NewCount}};
handle_call(decrement, _From, State) ->
    NewCount = State#state.count - 1,
    {reply, NewCount, State#state{count = NewCount}};
handle_call(reset, _From, _State) ->
    {reply, ok, #state{count = 0}};
handle_call(get_count, _From, State) ->
    {reply, State#state.count, State};
handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.