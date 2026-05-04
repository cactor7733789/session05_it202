SELECT driver_id, driver_name, distance_km, trust_score
FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80 -- Hoặc dùng biến số từ Backend truyền vào
ORDER BY 
  distance_km ASC,     -- Ưu tiên 1: Khoảng cách gần nhất (tăng dần)
  trust_score DESC;    -- Ưu tiên 2: Điểm tín nhiệm cao nhất (giảm dần)