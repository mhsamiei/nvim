# nvim

# Install Dependensy

```bash
sudo apt update && sudo apt upgrade -y
sudo apt update && sudo apt install build-essential xclip wget curl git tmux python3 unzip
```

## Install from source and use binary

- [tree-sitter-cli](https://github.com/tree-sitter/tree-sitter)
- [luarocks](https://luarocks.github.io/luarocks/releases/)
- [lua5.1](https://www.lua.org/ftp/lua-5.1.5.tar.gz) and [lua5.4](https://www.lua.org/ftp/lua-5.4.9.tar.gz)
- [uv](https://github.com/astral-sh/uv)
- [rg](https://github.com/BurntSushi/ripgrep)
- [fd](https://github.com/sharkdp/fd)

`after download them need to link in /usr/local/bin to use in path`

# For Rust

## lsp

install taplo for lsp and formatter toml file

`cargo install taplo-cli --locked`

## dap

`rustup component add rust-analyzer`

# For python

## install lsp python

install python package with uv

```bash
uv tool install basedpyright
uv tool install ruff
```

## install vertual env

```bash
mkdir -p ~/.local/share/nvim
uv venv ~/.local/share/nvim/python-debug
uv pip install --python ~/.local/share/nvim/python-debug debugpy
```

# For Web/UI

install [node](https://nodejs.org/en/download)

## lsp

```bash
sudo npm install -g @vtsls/language-server typescript
sudo npm install -g emmet-ls
npm i -g @olrtg/emmet-language-server
```

## formatter

`npm install --save-dev --save-exact prettier`

# For Lua

- lsp [lua-language-server](https://github.com/LuaLS/lua-language-server)
- formatter [StyLua](https://github.com/JohnnyMorganz/StyLua)

# For Golang

## dap

install [dlv](https://github.com/go-delve/delve/) to debug them

## lsp

```bash
go install golang.org/x/tools/gopls@latest
export PATH="$PATH:$(go env GOPATH)/bin"

```

# For C/C++

## install Dependensy

### install lsp

for pygls<2
`uv tool install cmake-language-server --with 'pygls<2'`

for pygls>2
`uv tool uninstall cmake-language-server`

### install package

```bash
sudo apt install \
clangd \
clang-format \
cmake \
ninja-build \
bear \
gcc-arm-none-eabi \
gdb
```

## config

### clang-format

use clang formatter
`~/.clang-format`

for example:

```
BasedOnStyle: LLVM
IndentWidth: 4
ColumnLimit: 120
BreakBeforeBraces: Attach
```

then use `:ConformInfo` in nvim command

## example:

### stm32

project structure

```
stm32_f401_test/
├── CMakeLists.txt
├── .clangd
├── compile_commands.json
├── src/
│   ├── main.c
│   └── gpio.c
│
├── include/
│   └── gpio.h
│
├── drivers/
│   ├── CMSIS/
│   └── STM32_HAL/
│
└── build/
```

#### minimom of CMakeLists.txt

```
cmake_minimum_required(VERSION 3.20)

project(stm32_test C)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_executable(
    firmware
    src/main.c
    src/gpio.c
)
```

then `cmake -B build`
then link output to root project `ln -s build/compile_commands.json .`

#### file `.clangd` for STM32

use minimom config in .clangd

```
CompileFlags:
  Add:
    - -mcpu=cortex-m4
    - -mthumb
    - -DSTM32F401xE
```

### arduino project

project structure

```
arduino_sensor/

├── src/
│   └── main.cpp
├── arduino_sensor.ino
├── include/
├── libraries/
├── .clangd
└── compile_commands.json
```

for build project use [arduino-cli](https://github.com/arduino/arduino-cli)

`arduino-cli compile`

### Another project

project structure

```
hello_cpp/

├── CMakeLists.txt
├── build/
├── src/
│   └── main.cpp
└── compile_commands.json
```

#### cmake file

```
cmake_minimum_required(VERSION 3.20)

project(test)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_executable(
    test
    src/main.cpp
)
```

## for Hex/binary file

need to `xxd` tools

```bash
sudo apt install xxd
```

for this library use this command

```
:HexDump        -- switch to hex view
:HexAssemble    -- go back to normal view
:HexToggle      -- switch back and forth
```

# Etc

## open and edit another file

### bash file

```bash
sudo npm install -g bash-language-server
sudo apt install shfmt
```

### sql file

- lsp [sqls](https://github.com/sqls-server/sqls)

### json file

- `npm install -g vscode-langservers-extracted`
- formatter .jsonl [jq](https://github.com/jqlang/jq)

### yaml file

- `npm install -g yaml-language-server`
