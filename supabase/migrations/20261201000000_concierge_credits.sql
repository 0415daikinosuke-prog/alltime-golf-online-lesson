-- コンシェルジュサポートの用件に「回数の追加」を加える（動画の添削・ミーティングの回数を追加したいとき）
-- Supabase の SQL Editor でこのファイルの中身を実行してください（何度実行しても大丈夫です）。
alter table public.concierge_messages drop constraint if exists concierge_messages_category_check;
alter table public.concierge_messages add constraint concierge_messages_category_check
  check (category in ('meeting', 'payment', 'app', 'credits', 'other', 'quick'));
