create database session5_bt2_db;

use session5_bt2_db;

-- Nỗi đau: Mỗi lần khách hàng tải lại app (refresh), danh sách 5 quán này lại hiển thị ngẫu nhiên các quán từ tít năm ngoái, không cố định và không phải là quán mới nhất.
-- nguyên nhân dẫn đến lỗi sai là vì nó chỉ lấy 5 nhà hàng đầu tiên của bảng nhưng không đồng nghĩa với 5 nhà hàng mới nhất vì thế ta cần phải sắp xếp cố định lại bằng order by created_at desc 

-- câu lệnh viết lại như sau 

select restaurant_name, created_at
from Restaurants
order by created_at desc
limit 5;