-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here


vim.g.root_spec = { "cwd" }

-- Share the default register with the Windows clipboard when running in WSL.
if vim.fn.has("wsl") == 1 then
  vim.g.clipboard = {
    name = "Windows clipboard (WSL)",
    copy = {
      ["+"] = "clip.exe",
      ["*"] = "clip.exe",
    },
    paste = {
      ["+"] = {
        "powershell.exe",
        "-NoLogo",
        "-NoProfile",
        "-Command",
        [=[[Console]::Out.Write((Get-Clipboard -Raw).ToString().Replace("`r", ""))]=],
      },
      ["*"] = {
        "powershell.exe",
        "-NoLogo",
        "-NoProfile",
        "-Command",
        [=[[Console]::Out.Write((Get-Clipboard -Raw).ToString().Replace("`r", ""))]=],
      },
    },
    cache_enabled = 0,
  }

  vim.opt.clipboard = "unnamedplus"
end
