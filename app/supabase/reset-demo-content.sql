-- ═══════════════════════════════════════════════════════════════════
--  RESET DEMO / PLACEHOLDER CONTENT
--  Run this in: Supabase Dashboard → SQL Editor → New Query
--
--  Use this ONLY if your database still contains the demo persona and
--  sample projects that shipped with the original setup. It clears the
--  placeholder content so the public site shows empty states (or the
--  "unable to connect" screen) instead of "Alex Mercer" and friends.
--
--  Your real content (once you add it from the admin panel) is kept:
--  the profile is only cleared while it still says "Alex Mercer".
-- ═══════════════════════════════════════════════════════════════════

-- 1. Clear the demo profile (only if it has not been replaced yet).
UPDATE profile
SET name          = '',
    title         = '',
    avatar        = '',
    aim           = '',
    games_published = 0,
    years_active  = 0,
    total_players = '',
    availability  = ''
WHERE id = 1
  AND name = 'Alex Mercer';

-- 2. Remove the sample games.
DELETE FROM games
WHERE title IN ('Neon Abyss 2', 'Stellar Drift', 'Ironclad Siege', 'Voidwalker');

-- 3. Optional: remove the sample tools list.
--    Uncomment only if these rows are still the untouched demo data.
-- DELETE FROM tools
-- WHERE name IN ('Unity', 'Godot', 'Blender', 'FMOD', 'Figma', 'GitHub');

-- 4. Optional: remove empty placeholder rows created by "Add" buttons.
DELETE FROM social_links WHERE url = '' AND label IN ('', 'New Link');
DELETE FROM skills       WHERE name = '' AND logo IN ('', '⚡');
DELETE FROM reviews      WHERE name = '' AND text = '';
DELETE FROM games        WHERE title = '' AND description = '';
