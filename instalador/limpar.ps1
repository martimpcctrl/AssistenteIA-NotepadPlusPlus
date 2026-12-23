param([string]$Config)
try { $f=Join-Path $Config 'shortcuts.xml'; if(-not (Test-Path $f)){ exit 0 }
  $x=New-Object Xml.XmlDocument; $x.PreserveWhitespace=$true; $x.Load($f)
  $n=@($x.SelectNodes("/NotepadPlus/UserDefinedCommands/Command[@FolderName='Assistente IA']") | Where-Object { $_.InnerText -match 'NotepadIA' }); if(-not $n.Count){ exit 0 }
  Copy-Item $f "$f.antes-plugin" -Force
  foreach($c in $n){ $b=$c.NextSibling; if($b -and $b.NodeType -match 'Whitespace'){ [void]$c.ParentNode.RemoveChild($b) }; [void]$c.ParentNode.RemoveChild($c) }
  $x.Save($f); exit 0 } catch { exit 1 }
