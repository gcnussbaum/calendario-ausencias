# API de integração do Calendário de Ausências

Use `/api/integration/v1` a partir do backend do gerenciador central. Configure `INTEGRATION_API_TOKEN` com um segredo aleatório exclusivo deste aplicativo no ambiente de execução do Calendário no Coolify. Guarde o mesmo valor no ambiente do gerenciador e envie `Authorization: Bearer <token>` por HTTPS. Uma variável ausente, vazia ou composta apenas por espaços desabilita a integração com HTTP 401.

## Rotas

Todas as rotas da tabela exigem o token de integração. Os corpos de requisição usam `Content-Type: application/json`.

| Método e rota relativa | Sucesso | Corpo de entrada e resposta |
| --- | --- | --- |
| `GET /version` | 200 | `{"version":"1.1.0"}` |
| `GET /roles` | 200 | `[{"id":"admin","name":"Administrador"},{"id":"user","name":"Usuário"}]` |
| `GET /users` | 200 | Array de usuários ativos e inativos |
| `GET /users/:id` | 200 | Objeto do usuário |
| `POST /users` | 201 | Envie `name`, `email`, `role` e `password`. Retorna o objeto criado. |
| `PATCH /users/:id` | 200 | Aceita qualquer combinação de `name`, `email`, `role` e `active`. Retorna o objeto atualizado. |
| `POST /users/:id/password` | 200 | Envie `{"password":"nova-senha"}`. Retorna `{"ok":true}`. |
| `DELETE /users/:id` | 200 | Retorna `{"ok":true}`. |

| Campo | Tipo e regra |
| --- | --- |
| `id` | Inteiro positivo nativo do PostgreSQL. |
| `name` | Nome completo com até 255 caracteres. Para contas antigas sem nome completo, é usado o nome de login. |
| `email` | E-mail válido com até 255 caracteres. A verificação de duplicidade de cadastro ignora maiúsculas e minúsculas. |
| `role` | Identificador textual de um único perfil. Use os IDs de `GET /roles`, normalmente `admin` e `user`. Um registro histórico sem perfil aparece com `role: null` e precisa de um perfil para fazer login. |
| `active` | Booleano. Opcional no cadastro, com padrão `true`. |
| `last_login_at` | ISO 8601 em UTC. Usa o último login bem-sucedido já registrado em `users.last_login`. Sem registro, retorna `null`. |
| `created_at` | ISO 8601 em UTC, ou `null` em registros antigos sem data. |
| `password` | Senha local protegida com bcrypt. Aceita de 1 a 72 bytes, sem o caractere NUL. Campo exclusivo de entrada. |
| `username` | Opcional na criação. O Calendário usa nome de usuário e senha para login, sem provedor externo. Por padrão, o nome de login recebe o e-mail do cadastro com a mesma grafia. Envie `username` se desejar definir outro login ou se o e-mail ultrapassar o limite de 100 caracteres do login. Alterar o e-mail depois mantém o nome de login. |

As datas anteriores à migração são interpretadas como UTC, pois o esquema original não registrava o fuso. Novos cadastros e logins são gravados em UTC explicitamente.

## Exemplos

```sh
BASE=https://calendario.ygom.net.br/api/integration/v1

curl "$BASE/roles" -H "Authorization: Bearer $INTEGRATION_API_TOKEN"

curl -X POST "$BASE/users" \
  -H "Authorization: Bearer $INTEGRATION_API_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name":"Ana Silva","email":"ana@example.com","role":"user","password":"exemplo-de-senha"}'

curl -X PATCH "$BASE/users/42" \
  -H "Authorization: Bearer $INTEGRATION_API_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"active":false}'

curl -X POST "$BASE/users/42/password" \
  -H "Authorization: Bearer $INTEGRATION_API_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"password":"exemplo-de-nova-senha"}'

curl -X DELETE "$BASE/users/42" -H "Authorization: Bearer $INTEGRATION_API_TOKEN"
```

Exemplo do objeto retornado pelo cadastro

```json
{
  "id": 42,
  "name": "Ana Silva",
  "email": "ana@example.com",
  "role": "user",
  "active": true,
  "last_login_at": null,
  "created_at": "2026-12-31T14:25:00.000Z"
}
```

Os erros usam o formato `{"error":"mensagem"}`. A API retorna 400 para dados inválidos, 401 para credencial inválida ou integração desabilitada, 404 para conta inexistente ou excluída e 409 para conflito de cadastro ou tentativa de remover o último administrador ativo.

## Sessões, exclusão e auditoria

- Redefinir senha, desativar, alterar e-mail ou perfil e excluir a conta revoga os JWTs já emitidos. A alteração da própria senha também encerra a sessão. As rotas protegidas conferem o estado atual da conta no PostgreSQL.
- A exclusão remove credenciais, e-mail, nome de login, nome completo, departamento, perfil e último login. O ID permanece vinculado às ausências e à auditoria. As ausências continuam no calendário e o criador aparece como “Conta excluída”. É possível reutilizar o e-mail e o nome de login em uma nova conta, que recebe outro ID.
- O projeto não tinha auditoria persistente de contas. A tabela `user_audit` registra data, ação, usuário afetado e origem na mesma transação da alteração. A origem é `integration_api` para a chave de integração e `app` para alterações locais. Alterações locais também registram o ID do operador. Senhas e hashes ficam fora da auditoria.
- A interface administrativa e a integração compartilham a proteção do último administrador ativo. Na inicialização, o cadastro padrão é criado somente para um banco sem contas.

## Versão e publicação

A versão vem do `package.json` do código em execução. O painel consulta `GET /api/version` sem autenticação e exibe o mesmo valor que `GET /api/integration/v1/version` no cabeçalho, em desktop e celular.

Antes de publicar código novo, execute `npm version patch --no-git-tag-version` para correções, `npm version minor --no-git-tag-version` para funcionalidades compatíveis ou `npm version major --no-git-tag-version` para mudanças grandes ou incompatíveis. Inclua as atualizações de `package.json` e `package-lock.json` na publicação. O `v1` no endereço identifica o contrato HTTP.

O deploy existente usa o Dockerfile no Coolify. Configure o segredo como variável de execução, mantenha a conexão PostgreSQL da instância e publique o código versionado. O servidor aplica as alterações de esquema antes de atender requisições. Após a publicação, confira o indicador no painel e compare `GET /api/version` com `GET /api/integration/v1/version`.
