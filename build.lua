-- l3build configuration for l3variableaccents
module = "l3variableaccents"

sourcefiles  = {"l3variableaccents.sty"}
installfiles = sourcefiles
unpackfiles  = {}

checkengines = {"pdftex", "luatex"}
stdengine    = "pdftex"
