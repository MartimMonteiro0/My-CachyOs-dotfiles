# Neovim Config (CachyOS + Niri + Noctalia)

Configuração minimalista e rápida (~20ms de arranque) para **Neovim 0.12+**, com integração dinâmica de cores e transparência via `matugen.lua` (Noctalia / CachyOS).

> **Tecla `<leader>`:** `Espaço`  
> Sempre que carregares em `Espaço` e esperares meio segundo, o **which-key** mostra-te o menu interativo com os atalhos disponíveis.

---

## Estrutura de Ficheiros

```text
~/.config/nvim/
├── init.lua                      # Ponto de entrada
├── README.md                     # Este guia de referência
└── lua/
    ├── matugen.lua               # Tema dinâmico (gerido pelo Noctalia / CachyOS)
    ├── config/
    │   ├── options.lua           # Opções base (números relativos, signcolumn fixa, clipboard, scroll, undo persistente)
    │   ├── tiling.lua            # Motor de tiling (smart split, zoom, swap, resize direcional, auto-equalize)
    │   ├── keybinds.lua          # Leader, atalhos de tiling/splits e navegação de janelas
    │   ├── terminal.lua          # Terminal em tiling, navegação em modo terminal e LazyGit
    │   └── lazy.lua              # Bootstrap do gestor de plugins (lazy.nvim)
    └── plugins/
        ├── colors.lua            # base16-nvim + matugen + transparência + lualine
        ├── treesitter.lua        # Highlighting moderno (API nativa Neovim 0.12)
        ├── telescope.lua         # Pesquisa fuzzy rápida (com fzf-native + smart split)
        ├── harpoon.lua           # Marcação e salto rápido entre ficheiros principais
        ├── lsp.lua               # Mason + mason-lspconfig + nvim-lspconfig + lazydev
        ├── format.lua            # conform.nvim (format-on-save: rustfmt, clang-format, prettier, stylua, ruff...)
        ├── completion.lua        # blink.cmp + friendly-snippets (autocomplete + assinaturas)
        └── editor.lua            # nvim-tree, neoscroll, oil, gitsigns, diffview, fugitive, undotree, autopairs, mini.ai, mini.surround, render-markdown, highlight-colors, which-key
```

---

## Guia de Atalhos

### 1. Ficheiros & Exploradores
| Atalho | Ação |
|---|---|
| `Espaço + e` | Abrir/fechar barra lateral de ficheiros (`nvim-tree`) |
| `s` *(no nvim-tree)* | Abrir ficheiro numa **grelha equilibrada** (divide sempre a maior janela livre) |
| `Enter` *(no nvim-tree)* | Abrir ficheiro na janela atual |
| `a` / `r` / `d` *(no nvim-tree)* | Criar / renomear / apagar ficheiro ou pasta |
| `-` | Abrir `oil.nvim` (edita pastas como texto normal; `:w` aplica) |
| `Espaço + c + d` | Abrir explorador clássico (`netrw`) |

### 2. Janelas (Tiling / Splits) & Terminal
| Atalho | Ação |
|---|---|
| `Espaço + s + s` | **Smart split** automático (vertical se largo, horizontal se alto) |
| `Espaço + s + v` | Split vertical (ao lado) |
| `Espaço + s + h` | Split horizontal (em baixo) |
| `Espaço + s + z` | **Zoom / Monocle** (maximiza a janela atual ou restaura a grelha) |
| `Espaço + s + =` | Equalizar janelas (mantém largura fixa do `nvim-tree`; também corre automaticamente ao redimensionar o terminal) |
| `Espaço + s + r` | Rodar janelas |
| `Espaço + s + q` | Fechar janela atual (se for terminal, termina o processo e apaga o buffer) |
| `Espaço + s + H / J / K / L` | **Swap** — trocar a janela atual com a janela vizinha |
| `Ctrl + h / j / k / l` | Saltar entre janelas, `nvim-tree`, terminal e LazyGit |
| `Ctrl + Setas` | Redimensionamento direcional previsível (não inverte nas bordas) |
| `Espaço + t` ou `Ctrl + \` | Abrir terminal numa janela equilibrada (em modo terminal, `Ctrl + \` fecha sem deixar shells órfãs) |
| `Esc Esc` *(no terminal)* | Sair do modo escrita do terminal (para fazer scroll/copiar) |
| `exit` ou `Ctrl + d` *(no terminal)* | Fecha automaticamente a janela do terminal (mesmo após comandos com erro) |

### 3. Pesquisa (`Telescope`)
| Atalho | Ação |
|---|---|
| `Espaço + f + f` | Procurar ficheiros pelo nome |
| `Espaço + f + g` | Procurar texto em todo o projeto (`live_grep`) |
| `Espaço + f + w` | Procurar a palavra sob o cursor |
| `Espaço + f + b` | Listar buffers abertos |
| `Espaço + f + d` | Listar diagnósticos (erros e avisos) do projeto |
| `Espaço + f + h` | Ajuda do Neovim |
| `Ctrl + s` *(no Telescope)* | Abrir resultado diretamente em **Smart Split** (grelha equilibrada) |

### 4. Harpoon (ficheiros marcados)
| Atalho | Ação |
|---|---|
| `Espaço + a` | Adicionar ficheiro atual à lista do Harpoon |
| `Ctrl + e` | Abrir/fechar menu do Harpoon (edita e grava com `:w`) |
| `Espaço + 1` .. `Espaço + 4` | Saltar diretamente para o ficheiro 1, 2, 3 ou 4 |
| `Ctrl + p` / `Ctrl + n` | Ficheiro anterior / próximo no Harpoon |
| `Espaço + f + l` | Abrir lista do Harpoon no Telescope |

### 5. LSP (IDE), Formatação (`conform.nvim`) & Autocomplete (`blink.cmp`)
| Atalho | Ação |
|---|---|
| `K` | Ver documentação |
| `gd` | Ir para definição (`Ctrl + o` volta atrás) |
| `gD` | Ir para declaração |
| `gi` / `go` | Ir para implementação / definição de tipo |
| `gr` | Ver todas as referências |
| `gs` | Ajuda de assinatura da função |
| `gl` | Mostrar detalhe do erro na linha atual |
| `F2` ou `Espaço + r + n` | Renomear símbolo em todo o projeto |
| `Espaço + c + a` | Code Actions (Quick Fix / imports automáticos) |
| `Espaço + f + m` | Formatar ficheiro ou seleção (`conform.nvim` com fallback LSP; também formata automaticamente ao gravar com `:w`) |
| `Tab` / `Shift + Tab` *(Insert)* | Navegar sugestões de autocomplete |
| `Enter` *(Insert)* | Confirmar sugestão |
| `Ctrl + Espaço` *(Insert)* | Forçar abertura do menu de autocomplete |

### 6. Git & Undo
| Atalho | Ação |
|---|---|
| `Espaço + g + d` | Abrir/fechar **Diffview** (lista de ficheiros alterados à direita + diff lado a lado editável) |
| `Espaço + g + h` | Histórico de commits do ficheiro atual (`DiffviewFileHistory`) |
| `s` / `X` *(no painel Diffview)* | Stage/unstage / descartar alterações do ficheiro |
| `Espaço + g + p` | Pré-visualizar diff local da linha atual (`gitsigns`) |
| `Espaço + g + r` | Reverter alteração local da linha atual |
| `Espaço + g + b` | Ver `git blame` da linha atual |
| `]c` / `[c` | Saltar para próxima / anterior alteração Git no ficheiro |
| `Espaço + g + s` | Abrir `vim-fugitive` (`dv` abre diff lado a lado, `s` stage, `cc` commit) |
| `Espaço + g + g` | Abrir/fechar **LazyGit** à direita |
| `Espaço + u` | Abrir **Undotree** (histórico visual de undo persistente) |

### 7. Edição Inteligente (`mini.ai` & `mini.surround`)
| Atalho | Ação |
|---|---|
| `cia` / `daa` | Alterar / apagar argumento de função (`mini.ai`) |
| `cin(` / `cil"` | Editar dentro dos **próximos** `(...)` / **últimas** `"..."` (`mini.ai`) |
| `saiw"` | Envolver a palavra sob o cursor em aspas (`mini.surround`) |
| `sd"` | Remover aspas à volta (`mini.surround`) |
| `sr"'` | Trocar aspas duplas por simples (`mini.surround`) |

---

## Movimentos & Edição Base (Modo Normal — `Esc`)

| Ação | Atalho Neovim |
|---|---|
| Undo / Redo | `u` / `Ctrl + r` |
| Copiar linha / seleção | `yy` / selecionar com `v` e `y` (sincronizado com clipboard do sistema) |
| Cortar linha / seleção | `dd` / selecionar com `v` e `d` |
| Colar depois / antes | `p` / `P` |
| Selecionar (letra / linha / bloco) | `v` / `V` / `Ctrl + v` |
| Selecionar tudo | `ggVG` |
| Subir / descer meia página (suave) | `Ctrl + u` / `Ctrl + d` (`neoscroll.nvim`) |
| Centrar ecrã na linha atual | `zz` |
| Voltar / avançar na posição do cursor | `Ctrl + o` / `Ctrl + i` (ou `''` para última linha) |
| Topo / fim do ficheiro | `gg` / `G` |
| Gravar / sair | `:w` / `:q` / `:wq` |

---

## Manutenção Rápida

- **Atualizar ou limpar plugins:** `:Lazy` → `U` (update), `X` (clean).
- **Instalar/remover servidores LSP e formatadores (`prettier`, `stylua`, `ruff`, `shfmt`):** `:Mason` → `i` (install), `X` (remove).
- **Ver formatadores ativos no ficheiro atual:** `:ConformInfo`.
- **Instalar parsers extra de Treesitter:** `:TSInstall <linguagem>` (requer `sudo pacman -S tree-sitter-cli`).
- **Treinar Vim motions:** corre `:Tutor` dentro do Neovim.
