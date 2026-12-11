local function each(names, glyph, hl)
  local icons = {}
  for _, name in ipairs(names) do
    icons[name] = { glyph = glyph, hl = "MiniIcons" .. hl }
  end
  return icons
end

local function merge(...)
  return vim.tbl_extend("error", ...)
end

local function tool_config(name, glyph, hl)
  local names = {}
  for _, ext in ipairs({ "js", "cjs", "mjs", "ts", "mts" }) do
    names[#names + 1] = name .. ".config." .. ext
  end
  return each(names, glyph, hl)
end

return {
  {
    "nvim-mini/mini.icons",
    opts = {
      file = merge(
        each({ ".gitignore", ".gitattributes" }, "󰊢", "Grey"),
        each({ ".env", ".env.local", ".env.example" }, "󰌆", "Yellow"),
        each({
          ".dockerignore",
          "compose.yaml",
          "compose.yml",
          "docker-compose.yaml",
          "docker-compose.yml",
        }, "󰡨", "Blue"),
        each({ "README.md" }, "󰍔", "Blue"),
        each({ "CHANGELOG.md" }, "󰉻", "Green"),
        each({ "LICENSE" }, "󰿃", "Yellow"),
        each({ "package.json", "package-lock.json" }, "", "Green"),
        each({ "yarn.lock" }, "", "Blue"),
        each({ "pnpm-lock.yaml" }, "", "Orange"),
        each({ "bun.lock", "bun.lockb" }, "", "Orange"),
        each({ ".nvmrc" }, "󰎙", "Green"),
        each({ "tsconfig.json" }, "󰛦", "Blue"),
        each({ "angular.json" }, "󰚲", "Red"),
        each({ "vercel.json" }, "", "Blue"),
        each({ "netlify.toml" }, "", "Green"),
        each({ "go.mod", "go.sum" }, "󰟓", "Blue"),
        each({ "Cargo.toml", "Cargo.lock" }, "󱘗", "Orange"),
        each({ "requirements.txt", "pyproject.toml", "Pipfile", "poetry.lock" }, "󰌠", "Blue"),
        each({ "Gemfile.lock" }, "󰴭", "Red"),
        each({ "composer.json", "composer.lock" }, "", "Purple"),
        each({ "artisan" }, "󰫐", "Red"),
        each({ "pubspec.yaml", "pubspec.lock" }, "", "Blue"),
        each({ "build.gradle" }, "", "Blue"),
        each({ "pom.xml" }, "", "Orange"),
        each({ ".eslintrc.js", ".eslintrc.json" }, "󰱺", "Purple"),
        each({ ".prettierrc" }, "", "Purple"),
        tool_config("eslint", "󰱺", "Purple"),
        tool_config("prettier", "", "Purple"),
        tool_config("vite", "", "Purple"),
        tool_config("vitest", "", "Green"),
        tool_config("jest", "", "Red"),
        tool_config("playwright", "", "Blue"),
        tool_config("cypress", "", "Green"),
        tool_config("storybook", "", "Purple"),
        tool_config("webpack", "󰜫", "Blue"),
        tool_config("rollup", "󰑣", "Red"),
        tool_config("next", "", "Blue"),
        tool_config("nuxt", "󱄆", "Green"),
        tool_config("vue", "󰡄", "Green"),
        tool_config("svelte", "", "Orange"),
        tool_config("astro", "", "Orange"),
        tool_config("remix", "", "Blue"),
        tool_config("tailwind", "󱏿", "Blue"),
        tool_config("postcss", "", "Red")
      ),
      extension = merge(
        each({ "jsx" }, "", "Blue"),
        each({ "ts" }, "󰛦", "Blue"),
        each({ "css" }, "󰌜", "Blue"),
        each({ "py" }, "󰌠", "Blue"),
        each({ "go" }, "", "Blue"),
        each({ "kt" }, "󱈙", "Purple"),
        each({ "cpp", "hpp" }, "󰙲", "Blue"),
        each({ "h" }, "󰙱", "Blue"),
        each({ "cs" }, "󰌛", "Purple"),
        each({ "csproj", "slnx", "razor", "cshtml" }, "", "Purple"),
        each({ "lua" }, "󰢱", "Blue"),
        each({ "dart" }, "", "Blue"),
        each({ "sql" }, "󰆼", "Blue"),
        each({ "graphql", "gql" }, "󰡷", "Purple"),
        each({ "md", "mdx" }, "󰍔", "Blue"),
        each({ "txt" }, "󰈙", "Grey"),
        each({ "woff", "woff2", "ttf", "otf", "eot" }, "󰛖", "Grey")
      ),
      directory = merge(
        each({ ".vscode" }, "󰨞", "Blue"),
        each({ "config", "configs", "configuration" }, "󱁿", "Yellow"),
        each({ "utils", "util", "helpers", "helper", "tools", "tool" }, "󱧼", "Yellow"),
        each({ "scripts", "script" }, "󱧼", "Green"),
        each({ "assets", "images", "img", "icons" }, "󰉏", "Purple"),
        each({ "test", "tests", "spec", "specs", "__tests__", "__test__" }, "󱞊", "Green"),
        each({ "api", "apis", "routes", "route", "router", "routers" }, "󰡰", "Blue"),
        each({
          "database",
          "db",
          "data",
          "migrations",
          "migration",
          "seeds",
          "seed",
        }, "󱋣", "Grey"),
        each({ "vendor", "vendors", "external", "third_party", "thirdparty" }, "󰉍", "Red"),
        each({ "log", "logs", "cache", "temp" }, "󰪺", "Grey"),
        each({ "dist", "out", "target", "obj" }, "󰛫", "Yellow"),
        each({ "middleware", "middlewares" }, "󰉐", "Blue"),
        each({ "plugins", "extensions", "extension" }, "󰉓", "Purple"),
        each({ "packages", "package", "modules", "module" }, "󰉓", "Blue")
      ),
    },
  },
}
