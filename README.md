# Vini Fit — primeira versão

PWA em português com identidade visual preta e laranja. Inclui fichas de treino editáveis, cronômetro de sessão, temporizador de descanso, registro de treino/cardio, sequência de atividade, XP simples, calendário, diário alimentar com calorias e macros.

## Testar localmente

O projeto usa módulos ES e precisa ser servido por HTTP (não abra `index.html` diretamente). Na pasta do projeto:

```bash
python -m http.server 8000
```

Abra `http://localhost:8000`.

## Publicar grátis no Cloudflare Pages

1. Crie um repositório GitHub e envie todos os arquivos desta pasta.
2. No Cloudflare, abra Workers & Pages → Create → Pages → Connect to Git.
3. Selecione o repositório. Como é um site estático, não precisa de comando de build; diretório de saída: `/`.
4. Publique. O Cloudflare fornece um endereço `*.pages.dev` com HTTPS.
5. Abra o endereço no celular e use “Adicionar à tela inicial” no menu do navegador.

## Ativar login e sincronização Supabase

1. Crie um projeto no Supabase.
2. Em SQL Editor, execute o conteúdo de `supabase.sql`.
3. Em Project Settings → API, copie Project URL e a chave `anon`/publishable.
4. Cole esses valores em `config.js` (`SUPABASE_URL` e `SUPABASE_ANON_KEY`). A chave pública anon pode estar no frontend quando RLS estiver habilitado; nunca coloque `service_role` no navegador.
5. Publique novamente. O botão “Entrar / sincronizar” permitirá criar conta e entrar.

## Notas

- Sem Supabase configurado, o app funciona e guarda dados no `localStorage` deste navegador/aparelho.
- Com Supabase configurado, os dados da conta são sincronizados na tabela `fitness_data` protegida por RLS.
- A primeira versão pede que você informe calorias e macros manualmente; consulta automática a bases de alimentos e leitura de códigos de barras ficam para uma próxima etapa.
- O cronômetro usa timestamps para continuar correto quando a aba fica em segundo plano. Navegadores e sistemas podem suspender timers; ao voltar, a contagem é recalculada.


## Vini Fit — versão com fichas A/B/C

A versão inclui três fichas iniciais editáveis: A (peito e tríceps), B (costas e bíceps) e C (pernas e ombros). Cada exercício já possui uma demonstração associada: alguns abrem um vídeo específico do YouTube e os demais abrem uma busca do exercício no YouTube para escolher uma demonstração atual. As fichas são um ponto de partida geral; ajuste exercícios e cargas com orientação do profissional da academia e interrompa se sentir dor.
