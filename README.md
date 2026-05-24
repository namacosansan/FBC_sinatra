# メモアプリ

![Ruby](https://img.shields.io/badge/Ruby-3.2-red)
![Sinatra](https://img.shields.io/badge/Sinatra-4.1-black)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue)

## 概要

Ruby / Sinatra / PostgreSQL を使用して作成したシンプルなメモアプリです。

メモの作成・編集・削除ができます。

## 主な機能

- メモ一覧表示
- メモ詳細表示
- メモ作成
- メモ編集
- メモ削除
- PostgreSQL によるデータ保存
- SQL インジェクション対策

## 必要要件

- Ruby 3.2 以上
- Bundler
- Sinatra (~> 4.1)
- PostgreSQL
  - Port: `5433`
  
## 使用Gem

- Sinatra
- pg
- Pum

## セットアップ手順

### リポジトリをクローン

```bash
git clone -b my_sinatra_db https://github.com/namacosansan/FBC_sinatra.git
(ブランチ削除後：git clone https://github.com/namacosansan/FBC_sinatra.git）
cd FBC_sinatra
```
）
### Gem をインストール

```bash
bundle install
```

### PostgreSQL を起動

```bash
brew services start postgresql@XX
※XXはバージョン
```

### データベース作成

```bash
createdb -p 5433 sinatra_pg_sample
```

### PostgreSQL 接続設定

※このアプリでは PostgreSQL の `5433` ポートを使用しています。defaultは、main.rbを`5432`に書き換えてください

```ruby
PG.connect(
  dbname: 'sinatra_pg_sample',
  port: 5433
)
```

### テーブル作成

```sql
CREATE TABLE memos (
  id serial PRIMARY KEY,
  title text NOT NULL,
  content text
);
```

### アプリ起動

```bash
bundle exec ruby main.rb
```

### ブラウザでアクセス

```text
http://localhost:4567/memos
```
