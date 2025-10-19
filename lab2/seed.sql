INSERT INTO subscription (type_name, features_description, price) VALUES
('free', 'Ad-supported, limited skips', 0.00),
('premium', 'No ads, unlimited skips, offline listening', 9.99),
('family', 'Premium features for 6 family members', 14.99),
('student', 'Discounted premium plan for students', 4.99);

INSERT INTO users (username, email, country, is_premium, subscription_id) VALUES
('musiclover88', 'musiclover@example.com', 'USA', TRUE, 2),
('dj_dave', 'dave@example.com', 'UK', FALSE, 1),
('family_admin', 'family@example.com', 'Canada', TRUE, 3);

INSERT INTO artist (name, bio, followers_count) VALUES
('The Midnight', 'Synthwave band from Los Angeles.', 500000),
('Futurewave', 'Electronic music producer.', 120000),
('Rock Band Alpha', 'Classic rock revival band.', 75000);

INSERT INTO album (title, release_date, album_type) VALUES
('Endless Summer', '2016-08-16', 'Album'),
('Nocturnal', '2017-10-13', 'Album'),
('Cyberdream', '2020-05-01', 'EP'),
('Rock Revival', '2023-01-15', 'Album');

INSERT INTO genre (name) VALUES
('Synthwave'),
('Electronic'),
('Rock'),
('Ambient');

INSERT INTO track (title, duration_seconds, stream_url, play_count, bitrate_quality, album_id) VALUES
('Vampires', 317, 'http://stream.url/vampires', 1500000, 320, 1),
('Sunset', 320, 'http://stream.url/sunset', 2200000, 320, 1),
('Crystalline', 360, 'http://stream.url/crystalline', 900000, 320, 2),
('Dataflow', 245, 'http://stream.url/dataflow', 450000, 320, 3),
('Highway Thunder', 210, 'http://stream.url/thunder', 120000, 320, 4);

INSERT INTO artist_track (track_id, artist_id) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 3);

INSERT INTO track_genre (track_id, genre_id) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(4, 2),
(5, 3);

INSERT INTO playlist (title, is_public, user_id) VALUES
('Synthwave Favorites', TRUE, 1),
('Workout Mix', TRUE, 2),
('Private Jams', FALSE, 2);

INSERT INTO playlist_track (playlist_id, track_id) VALUES
(1, 1),
(1, 2),
(1, 4),
(2, 4),
(2, 5),
(3, 3);

INSERT INTO listening_history (user_id, track_id, listened_at) VALUES
(1, 1, '2025-10-19 09:15:00'),
(1, 2, '2025-10-19 09:20:00'),
(2, 4, '2025-10-18 18:30:00'),
(2, 5, '2025-10-18 18:34:00'),
(1, 1, '2025-10-17 10:00:00'),
(3, 1, '2025-10-16 12:00:00');