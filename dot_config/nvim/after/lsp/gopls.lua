return {
  -- gopls decides whether to advertise semanticTokensProvider during the
  -- initial handshake, before Neovim's `settings` (sent via a later
  -- workspace/didChangeConfiguration) ever reaches it. It has to be passed
  -- as init_options (sent as initializationOptions in the initialize
  -- request) instead, flat/unwrapped unlike settings.gopls. Without this,
  -- import paths etc. never get the @lsp.type.namespace highlight your
  -- colorscheme colors blue.
  init_options = {
    semanticTokens = true,
  },
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        unusedwrite = true,
        nilness = true,
        useany = true,
      },
      staticcheck = true,
      usePlaceholders = true,
      completeUnimported = true,
      semanticTokens = true,
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        constantValues = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
      codelenses = {
        gc_details = false,
        generate = true,
        regenerate_cgo = true,
        test = true,
        tidy = true,
        upgrade_dependency = true,
        vulncheck = true,
      },
    },
  },
}
