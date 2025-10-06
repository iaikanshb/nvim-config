-- ~/.config/nvim/lua/plugins/java.lua

return {
  -- Java Language Server (jdtls)
  {
    "mfussenegger/nvim-jdtls",
    dependencies = {
      "folke/which-key.nvim",
    },
    ft = { "java" },
    config = function()
      local jdtls = require("jdtls")
      
      -- Function to find the root directory of a Java project
      local function find_root(markers)
        return require("jdtls.setup").find_root(markers)
      end
      
      -- Configuration for jdtls
      local function jdtls_config()
        local home = os.getenv("HOME")
        local workspace_folder = home .. "/.local/share/eclipse/" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
        
        -- Get the Mason install path
        local mason_path = vim.fn.glob(vim.fn.stdpath("data") .. "/mason/")
        local jdtls_path = mason_path .. "packages/jdtls/"
        
        local config = {
          cmd = {
            -- Use explicit Java path or fallback to system java
            vim.fn.expand("$JAVA_HOME/bin/java") ~= "$JAVA_HOME/bin/java" and vim.fn.expand("$JAVA_HOME/bin/java") or "java",
            "-Declipse.application=org.eclipse.jdt.ls.core.id1",
            "-Dosgi.bundles.defaultStartLevel=4",
            "-Declipse.product=org.eclipse.jdt.ls.core.product",
            "-Dlog.protocol=true",
            "-Dlog.level=ALL",
            "-Xms1g",
            "-Xmx2G",
            "--add-modules=ALL-SYSTEM",
            "--add-opens", "java.base/java.util=ALL-UNNAMED",
            "--add-opens", "java.base/java.lang=ALL-UNNAMED",
            "-jar", vim.fn.glob(jdtls_path .. "plugins/org.eclipse.equinox.launcher_*.jar"),
            "-configuration", jdtls_path .. "config_linux",
            "-data", workspace_folder,
          },
          
          root_dir = find_root({"gradlew", ".git", "mvnw", "pom.xml", "build.gradle"}),
          
          settings = {
            java = {
              eclipse = {
                downloadSources = true,
              },
              configuration = {
                updateBuildConfiguration = "interactive",
              },
              maven = {
                downloadSources = true,
              },
              implementationsCodeLens = {
                enabled = true,
              },
              referencesCodeLens = {
                enabled = true,
              },
              references = {
                includeDecompiledSources = true,
              },
              format = {
                enabled = true,
              },
            },
            signatureHelp = { enabled = true },
            completion = {
              favoriteStaticMembers = {
                "org.hamcrest.MatcherAssert.assertThat",
                "org.hamcrest.Matchers.*",
                "org.hamcrest.CoreMatchers.*",
                "org.junit.jupiter.api.Assertions.*",
                "java.util.Objects.requireNonNull",
                "java.util.Objects.requireNonNullElse",
                "org.mockito.Mockito.*",
              },
            },
            contentProvider = { preferred = "fernflower" },
            extendedClientCapabilities = jdtls.extendedClientCapabilities,
            sources = {
              organizeImports = {
                starThreshold = 9999,
                staticStarThreshold = 9999,
              },
            },
            codeGeneration = {
              toString = {
                template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
              },
              useBlocks = true,
            },
          },
          
          flags = {
            allow_incremental_sync = true,
          },
          
          init_options = {
            bundles = {},
          },
          
          on_attach = function(client, bufnr)
            -- Standard LSP keybindings
            local nmap = function(keys, func, desc)
              if desc then
                desc = 'LSP: ' .. desc
              end
              vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
            end

            nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
            nmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
            nmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
            nmap('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')
            nmap('gI', vim.lsp.buf.implementation, '[G]oto [I]mplementation')
            nmap('<leader>D', vim.lsp.buf.type_definition, 'Type [D]efinition')
            nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
            nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')
            
            -- Java specific keybindings
            nmap('<leader>jo', jdtls.organize_imports, '[J]ava [O]rganize Imports')
            nmap('<leader>jv', jdtls.extract_variable, '[J]ava Extract [V]ariable')
            nmap('<leader>jc', jdtls.extract_constant, '[J]ava Extract [C]onstant')
            nmap('<leader>jt', jdtls.test_nearest_method, '[J]ava [T]est Method')
            nmap('<leader>jT', jdtls.test_class, '[J]ava [T]est Class')
            
            -- Visual mode mappings
            vim.keymap.set('v', '<leader>jv', "<Esc><Cmd>lua require('jdtls').extract_variable(true)<CR>", 
              { buffer = bufnr, desc = '[J]ava Extract [V]ariable' })
            vim.keymap.set('v', '<leader>jc', "<Esc><Cmd>lua require('jdtls').extract_constant(true)<CR>", 
              { buffer = bufnr, desc = '[J]ava Extract [C]onstant' })
            vim.keymap.set('v', '<leader>jm', "<Esc><Cmd>lua require('jdtls').extract_method(true)<CR>", 
              { buffer = bufnr, desc = '[J]ava Extract [M]ethod' })
            
            jdtls.setup_dap({ hotcodereplace = "auto" })
          end,
        }
        
        return config
      end
      
      -- Auto command to start jdtls when opening Java files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function()
          jdtls.start_or_attach(jdtls_config())
        end,
      })
    end,
  },
}
