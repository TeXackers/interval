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

uploadconfig = {
   pkg                 = "interval",
   version             = "v0.5.0 2027-01-01",
   author              = "Valentin Dao",
   uploader            = "Valentin Dao",
   email               = "vdao.texdev@gmail.com",
   license             = "lppl1.3c",
   summary             = "A LaTeX package for typesetting intervals",
   ctanPath            = "/macros/latex/contrib/interval",
   announcement_file   = "announcement.txt",
   update              = true,
   repository          = "https://github.com/TeXackers/interval/tree/master",
   bugtracker          = "https://github.com/TeXackers/interval/issues"
}

dofile('build-config.lua')