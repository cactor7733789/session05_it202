SELECT 
    customer_name AS Ten_Khách_Hàng,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc'      -- Xử lý bẫy NULL trước
        WHEN total_orders > 500 THEN 'Kim Cương'  -- Nhánh cao nhất
        WHEN total_orders >= 100 THEN 'Vàng'      -- Nhánh trung gian (từ 100 đến 500)
        ELSE 'Bạc'                                -- Các trường hợp còn lại (< 100)
    END AS Xep_Hang
FROM Users;