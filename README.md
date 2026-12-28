# Mercadinho da Vila — Sistema de Gestão & PDV

Este pacote parte do HTML original enviado e organiza o aplicativo para publicação no GitHub Pages.

## O que já está incluído
- `index.html`: sistema original de painel, PDV, estoque, caixa e backup local.
- `manifest.webmanifest`: identificação do aplicativo instalável.
- `service-worker.js`: cache básico para abertura posterior do app.
- `icons/`: ícones do aplicativo.
- `supabase-schema.sql`: estrutura inicial do banco na nuvem com acesso por usuário.
- `supabase-config.example.js`: modelo de configuração para a próxima etapa.

## Importante sobre os dados
Neste primeiro pacote, o sistema ainda salva os dados no armazenamento local do navegador, como no HTML original. O Supabase ainda NÃO está conectado. A conexão, login e sincronização serão configurados depois que o projeto Supabase for criado. Não use este pacote como único registro de vendas reais até concluirmos essa etapa e testarmos restauração e backups.

## Publicar no GitHub
1. Envie todos os arquivos e pastas deste pacote para a raiz do repositório `mercadinho-da-vila`.
2. No GitHub, abra Settings → Pages.
3. Em Build and deployment, escolha Deploy from a branch.
4. Selecione a branch `main` e a pasta `/ (root)`, depois Save.
5. Aguarde a publicação. O endereço aparecerá na própria tela do GitHub Pages.

## Próxima etapa
Criar o projeto Supabase, executar `supabase-schema.sql`, configurar a chave pública e implementar login + sincronização dos dados com políticas RLS.


## Conexão com a nuvem (Supabase)
- O aplicativo usa a URL do projeto e a chave pública (publishable) do Supabase no navegador. Nunca use a chave `secret` no frontend.
- Ao abrir, use “Entrar / Criar conta” para criar uma conta com e-mail e senha ou entrar.
- Se o Supabase exigir confirmação, confirme o e-mail recebido antes de entrar.
- Na primeira conexão, o aplicativo envia uma cópia dos dados locais para a conta. Se já houver dados na nuvem, ele pergunta qual versão usar.
- As alterações são salvas localmente e enviadas à nuvem quando há uma sessão autenticada. Faça testes antes de usar em vendas reais e mantenha backups.
- O endereço de redirecionamento de autenticação deve incluir o endereço publicado do GitHub Pages nas configurações de URL do Supabase, se a confirmação de e-mail estiver ativada.
