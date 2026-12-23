# Assistente IA para Notepad++

Plugin **grátis e de código aberto** que corrige, organiza, melhora ou resume o texto selecionado no Notepad++, usando a IA do Groq, com o Gemini de reserva. Pensado para quem usa leitor de tela: só controles comuns do Windows, atalhos de teclado e bipes que avisam o andamento.

- Página do projeto: https://martimpcctrl.github.io/AssistenteIA-NotepadPlusPlus/
- Baixar: [instalador](https://github.com/martimpcctrl/AssistenteIA-NotepadPlusPlus/releases/latest/download/AssistenteIA-instalador.exe)

## Instalar

1. Tenha o Notepad++ de 64 bits instalado e fechado.
2. Abra o instalador. Se o Windows disser que protegeu o computador, escolha "Mais informações" e "Executar assim mesmo": o instalador não tem assinatura digital paga.
3. Aceite o pedido de administrador, que serve para copiar o plugin para a pasta do Notepad++.
4. Crie a sua chave em https://console.groq.com, na parte API Keys, e cole em **Plugins > Assistente IA > Configurar chaves**.

## Usar

Selecione um texto e aperte:

| Atalho | O que faz |
|---|---|
| Ctrl+Shift+F9 | Corrige a ortografia |
| Ctrl+Shift+F10 | Organiza em parágrafos, títulos e listas |
| Ctrl+Shift+F11 | Melhora o texto |
| Ctrl+Shift+F12 | Resume, sem apagar o original |

Um bipe: começou. Dois bipes subindo: pronto. Um bipe grave depois: quem respondeu foi o Gemini. Ctrl+Z desfaz.

## Privacidade

O texto selecionado é enviado ao Groq ou, na reserva, ao Google. Não use com senhas nem dados pessoais. As chaves ficam só no computador, criptografadas para o usuário do Windows, em `%LOCALAPPDATA%\NotepadIA`. O plugin não coleta nada.

## Trocar o modelo

Opcional: crie `%LOCALAPPDATA%\NotepadIA\config.json`:

```json
{"servicos": {"groq": {"modelo": "openai/gpt-oss-20b"}}}
```

## Compilar

Com MinGW-w64: `sh compilar.sh`. Para gerar também o instalador, com o Inno Setup: `ISCC="caminho/ISCC.exe" sh compilar.sh`.

## Licença

[MIT](LICENSE). Projeto independente, sem ligação com o Notepad++, o Groq ou o Google.
