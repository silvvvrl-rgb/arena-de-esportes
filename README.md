# Arena Tigre — versão inicial integrada

Node.js + Express + MySQL. Site público em `/`, painel em `/admin/`.

## Instalação local
1. Instale Node.js e MySQL. Crie um banco vazio e importe `database/schema.sql`.
2. Copie `.env.example` para `.env`. Preencha os dados reais do banco e defina e-mail, senha forte e uma chave JWT longa e aleatória. Não publique o .env.
3. No terminal da pasta, execute `npm install` e `npm start`.
4. Abra http://localhost:3000 e http://localhost:3000/admin/ . Entre com as credenciais do .env. Cadastre as quadras e personalize a empresa.

## Hostinger
Crie um banco MySQL e importe o SQL pelo phpMyAdmin. Em hospedagem com suporte a Node.js, envie os arquivos, configure as variáveis de ambiente e o comando `npm start`. Confira no painel da hospedagem se o diretório `public/uploads` é persistente e gravável; se não for, configure armazenamento persistente antes de usar uploads. Use HTTPS e faça backup do banco e das imagens. O mapa usa Google Maps e depende de conexão externa. O mapa aparece após preencher o endereço.

## Pastas
- `public`: site público, CSS, JavaScript e uploads.
- `admin`: painel do proprietário.
- `server`: servidor, conexão e rotas.
- `database`: estrutura MySQL.

## Limitações e testes
Esta é uma base integrada, não validada em um MySQL real nem na Hostinger. Teste login, persistência, upload, reservas simultâneas e mapa antes de entregar. Horários em horas inteiras, mesmo horário de abertura todos os dias, preço por hora; não há pagamento, edição de reserva nem preço por pessoa. Para trocar a marca, use o painel. A imagem inicial é uma ilustração vetorial: envie uma foto real no painel. Os dados de login são configurados por ambiente, não pelo painel. O valor confirmado é previsão, não pagamento recebido. Fotos removidas da galeria deixam de aparecer, mas o arquivo permanece no servidor; faça limpeza e backup manualmente.
