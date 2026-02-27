WITH doominal_crossing AS (
	SELECT * FROM doom UNION SELECT * FROM animal_crossing
)
,	doom_isabelle_mentions AS (
	SELECT * FROM doom WHERE title ~* '^.*an\Sm\Sl\s*cr\S*ng.*$' OR title ~* '^.*is\Sbel.*$'
)
,	animal_crossing_doomguy_mentions AS (
	SELECT * FROM animal_crossing WHERE title ~* '^.*doom.*$' OR title ~* '^.*(doom\s*guy|sl\Sy\Sr).*$'
)
SELECT * FROM doom_isabelle_mentions UNION SELECT * FROM animal_crossing_doomguy_mentions
;