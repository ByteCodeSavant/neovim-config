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
        each({
          ".env",
          ".env.local",
          ".env.example",
          ".env.development",
          ".env.production",
          ".env.staging",
          ".env.test",
          ".env.testing",
        }, "󰌆", "Yellow"),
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
        each({ "yarn.lock", ".yarnrc" }, "", "Blue"),
        each({ "pnpm-lock.yaml" }, "", "Orange"),
        each({ "bun.lock", "bun.lockb" }, "", "Orange"),
        each({ ".nvmrc" }, "󰎙", "Green"),
        each({ "tsconfig.json" }, "󰛦", "Blue"),
        each({ "angular.json" }, "󰚲", "Red"),
        each({ "vercel.json" }, "", "Blue"),
        each({ "netlify.toml" }, "", "Green"),
        each({ "go.mod", "go.sum" }, "󰟓", "Blue"),
        each({ "Cargo.toml", "Cargo.lock" }, "󱘗", "Orange"),
        each(
          { "requirements.txt", "pyproject.toml", "Pipfile", "poetry.lock", ".python-version", ".flake8" },
          "󰌠",
          "Blue"
        ),
        each({ "Gemfile.lock", ".ruby-version" }, "󰴭", "Red"),
        each({ "composer.json", "composer.lock" }, "", "Purple"),
        each({ "artisan" }, "󰫐", "Red"),
        each({ "pubspec.yaml", "pubspec.lock" }, "", "Blue"),
        each({ "build.gradle", "gradlew" }, "", "Blue"),
        each({ "pom.xml", "mvnw" }, "", "Orange"),
        each({ ".eslintrc.js", ".eslintrc.json", ".eslintignore" }, "󰱺", "Purple"),
        each({ ".prettierrc" }, "", "Purple"),
        each({ ".php-version" }, "󰌟", "Purple"),
        each({ "Podfile", "Podfile.lock" }, "󰀵", "Red"),
        each({ "Procfile" }, "", "Purple"),
        each({ "nuget.config" }, "", "Blue"),
        each({ "web.config" }, "󰒓", "Grey"),
        each({ ".tool-versions", ".browserslistrc", ".huskyrc", ".commitlintrc", ".metadata" }, "󰒓", "Grey"),
        each({ "favicon.ico" }, "󰋩", "Purple"),
        each({ "VERSION" }, "󰓹", "Green"),
        each({ "NOTICE" }, "󰿃", "Yellow"),
        each({ "CNAME", "_redirects", "_headers" }, "󰖟", "Blue"),
        each({ ".cursorrules" }, "󰚩", "Purple"),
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
        each({ "csproj", "slnx", "razor", "cshtml", "props", "targets" }, "", "Purple"),
        each({ "lua" }, "󰢱", "Blue"),
        each({ "dart" }, "", "Blue"),
        each({ "resx", "arb" }, "󰗊", "Yellow"),
        each({ "xaml" }, "󰙵", "Purple"),
        each({ "nupkg" }, "", "Blue"),
        each(
          { "plist", "xcconfig", "entitlements", "storyboard", "xcscheme", "xcsettings", "xcworkspacedata" },
          "󰀵",
          "Grey"
        ),
        each({ "pbxproj" }, "", "Blue"),
        each({ "apk", "aab", "keystore", "jks" }, "󰀲", "Green"),
        each({ "ipa", "dmg" }, "󰀵", "Grey"),
        each({ "jar", "war" }, "󰬷", "Orange"),
        each({ "phar", "stub", "neon" }, "󰌟", "Purple"),
        each({ "ejs" }, "", "Yellow"),
        each({ "njk" }, "󰌝", "Green"),
        each({ "tfstate" }, "󱁢", "Grey"),
        each({ "service", "config" }, "󰒓", "Grey"),
        each({ "so", "dll", "dylib", "bin", "node" }, "󰣖", "Grey"),
        each({ "wasm" }, "", "Purple"),
        each({ "log" }, "󰧭", "Grey"),
        each({ "lock" }, "󰌾", "Grey"),
        each({ "key", "pub", "env" }, "󰌆", "Yellow"),
        each({ "bak", "backup", "tmp" }, "󰁯", "Grey"),
        each({ "snap" }, "󰙨", "Green"),
        each({ "tsbuildinfo" }, "󰛦", "Grey"),
        each({ "rest" }, "󰖟", "Green"),
        each({ "ndjson", "avsc" }, "󰘦", "Yellow"),
        each({ "ico", "avif", "heic" }, "󰋩", "Purple"),
        each({ "psd" }, "", "Blue"),
        each({ "sketch" }, "", "Yellow"),
        each({ "fig" }, "", "Red"),
        each({ "excalidraw", "drawio" }, "󰀁", "Orange"),
        each({ "glb", "gltf", "stl" }, "󰆧", "Cyan"),
        each({ "blend" }, "󰂫", "Orange"),
        each({ "vtt" }, "󰨖", "Grey"),
        each({ "epub", "mobi" }, "󰗚", "Green"),
        each({ "ics" }, "󰃭", "Red"),
        each({ "odt" }, "󰈙", "Blue"),
        each({ "ods", "parquet" }, "󰱾", "Green"),
        each({ "sql", "db", "sqlite", "sqlite3" }, "󰆼", "Blue"),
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
