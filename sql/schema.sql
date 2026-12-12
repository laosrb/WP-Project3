CREATE TABLE users (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  username VARCHAR(32) NOT NULL,
  email VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_users_username (username),
  UNIQUE KEY uq_users_email (email)
);

CREATE TABLE profiles (
  user_id INT UNSIGNED NOT NULL,
  display_name VARCHAR(64) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id),
  CONSTRAINT fk_profiles_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE
);


CREATE TABLE preferences (
  user_id INT UNSIGNED NOT NULL,
  theme ENUM('day','night') NOT NULL DEFAULT 'day',
  reduced_motion TINYINT(1) NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id),
  CONSTRAINT fk_preferences_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE
);

CREATE TABLE puzzles (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(64) NOT NULL,
  board_size TINYINT UNSIGNED NOT NULL,
  difficulty_rating TINYINT UNSIGNED NOT NULL,
  start_board TEXT NOT NULL,
  solution_path TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT chk_puzzles_board_size
    CHECK (board_size IN (3, 4, 6, 8, 10)),
  CONSTRAINT chk_puzzles_difficulty
    CHECK (difficulty_rating BETWEEN 1 AND 5)
);

CREATE TABLE game_sessions (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  puzzle_id INT UNSIGNED NOT NULL,
  started_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ended_at DATETIME NULL,
  move_count INT UNSIGNED NOT NULL DEFAULT 0,
  completion_time_ms INT UNSIGNED NULL,
  difficulty_level TINYINT UNSIGNED NOT NULL,
  status ENUM('in_progress', 'completed', 'abandoned')
    NOT NULL DEFAULT 'in_progress',

  PRIMARY KEY (id),

  CONSTRAINT fk_sessions_user
    FOREIGN KEY (user_id) REFERENCES users(id),

  CONSTRAINT fk_sessions_puzzle
    FOREIGN KEY (puzzle_id) REFERENCES puzzles(id),

  INDEX idx_sessions_user (user_id),
  INDEX idx_sessions_status (status)
);

CREATE TABLE player_skill (
  user_id INT UNSIGNED NOT NULL,
  skill_rating INT NOT NULL DEFAULT 0,
  current_difficulty TINYINT UNSIGNED NOT NULL DEFAULT 1,
  win_streak INT UNSIGNED NOT NULL DEFAULT 0,
  games_completed INT UNSIGNED NOT NULL DEFAULT 0,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  PRIMARY KEY (user_id),

  CONSTRAINT fk_skill_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

  CONSTRAINT chk_skill_difficulty
    CHECK (current_difficulty BETWEEN 1 AND 5)
);

CREATE TABLE achievements (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(32) NOT NULL,
  name VARCHAR(64) NOT NULL,
  description VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_achievements_code (code)
);

CREATE TABLE user_achievements (
  user_id INT UNSIGNED NOT NULL,
  achievement_id INT UNSIGNED NOT NULL,
  unlocked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, achievement_id),
  CONSTRAINT fk_ua_user
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_ua_achievement
    FOREIGN KEY (achievement_id) REFERENCES achievements(id)
);

CREATE TABLE gifts (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(32) NOT NULL,
  name VARCHAR(64) NOT NULL,
  description VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_gifts_code (code)
);

CREATE TABLE user_gifts (
  user_id INT UNSIGNED NOT NULL,
  gift_id INT UNSIGNED NOT NULL,
  unlocked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, gift_id),
  CONSTRAINT fk_ug_user
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_ug_gift
    FOREIGN KEY (gift_id) REFERENCES gifts(id)
);

CREATE TABLE power_ups (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(32) NOT NULL,
  name VARCHAR(64) NOT NULL,
  description VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_power_ups_code (code)
);

CREATE TABLE user_power_ups (
  user_id INT UNSIGNED NOT NULL,
  power_up_id INT UNSIGNED NOT NULL,
  uses_remaining INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (user_id, power_up_id),
  CONSTRAINT fk_upu_user
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_upu_power_up
    FOREIGN KEY (power_up_id) REFERENCES power_ups(id)
);

CREATE TABLE story_chapters (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  chapter_number TINYINT UNSIGNED NOT NULL,
  title VARCHAR(64) NOT NULL,
  body TEXT NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_story_chapters_number (chapter_number)
);

CREATE TABLE user_story_progress (
  user_id INT UNSIGNED NOT NULL,
  chapter_id INT UNSIGNED NOT NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id),
  CONSTRAINT fk_usp_user
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_usp_chapter
    FOREIGN KEY (chapter_id) REFERENCES story_chapters(id)
);
