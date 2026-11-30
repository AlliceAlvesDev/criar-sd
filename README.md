# Gerador de chamados

## Como abrir no Windows

1. Baixe o repositório em **Code → Download ZIP** e extraia todos os arquivos.
2. Abra **Iniciar.bat**. Ele usa o Windows PowerShell para abrir o gerador no navegador em `http://localhost:8503/`.
3. Mantenha a janela do terminal aberta enquanto usar o gerador. Use **Ctrl+C** no terminal para encerrá-lo.

## Preencher campos

Informe os dados disponíveis e clique em **Gerar texto**. Basta preencher um campo. A frase usa a data atual do computador.

> Maria solicitou cancelar o envio, referente ao pedido 00123 da loja 77, em 30/11/2026.

## Usar print

Cole o print com **Ctrl+V** ou clique em **Selecionar imagem**. Informe sua chave e clique em **Gerar com IA**. O aplicativo envia a imagem à OpenAI para redigir a descrição a partir dos dados legíveis.

Este modo exige internet e uma [chave da API da OpenAI](https://platform.openai.com/api-keys) com acesso ao modelo `gpt-4.1-mini` e faturamento habilitado. A API pode gerar cobranças por uso. A chave fica na página durante o uso e é descartada ao recarregá-la ou fechá-la.

Nos dois modos, revise ou edite a descrição e clique em **Copiar texto** para usá-la no Service Desk.
