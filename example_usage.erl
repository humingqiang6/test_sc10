-module(example_usage).
-export([start_example/0]).

start_example() ->
    %% 启动应用程序
    {ok, _} = application:ensure_all_started(my_app),
    io:format("Application started~n"),
    
    %% 这里可以与您的应用进行交互
    %% 例如，向工作进程发送消息等
    
    %% 停止应用程序
    application:stop(my_app),
    io:format("Application stopped~n").