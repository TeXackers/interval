-- Package name
module = "interval"

-- Directory for unpacking sources
unpackdir = "package"

typesetexe = "lualatex"
typesetopts = "-synctex=1 -recorder -halt-on-error"

-- Directory for organizing files for CTAN
distribdir = "public"

-- Files for automatic tagging
tagfiles = {"*.ins", "*.dtx"}

local pkg_description = [[
When typing an open interval, spacing errors arise due to the fact closing brackets are used as opening fences or vice versa. The package solves this issue on top of providing additional features like fence scaling and automatic adjustment to `\infty`.
]]

uploadconfig = {
   pkg                 = "interval",
   version             = "v0.5.0 2027-01-01",
   author              = "Valentin Dao",
   uploader            = "Valentin Dao",
   email               = "vdao.texdev@gmail.com",
   license             = "lppl1.3c",
   summary             = "A LaTeX package for typesetting intervals",
   description         = pkg_description,
   ctanPath            = "/macros/latex/contrib/interval",
   announcement_file   = "announcement.txt",
   update              = true,
   repository          = "https://github.com/TeXackers/interval/tree/master",
   bugtracker          = "https://github.com/TeXackers/interval/issues"
}

dofile('build-config.lua')