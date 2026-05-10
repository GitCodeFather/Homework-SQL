CREATE SCHEMA music_service;

SET search_path TO music_service;

CREATE TABLE artist (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL
);

CREATE TABLE genre (
	id SERIAL PRIMARY KEY,
	genre_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE album (
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL,
	release_year INTEGER NOT NULL CHECK (release_year > 0)
);

CREATE TABLE collection (
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL,
	release_year INTEGER NOT NULL CHECK (release_year > 0)
);

CREATE TABLE track (
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL,
	duration INTEGER NOT NULL CHECK (duration > 0),
	album_id INTEGER NOT NULL REFERENCES album(id)
);

CREATE TABLE artist_genre (
	artist_id INTEGER NOT NULL,
	genre_id INTEGER NOT NULL,
	CONSTRAINT pk_artist_genre PRIMARY KEY (artist_id, genre_id),
	CONSTRAINT fk_artist FOREIGN KEY (artist_id) REFERENCES artist(id) ON DELETE CASCADE,
	CONSTRAINT fk_genre FOREIGN KEY (genre_id) REFERENCES genre(id) ON DELETE CASCADE
);

CREATE TABLE artist_album (
	artist_id INTEGER NOT NULL,
	album_id INTEGER NOT NULL,
	CONSTRAINT pk_artist_album PRIMARY KEY (artist_id, album_id),
	CONSTRAINT fk_artist FOREIGN KEY (artist_id) REFERENCES artist(id) ON DELETE CASCADE,
	CONSTRAINT fk_album FOREIGN KEY (album_id) REFERENCES album(id) ON DELETE CASCADE
);

CREATE TABLE collection_track (
	collection_id INTEGER NOT NULL,
	track_id INTEGER NOT NULL,
	CONSTRAINT pk_collection_track PRIMARY KEY (collection_id, track_id),
	CONSTRAINT fk_collection FOREIGN KEY (collection_id) REFERENCES collection(id) ON DELETE CASCADE,
	CONSTRAINT fk_track FOREIGN KEY (track_id) REFERENCES track(id) ON DELETE CASCADE
);
