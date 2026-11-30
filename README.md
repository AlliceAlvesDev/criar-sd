# Gerador de chamados

Aplicativo para Windows que prepara o texto de um chamado de Service Desk para copiar e colar.

## Como abrir

1. Instale o [Python 3.11 ou mais recente para Windows](https://www.python.org/downloads/windows/), com o Tkinter (incluído na instalação padrão).
2. Baixe o repositório em **Code → Download ZIP** e extraia a pasta.
3. Abra **Iniciar.bat**. Na primeira execução, ele cria um ambiente Python na pasta do programa e instala o Pillow pela internet.

## Preencher campos

Preencha os dados disponíveis e clique em **Gerar texto**. Basta preencher pelo menos um campo. O programa insere a data atual do computador.

> Maria solicitou cancelar o envio, referente ao pedido 00123 da loja 77, em 30/11/2026.

## Usar print

Abra **Usar print**, cole a imagem com **Ctrl+V** ou clique em **Selecionar imagem**, depois em **Gerar com IA**. A IA escreve a descrição com as informações que conseguir ler no print. Você pode revisar e editar o resultado antes de clicar em **Copiar texto**.

Esse modo exige internet e uma [chave da API da OpenAI](https://platform.openai.com/api-keys) com acesso ao modelo `gpt-4.1-mini` e faturamento habilitado. O programa envia a imagem à API e pode gerar cobrança por uso. Digite a chave quando o programa pedir ou defina a variável de ambiente `OPENAI_API_KEY`. A chave digitada fica na memória até fechar o aplicativo.
