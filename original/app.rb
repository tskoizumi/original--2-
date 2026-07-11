require 'bundler/setup'
require 'logger'
Bundler.require
require 'sinatra/reloader' if development?
require './models'

get '/' do
    erb :index
end

get '/new_item' do
    erb :new_item
end

get '/login' do
    erb :login
end

get '/register' do
    erb :register
end

get '/item/:id' do
    @item_id = params[:id]
    erb:item
end