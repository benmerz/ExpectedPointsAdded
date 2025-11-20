select rusher_player_id,rusher_player_name,ydstogo,yards_gained
from plays
where rush_attempt=1;


select ydstogo,avg(yards_gained) as avg_yards
from plays
where rush_attempt=1
group by ydstogo;


-- Plays enumerated within each week starting at 1
-- BUF-only plays with per-week sequential numbering (BUF games only)
SELECT
	week,
	ROW_NUMBER() OVER (
		PARTITION BY week
		ORDER BY play_id
	) AS buf_play_number_in_week,
	play_id,
	home_team,
	away_team,
	posteam,
	epa
FROM plays
WHERE home_team = 'BUF'
   OR away_team = 'BUF'
   OR posteam = 'BUF'
ORDER BY week, buf_play_number_in_week;