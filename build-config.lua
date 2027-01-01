function update_tag(file, content, tagname, tagdate)
   -- Update the copyright year
   local creation_year = 2026
   local current_year = tonumber(os.date("%Y"))
   local copyright_single = "%(C%)%s*%d%d%d%d%s*Valentin%sDao"
   local copyright_range  = "%(C%)%s*%d%d%d%d%-%d%d%d%d%s*Valentin%sDao"

   local new_copyright_year
   if current_year == creation_year then
      new_copyright_year = string.format("(C) %d Valentin Dao", creation_year)
   else
      new_copyright_year = string.format("(C) %d-%d Valentin Dao", creation_year, current_year)
   end
   content = content:gsub(copyright_single, new_copyright_year)
   content = content:gsub(copyright_range, new_copyright_year)
   -- Update the package information
   local pkg_name = uploadconfig.pkg
   local new_date = tagdate or os.date("%Y-%m-%d")
   local new_version = tagname or uploadconfig.version
   local description = uploadconfig.summary

   local pattern =
      "\\def\\interval@module[^\n]+\n" ..
      "\\def\\interval@version[^\n]+\n" ..
      "\\def\\interval@date[^\n]+\n" ..
      "\\def\\interval@description[^\n]+"

   local replacement = string.format(
      "\\def\\interval@module{%s}\n" ..
      "\\def\\interval@version{%s}\n" ..
      "\\def\\interval@date{%s}\n" ..
      "\\def\\interval@description{%s}",
      pkg_name, new_version, new_date, description
   )

   return content:gsub(pattern, replacement)
end