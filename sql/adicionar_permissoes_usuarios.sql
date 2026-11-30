-- Execute este SQL no Supabase (SQL Editor) para habilitar o controle de
-- permissões por usuário no painel administrativo.
--
-- A coluna guarda um JSON em texto com as abas liberadas, por exemplo:
--   ["produto"]                          -> somente cadastro de produtos
--   ["clientes","pedidos","relatorio"]   -> vendedor padrão
--
-- Usuários sem valor (NULL) continuam com as permissões padrão do vendedor.

alter table public.pessoas add column if not exists permissoes text;

-- Libera para o Bergamin SOMENTE a aba de Produtos.
update public.pessoas
set permissoes = '["produto"]'
where tipo = 'vendedor'
  and nome ilike '%bergamin%';

-- Atualiza o cache de schema do PostgREST para a nova coluna aparecer na API.
notify pgrst, 'reload schema';
