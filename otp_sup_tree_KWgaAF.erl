%% OTP Application with Supervisor Tree
%% This file demonstrates a complete OTP application structure with:
%% 1. Application behavior
%% 2. Supervisor behavior 
%% 3. Gen_server worker process

-module(otp_sup_tree_KWgaAF).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API for supervisor
-export([start_worker/0, ping_worker/0]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    otp_sup:start_link().

stop(_State) ->
    ok.

%% API functions
start_worker() ->
    supervisor:start_child(otp_sup, worker_child_spec()).

ping_worker() ->
    case whereis(otp_worker) of
        undefined -> {error, not_found};
        Pid -> gen_server:call(Pid, ping)
    end.

%% Internal functions
worker_child_spec() ->
    #{id => otp_worker,
      start => {otp_worker, start_link, []},
      restart => permanent,
      shutdown => 5000,
      type => worker,
      modules => [otp_worker]}.


%% Supervisor module
-module(otp_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [
        #{id => otp_worker,
          start => {otp_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_worker]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.


%% Worker module (gen_server)
-module(otp_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, ping/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

-record(state, {}).

start_link() ->
    gen_server:start_link({local, ?SERVER}, ?MODULE, [], []).

ping() ->
    gen_server:call(?SERVER, ping).

init([]) ->
    {ok, #state{}}.

handle_call(ping, _From, State) ->
    {reply, pong, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.