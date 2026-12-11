local ok_jdtls, jdtls = pcall(require, "jdtls")
if not ok_jdtls then
  return
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink and blink.get_lsp_capabilities then
  capabilities = blink.get_lsp_capabilities(capabilities)
end

local config = {
  cmd = { "jdtls" },
  settings = {
    java = {
      references = { includeDecompiledSources = true },
      implementationsCodeLens = { enabled = true },
      referenceCodeLens = { enabled = true },
      inlayHints = { parameterNames = { enabled = "all" } },
      signatureHelp = { enabled = true, description = { enabled = true } },
      symbols = { includeSourceMethodDeclarations = true },
      rename = { enabled = true },
      contentProvider = { preferred = "fernflower" },
      sources = { organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 } },
      redhat = { telemetry = { enabled = false } },
      eclipse = { downloadSources = true },
      maven = { downloadSources = true },
      codeGeneration = {
        toString = {
          template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
        },
        useBlocks = true,
      },
    },
  },
  capabilities = capabilities,
  root_dir = vim.fs.root(0, { ".git", "mvnw", "gradlew" }),
  flags = { debounce_text_changes = 200, allow_incremental_sync = true },
}

jdtls.start_or_attach(config)
