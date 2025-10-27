Thủ Tục : Procedure 

Quy tắc đặt tên bảng temp:
t_bss_"id_Jira"_"tên_cụm_with"
--------------------------------
ON COMMIT DELETE ROWS:

Khi bạn chỉ định ON COMMIT DELETE ROWS, điều này có nghĩa là mọi dữ liệu trong bảng tạm thời sẽ bị xóa ngay lập tức khi một giao dịch được thực hiện (committed).
Điều này có nghĩa là sau mỗi lần commit, bảng tạm thời sẽ không còn dữ liệu, và bạn có thể chèn dữ liệu mới vào bảng tạm thời cho các giao dịch tiếp theo mà không lo bị lẫn lộn với dữ liệu cũ.

ON COMMIT PRESERVE ROWS: Nếu bạn sử dụng tùy chọn này thay vì ON COMMIT DELETE ROWS, dữ liệu trong bảng tạm thời sẽ không bị xóa khi có một giao dịch được commit.
Thay vào đó, dữ liệu sẽ vẫn tồn tại trong bảng tạm thời cho đến khi phiên làm việc kết thúc hoặc bảng tạm thời được xóa.
--------------------------------------------------------------------------------------