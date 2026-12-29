
USE verdy_express;

-- 1. VERIFICAR QUANTIDADE DE REGISTROS

SELECT 'Endereco' AS tabela, COUNT(*) AS total FROM Endereco
UNION ALL
SELECT 'Loja', COUNT(*) FROM Loja
UNION ALL
SELECT 'Motoboy', COUNT(*) FROM Motoboy
UNION ALL
SELECT 'Administrador', COUNT(*) FROM Administrador
UNION ALL
SELECT 'Endereco_Loja', COUNT(*) FROM Endereco_Loja
UNION ALL
SELECT 'Entrega', COUNT(*) FROM Entrega
UNION ALL
SELECT 'Mensagem', COUNT(*) FROM Mensagem
UNION ALL
SELECT 'Comprovante', COUNT(*) FROM Comprovante
UNION ALL
SELECT 'Avaliacao', COUNT(*) FROM Avaliacao
UNION ALL
SELECT 'Pagamento', COUNT(*) FROM Pagamento
UNION ALL
SELECT 'Ocorrencia', COUNT(*) FROM Ocorrencia
UNION ALL
SELECT 'Localizacao', COUNT(*) FROM Localizacao;


-- 2. CONSULTAR TODAS AS LOJAS E SEUS ENDERECOS

SELECT
    l.id_loja,
    l.razao_social,
    l.nome_fantasia,
    l.cnpj,
    l.email,
    l.telefone,
    e.rua,
    e.numero,
    e.bairro,
    e.cep,
    l.statu
FROM Loja l
LEFT JOIN Endereco e
    ON l.fk_endereco = e.id_endereco;


-- 3. CONSULTAR TODOS OS MOTObOYS

SELECT
    id_motoboy,
    nome,
    cpf,
    email,
    telefone,
    placa,
    disponibilidade,
    avaliacao,
    status_cadastro
FROM Motoboy;


-- 4. CONSULTAR MOTObOYS DISPONIVEIS E APROVADOS

SELECT *
FROM Motoboy
WHERE disponibilidade = TRUE
AND status_cadastro = 'Aprovado';


-- 5. CONSULTAR ENDERECOS CADASTRADOS POR LOJA

SELECT
    l.nome_fantasia,
    el.id_endereco_loja,
    el.descricao,
    el.principal,
    e.rua,
    e.numero,
    e.bairro,
    e.cep
FROM Endereco_Loja el
JOIN Loja l
    ON el.id_loja = l.id_loja
JOIN Endereco e
    ON el.id_endereco = e.id_endereco;


-- 6. CONSULTAR TODAS AS ENTREGAS

SELECT
    e.id_entrega,
    l.nome_fantasia AS loja,
    m.nome AS motoboy,
    e.nome_destinatario,
    e.telefone_destinatario,
    e.tipo_produto,
    e.data_solicitacao,
    e.data_agendamento,
    e.valor,
    e.distancia,
    e.status
FROM Entrega e
JOIN Loja l
    ON e.fk_loja = l.id_loja
LEFT JOIN Motoboy m
    ON e.fk_motoboy = m.id_motoboy;


-- 7. CONSULTAR ENDERECOS DE COLETA E DESTINO

SELECT
    e.id_entrega,
    ec.rua AS rua_coleta,
    ec.numero AS numero_coleta,
    ec.bairro AS bairro_coleta,
    ed.rua AS rua_destino,
    ed.numero AS numero_destino,
    ed.bairro AS bairro_destino
FROM Entrega e
JOIN Endereco_Loja el
    ON e.fk_endereco_coleta = el.id_endereco_loja
JOIN Endereco ec
    ON el.id_endereco = ec.id_endereco
JOIN Endereco ed
    ON e.id_endereco_destino = ed.id_endereco;


-- 8. CONSULTAR ENTREGAS PENDENTES

SELECT *
FROM Entrega
WHERE status = 'Pendente';


-- 9. CONSULTAR ENTREGAS EM ANDAMENTO

SELECT *
FROM Entrega
WHERE status = 'Em andamento';


-- 10. CONSULTAR ENTREGAS AGENDADAS

SELECT *
FROM Entrega
WHERE status = 'Agendada'
ORDER BY data_agendamento;


-- 11. CONSULTAR ENTREGAS CONCLUIDAS

SELECT *
FROM Entrega
WHERE status = 'Concluída';


-- 12. CONSULTAR ENTREGAS SEM MOTObOY

SELECT *
FROM Entrega
WHERE fk_motoboy IS NULL;


-- 13. CONSULTAR MENSAGENS POR ENTREGA

SELECT
    m.id_mensagem,
    m.id_entrega,
    m.remetente,
    m.conteudo,
    m.data_envio,
    m.visualizada
FROM Mensagem m
ORDER BY m.id_entrega, m.data_envio;


-- 14. CONSULTAR MENSAGENS NAO VISUALIZADAS

SELECT *
FROM Mensagem
WHERE visualizada = FALSE;


-- 15. CONSULTAR COMPROVANTES

SELECT
    c.id_comprovante,
    c.id_entrega,
    c.foto,
    c.latitude,
    c.longitude,
    c.codigo_verificacao,
    c.confirmacao_destinatario,
    c.data_confirmacao
FROM Comprovante c;


-- 16. CONSULTAR ENTREGAS SEM COMPROVANTE

SELECT e.id_entrega, e.status
FROM Entrega e
LEFT JOIN Comprovante c
    ON e.id_entrega = c.id_entrega
WHERE c.id_comprovante IS NULL;


-- 17. CONSULTAR AVALIACOES

SELECT
    a.id_avaliacao,
    e.id_entrega,
    l.nome_fantasia,
    a.nota,
    a.comentario,
    a.data_avaliacao
FROM Avaliacao a
JOIN Entrega e
    ON a.id_entrega = e.id_entrega
JOIN Loja l
    ON e.fk_loja = l.id_loja;


-- 18. CONSULTAR MEDIA DE AVALIACAO DOS MOTOBOYS
-- A consulta considera as avaliações das entregas associadas a cada motoboy.

SELECT
    m.id_motoboy,
    m.nome,
    AVG(a.nota) AS media_avaliacao
FROM Motoboy m
LEFT JOIN Entrega e
    ON m.id_motoboy = e.fk_motoboy
LEFT JOIN Avaliacao a
    ON e.id_entrega = a.id_entrega
GROUP BY m.id_motoboy, m.nome;


-- 19. CONSULTAR PAGAMENTOS

SELECT
    p.id_pagamento,
    p.id_entrega,
    p.valor_total,
    p.taxa_plataforma,
    p.forma_pagamento,
    p.status_pagamento,
    p.data_pagamento
FROM Pagamento p;


-- 20. CONSULTAR PAGAMENTOS PENDENTES

SELECT *
FROM Pagamento
WHERE status_pagamento = 'Pendente';


-- 21. CONSULTAR OCORRENCIAS

SELECT
    o.id_ocorrencia,
    o.id_entrega,
    o.descricao,
    o.tipo_ocorrencia,
    o.status,
    o.data_abertura
FROM Ocorrencia o;


-- 22. CONSULTAR OCORRENCIAS ABERTAS

SELECT *
FROM Ocorrencia
WHERE status = 'Aberta';


-- 23. CONSULTAR HISTORICO DE LOCALIZACAO

SELECT
    l.id_localizacao,
    m.nome AS motoboy,
    l.id_entrega,
    l.latitude,
    l.longitude,
    l.data_registro
FROM Localizacao l
JOIN Motoboy m
    ON l.id_motoboy = m.id_motoboy
ORDER BY l.data_registro DESC;


-- 24. IDENTIFICAR ENTREGAS COM VALORES INVALIDOS

SELECT *
FROM Entrega
WHERE valor IS NULL
OR valor <= 0
OR distancia IS NULL
OR distancia <= 0;


-- 25. IDENTIFICAR ENTREGAS COM DATA DE AGENDAMENTO INVALIDA

SELECT *
FROM Entrega
WHERE status = 'Agendada'
AND data_agendamento IS NULL;


-- 26. IDENTIFICAR LOJAS SEM ENDERECO

SELECT
    l.id_loja,
    l.nome_fantasia
FROM Loja l
LEFT JOIN Endereco e
    ON l.fk_endereco = e.id_endereco
WHERE e.id_endereco IS NULL;


-- 27. IDENTIFICAR MOTObOYS SEM CADASTRO APROVADO

SELECT *
FROM Motoboy
WHERE status_cadastro <> 'Aprovado';


-- 28. CONSULTAR RESUMO FINANCEIRO

SELECT
    COUNT(*) AS total_pagamentos,
    SUM(valor_total) AS valor_total,
    SUM(taxa_plataforma) AS total_taxas,
    SUM(CASE WHEN status_pagamento = 'Pago'
        THEN valor_total ELSE 0 END) AS total_pago,
    SUM(CASE WHEN status_pagamento = 'Pendente'
        THEN valor_total ELSE 0 END) AS total_pendente
FROM Pagamento;


-- 29. CONSULTAR QUANTIDADE DE ENTREGAS POR STATUS

SELECT
    status,
    COUNT(*) AS quantidade
FROM Entrega
GROUP BY status;


-- 30. CONSULTAR HISTORICO COMPLETO DE UMA ENTREGA

SELECT
    e.id_entrega,
    e.status,
    l.nome_fantasia AS loja,
    m.nome AS motoboy,
    msg.conteudo AS mensagem,
    p.status_pagamento,
    o.descricao AS ocorrencia
FROM Entrega e
JOIN Loja l
    ON e.fk_loja = l.id_loja
LEFT JOIN Motoboy m
    ON e.fk_motoboy = m.id_motoboy
LEFT JOIN Mensagem msg
    ON e.id_entrega = msg.id_entrega
LEFT JOIN Pagamento p
    ON e.id_entrega = p.id_entrega
LEFT JOIN Ocorrencia o
    ON e.id_entrega = o.id_entrega
ORDER BY e.id_entrega;
