# Pipeline ETL: Automação e Validação de Pagamentos

## 📌 O Problema de Negócio
A operação demandava a validação diária de repasses financeiros. O processo manual de cruzamento de dados gerava risco de "falsos positivos", pois a validação ocorria apenas pelo contato do usuário, ignorando a data exata da prestação do serviço e gerando inconsistências operacionais.

## 🛠️ Arquitetura e Tecnologias
* **Google BigQuery:** Extração e processamento de dados transacionais.
* **Google Sheets:** Interface de visualização automatizada.
* **Linguagens:** SQL Padrão, Regex e Funções Matriciais.

## 🚀 Desafios Técnicos Superados
* **Limpeza com Regex:** Aplicação de `REGEXP_REPLACE` no SQL para padronizar as chaves de busca (telefones), removendo caracteres especiais direto na extração.
* **Manipulação de STRUCTs:** Extração de valores aninhados em campos complexos do banco de dados para recuperar detalhes específicos das transações.
* **Validação Multi-critério:** Desenvolvimento de lógica via `ARRAYFORMULA` com validação simultânea de data e identificador numérico, bloqueando aprovações indevidas.

## 📊 Impacto Gerado
* Criação de um pipeline agendado de ponta a ponta sem necessidade de infraestrutura adicional.
* Mitigação de riscos operacionais e auditoria visual em tempo real (Concluído, Falha, Sem Registro).