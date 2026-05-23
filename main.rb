# frozen_string_literal: true

require 'sinatra'
require 'sinatra/reloader'
require 'pg'
require 'cgi'

set :method_override, true

helpers do
  def h(text)
    CGI.escapeHTML(text.to_s)
  end

  def ensure_title_presence(title)
    return unless title.nil? || title.strip.empty?

    status 400
    @message = 'タイトルは必須です。'
    halt erb(:error)
  end
end

def connection
  PG.connect(dbname: 'sinatra_pg_sample', port: 5433)
end

before do
  @conn = connection
end

def load_memos(conn)
  conn.exec('SELECT * FROM memos ORDER BY id').to_a
end

def find_memo(conn, id)
  conn.exec("SELECT * FROM memos WHERE id = #{id}").first
end

def save_memo(conn, memo)
  conn.exec(
    "INSERT INTO memos (title, content)
     VALUES ('#{memo['title']}', '#{memo['content']}')"
  )
end

def update_memo(conn, id, memo)
  conn.exec(
    "UPDATE memos
     SET title = '#{memo['title']}',
         content = '#{memo['content']}'
     WHERE id = #{id}"
  )
end

def delete_memo(conn, id)
  conn.exec("DELETE FROM memos WHERE id = #{id}")
end

after do
  @conn&.close
end

get '/memos' do
  @memos = load_memos(@conn)
  erb :top
end

get '/memos/new' do
  erb :memo_new
end

post '/memos' do
  save_memo(@conn, params)
  ensure_title_presence(params['title'])
  redirect '/memos'
end

get '/memos/:id' do
  @memo = find_memo(@conn, params[:id])
  erb :memos
end

delete '/memos/:id' do
  delete_memo(@conn, params[:id])
  redirect '/memos'
end

get '/memos/:id/edit' do
  @memo = find_memo(@conn, params[:id])
  erb :memo_edit
end

patch '/memos/:id' do
  update_memo(@conn, params[:id], params)
  ensure_title_presence(params['title'])
  redirect "/memos/#{params[:id]}"
end
