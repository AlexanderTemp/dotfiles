local actual = vim.fn.expand("~/.sdkman/candidates/java/current")
local java15 = vim.fn.expand("~/.sdkman/candidates/java/15.0.2-open")

local function java_requerida()
  local jar = vim.fn.glob("$MASON/packages/jdtls/plugins/org.eclipse.core.filesystem_*.jar", false, true)[1]
  return jar and tonumber(vim.fn.system({ "unzip", "-p", jar, "META-INF/MANIFEST.MF" }):match("RequiredExecutionEnvironment: JavaSE%-(%d+)"))
end

local function java_actual()
  local release = actual .. "/release"
  return vim.uv.fs_stat(release) and tonumber(table.concat(vim.fn.readfile(release), "\n"):match('JAVA_VERSION="(%d+)'))
end

return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      local requerida, tiene = java_requerida(), java_actual()
      if requerida and (tiene or 0) < requerida then
        Snacks.notify.error(
          ("jdtls necesita Java %d y tu default de sdkman es Java %s.\nCámbialo con: sdk default java <versión %d o mayor>\ny reabre nvim."):format(requerida, tiene or "?", requerida),
          { title = "jdtls" }
        )
        require("jdtls").start_or_attach = function() end
      end
      vim.list_extend(opts.cmd, { "--java-executable", actual .. "/bin/java" })

      opts.root_dir = function(path)
        local encontrados = vim.fs.find("settings.gradle", { path = path, upward = true, limit = math.huge })
        if #encontrados > 0 then
          return vim.fs.dirname(encontrados[#encontrados])
        end
        return vim.fs.root(path, vim.lsp.config.jdtls.root_markers)
      end

      opts.settings = vim.tbl_deep_extend("force", opts.settings or {}, {
        java = {
          import = { gradle = { java = { home = java15 } } },
          configuration = {
            runtimes = { { name = "JavaSE-15", path = java15, default = true } },
          },
        },
      })
      opts.jdtls = vim.tbl_deep_extend("force", opts.jdtls or {}, {
        init_options = { settings = opts.settings },
      })
    end,
  },
}
