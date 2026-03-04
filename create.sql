CREATE TABLE IF NOT EXISTS Artists (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL
);

CREATE TABLE IF NOT EXISTS Genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Artist_Genres (
    artist_id INTEGER REFERENCES Artists(id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES Genres(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE IF NOT EXISTS Albums (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

CREATE TABLE IF NOT EXISTS Tracks (
    id SERIAL PRIMARY KEY,
    album_id INTEGER NOT NULL REFERENCES Albums(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    duration INTEGER CHECK (duration > 0)
);

CREATE TABLE IF NOT EXISTS Artist_Albums (
    artist_id INTEGER REFERENCES Artists(id) ON DELETE CASCADE,
    album_id INTEGER REFERENCES Albums(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE IF NOT EXISTS Collections (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900) 
);

CREATE TABLE IF NOT EXISTS Track_Collections (
    track_id INTEGER REFERENCES Tracks(id) ON DELETE CASCADE,
    collection_id INTEGER REFERENCES Collections(id) ON DELETE CASCADE,
    PRIMARY KEY (track_id, collection_id)
);