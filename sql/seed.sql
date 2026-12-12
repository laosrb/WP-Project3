INSERT INTO users (username, email, password_hash)
VALUES ('demo_elf', 'elf@example.com', 'seed-hash-not-for-login');

SET @uid = LAST_INSERT_ID();

INSERT INTO profiles (user_id, display_name)
VALUES (@uid, 'Demo Elf');

INSERT INTO preferences (user_id, theme, reduced_motion)
VALUES (@uid, 'day', 0);

INSERT INTO player_skill (user_id)
VALUES (@uid);

INSERT INTO puzzles (name, board_size, difficulty_rating, start_board)
VALUES ('Workshop 4x4', 4, 1, '[1,2,3,4,5,6,7,8,9,10,11,12,13,14,0,15]');

SET @pid = LAST_INSERT_ID();

INSERT INTO achievements (code, name, description)
VALUES ('first_win', 'First Win', 'Complete your first puzzle.');

INSERT INTO gifts (code, name, description)
VALUES ('candy_cane', 'Candy Cane', 'A sweet reward from Santa''s Workshop.');

INSERT INTO power_ups (code, name, description)
VALUES ('magic_hint', 'Magic Hint', 'Briefly highlights the next helpful tile to move.');

INSERT INTO story_chapters (chapter_number, title, body)
VALUES (1, 'The Empty Sleigh',
        'Santa''s sleigh sits empty in the workshop. The elves need your help to put the puzzle pieces back together before Christmas Eve.');

INSERT INTO game_sessions
  (user_id, puzzle_id, started_at, ended_at, move_count,
   completion_time_ms, difficulty_level, status)
VALUES
  (@uid, @pid,
   NOW() - INTERVAL 10 MINUTE, NOW() - INTERVAL 8 MINUTE, 40,
   90000, 1, 'completed');

INSERT INTO game_sessions
  (user_id, puzzle_id, started_at, ended_at, move_count,
   completion_time_ms, difficulty_level, status)
VALUES
  (@uid, @pid,
   NOW() - INTERVAL 5 MINUTE, NOW() - INTERVAL 4 MINUTE, 5,
   NULL, 1, 'abandoned');