/*
  PIPELINE DE PAGAMENTOS - EXTRAÇÃO BIGQUERY
  Objetivo: Extrair transações dos últimos 15 dias de motoristas (type_id = 159)
  e limpar a formatação do telefone para cruzamento no Google Sheets.
*/

SELECT 
    -- Limpeza do número de telefone mantendo apenas os dígitos
    REGEXP_REPLACE(u.personal_data.phone_number, r'\D', '') AS telefone_limpo,
    wt.status,
    wt.reason_info.details AS details,
    wt.local_created_at
FROM 
    `seu_projeto.dataset.bt_wallet_transactions` AS wt
INNER JOIN 
    `seu_projeto.dataset.lk_users` AS u 
    ON wt.user_id = u.id
WHERE 
    u.activity.type_id = 159
    -- Filtro de segurança: apenas dados dos últimos 15 dias
    AND wt.local_created_at >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 15 DAY);