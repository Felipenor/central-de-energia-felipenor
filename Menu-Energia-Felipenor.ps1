param([switch]$Teste,[switch]$Verificar)
$ErrorActionPreference="Stop"
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()
function Cor($hex){[System.Drawing.ColorTranslator]::FromHtml($hex)}
$form=New-Object System.Windows.Forms.Form
$form.Text=if($Teste){"Felipenor | Central de energia - TESTE"}else{"Felipenor | Central de energia"}
$form.StartPosition="CenterScreen"
$form.FormBorderStyle="FixedDialog"
$form.MaximizeBox=$false
$form.MinimizeBox=$false
$form.ClientSize=New-Object System.Drawing.Size(455,275)
$form.BackColor=Cor "#111827"
$form.ForeColor=Cor "#E5E7EB"
$form.TopMost=$true
$form.Font=New-Object System.Drawing.Font("Segoe UI",10)
$header=New-Object System.Windows.Forms.Label
$header.Text="CENTRAL DE ENERGIA"
$header.ForeColor=Cor "#70D5F4"
$header.Font=New-Object System.Drawing.Font("Segoe UI",10,[System.Drawing.FontStyle]::Bold)
$header.Location=New-Object System.Drawing.Point(24,19)
$header.AutoSize=$true
$form.Controls.Add($header)
$label=New-Object System.Windows.Forms.Label
$label.Text="O que você deseja fazer?"
$label.ForeColor=Cor "#F8FAFC"
$label.Font=New-Object System.Drawing.Font("Segoe UI",16,[System.Drawing.FontStyle]::Bold)
$label.Location=New-Object System.Drawing.Point(22,40)
$label.AutoSize=$true
$form.Controls.Add($label)
$info=New-Object System.Windows.Forms.Label
$info.Text="Você terá de confirmar antes de executar."
$info.ForeColor=Cor "#9CAFC5"
$info.Font=New-Object System.Drawing.Font("Segoe UI",9)
$info.Location=New-Object System.Drawing.Point(24,76)
$info.AutoSize=$true
$form.Controls.Add($info)
function NovoBotao($texto,$x,$y,$accent,$largura=195){
 $b=New-Object System.Windows.Forms.Button
 $b.Text=$texto
 $b.Size=New-Object System.Drawing.Size($largura,42)
 $b.Location=New-Object System.Drawing.Point($x,$y)
 $b.FlatStyle=[System.Windows.Forms.FlatStyle]::Flat
 $b.BackColor=Cor "#1F2937"
 $b.ForeColor=Cor $accent
 $b.FlatAppearance.BorderColor=Cor "#374151"
 $b.FlatAppearance.BorderSize=1
 $b.FlatAppearance.MouseOverBackColor=Cor "#28374D"
 $b.Cursor=[System.Windows.Forms.Cursors]::Hand
 $b.Font=New-Object System.Drawing.Font("Segoe UI",10,[System.Drawing.FontStyle]::Bold)
 return $b
}
$shutdown=NovoBotao "⏻  Desligar" 24 109 "#FCA5A5"
$shutdown.Add_Click({$form.Tag="desligar";$form.Close()})
$restart=NovoBotao "↻  Reiniciar" 235 109 "#7DD3FC"
$restart.Add_Click({$form.Tag="reiniciar";$form.Close()})
$suspend=NovoBotao "☾  Suspender" 24 163 "#FCD34D"
$suspend.Add_Click({$form.Tag="suspender";$form.Close()})
$lock=NovoBotao "🔒  Bloquear" 235 163 "#C4B5FD"
$lock.Add_Click({$form.Tag="bloquear";$form.Close()})
$cancel=NovoBotao "Cancelar" 130 222 "#CBD5E1"
$cancel.DialogResult=[System.Windows.Forms.DialogResult]::Cancel
$cancel.Add_Click({$form.Tag=$null;$form.Close()})
$form.Controls.AddRange(@($shutdown,$restart,$suspend,$lock,$cancel))
$form.CancelButton=$cancel
$form.ActiveControl=$cancel
function AbrirLink([string]$url) {
 if($Teste){[void][System.Windows.Forms.MessageBox]::Show("Link: $url","Teste");return}
 try {
  $psi=New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName=$url
  $psi.UseShellExecute=$true
  [void][System.Diagnostics.Process]::Start($psi)
 } catch {
  [void][System.Windows.Forms.MessageBox]::Show("Não foi possível abrir o navegador.","Central de energia")
 }
}
function RenomearAtalho {
 try {
  $desktop=[Environment]::GetFolderPath('DesktopDirectory')
  $ws=New-Object -ComObject WScript.Shell
  $expected=Join-Path $PSScriptRoot 'Menu-Energia-Felipenor.ps1'
  $matches=@(Get-ChildItem -LiteralPath $desktop -File -Filter '*.lnk' | Where-Object {
   $shortcut=$ws.CreateShortcut($_.FullName)
   $shortcut.Arguments -like ('*'+$expected+'*')
  })
  if($matches.Count -ne 1){
   [void][System.Windows.Forms.MessageBox]::Show("Não foi possível identificar um único atalho da Central de energia na área de trabalho.","Renomear atalho")
   return
  }
  $old=$matches[0]
  $d=New-Object System.Windows.Forms.Form
  $d.Text='Renomear atalho'
  $d.ClientSize=New-Object System.Drawing.Size(385,150)
  $d.StartPosition='CenterParent'
  $d.FormBorderStyle='FixedDialog'
  $d.MaximizeBox=$false; $d.MinimizeBox=$false
  $d.BackColor=Cor '#111827';$d.ForeColor=Cor '#E5E7EB'
  $d.Font=New-Object System.Drawing.Font('Segoe UI',10)
  $prompt=New-Object System.Windows.Forms.Label
  $prompt.Text='Novo nome do atalho na área de trabalho'
  $prompt.Location=New-Object System.Drawing.Point(18,15)
  $prompt.AutoSize=$true
  $tb=New-Object System.Windows.Forms.TextBox
  $tb.Location=New-Object System.Drawing.Point(18,45)
  $tb.Size=New-Object System.Drawing.Size(349,28)
  $tb.BackColor=Cor '#1F2937';$tb.ForeColor=Cor '#F8FAFC'
  $tb.MaxLength=120
  $tb.Text=$old.BaseName
  $yes=NovoBotao 'Salvar nome' 18 93 '#7DD3FC' 168
  $no=NovoBotao 'Cancelar' 199 93 '#CBD5E1' 168
  $yes.DialogResult=[System.Windows.Forms.DialogResult]::OK
  $no.DialogResult=[System.Windows.Forms.DialogResult]::Cancel
  $d.Controls.AddRange(@($prompt,$tb,$yes,$no))
  $d.AcceptButton=$yes;$d.CancelButton=$no;$d.ActiveControl=$tb
  $tb.SelectAll()
  $res=$d.ShowDialog($form);$name=$tb.Text.Trim()
  $d.Dispose()
  if($res -ne [System.Windows.Forms.DialogResult]::OK){return}
  if($name.EndsWith('.lnk',[StringComparison]::OrdinalIgnoreCase)){$name=$name.Substring(0,$name.Length-4)}
  if([string]::IsNullOrWhiteSpace($name) -or $name.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0 -or $name.EndsWith('.') -or $name.EndsWith(' ') -or $name -match '^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\.|$)'){
   [void][System.Windows.Forms.MessageBox]::Show("Escolha um nome válido, sem caracteres proibidos.","Renomear atalho");return
  }
  if($name -ceq $old.BaseName){return}
  $new=Join-Path $desktop ($name+'.lnk')
  if((Test-Path -LiteralPath $new) -and -not [string]::Equals($new,$old.FullName,[StringComparison]::OrdinalIgnoreCase)){
   [void][System.Windows.Forms.MessageBox]::Show("Já existe um arquivo com esse nome. Escolha outro.","Renomear atalho");return
  }
  if($Teste){[void][System.Windows.Forms.MessageBox]::Show("Teste: nenhum arquivo foi renomeado.","Teste");return}
  Rename-Item -LiteralPath $old.FullName -NewName ($name+'.lnk') -ErrorAction Stop
  [void][System.Windows.Forms.MessageBox]::Show("Atalho renomeado com sucesso!","Central de energia")
 } catch {
  [void][System.Windows.Forms.MessageBox]::Show("Não foi possível renomear o atalho. Nenhum outro arquivo foi alterado.","Renomear atalho")
 }
}
$menu=New-Object System.Windows.Forms.ContextMenuStrip
$menu.Font=New-Object System.Drawing.Font('Segoe UI',10)
$menu.BackColor=Cor '#1F2937';$menu.ForeColor=Cor '#F8FAFC'
$menu.ShowImageMargin=$false
$menu.Padding=New-Object System.Windows.Forms.Padding(4)
$menu.AutoSize=$true
foreach($text in @('Conheça o criador','Mudar nome do arquivo','Meu GitHub')){
 $item=New-Object System.Windows.Forms.ToolStripMenuItem($text)
 $item.ForeColor=Cor '#F8FAFC'
 $item.BackColor=Cor '#1F2937'
 [void]$menu.Items.Add($item)
}
$menu.Items[0].Add_Click({AbrirLink 'https://linkbio.co/felipenor'})
$menu.Items[1].Add_Click({RenomearAtalho})
$menu.Items[2].Add_Click({AbrirLink 'https://github.com/Felipenor'})
$more=NovoBotao ([string][char]0x22EF) 378 16 '#7DD3FC' 53
$more.Size=New-Object System.Drawing.Size(53,30)
$more.Font=New-Object System.Drawing.Font('Segoe UI',15,[System.Drawing.FontStyle]::Bold)
$more.AccessibleName='Mais opções'
$more.Add_Click({$menu.Show($more,[System.Drawing.Point]::new(0,$more.Height))})
$tip=New-Object System.Windows.Forms.ToolTip
$tip.SetToolTip($more,'Mais opções')
$form.Controls.Add($more)
if($Verificar){
 if($menu.Items.Count -ne 3 -or $form.ClientSize.Width -ne 455 -or $form.ClientSize.Height -ne 275){throw 'Falha na revisão do menu'}
 if($form.CancelButton -ne $cancel -or $form.Controls.Count -lt 9){throw 'Falha nos controles'}
 $menu.Items | ForEach-Object {$_.Text}
 $form.Dispose()
 return
}
if($Teste){Add-Content -LiteralPath (Join-Path $PSScriptRoot "menu-teste-status.log") -Value "Abrindo menu de teste"}
[void]$form.ShowDialog()
if($Teste){Add-Content -LiteralPath (Join-Path $PSScriptRoot "menu-teste-status.log") -Value ("Menu fechado, escolha: "+$form.Tag)}
$choice=$form.Tag
$form.Dispose()
if($choice -notin @("desligar","reiniciar","suspender","bloquear")){return}
$answer=[System.Windows.Forms.MessageBox]::Show("Tem certeza de que deseja $choice o computador agora? Salve os arquivos abertos se necessário.","Confirmação de energia",[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Warning,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
if($answer -ne [System.Windows.Forms.DialogResult]::Yes){return}
if($Teste){[void][System.Windows.Forms.MessageBox]::Show("Teste aprovado. Nenhum comando de energia foi executado.","Teste");return}
if($choice -eq "suspender"){
 if(-not [System.Windows.Forms.Application]::SetSuspendState([System.Windows.Forms.PowerState]::Suspend,$false,$false)){[void][System.Windows.Forms.MessageBox]::Show("O Windows não conseguiu suspender o computador.","Energia do PC")}
 return
}
if($choice -eq "bloquear"){Start-Process -FilePath "$env:SystemRoot\System32\rundll32.exe" -ArgumentList "user32.dll,LockWorkStation" -WindowStyle Hidden;return}
$flag=if($choice -eq "reiniciar"){"/r"}else{"/s"}
Start-Process -FilePath "$env:SystemRoot\System32\shutdown.exe" -ArgumentList $flag,"/t","0" -WindowStyle Hidden
