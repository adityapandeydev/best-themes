-- Colours LSP semantic tokens with the same rules and the same scoring as VS Code.
--
-- Neovim's own @lsp.* groups can only match one modifier at a time and cannot
-- prefer a more specific rule, so each token is resolved to a role here instead.
local rules = require("best-themes.rules")

local M = {}

-- Above Neovim's own semantic token highlights (125 to 127).
local PRIORITY = 130

local LANGUAGES = { cs = "csharp" }

function M.group(role)
  return "BestThemes" .. role:sub(1, 1):upper() .. role:sub(2)
end

local function type_chain(token_type)
  local chain = {}
  while token_type do
    chain[#chain + 1] = token_type
    token_type = rules.super_types[token_type]
  end
  return chain
end

-- Returns -1 when the rule does not match. Mirrors VS Code's selector scoring.
local function score(rule, chain, modifiers, language)
  local total = 0
  if rule.language then
    if rule.language ~= language then
      return -1
    end
    total = total + 10
  end
  if rule.type ~= "*" then
    local level
    for i, name in ipairs(chain) do
      if name == rule.type then
        level = i - 1
        break
      end
    end
    if not level then
      return -1
    end
    total = total + 100 - level
  end
  for _, modifier in ipairs(rule.modifiers) do
    if not modifiers[modifier] then
      return -1
    end
  end
  return total + #rule.modifiers * 100
end

local cache = {}

function M.resolve(token_type, modifiers, filetype)
  local names = vim.tbl_keys(modifiers)
  table.sort(names)
  local key = filetype .. ":" .. token_type .. ":" .. table.concat(names, ".")
  if cache[key] == nil then
    local language = LANGUAGES[filetype] or filetype
    local chain = type_chain(token_type)
    local best, role = 0, false
    for _, rule in ipairs(rules.semantic) do
      local points = score(rule, chain, modifiers, language)
      if points >= best then
        best, role = points, rule.role
      end
    end
    cache[key] = role
  end
  return cache[key] or nil
end

function M.setup(colors_name)
  local augroup = vim.api.nvim_create_augroup("BestThemesSemantic", { clear = true })

  vim.api.nvim_create_autocmd("LspTokenUpdate", {
    group = augroup,
    callback = function(args)
      local token = args.data.token
      local role = M.resolve(token.type, token.modifiers, vim.bo[args.buf].filetype)
      if role then
        vim.lsp.semantic_tokens.highlight_token(
          token,
          args.buf,
          args.data.client_id,
          M.group(role),
          { priority = PRIORITY }
        )
      end
    end,
  })

  -- Stop when the user switches to a colorscheme that is not ours.
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = augroup,
    callback = function()
      if vim.g.colors_name ~= colors_name then
        vim.api.nvim_clear_autocmds({ group = augroup })
      end
    end,
  })

  -- Recolour buffers whose language server was already running.
  for _, client in ipairs(vim.lsp.get_clients()) do
    if client.server_capabilities.semanticTokensProvider then
      for buf in pairs(client.attached_buffers) do
        vim.lsp.semantic_tokens.force_refresh(buf)
      end
    end
  end
end

return M
