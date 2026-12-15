-- l3build configuration for variableaccents
module = "variableaccents"

version = "1.0"
date    = "2026-12-15"

sourcefiles   = {"*.dtx", "*.ins"}
unpackfiles   = {"*.ins"}
installfiles  = {"*.sty"}
typesetfiles  = {"*.dtx"}
textfiles     = {"README.md"}
ctanreadme    = "README.md"

checkengines = {"pdftex", "luatex"}
stdengine    = "pdftex"

-- ---------------------------------------------------------------------
-- l3build tag: write version and date into all files that show them
--   l3build tag        version and date above
--   l3build tag 1.1    new version, today's date
-- ---------------------------------------------------------------------
tagfiles = {"*.dtx", "build.lua", "README.md"}

function update_tag(file, content, tagname, tagdate)
  tagname = tagname or version
  tagdate = tagdate or date
  if file:match("%.dtx$") then
    content = content:gsub(
      "(\\ProvidesExplPackage{variableaccents}){[%d-]+}{[%d.]+}",
      "%1{" .. tagdate .. "}{" .. tagname .. "}")
    content = content:gsub(
      "(\\date{Released )[%d-]+, version [%d.]+}",
      "%1" .. tagdate .. ", version " .. tagname .. "}")
  elseif file == "build.lua" then
    content = content:gsub('\nversion = "[%d.]+"',
                           '\nversion = "' .. tagname .. '"', 1)
    content = content:gsub('\ndate    = "[%d-]+"',
                           '\ndate    = "' .. tagdate .. '"', 1)
  elseif file == "README.md" then
    content = content:gsub("\nVersion [%d.]+, [%d-]+%.",
                           "\nVersion " .. tagname .. ", " .. tagdate .. ".", 1)
  end
  return content
end

-- ---------------------------------------------------------------------
-- l3build upload: metadata for the CTAN upload form.
-- The uploader name and email are asked for at upload time.
-- ---------------------------------------------------------------------
uploadconfig = {
  pkg         = "variableaccents",
  version     = version .. " " .. date,
  author      = "Zunbeltz Izaola; Paulo Ney de Souza",
  license     = "lppl1.3c",
  summary     = "Width-adaptive math accents",
  ctanPath    = "/macros/latex/contrib/variableaccents",
  topic       = {"maths", "expl3"},
  description = [[
The package defines adaptive math accents: commands that take a single
character and typeset it with the accent width (normal, wide or very
wide) assigned to that character in a user-defined table. The command
used for each width can be chosen freely, e.g. \bar for narrow and
\overline for wide characters, or the three widths of a font that
provides them. Written in expl3.
]],
  update      = false,
}
