CREATE DATABASE FootballManagement;			-- Tạo cơ sở dữ liệu quản lý đá bóng
USE FootballManagement;

CREATE TABLE Players(			-- Tạo bảng Players để lưu trữ thông tin cầu thủ
	PlayerId VARCHAR(10) PRIMARY KEY,
	FullName VARCHAR(100) NOT NULL ,
	DOB DATE,
	Position_vt ENUM('ThuMon', 'HauVe', 'TienVe', 'TienDao'),
	Numberplayer INT NOT NULL
);

CREATE TABLE Matchs(		-- tạo bảng Match lưu trữ thông tin trận đấu
	MatchId VARCHAR(10) PRIMARY KEY,
	MatchName VARCHAR(100) NOT NULL,
	MatchDate DATE,
	Stadium VARCHAR(100)
);

CREATE TABLE MatchPerformance(			-- bảng này dùng để lưu trữ trận đấu
	PlayerId VARCHAR(10),
    FOREIGN KEY(PlayerId) REFERENCES Players(PlayerId), 
	MatchId VARCHAR(10),
    FOREIGN KEY(MatchId) REFERENCES Matchs(Matchid),
	MinutesPlayed INT,
	Goals INT DEFAULT 0
);

INSERT INTO Players		-- thêm dữ liệu cho Players
VALUES
('CT01', 'Dang Van Lam', '1993-08-13', 'ThuMon', 1),
('CT02', 'Que Ngoc Hai', '1993-05-15', 'HauVe', 3),
('CT03', 'Nguyen Quang Hai', '1997-04-12', 'TienVe', 19),
('CT04', 'Nguyen Tien Linh', '1997-10-20', 'TienDao', 22),
('CT05', 'Do Hung Dung', '1993-09-08', 'TienVe', 8);

INSERT INTO Matchs		-- thêm dữ liệu cho matchs
VALUES 
('TD01', 'Viet Nam - Thai Lan', '2023-01-13', 'My Dinh'),
('TD02', 'Viet Nam - Indonesia', '2023-01-09', 'My Dinh'),
('TD03', 'Viet Nam - Malaysia', '2022-12-27', 'My Dinh');

INSERT INTO MatchPerformance		-- thêm dữ liệu cho MatchPer...
VALUES
('CT01', 'TD01', 90, 0),
('CT03', 'TD01', 85, 1),
('CT04', 'TD01', 90, 1),
('CT02', 'TD02', 90, 0),
('CT04', 'TD02', 70, 2),
('CT03', 'TD03', 90, 1),
('CT05', 'TD03', 60, 0);

UPDATE Matchs 		-- cập nhật trận ở mỹ đình thành Thamasat
SET Stadium = 'Thammasat'
WHERE MatchId = 'TD01';

UPDATE MatchPerformance			-- Cập nhật số bàn thắng (Goals) của cầu thủ 'CT04' trong trận đấu 'TD02' thành 3
SET Goals = '3'
WHERE MatchId = 'TD02' AND PlayerId = 'CT04';

DELETE FROM PlayerId 	-- xóa cầu thủ ct05 và trận td03
WHERE PlayerId = 'CT05'
AND MatchId = 'TD03';

SELECT PlayerId, FullName, Position_vt FROM Players  		-- chọn thông tin cầu thủ có vị trí đá là Tiền Đạo
WHERE Position_vt = 'TienDao';

SELECT MatchName, MatchDate FROM Matchs			-- tìm các trận đá ở Mỹ Đình
WHERE Stadium = 'My Dinh';

SELECT PlayerId, MatchId, Goals FROM MatchPerformance 		-- tìm các cầu thủ có số bàn thắng ít nhất là 1
WHERE Goals >= '1';

SELECT FullName FROM Players		-- tìm các cầu thủ có tên Hai trong họ tên
WHERE Players LIKE '%Hai%';

SELECT PlayerId, FullName, DOB, Position_vt, Numberplayer FROM Players		-- chọn các cầu thủ có năm sinh lớn nhất giới hạn là 2 cầu thủ
WHERE DOB <= '1993-08-13';

--hết
