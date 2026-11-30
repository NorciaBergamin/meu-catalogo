-- Execute este SQL no Supabase (SQL Editor) para habilitar os campos
-- usados pelo gerenciador de produtos.
--
-- O campo "fornecedor" é novo. As colunas de fotos já são usadas pelo
-- catálogo; o "if not exists" mantém o script seguro para rodar mais de uma vez.

alter table public.produtos add column if not exists fornecedor text;

alter table public.produtos add column if not exists imagem_url text;
alter table public.produtos add column if not exists imagem_url_2 text;
alter table public.produtos add column if not exists imagem_url_3 text;
alter table public.produtos add column if not exists imagem_url_4 text;
alter table public.produtos add column if not exists imagem_url_5 text;

-- Atualiza o cache de schema do PostgREST para o novo campo aparecer na API.
notify pgrst, 'reload schema';
