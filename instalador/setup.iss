[Setup]
AppId={{B1D7A5C4-2E0F-4C39-8F6B-91C2D4E7F350}
AppName=Assistente IA para Notepad++
AppVersion=2.0
AppPublisher=martimpcctrl
AppPublisherURL=https://martimpcctrl.github.io/AssistenteIA-NotepadPlusPlus/
AppSupportURL=https://github.com/martimpcctrl/AssistenteIA-NotepadPlusPlus/issues
DefaultDirName={code:PastaNpp}\plugins\AssistenteIA
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=commandline
UsedUserAreasWarning=no
UsePreviousAppDir=no
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableWelcomePage=no
DirExistsWarning=no
WizardStyle=modern
WizardImageFile=lado.png
WizardSmallImageFile=canto.png
SetupIconFile=ia.ico
UninstallDisplayIcon={app}\ia.ico
UninstallDisplayName=Assistente IA para Notepad++
AppMutex=nppInstance
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
InfoAfterFile=LEIA-ME.txt
OutputDir=..\saida
OutputBaseFilename=AssistenteIA-instalador
Compression=lzma2
SolidCompression=yes
[Languages]
Name: "br"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
[Messages]
br.WelcomeLabel1=Bem-vindo ao Assistente IA para Notepad++
br.WelcomeLabel2=Este plugin é grátis e de código aberto. Ele corrige, organiza, melhora ou resume o texto que você selecionar no Notepad++.%n%nVocê vai precisar de uma chave grátis do Groq, criada em console.groq.com, na parte API Keys. Ela é colocada depois, dentro do Notepad++.%n%nO texto selecionado vai pela internet para o Groq ou para o Google. Não use com senhas nem dados pessoais.
br.FinishedLabel=Instalação concluída.%n%nO assistente fica no Notepad++, no menu Plugins, Assistente IA. Na primeira vez, ele pede a sua chave.
br.FinishedLabelNoIcons=Instalação concluída.%n%nO assistente fica no Notepad++, no menu Plugins, Assistente IA. Na primeira vez, ele pede a sua chave.
br.SetupAppRunningError=O Notepad++ está aberto.%n%nSalve seus arquivos, feche o Notepad++ e escolha OK para continuar.
br.UninstallAppRunningError=O Notepad++ está aberto.%n%nSalve seus arquivos, feche o Notepad++ e escolha OK para continuar.
br.WizardInfoAfter=O que fazer agora
br.InfoAfterLabel=Leia o passo a passo. Ele explica como colocar a chave e usar.
br.InfoAfterClickLabel=Quando terminar de ler, aperte Tab e escolha Avançar.
[Files]
Source: "..\saida\AssistenteIA.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "LEIA-ME.txt"; DestDir: "{app}"
Source: "ia.ico"; DestDir: "{app}"
Source: "limpar.ps1"; Flags: dontcopy
[Run]
Filename: "{code:PastaNpp}\notepad++.exe"; Description: "Abrir o Notepad++ agora"; Flags: postinstall nowait skipifsilent runasoriginaluser
Filename: "https://martimpcctrl.github.io/AssistenteIA-NotepadPlusPlus/"; Description: "Abrir a página do projeto"; Flags: postinstall shellexec nowait skipifsilent unchecked runasoriginaluser
[Code]
function PastaNpp(Param: String): String;
begin
  if not (RegQueryStringValue(HKLM64, 'Software\Notepad++', '', Result) and FileExists(Result + '\notepad++.exe')) then
    Result := ExpandConstant('{commonpf64}\Notepad++');
end;
function InitializeSetup(): Boolean;
begin
  Result := FileExists(PastaNpp('') + '\notepad++.exe');
  if not Result then
    SuppressibleMsgBox('Não encontrei o Notepad++ de 64 bits.' + #13#10#13#10 + 'Instale pelo site notepad-plus-plus.org e abra este instalador de novo.', mbError, MB_OK, IDOK);
end;
procedure CurPageChanged(Pagina: Integer);
begin
  if Pagina = wpInfoAfter then WizardForm.ActiveControl := WizardForm.InfoAfterMemo;
end;
procedure CurStepChanged(Passo: TSetupStep);
var R: Integer;
begin
  if Passo = ssPostInstall then begin
    ExtractTemporaryFile('limpar.ps1');
    Exec(ExpandConstant('{sys}\WindowsPowerShell\v1.0\powershell.exe'), '-NoProfile -ExecutionPolicy Bypass -File "' + ExpandConstant('{tmp}\limpar.ps1') + '" -Config "' + ExpandConstant('{param:CONFIGNPP|{userappdata}\Notepad++}') + '"', '', SW_HIDE, ewWaitUntilTerminated, R);
  end;
end;
procedure CurUninstallStepChanged(Passo: TUninstallStep);
begin
  if Passo = usPostUninstall then
    if SuppressibleMsgBox('Quer apagar também as chaves guardadas neste computador?', mbConfirmation, MB_YESNO or MB_DEFBUTTON2, IDNO) = IDYES then
      DelTree(ExpandConstant('{localappdata}\NotepadIA\*.chave'), False, True, False);
end;
