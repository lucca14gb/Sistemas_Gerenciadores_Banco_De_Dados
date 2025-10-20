SELECT 
    data_pedido,
    tipo_entrega,
    data_pedido + 
        CASE 
            WHEN tipo_entrega = 'EXPRESSA' THEN 2
            WHEN tipo_entrega = 'NORMAL' THEN 7
            ELSE 15
        END AS data_entrega
FROM pedidos;