WITH Motoristas AS (
  SELECT 
    id AS user_id,
    REGEXP_REPLACE(CAST(personal_data.phone_number AS STRING), r'\D', '') AS telefone_limpo
  FROM 
    `zb-data-bu-brazil-prd.3_refined_users.lk_users`
  WHERE 
    activity.type_id = 159
)

SELECT 
  m.telefone_limpo,
  wt.status,
  wt.reason_info.details,
  wt.local_created_at
FROM 
  Motoristas AS m
INNER JOIN 
  `zb-data-bu-brazil-prd.3_refined_wallet_transactions.bt_wallet_transactions` AS wt 
  ON m.user_id = wt.user_info.id
WHERE 
  wt.local_created_at >= DATETIME_SUB(CURRENT_DATETIME(), INTERVAL 15 DAY)