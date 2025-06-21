let servers = [
    "lua_ls"
    "pyright"
    "ruff"
    "ts_ls"
    "gopls"
    "rust_analyzer"
    "denols"
    "nil_ls"
    "nushell"
    "biome"
    "zls"
]

let script_dir = $env.FILE_PWD

let output_dir = $script_dir | path join "../config/nvim/lsp" | path expand
mkdir $output_dir

let base_url = "https://raw.githubusercontent.com/neovim/nvim-lspconfig/refs/heads/master/lsp"

print $"Downloading definitions for: ($servers | str join ', ')"
print $"Saving files to: ($output_dir)"

for server in $servers {
    let file_url = $"($base_url)/($server).lua"
    let output_path = $"($output_dir)/($server).lua"

    print $"-> Fetching ($file_url)"
    http get $file_url | save --force --raw $output_path
}

print "✅ Download complete."
