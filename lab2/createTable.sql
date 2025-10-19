CREATE TYPE subscription_type AS ENUM ('free', 'premium', 'family', 'student');

CREATE TABLE subscription (
    subscription_id SERIAL PRIMARY KEY,
    type_name subscription_type NOT NULL UNIQUE,
    features_description TEXT,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0.00)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    country VARCHAR(75),
    is_premium BOOLEAN NOT NULL DEFAULT FALSE,
    subscription_id INT,
    FOREIGN KEY (subscription_id) REFERENCES subscription(subscription_id)
);

CREATE TABLE album (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_date DATE,
    album_type VARCHAR(50)
);

CREATE TABLE track (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_seconds INT NOT NULL CHECK (duration_seconds > 0),
    stream_url VARCHAR(255) UNIQUE,
    play_count BIGINT DEFAULT 0 CHECK (play_count >= 0),
    bitrate_quality SMALLINT CHECK (bitrate_quality > 0),
    album_id INT,
    FOREIGN KEY (album_id) REFERENCES album(album_id)
);

CREATE TABLE playlist (
    playlist_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    creation_date DATE DEFAULT CURRENT_DATE,
    is_public BOOLEAN NOT NULL DEFAULT TRUE,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE playlist_track (
    playlist_id INT NOT NULL,
    track_id INT NOT NULL,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id) REFERENCES playlist(playlist_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id)
);

CREATE TABLE listening_history (
    user_id INT NOT NULL,
    track_id INT NOT NULL,
    listened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, track_id, listened_at),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id) 
);

CREATE TABLE artist (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    followers_count BIGINT DEFAULT 0 CHECK (followers_count >= 0)
);

CREATE TABLE artist_track (
    track_id INT NOT NULL,
    artist_id INT NOT NULL,
    PRIMARY KEY (track_id, artist_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id),
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
);

CREATE TABLE genre (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE track_genre (
    track_id INT NOT NULL,
    genre_id INT NOT NULL,
    PRIMARY KEY (track_id, genre_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id),
    FOREIGN KEY (genre_id) REFERENCES genre(genre_id) 
);