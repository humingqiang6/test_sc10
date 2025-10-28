%% OTP Application Supervisor Tree
%% This file demonstrates a complete OTP application structure with:
%% 1. Application behavior module
%% 2. Supervisor behavior module
%% 3. Worker gen_server module

-module(otp_supervisor_tree_12345).
-export([start_app/0, stop_app/0, get_supervisor/0]).

%% API to start the application
start_app() ->
    application:start(simple_app).

%% API to stop the application
stop_app() ->
    application:stop(simple_app).

%% API to get the supervisor process
get_supervisor() ->
    whereis(simple_sup).

%%====================================================================
%% Application behavior module
%%====================================================================

-module(simple_app).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    simple_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Supervisor behavior module
%%====================================================================

-module(simple_sup).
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

    ChildSpecs = [#{id => simple_worker,
                    start => {simple_worker, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [simple_worker]}],
    
    {ok, {SupFlags, ChildSpecs}}.

%%====================================================================
%% Worker gen_server module
%%====================================================================

-module(simple_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.