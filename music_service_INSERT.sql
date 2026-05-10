SET search_path TO music_service;

INSERT INTO artist(name)
VALUES 
	('Luna'),
	('Север'),
	('Nova Beat'),
	('Maya');

INSERT INTO genre(genre_name)
VALUES 
	('Pop'),
	('Rock'),
	('Electronic'),
	('Hip-Hop');

INSERT INTO album(title, release_year)
VALUES 
	('Ночные огни', 2019),
	('Городской шум', 2020),
	('My Horizon', 2018),
	('Тихий пульс', 2021);

INSERT INTO collection(title, release_year)
VALUES 
	('Лучшее 2018', 2018),
	('Летний микс', 2019),
	('Хиты 2020 года', 2020),
	('Дорога домой', 2021);

INSERT INTO track(title, duration, album_id)
VALUES 
	('Мой свет', 215, 1),
	('Танец под дождем', 198, 1),
	('Город проснулся', 242, 2),
	('my Rhythn', 231, 2),
	('Ocean Sky', 206, 3),
	('Самый длинный вечер', 305, 3),
	('Тихий пульс', 188, 4),
	('Мой новый день', 226, 4);

INSERT INTO artist_genre(artist_id, genre_id)
VALUES 
	(1, 1),
	(1, 3),
	(2, 2),
	(3, 3),
	(3, 4),
	(4, 1);

INSERT INTO artist_album(artist_id, album_id)
VALUES 
	(1, 1),
	(2, 2),
	(3, 2),
	(4, 3),
	(1, 4),
	(4, 4);

INSERT INTO collection_track(collection_id, track_id)
VALUES 
	(1, 5),
	(1, 6),
	(2, 1),
	(2, 2),
	(2, 5),
	(3, 1),
	(3, 3),
	(3, 4),
	(4, 1),
	(4, 6),
	(4, 8);

-- Добавляю иформацию для наглядного ответа на 4 запрос 4 задания.
INSERT INTO album (id, title, release_year)
VALUES 
	(5, 'Одинокий сигнал', 2022);

INSERT INTO track(id, title, duration, album_id)
VALUES 
	(9, 'Последний маяк', 201, 5);

INSERT INTO artist_album(artist_id, album_id)
VALUES 
	(2, 5);
