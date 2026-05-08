-- Ví dụ: Where id NOT IN (1, 2, NULL) --> Where id NOT IN (1, 2, Null) mySQL sẽ bắt đầu so sánh và đưa ra kết quả id Not In 1 => TRUE AND id Not In 2 => TRUE AND id Not In NULL => UNKNOWN. True AND TRUE AND UNKNOWN = UNKNOWN
--  mà Where chỉ giữ lại TRUE mà kết quả là Unknown nên tất cả dòng đều bị loại -> có thể trả về 0 kết quả dẫn đến việc toàn bộ truy vấn bên ngoài sụp đổ

--  Để code sống sót qua được các đợt rác dữ liệu NULL sau này, bạn phải vá một mệnh đề gì vào ngay bên trong Subquery? --> Phải thêm mệnh đề 'IS NOT NULL' -> Where id NOT IN (SELECT course_id FROM enrollments WHERE course_id IS NOT NULL);

-- Viết câu lệnh với NOT EXISTS: 
SELECT *
FROM Courses c
WHERE NOT EXISTS (SELECT * FROM enrollments e WHERE e.course_id = c.id);