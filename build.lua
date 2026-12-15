-- l3build configuration for l3variableaccents
module = "l3variableaccents"

sourcefiles   = {"*.dtx", "*.ins"}
unpackfiles   = {"*.ins"}
installfiles  = {"*.sty"}
typesetfiles  = {"*.dtx"}

checkengines = {"pdftex", "luatex"}
stdengine    = "pdftex"
