# 🃏 Duelo de Cartas

Jogo de batalha por turnos desenvolvido em **Haskell**, utilizando a biblioteca **Gloss** para a interface gráfica.

O jogador seleciona cinco cartas para enfrentar uma equipe controlada pelo computador. Cada personagem possui atributos e habilidades especiais próprios.

## 📋 Requisitos

Para executar o projeto, é necessário ter:

- Windows 10 ou 11 (64 bits).
- Git.
- GHC 9.10.3.
- Cabal 3.16.1.0.
- FreeGLUT 64 bits.
- Visual Studio Code (opcional, recomendado para desenvolvimento).

## 🛠️ 1. Instalação do ambiente Haskell

### Instalar o GHCup

O GHCup é o gerenciador utilizado para instalar e configurar as ferramentas do Haskell.

Acesse:

https://www.haskell.org/ghcup/

Baixe e execute o instalador para Windows.

Durante a instalação, configure o ambiente Haskell e permita a instalação das ferramentas necessárias.

### Instalar as versões utilizadas no projeto

Abra o PowerShell e execute:

```powershell
ghcup install ghc 9.10.3
ghcup set ghc 9.10.3

ghcup install cabal 3.16.1.0
ghcup set cabal 3.16.1.0
```

Atualize o índice de pacotes do Cabal:

```powershell
cabal update
```

### Verificar a instalação

Execute:

```powershell
ghc --version
cabal --version
```

As versões esperadas são:

- GHC: 9.10.3
- Cabal: 3.16.1.0

## 🎮 2. Instalação do FreeGLUT

O projeto utiliza Gloss para renderizar a interface gráfica.

O Gloss depende de bibliotecas nativas do OpenGL/GLUT. Por isso, é necessário instalar o **FreeGLUT para Windows 64 bits**.

Após a instalação:

1. Localize o arquivo `freeglut.dll`.
2. Garanta que a pasta onde ele está localizado esteja disponível na variável de ambiente `PATH` do Windows.
3. Reinicie o terminal e o VS Code para atualizar o ambiente.

**Importante:** utilize a versão de 64 bits, compatível com o GHC instalado.

Sem essa biblioteca, o projeto pode compilar, mas apresentar erros ao tentar abrir a janela do jogo.

## 📥 3. Clonar o repositório

Abra o PowerShell na pasta em que deseja armazenar o projeto.

Execute:

```powershell
git clone URL_DO_REPOSITORIO
```

Substitua `URL_DO_REPOSITORIO` pelo endereço HTTPS do repositório no GitHub.

Entre na pasta:

```powershell
cd duelo-de-cartas
```

## 📦 4. Instalar as dependências

O projeto utiliza as seguintes bibliotecas Haskell:

| Biblioteca | Finalidade |
|---|---|
| base | Funcionalidades fundamentais do Haskell |
| gloss | Interface gráfica e renderização |
| gloss-juicy | Carregamento de imagens |
| random | Geração de valores aleatórios |

As dependências já estão declaradas no arquivo `jogo-cartas.cabal`.

Para baixar e compilar as dependências, execute:

```powershell
cabal build
```

O Cabal identificará e instalará automaticamente as dependências Haskell necessárias.

## ▶️ 5. Executar o jogo

Após a instalação das dependências, execute:

```powershell
cabal run
```

A janela do Duelo de Cartas deverá ser aberta.

## 📁 6. Estrutura do projeto

A organização dos arquivos é a seguinte:

```text
duelo-de-cartas/
│
├── app/
│   ├── Main.hs
│   ├── Cartas.hs
│   └── Combate.hs
│
├── assets/
│   ├── arena.png
│   └── cartas/
│       ├── Carta Arqueiro.png
│       ├── Carta Bardo.png
│       ├── Carta Bruxa.png
│       ├── Carta Chuchulo.png
│       ├── Carta Dragão.png
│       ├── Carta Goblin.png
│       ├── Carta Lobo.png
│       ├── Carta Ogro.png
│       ├── Carta Slime.png
│       └── Carta Soldado.png
│
├── jogo-cartas.cabal
├── cabal.project
├── .gitignore
└── README.md
```

**Atenção:** a pasta `assets` é indispensável para o funcionamento do jogo. Não remova nem altere os caminhos das imagens sem atualizar as referências no código.

## 🃏 7. Sobre o jogo

O Duelo de Cartas possui:

- Seleção de cinco personagens para cada equipe.
- Equipe adversária controlada pelo computador.
- Combates por turnos.
- Sorteio de iniciativa.
- Sistema de ataque e defesa.
- Habilidades especiais individuais.
- Efeitos de status, como queimadura, maldição e regeneração.
- Sistema de vida persistente entre os combates.
- Condições de vitória e derrota.
- Interface gráfica desenvolvida com Gloss.

## 🔧 8. Desenvolvimento

Para modificar o projeto, recomendamos utilizar o Visual Studio Code com a extensão Haskell.

Extensão:

https://marketplace.visualstudio.com/items?itemName=haskell.haskell

Após abrir a pasta do projeto no VS Code, o terminal integrado pode ser utilizado para executar os comandos do Cabal.

Comandos úteis:

```powershell
cabal build
```

Compila o projeto.

```powershell
cabal run
```

Compila e executa o jogo.

```powershell
cabal clean
```

Remove os arquivos de compilação gerados.

## 🐛 9. Problemas comuns

### Erro ao abrir a janela do jogo

Verifique se o FreeGLUT 64 bits está instalado e se o arquivo `freeglut.dll` está acessível pelo Windows através do `PATH`.

### Erro de dependências

Execute:

```powershell
cabal update
cabal build
```

### Imagens não carregam

Verifique se a pasta `assets` está presente na raiz do projeto e se os nomes e caminhos dos arquivos estão corretos.

### Comandos GHC ou Cabal não reconhecidos

Verifique a instalação do GHCup e se os diretórios das ferramentas estão configurados na variável de ambiente `PATH`.

---

## 👨‍💻 Projeto acadêmico

Desenvolvido como projeto em equipe, utilizando a linguagem Haskell.

**Tecnologias:** Haskell, GHC, Cabal, Gloss, Gloss-Juicy e FreeGLUT.

---

## Autores

**Desenvolvido por:** Alisson Vitor, Emmanuel Dias, Luis Filipe e Matheus Vinícius.