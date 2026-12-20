# Disputa do casal: como colocar no ar

Você vai precisar de duas contas gratuitas: **Supabase**, que guarda os dados, e **GitHub**, que publica o site. Leva uns 15 minutos.

Arquivos:
- `index.html`: o app
- `supabase.sql`: cria as tabelas e as regras de segurança

---

## Parte 1: Supabase (o banco de dados)

1. Entre em **supabase.com** e crie uma conta.
2. Clique em **New project**.
   - Nome: `disputa-casal`
   - Database password: crie uma senha e guarde. O app não usa essa senha.
   - Region: **South America (São Paulo)**
   - Clique em **Create new project** e espere uns 2 minutos.
3. No menu da esquerda, abra **SQL Editor** e clique em **New query**.
4. Abra o arquivo `supabase.sql`, copie tudo, cole no editor e clique em **Run**. Deve aparecer "Success".
5. Pegue os dois dados de conexão:
   - Clique em **Connect**, no topo do projeto, ou vá em **Project Settings → API**.
   - Copie a **Project URL**, que tem o formato `https://xxxxx.supabase.co`.
   - Copie a chave **anon public**, um texto longo que começa com `eyJ...`. Se aparecer como **publishable key**, que começa com `sb_publishable_`, serve também.
   - A chave anon/publishable pode ficar no site, porque a segurança está nas regras do SQL.
   - **Nunca** use a chave `service_role` ou `secret`.
6. Para facilitar o login, vá em **Authentication → Sign In / Providers → Email** e **desligue "Confirm email"**. Sem isso, cada conta precisa confirmar pelo email, e o envio grátis do Supabase é limitado a poucos emails por hora.

## Parte 2: colocar seus dados no app

Abra o `index.html` num editor de texto (Bloco de Notas serve) e procure estas linhas no começo do código:

```
const SUPABASE_URL = "COLE_AQUI_A_PROJECT_URL";
const SUPABASE_KEY = "COLE_AQUI_A_CHAVE_ANON_PUBLIC";
```

Troque o texto entre aspas pelos dois dados do passo 5 e salve. Mantenha as aspas.

## Parte 3: GitHub Pages (o link)

1. Entre em **github.com** e crie uma conta.
2. Clique em **+** e depois em **New repository**.
   - Nome: `disputa-casal`
   - Marque **Public**.
   - Clique em **Create repository**.
3. Na página do repositório, clique em **uploading an existing file**, arraste o `index.html` já editado e clique em **Commit changes**.
4. Vá em **Settings → Pages**.
   - Em "Branch", escolha **main** e **/ (root)**.
   - Clique em **Save**.
5. Espere 1 a 2 minutos e atualize a página. Vai aparecer o link:
   **`https://SEU-USUARIO.github.io/disputa-casal/`**

Esse é o link que vocês dois vão usar.

6. Volte ao Supabase, vá em **Authentication → URL Configuration** e cole esse link em **Site URL**. Clique em **Save**.

## Parte 4: começar a disputa

1. Cada um abre o link no próprio celular e toca em **Criar conta**, com email e senha.
2. Na tela **Números**, cada um toca em **"Sou …"** para escolher o seu lugar.
3. Em **Ajustes**, cada um coloca o próprio nome. Um dos dois define a data do prazo final.
4. Em **Mês**, escrevam o prêmio do mês.
5. Para usar como app no celular:
   - **iPhone:** abra o link no Safari, toque em Compartilhar e depois em "Adicionar à Tela de Início".
   - **Android:** abra o link no Chrome, toque no menu ⋮ e depois em "Adicionar à tela inicial".

## Parte 5: fechar a disputa para estranhos (importante)

Depois que **os dois** criarem a conta, vá no Supabase em **Authentication → Sign In / Providers** e **desligue "Allow new users to sign up"**. Assim ninguém mais consegue criar conta, nem quem tiver o link.

---

## Bom saber

- **Segurança:** cada conta só consegue salvar os próprios números. Essa regra fica no banco de dados, então vale mesmo que alguém mexa no app.
- **Projeto pausado:** o plano grátis do Supabase pausa projetos sem uso por cerca de 7 dias. Se o app parar de carregar, entre no Supabase e clique em **Restore project**. Os dados não se perdem.
- **Lugar escolhido errado:** no Supabase, abra **Table Editor → jogadores** e apague a linha da pessoa. Ela pode escolher de novo, mas os números dela também são apagados.
- **Mudar o app depois:** edite o `index.html` e envie de novo no GitHub, em **Add file → Upload files**.
