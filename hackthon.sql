create database game_management_system;
use game_management_system;

-- Bảng trò chơi
create table Games (
	game_id VARCHAR(5) primary key, -- Mã trò chơi
    game_name VARCHAR(100) not null unique, -- Tên game
    genre VARCHAR(50) not null, -- Thể loại (MOBA, FPS,...)
    developer VARCHAR(100) not null -- Nhà phát triển
);

-- Bảng trận đấu
create table Matches (
	match_id VARCHAR(5) primary key unique, -- Mã trận đấu
    game_id VARCHAR(5),
    foreign key (game_id) references Games(game_id), -- FK (refs Games)
    arena_name VARCHAR(50) not null, -- Tên nhà thi đấu/Server
    start_time DATETIME default null, -- Giờ bắt đầu
    entry_fee DECIMAL(10, 2) check (entry_fee >= 0) not null
);

create table Players (
	player_id VARCHAR(5) primary key unique, -- Mã người chơi
    nickname VARCHAR(100) not null unique, -- Tên hiển thị trong game
    email VARCHAR(100) not null unique, -- Email người chơi
    rank_level VARCHAR(50) not null, -- Thứ hạng (Bạc, Vàng, Cao Thủ)
    nationality VARCHAR(50) default null
);

create table Registrations (
	reg_id INT primary key auto_increment,
    match_id VARCHAR(5),
    player_id VARCHAR(5),
    foreign key (match_id) references Matches(match_id),
    foreign key (player_id) references Players(player_id),
    team_name VARCHAR(50) not null,
    status VARCHAR(20) default ('Pending')
);

insert into Games (game_id, game_name, genre, developer)
values 
	('G01', 'League of Legends', 'MOBA', 'Riot'),
    ('G02', 'Valorant', 'FPS', 'Riot'),
    ('G03', 'DOTA 2', 'MOBA', 'Valve'),
    ('G04', 'CS2', 'FPS', 'Valve');
    
insert into Matches (match_id, game_id, arena_name, start_time, entry_fee)
values
	('S01', 'G01', 'Stadium A', '2025-11-10 18:00:00', 500000.00),
    ('S02', 'G02', 'Studio B', '2025-11-10 20:00:00', 300000.00),
    ('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', 200000.00),
    ('S04', 'G04', 'Online Server', '2025-11-12 14:00:00', 150000.00);

insert into Players (player_id, nickname, email, rank_level)
values
	('P01', 'Faker', 'faker@t1.com', 'Challenger'),
    ('P02', 'TenZ', 'tenz@sentinels.com', 'Radiant'),
    ('P03', 'S1mple', 'simple@navi.com', 'Global Elite');
    
insert into Registrations (match_id, player_id, team_name, status)
values 
	('S01', 'P01', 'T1', 'Confirmed'),
    ('S02', 'P02', 'Sentinels', 'Confirmed'),
    ('S01', 'P03', 'NAVI', 'Canceled'),
    ('S04', 'P01', 'T1', 'Confirmed'),
    ('S03', 'P02', 'MixTeam', 'Pending');
    
-- Trận đấu 'S01' có quy mô lớn, tăng lệ phí (entry_fee) thêm 15%.
update Matches
set entry_fee = entry_fee * 1.15
where arena_name = 'S01';

-- Cập nhật rank_level của người chơi 'Faker' thành 'Legendary'.
update Players
set rank_level = 'Legendary'
where nickname = 'Faker';

-- Xóa tất cả các đơn đăng ký có trạng thái là 'Canceled'.
delete from Registrations
where status = 'Canceled';

-- Phần 2:  Truy vấn dữ liệu cơ bản
-- Liệt kê các trò chơi thuộc thể loại 'MOBA'.
select *
from Games
where genre = 'MOBA';

-- Lấy thông tin nickname, email của những người chơi có tên chứa ký tự 'e'.
select nickname, email
from Players
where nickname like '%e%';

-- Hiển thị danh sách các trận đấu gồm 
-- match_id, arena_name, start_time, sắp xếp theo start_time giảm dần.
select match_id, arena_name, start_time
from Matches
order by start_time desc;

-- Lấy ra 3 trận đấu có lệ phí (entry_fee) thấp nhất.
select *
from Matches
order by entry_fee asc
limit 3;

-- Hiển thị game_name, genre từ bảng Games, bỏ qua game đầu tiên và lấy 2 game tiếp theo.
select game_name, genre
from Games
limit 2 offset 1;

-- Giảm 20% lệ phí (entry_fee) cho tất cả các trận đấu diễn ra tại 'Online Server'.
update Matches
set entry_fee = entry_fee * 0.8
where arena_name = 'Online Server';

-- Chuyển đổi toàn bộ nickname của người chơi trong bảng Players thành chữ in hoa .
select nickname, upper(nickname)
from Players;

-- Xóa tất cả các trận đấu (Matches) có lệ phí (entry_fee)
-- bằng 0 (nếu có) và đảm bảo các bản ghi liên quan trong bảng Registrations 
-- cũng được xử lý (lưu ý về ràng buộc khóa ngoại).

-- Phần 3:
-- Hiển thị danh sách: reg_id, nickname, game_name và team_name 
-- của các đơn đăng ký có trạng thái 'Confirmed'.


-- Liệt kê tất cả trò chơi (Games) và thời gian thi đấu (start_time) tương ứng. 
-- Hiển thị cả những game chưa có trận đấu nào được xếp lịch.
select g.game_name, m.start_time
from Matches m
right join Games g on m.game_id = g.game_id;

-- Tính tổng số đơn đăng ký theo từng trạng thái (status).
select count(*) total
from Registrations
where status = 'Confirmed';

-- Thống kê số lượng trận đấu mà mỗi người chơi đã đăng ký. Chỉ hiện những người đăng ký từ 2 trận trở lên.

-- Lấy thông tin các trận đấu có lệ phí thấp hơn lệ phí trung bình của tất cả các trận.

-- Hiển thị nickname và rank_level của những người chơi đã đăng ký tham gia game 'League of Legends'.

-- Liệt kê danh sách các trận đấu diễn ra trong tháng 11 năm 2025.
select * from Matches
where start_time between '2025-11-01' and '2025-11-30';