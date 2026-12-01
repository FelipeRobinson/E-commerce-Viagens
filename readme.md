# 🌊 Oceanun — E-commerce de Viagens

Repositório de controle e gestão documental do segundo trabalho das disciplinas de **Engenharia de Software 2** e **Projeto Integrador 2**, reunindo a documentação do projeto e o protótipo front-end do site.

O **Oceanun** é um sistema para uma agência de viagens que reúne funcionalidades de comércio eletrônico (consulta de catálogo, carrinho, checkout e pagamento) e ferramentas internas para atendimento, gestão de clientes, acompanhamento de pedidos e análise de vendas.

[![Acessar o site — Oceanun](https://img.shields.io/badge/Acessar%20o%20site-Oceanun-0077B6?style=for-the-badge)](https://feliperobinson.github.io/E-commerce-Viagens/Website/index.html)

---

## Sumário

- [Sobre o projeto](#sobre-o-projeto)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Website](#website)
- [Modelo de dados](#modelo-de-dados)
- [Requisitos funcionais](#requisitos-funcionais)
- [Status do protótipo](#status-do-protótipo)
- [Como navegar pela documentação](#como-navegar-pela-documentação)
- [Integrantes](#integrantes)
- [Contexto acadêmico](#contexto-acadêmico)

---

## Sobre o projeto

O sistema atende dois contextos principais.

### Para clientes

- Consultar quartos, hospedagens e pacotes de viagem, com fotos, descrições, preços e disponibilidade.
- Adicionar vários pacotes ao carrinho e acompanhar o subtotal.
- Criar e gerenciar o próprio cadastro, com validação dos dados.
- Conferir o resumo da compra no checkout, incluindo taxas e descontos aplicáveis.
- Realizar o pagamento por meio de integração com uma API de pagamento.
- Receber por e-mail a confirmação da reserva, o voucher, o código localizador e o comprovante em PDF após a aprovação do pagamento.

### Para a equipe da agência

- Administrar o catálogo de viagens, pacotes e hospedagens e atualizar preços, incluindo tarifas sazonais.
- Gerenciar pedidos e acompanhar seus status: **Aguardando Pagamento**, **Confirmado** ou **Cancelado**.
- Consultar clientes, seus dados e o histórico de atendimento.
- Cadastrar e atualizar clientes, registrar tarefas e lembretes e acompanhar o atendimento por fases do funil de vendas.
- Receber alertas sobre tarefas vencidas ou com vencimento no dia.
- Consultar relatórios de vendas, destinos mais procurados, faturamento bruto e comissões (funcionalidade restrita ao perfil **Gestor**).

O sistema interno utiliza autenticação por e-mail e senha e controle de acesso por perfil. Os perfis previstos são **Atendente** e **Gestor**. O cadastro de colaboradores e os relatórios de vendas são recursos restritos ao Gestor.

---

## Estrutura do repositório

```text
E-commerce-Viagens/
├── Documentaçao/    # Documentos do projeto
├── Interface/       # Link para o protótipo no Canva
├── MER/             # Modelo Entidade-Relacionamento e scripts SQL
├── UML/             # Diagramas UML
├── Website/         # Código-fonte do site
└── readme.md
```

| Pasta | Conteúdo |
|---|---|
| `Documentaçao` | `Oceanun.docx`, `Oceanun_ES2.docx` e `Exercício 12 - Projeto de Banco de Dados.docx` |
| `Interface` | Atalho para o protótipo de telas no Canva |
| `MER` | Modelo Entidade-Relacionamento e scripts SQL do banco |
| `UML` | Diagramas de apoio à análise e ao projeto |
| `Website` | Implementação do site |

---

## Website

```text
Website/
├── index.html
├── style.css
├── script.js
├── css/
├── js/
├── img/
└── others/
    ├── admin/
    ├── carrinho/
    ├── cruzeiros/
    ├── orcamento/
    ├── pacotes/
    ├── perfil/
    │   ├── ajuda/
    │   └── viagens/
    └── sobre/
```

### Páginas

| Página | Descrição |
|---|---|
| `Website/index.html` | Página inicial com busca, destaques, pacotes imperdíveis, vantagens e contato |
| `Website/others/cruzeiros/index.html` | Página de cruzeiros |
| `Website/others/pacotes/index.html` | Catálogo de pacotes com busca e filtros |
| `Website/others/carrinho/index.html` | Carrinho com itens, remoção e subtotal |
| `Website/others/perfil/index.html` | Login, cadastro e painel do cliente |
| `Website/others/perfil/ajuda/index.html` | Central de ajuda |
| `Website/others/perfil/viagens/index.html` | Viagens do cliente |
| `Website/others/admin/index.html` | Painel administrativo demonstrativo |
| `Website/others/orcamento/index.html` | Solicitação de orçamento |
| `Website/others/sobre/index.html` | Página institucional |

### Arquivos JavaScript

| Arquivo | Responsabilidade |
|---|---|
| `Website/js/pacotes-db.js` | Cadastro central dos pacotes de viagem |
| `Website/js/catalogo.js` | Catálogo, busca, filtros, carrinho, contas, sessão e componentes compartilhados |
| `Website/js/admin-db.js` | Dados e métricas do painel administrativo |
| `Website/js/chat.js` | Chatbot e canal de atendimento pelo site |
| `Website/script.js` | Comportamentos da página inicial |

### Estilos

| Arquivo | Responsabilidade |
|---|---|
| `Website/style.css` | Estilos globais e componentes compartilhados |
| `Website/css/` | Estilos complementares de chat, menu de imperdíveis e popup de cadastro |
| `Website/others/*/style.css` | Estilos específicos de cada página |

---

## Modelo de dados

O modelo Entidade-Relacionamento documenta as principais estruturas de dados do sistema.

### Entidades

| Entidade | Descrição |
|---|---|
| `usuario` | Colaboradores da agência, com perfil `Atendente` ou `Gestor` e controle de bloqueio de conta |
| `token_redefinicao` | Tokens de uso único e com validade para redefinição de senha |
| `etapa_funil` | Etapas do funil de vendas |
| `cliente` | Clientes, com CPF único, etapa atual do funil e registro da última alteração |
| `destino` | Destinos de viagem |
| `interesse_destino` | Relação N:N entre clientes e destinos desejados |
| `pacote` | Pacotes de viagem vinculados a um destino |
| `tarefa` | Tarefas e lembretes vinculados a um cliente e a um usuário responsável |
| `historico` | Histórico de atendimento de cada cliente |
| `venda` | Vendas realizadas, associando cliente, atendente e pacote |
| `comissao` | Comissão gerada por cada venda (relação 1:1) |

### Arquivos do MER

| Arquivo | Conteúdo |
|---|---|
| `MER/MER_oceanun.mwb` | Modelo do banco no MySQL Workbench |
| `MER/MER_oceanun.png` | Imagem do modelo Entidade-Relacionamento |
| `MER/Modelo_Conceitual_Oceanun.brM3` | Modelo conceitual do banco |
| `MER/oceanun_seed.sql` | DDL do banco para MySQL 8.0.16+ |
| `MER/oceanun_popular.sql` | Carga de dados fictícios de exemplo |

> Consulte a pasta `MER` para visualizar o modelo completo.

---

## Requisitos funcionais

Os requisitos abaixo representam o escopo documentado do projeto e estão organizados em dois grupos: funcionalidades de **e-commerce** (RF01–RF08 e RF10) e funcionalidades de **gestão interna** (RF09 e RF11–RF17).

### E-commerce

| Código | Requisito | Resumo |
|---|---|---|
| RF01 | Consultar Catálogo | Filtrar e visualizar quartos, hospedagens e pacotes disponíveis, com fotos, descrições, preços e disponibilidade em tempo real. |
| RF02 | Gestão do Carrinho | Selecionar múltiplos pacotes, armazená-los no carrinho e calcular o subtotal dinamicamente. |
| RF03 | Gerenciar Cadastro | Criar, consultar, atualizar e excluir o próprio perfil, validando nome, CPF, e-mail e telefone e apresentando alertas para dados inválidos ou incompletos. |
| RF04 | Realizar Checkout | Consolidar os itens do carrinho, calcular o total com taxas, impostos e descontos aplicáveis e exibir o resumo antes do pagamento. |
| RF05 | Integrar com Pagamento | Enviar a transação à API de pagamento e tratar sucesso ou falha. Em caso de falha, permitir até três novas tentativas antes de cancelar a transação. |
| RF06 | Emitir Confirmação | Após a aprovação do pagamento, enviar e-mail com voucher da reserva, código localizador e comprovante detalhado em PDF. |
| RF07 | Administrar Inventário | Permitir que o administrador cadastre, altere e remova viagens, pacotes e hospedagens do catálogo. |
| RF08 | Atualizar Preços | Permitir a alteração dos preços, incluindo tarifas dinâmicas ou sazonais. |
| RF10 | Gestão de Pedidos | Gerenciar reservas e seus status (Aguardando Pagamento, Confirmado ou Cancelado), mantendo o histórico das alterações. |

### Gestão interna

| Código | Requisito | Resumo |
|---|---|---|
| RF09 | Gerar Relatórios e Análise de Vendas | **Exclusivo do Gestor.** Gerar relatórios por período, destinos mais procurados, faturamento bruto e comissões, com gráficos e exportação em CSV e PDF. |
| RF11 | Gestão de Cadastro de Usuários | Permitir que o Gestor cadastre colaboradores com perfil Atendente ou Gestor, validando os dados e garantindo a unicidade de CPF e e-mail. As senhas são armazenadas como hash. |
| RF12 | Autenticação e Controle de Acesso | Autenticar por e-mail e senha, bloquear a conta após cinco falhas consecutivas e oferecer redefinição de senha por link com token de uso único e expiração. Restringir recursos conforme o perfil. |
| RF13 | Consulta de Clientes | Pesquisar clientes por nome, CPF e destino desejado, com resultados paginados e acesso ao perfil completo e ao histórico de atendimento. |
| RF14 | Criação de Tarefas e Lembretes | Criar tarefas com descrição, prazo, cliente vinculado e usuário responsável. Rejeitar datas anteriores à data corrente e associar a tarefa ao histórico do cliente. |
| RF15 | Acompanhamento por Fases de Atendimento | Exibir clientes e tarefas em um painel Kanban organizado por fases do funil, permitindo mudanças de fase registradas no histórico. |
| RF16 | Notificação de Prazos | Após o login, exibir um resumo das tarefas do usuário vencidas ou com vencimento no dia, caso existam pendências. |
| RF17 | Cadastro e Atualização de Clientes pelo Atendente | Permitir que usuários internos cadastrem e editem clientes, validando o CPF e sua unicidade, preservando os dados em caso de falha e registrando o usuário e a data/hora das alterações bem-sucedidas. |

### Regras e comportamentos relevantes

- **Acesso por perfil:** o cadastro de colaboradores (RF11) e os relatórios de vendas (RF09) são restritos ao Gestor.
- **Segurança de credenciais:** a autenticação utiliza hash de senha; após a quinta falha consecutiva, a conta é bloqueada e a redefinição de senha é oferecida por token de uso único com prazo de expiração.
- **Pagamento:** o sistema permite até três novas tentativas em caso de falha no pagamento antes de cancelar a transação.
- **Integridade dos dados:** CPF e e-mail de colaboradores devem ser únicos; o CPF dos clientes também é validado e sua unicidade é verificada no cadastro e na edição.
- **Relatórios:** quando não houver vendas no período selecionado, o sistema deve informar que nenhuma venda foi localizada e manter os indicadores zerados. O módulo é de visualização e não substitui a planilha financeira da agência.

---

## Status do protótipo

| Funcionalidade | Situação | Onde |
|---|---|---|
| Catálogo, busca e filtros | ✅ Implementado | `Website/index.html`, `Website/others/pacotes`, `Website/js/catalogo.js` |
| Carrinho e subtotal | ✅ Implementado | `Website/others/carrinho` |
| Cadastro, login e painel do cliente | ✅ Implementado | `Website/others/perfil`, `Website/js/catalogo.js` |
| Painel administrativo demonstrativo | ✅ Implementado | `Website/others/admin`, `Website/js/admin-db.js` |
| Chat e atendimento pelo site | ✅ Implementado | `Website/js/chat.js` |
| Relatórios com exportação CSV/PDF | 🟡 Parcial | Painel com gráficos; exportação prevista em RF09 |
| Controle de acesso por perfil | 🟡 Parcial | Painel demonstrativo; perfis previstos em RF11 e RF12 |
| Checkout e pagamento | ⏳ Previsto | RF04 e RF05 |
| Confirmação por e-mail, voucher e PDF | ⏳ Previsto | RF06 |
| Backend e banco integrado | ⏳ Previsto | Modelagem em `MER/` |

> **Acesso ao painel administrativo demonstrativo:** usuário `admin` e senha `admin123`.

---

## Como navegar pela documentação

1. Leia o `Documentaçao/Oceanun.docx` para entender o escopo e os requisitos do projeto.
2. Consulte o `Documentaçao/Oceanun_ES2.docx` para a documentação de Engenharia de Software 2.
3. Consulte a pasta `UML` para visualizar os diagramas de análise e projeto.
4. Acesse a pasta `MER` para entender a estrutura do banco de dados e os scripts SQL.
5. Confira a pasta `Interface` para acessar o protótipo de telas no Canva.
6. Explore a pasta `Website` para consultar a implementação do site.

---

## Integrantes

| Nome | GitHub |
|---|---|
| Gabriel Barbosa | [gabriel15vitor](https://github.com/gabriel15vitor) |
| Felipe Robinson | [feliperobinson](https://github.com/feliperobinson) |
| Kevin Wu | [Kevinwu0310](https://github.com/Kevinwu0310) |
| Matheus Silva | [Matheus-57](https://github.com/Matheus-57) |

---

## Contexto acadêmico

Projeto desenvolvido para as disciplinas de **Engenharia de Software 2** e **Projeto Integrador 2**.