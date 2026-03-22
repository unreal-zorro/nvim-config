-- Basic Config
require("core.configs")
require("core.mappings")
require("core.lazy")

vim.diagnostic.config({
    virtual_text = true, -- Shows the warning/error message inline
    signs = true,        -- Shows an icon in the sign column
    update_in_insert = true, -- Updates diagnostics while in insert mode
    float = {            -- Configuration for the floating window
        border = 'rounded',
        source = 'always',
        header = '',
        prefix = '',
    },
    severity_sort = false,
})

