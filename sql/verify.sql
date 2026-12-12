SELECT gs.id, u.username, gs.status, gs.move_count, gs.completion_time_ms
FROM game_sessions gs
JOIN users u ON u.id = gs.user_id;

SELECT COUNT(*) AS completed_runs
FROM game_sessions
WHERE user_id = 1 AND status = 'completed';

SELECT COUNT(*) AS abandoned_runs
FROM game_sessions
WHERE user_id = 1 AND status = 'abandoned';

SELECT skill_rating, games_completed, current_difficulty, win_streak
FROM player_skill
WHERE user_id = 1;