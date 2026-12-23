# THINGS · Compilado de Jogos da Turma

Nove jogos de festa para jogar numa TV ou num notebook: Palavra Proibida, Impostor, Quem Sou Eu?, Verdadeiro ou Falso, Mais ou Menos, Gabriel Quem Disse?, Gamefonso, Show do Kalebão e Escola.

- Fica tudo em **um arquivo só** (`index.html`). Abra no navegador e jogue, mesmo offline.
- Pelo **GitHub Pages**, o jogo fica online.
- O **Supabase** (opcional) guarda o ranking geral de todas as noites e o Hall da Fama do Kalebão.

© Criado e desenvolvido por Afonsinho · Não copie

---

## 1. Colocar online (GitHub Pages)

1. No repositório, abra **Settings → Pages**.
2. Em **Build and deployment → Source**, escolha **GitHub Actions**.
3. Cada `push` na branch `main` publica o site. O workflow fica em `.github/workflows/deploy.yml`.
4. O endereço aparece em **Actions → Publicar no GitHub Pages**. Normalmente é `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.

## 2. Ligar o banco online (Supabase, opcional)

1. Crie um projeto em supabase.com.
2. Abra o **SQL Editor**, cole o conteúdo de `supabase/schema.sql` e clique em **Run**. Isso cria duas tabelas:
   - `placares`: o ranking das noites.
   - `kalebao_hall`: o Hall da Fama do Kalebão.

   Ambas têm RLS ativado. O site só consegue **ler** e **inserir**, nunca editar nem apagar.
3. Em **Project Settings → API** (ou **Data API**), copie:
   - a **Project URL**
   - a chave **anon public**
4. No GitHub, abra **Settings → Secrets and variables → Actions → New repository secret** e crie dois secrets:
   - `SUPABASE_URL`, com a Project URL
   - `SUPABASE_ANON_KEY`, com a chave anon public
5. Em **Actions → Publicar no GitHub Pages → Run workflow**, rode o deploy de novo.

Pronto: o botão **● Online** no topo fica verde.

> 🔒 **Sobre as chaves**
> - Nunca coloque chaves no código. O `config.js` do repositório fica vazio de propósito, e o deploy gera o `config.js` do site a partir dos Secrets.
> - A chave **anon** é feita para ficar no navegador: quem protege os dados é o RLS.
> - **Nunca** use a chave `service_role`.
> - No ranking, use só **apelidos**. Nada de nome completo ou dados pessoais.

## 3. Adicionar piadas internas

Edite o `index.html`. Cada banco de conteúdo é uma lista comentada, como `PALAVRA_PROIBIDA`, `QUEM_SOU_EU`, `KALEBAO` e `ESCOLA`. Copie uma linha, cole no fim da lista e troque o texto.

## Atalhos

- `Esc`: menu
- `M`: mudo
- `P`: placar

Os valores do Gamefonso (patrimônio, bilheteria, orçamento, notas, custo de séries) são **estimativas públicas aproximadas**.
