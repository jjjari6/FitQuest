-- FitQuest Database Seed Data
-- Version: Prototype 2 (Revised)

-- ============================================
-- USERS
-- ============================================

INSERT INTO users (id, email, created_at) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'alex.fitness@example.com', NOW() - INTERVAL '30 days'),
('550e8400-e29b-41d4-a716-446655440002', 'jordan.strength@example.com', NOW() - INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440003', 'sam.endurance@example.com', NOW() - INTERVAL '7 days');

-- ============================================
-- PROFILES
-- ============================================

INSERT INTO profiles (id, user_id, display_name, current_level, current_xp, lifetime_xp, xp_required_for_next_level, burst_points, endurance_points, total_workouts_completed, current_streak_days, longest_streak_days, created_at) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'AlexFit', 5, 450, 470, 550, 120, 80, 25, 7, 12, NOW() - INTERVAL '30 days'),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'JordanStrong', 3, 150, 150, 250, 45, 30, 8, 3, 5, NOW() - INTERVAL '15 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440003', 'SamEndurance', 1, 25, 25, 100, 10, 5, 1, 1, 1, NOW() - INTERVAL '7 days');

-- ============================================
-- FITNESS ASSESSMENTS
-- ============================================

INSERT INTO fitness_assessments (id, user_id, assessment_date, pushups_2min, situps_2min, squats_2min, pullups_2min, run_440yd_seconds, notes) VALUES
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '28 days', 25, 30, 40, 8, 120.5, 'Initial assessment'),
('770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '7 days', 35, 40, 55, 12, 105.0, 'Progress check - great improvement'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002', NOW() - INTERVAL '14 days', 20, 25, 30, 5, 135.0, 'Starting baseline'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '6 days', 15, 20, 25, 3, 150.0, 'Beginner level');

-- ============================================
-- FITNESS GOALS
-- ============================================

INSERT INTO fitness_goals (id, user_id, goal_type, target_value, current_value, unit, target_date, is_active) VALUES
('880e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'pushups_2min', 50, 35, 'reps', NOW() + INTERVAL '60 days', TRUE),
('880e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'run_440yd', 90, 105, 'seconds', NOW() + INTERVAL '45 days', TRUE),
('880e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002', 'pushups_2min', 30, 20, 'reps', NOW() + INTERVAL '90 days', TRUE),
('880e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440003', 'situps_2min', 30, 20, 'reps', NOW() + INTERVAL '30 days', TRUE);

-- ============================================
-- EXERCISES
-- ============================================

INSERT INTO exercises (id, name, category, muscle_groups, description, difficulty, is_bodyweight, default_reps, default_duration_seconds) VALUES
('990e8400-e29b-41d4-a716-446655440001', 'Push-ups', 'push', ARRAY['chest', 'shoulders', 'triceps'], 'Classic upper body pushing exercise', 'beginner', TRUE, 15, NULL),
('990e8400-e29b-41d4-a716-446655440002', 'Pull-ups', 'pull', ARRAY['back', 'biceps'], 'Upper body pulling exercise', 'intermediate', TRUE, 8, NULL),
('990e8400-e29b-41d4-a716-446655440003', 'Squats', 'legs', ARRAY['quadriceps', 'glutes', 'hamstrings'], 'Lower body compound exercise', 'beginner', TRUE, 20, NULL),
('990e8400-e29b-41d4-a716-446655440004', 'Burpees', 'burst', ARRAY['full_body'], 'High-intensity explosive exercise', 'advanced', TRUE, 10, NULL),
('990e8400-e29b-41d4-a716-446655440005', 'Lunges', 'legs', ARRAY['quadriceps', 'glutes'], 'Single-leg lower body exercise', 'beginner', TRUE, 12, NULL),
('990e8400-e29b-41d4-a716-446655440006', 'Dips', 'push', ARRAY['triceps', 'chest'], 'Triceps and chest exercise', 'intermediate', TRUE, 10, NULL),
('990e8400-e29b-41d4-a716-446655440007', 'Jump Squats', 'burst', ARRAY['legs', 'glutes'], 'Explosive lower body exercise', 'intermediate', TRUE, 15, NULL),
('990e8400-e29b-41d4-a716-446655440008', '440-yard Run', 'endurance', ARRAY['cardio', 'legs'], 'Quarter-mile sprint or run', 'beginner', TRUE, NULL, NULL);

-- ============================================
-- WORKOUT PLANS
-- ============================================

INSERT INTO workout_plans (id, name, description, workout_type, estimated_duration_minutes, required_level, is_public, created_by) VALUES
('aaa0e8400-e29b-41d4-a716-446655440001', 'Upper Body Strength', 'Push and pull exercises for upper body', 'burst', 15, 1, TRUE, NULL),
('aaa0e8400-e29b-41d4-a716-446655440002', 'Running Intervals', 'Interval running for conditioning', 'endurance', 30, 2, TRUE, NULL),
('aaa0e8400-e29b-41d4-a716-446655440003', 'Full Body Power', 'Explosive full body workout', 'burst', 18, 2, TRUE, NULL),
('aaa0e8400-e29b-41d4-a716-446655440004', 'Endurance Circuit', 'Repeated exercise circuits', 'endurance', 35, 3, TRUE, NULL),
('aaa0e8400-e29b-41d4-a716-446655440005', 'Leg Strength', 'Lower body explosive exercises', 'burst', 20, 3, TRUE, NULL);

-- ============================================
-- WORKOUT PLAN EXERCISES
-- ============================================

-- Upper Body Strength (burst)
INSERT INTO workout_plan_exercises (id, workout_plan_id, exercise_id, sequence_order, sets, reps_per_set, rest_seconds) VALUES
('bbb0e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440001', 1, 3, 15, 30),
('bbb0e8400-e29b-41d4-a716-446655440002', 'aaa0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440002', 2, 3, 8, 30),
('bbb0e8400-e29b-41d4-a716-446655440003', 'aaa0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440006', 3, 3, 10, 30);

-- Running Intervals (endurance)
INSERT INTO workout_plan_exercises (id, workout_plan_id, exercise_id, sequence_order, sets, duration_per_set_seconds, rest_seconds) VALUES
('bbb0e8400-e29b-41d4-a716-446655440004', 'aaa0e8400-e29b-41d4-a716-446655440002', '990e8400-e29b-41d4-a716-446655440008', 1, 4, 60, 90);

-- Full Body Power (burst)
INSERT INTO workout_plan_exercises (id, workout_plan_id, exercise_id, sequence_order, sets, reps_per_set, rest_seconds) VALUES
('bbb0e8400-e29b-41d4-a716-446655440005', 'aaa0e8400-e29b-41d4-a716-446655440003', '990e8400-e29b-41d4-a716-446655440004', 1, 4, 8, 45),
('bbb0e8400-e29b-41d4-a716-446655440006', 'aaa0e8400-e29b-41d4-a716-446655440003', '990e8400-e29b-41d4-a716-446655440003', 2, 4, 20, 45),
('bbb0e8400-e29b-41d4-a716-446655440007', 'aaa0e8400-e29b-41d4-a716-446655440003', '990e8400-e29b-41d4-a716-446655440007', 3, 3, 15, 45);

-- Endurance Circuit (endurance)
INSERT INTO workout_plan_exercises (id, workout_plan_id, exercise_id, sequence_order, sets, reps_per_set, rest_seconds) VALUES
('bbb0e8400-e29b-41d4-a716-446655440008', 'aaa0e8400-e29b-41d4-a716-446655440004', '990e8400-e29b-41d4-a716-446655440004', 1, 5, 6, 30),
('bbb0e8400-e29b-41d4-a716-446655440009', 'aaa0e8400-e29b-41d4-a716-446655440004', '990e8400-e29b-41d4-a716-446655440003', 2, 5, 15, 30),
('bbb0e8400-e29b-41d4-a716-446655440010', 'aaa0e8400-e29b-41d4-a716-446655440004', '990e8400-e29b-41d4-a716-446655440001', 3, 5, 12, 30);

-- Leg Strength (burst)
INSERT INTO workout_plan_exercises (id, workout_plan_id, exercise_id, sequence_order, sets, reps_per_set, rest_seconds) VALUES
('bbb0e8400-e29b-41d4-a716-446655440011', 'aaa0e8400-e29b-41d4-a716-446655440005', '990e8400-e29b-41d4-a716-446655440003', 1, 5, 25, 60),
('bbb0e8400-e29b-41d4-a716-446655440012', 'aaa0e8400-e29b-41d4-a716-446655440005', '990e8400-e29b-41d4-a716-446655440005', 2, 4, 15, 60),
('bbb0e8400-e29b-41d4-a716-446655440013', 'aaa0e8400-e29b-41d4-a716-446655440005', '990e8400-e29b-41d4-a716-446655440007', 3, 3, 12, 60);

-- ============================================
-- SCHEDULED WORKOUTS
-- ============================================

INSERT INTO scheduled_workouts (id, user_id, workout_plan_id, scheduled_date, status, created_at) VALUES
('ccc0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '7 days', 'completed', NOW() - INTERVAL '8 days'),
('ccc0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440002', NOW() - INTERVAL '5 days', 'completed', NOW() - INTERVAL '6 days'),
('ccc0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '3 days', 'completed', NOW() - INTERVAL '4 days'),
('ccc0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '1 day', 'completed', NOW() - INTERVAL '2 days'),
('ccc0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440005', NOW() + INTERVAL '1 day', 'pending', NOW()),
('ccc0e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440001', NULL, NOW() + INTERVAL '2 days', 'rest', NOW()),
('ccc0e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440002', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '3 days', 'completed', NOW() - INTERVAL '4 days'),
('ccc0e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440002', 'aaa0e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '1 day', 'missed', NOW() - INTERVAL '2 days'),
('ccc0e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440003', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '1 day', 'completed', NOW() - INTERVAL '2 days');

-- ============================================
-- WORKOUT SESSIONS
-- ============================================

INSERT INTO workout_sessions (id, user_id, workout_plan_id, started_at, completed_at, total_duration_seconds, status) VALUES
('ddd0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '7 days', NOW() - INTERVAL '7 days' + INTERVAL '15 minutes', 900, 'completed'),
('ddd0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440002', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days' + INTERVAL '30 minutes', 1800, 'completed'),
('ddd0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days' + INTERVAL '18 minutes', 1080, 'completed'),
('ddd0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day' + INTERVAL '14 minutes', 840, 'completed'),
('ddd0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440002', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days' + INTERVAL '16 minutes', 960, 'completed'),
('ddd0e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440003', 'aaa0e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day' + INTERVAL '15 minutes', 900, 'completed');

-- Link scheduled workouts to sessions
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440001' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440001';
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440002' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440002';
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440003' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440003';
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440004' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440004';
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440005' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440007';
UPDATE scheduled_workouts SET workout_session_id = 'ddd0e8400-e29b-41d4-a716-446655440006' WHERE id = 'ccc0e8400-e29b-41d4-a716-446655440009';

-- ============================================
-- WORKOUT EXERCISE RESULTS
-- ============================================

-- Session 1: Upper Body Strength
INSERT INTO workout_exercise_results (id, workout_session_id, exercise_id, set_number, reps_completed, completed_at) VALUES
('eee0e8400-e29b-41d4-a716-446655440001', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440001', 1, 15, NOW() - INTERVAL '7 days' + INTERVAL '2 minutes'),
('eee0e8400-e29b-41d4-a716-446655440002', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440001', 2, 14, NOW() - INTERVAL '7 days' + INTERVAL '5 minutes'),
('eee0e8400-e29b-41d4-a716-446655440003', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440001', 3, 12, NOW() - INTERVAL '7 days' + INTERVAL '8 minutes'),
('eee0e8400-e29b-41d4-a716-446655440004', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440002', 1, 8, NOW() - INTERVAL '7 days' + INTERVAL '10 minutes'),
('eee0e8400-e29b-41d4-a716-446655440005', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440002', 2, 7, NOW() - INTERVAL '7 days' + INTERVAL '12 minutes'),
('eee0e8400-e29b-41d4-a716-446655440006', 'ddd0e8400-e29b-41d4-a716-446655440001', '990e8400-e29b-41d4-a716-446655440002', 3, 6, NOW() - INTERVAL '7 days' + INTERVAL '14 minutes');

-- Session 2: Running Intervals
INSERT INTO workout_exercise_results (id, workout_session_id, exercise_id, set_number, duration_seconds, completed_at) VALUES
('eee0e8400-e29b-41d4-a716-446655440007', 'ddd0e8400-e29b-41d4-a716-446655440002', '990e8400-e29b-41d4-a716-446655440008', 1, 55, NOW() - INTERVAL '5 days' + INTERVAL '1 minutes'),
('eee0e8400-e29b-41d4-a716-446655440008', 'ddd0e8400-e29b-41d4-a716-446655440002', '990e8400-e29b-41d4-a716-446655440008', 2, 58, NOW() - INTERVAL '5 days' + INTERVAL '8 minutes'),
('eee0e8400-e29b-41d4-a716-446655440009', 'ddd0e8400-e29b-41d4-a716-446655440002', '990e8400-e29b-41d4-a716-446655440008', 3, 60, NOW() - INTERVAL '5 days' + INTERVAL '15 minutes'),
('eee0e8400-e29b-41d4-a716-446655440010', 'ddd0e8400-e29b-41d4-a716-446655440002', '990e8400-e29b-41d4-a716-446655440008', 4, 62, NOW() - INTERVAL '5 days' + INTERVAL '22 minutes');

-- ============================================
-- XP TRANSACTIONS
-- ============================================

INSERT INTO xp_transactions (id, user_id, amount, transaction_type, source, reference_id, reference_type, balance_after, lifetime_balance_after, notes) VALUES
('fee0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 25, 'workout_completion', 'burst_workout', 'ddd0e8400-e29b-41d4-a716-446655440001', 'workout_session', 25, 25, 'Upper Body Strength'),
('fee0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 50, 'workout_completion', 'endurance_workout', 'ddd0e8400-e29b-41d4-a716-446655440002', 'workout_session', 75, 75, 'Running Intervals'),
('fee0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 30, 'workout_completion', 'burst_workout', 'ddd0e8400-e29b-41d4-a716-446655440003', 'workout_session', 105, 105, 'Full Body Power'),
('fee0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 25, 'workout_completion', 'burst_workout', 'ddd0e8400-e29b-41d4-a716-446655440004', 'workout_session', 130, 130, 'Upper Body Strength'),
('fee0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', -10, 'penalty', 'missed_workout', NULL, 'manual_adjustment', 120, 130, 'Streak penalty - lifetime preserved'),
('fee0e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440001', 5, 'achievement', 'first_workout', NULL, 'achievement', 125, 135, 'First workout achievement'),
('fee0e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440001', 25, 'achievement', 'streak_milestone', NULL, 'achievement', 150, 160, 'Day 5 streak milestone'),
('fee0e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440002', 25, 'workout_completion', 'burst_workout', 'ddd0e8400-e29b-41d4-a716-446655440005', 'workout_session', 25, 25, 'Upper Body Strength'),
('fee0e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440003', 25, 'workout_completion', 'burst_workout', 'ddd0e8400-e29b-41d4-a716-446655440006', 'workout_session', 25, 25, 'Upper Body Strength');

-- ============================================
-- LEVEL DEFINITIONS
-- ============================================

INSERT INTO level_definitions (level, xp_threshold, title, description, avatar_unlocks) VALUES
(1, 0, 'Beginner', 'Starting your fitness journey', ARRAY['basic_hair', 'basic_clothing']),
(2, 100, 'Novice', 'Building foundation', ARRAY['intermediate_hair', 'athletic_clothing']),
(3, 250, 'Apprentice', 'Gaining momentum', ARRAY['advanced_hair', 'sporty_clothing']),
(4, 500, 'Athlete', 'Dedicated fitness enthusiast', ARRAY['premium_hair', 'premium_clothing']),
(5, 1000, 'Champion', 'Fitness mastery in progress', ARRAY['champion_hair', 'champion_clothing', 'basic_accessories']),
(6, 2000, 'Master', 'Expert level fitness', ARRAY['master_hair', 'master_clothing', 'advanced_accessories']),
(7, 3500, 'Legend', 'Fitness legend status', ARRAY['legendary_hair', 'legendary_clothing', 'legendary_accessories']),
(8, 5000, 'Elite', 'Elite fitness performer', ARRAY['elite_hair', 'elite_clothing', 'elite_accessories']),
(9, 7500, 'Grandmaster', 'Peak fitness achievement', ARRAY['grandmaster_hair', 'grandmaster_clothing', 'grandmaster_accessories']),
(10, 10000, 'Ultimate', 'Ultimate fitness champion', ARRAY['ultimate_hair', 'ultimate_clothing', 'ultimate_accessories']);

-- ============================================
-- XP AWARD CONFIGURATIONS
-- ============================================

INSERT INTO xp_award_configs (id, award_type, source, base_amount, difficulty_multiplier, is_active) VALUES
('f10e8400-e29b-41d4-a716-446655440001', 'workout_completion', 'burst_workout', 25, 1.2, TRUE),
('f10e8400-e29b-41d4-a716-446655440002', 'workout_completion', 'endurance_workout', 50, 1.0, TRUE),
('f10e8400-e29b-41d4-a716-446655440003', 'achievement', 'first_workout', 5, 1.0, TRUE),
('f10e8400-e29b-41d4-a716-446655440004', 'achievement', 'streak_milestone', 25, 1.0, TRUE),
('f10e8400-e29b-41d4-a716-446655440005', 'penalty', 'missed_workout', -10, 1.0, TRUE);

-- ============================================
-- ACHIEVEMENT DEFINITIONS
-- ============================================

INSERT INTO achievement_definitions (id, name, description, category, requirement_type, requirement_value, milestone_value, xp_reward, burst_point_reward, endurance_point_reward, is_permanent) VALUES
('f20e8400-e29b-41d4-a716-446655440001', 'First Steps', 'Complete your first workout', 'workouts', 'total_workouts', 1, NULL, 10, 5, 5, TRUE),
('f20e8400-e29b-41d4-a716-446655440002', 'Week Warrior', 'Complete 7 workouts in a week', 'workouts', 'weekly_workouts', 7, NULL, 50, 25, 25, TRUE),
('f20e8400-e29b-41d4-a716-446655440003', 'Streak: Day 1', 'Workout 1 day in a row', 'streak', 'streak_days', 1, 1, 5, 3, 3, TRUE),
('f20e8400-e29b-41d4-a716-446655440004', 'Streak: Day 5', 'Workout 5 days in a row', 'streak', 'streak_days', 5, 5, 25, 15, 15, TRUE),
('f20e8400-e29b-41d4-a716-446655440005', 'Streak: Day 10', 'Workout 10 days in a row', 'streak', 'streak_days', 10, 10, 50, 30, 30, TRUE),
('f20e8400-e29b-41d4-a716-446655440006', 'Streak: Day 15', 'Workout 15 days in a row', 'streak', 'streak_days', 15, 15, 75, 45, 45, TRUE),
('f20e8400-e29b-41d4-a716-446655440007', 'Streak: Day 20', 'Workout 20 days in a row', 'streak', 'streak_days', 20, 20, 100, 60, 60, TRUE),
('f20e8400-e29b-41d4-a716-446655440008', 'Streak: Day 25', 'Workout 25 days in a row', 'streak', 'streak_days', 25, 25, 125, 75, 75, TRUE),
('f20e8400-e29b-41d4-a716-446655440009', 'Streak: Day 30', 'Workout 30 days in a row', 'streak', 'streak_days', 30, 30, 150, 90, 90, TRUE),
('f20e8400-e29b-41d4-a716-446655440010', 'Level Up!', 'Reach Level 5', 'level', 'level_reached', 5, NULL, 30, 20, 10, TRUE);

-- ============================================
-- USER ACHIEVEMENTS
-- ============================================

INSERT INTO user_achievements (id, user_id, achievement_id, earned_at, is_permanent) VALUES
('f30e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'f20e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '7 days', TRUE),
('f30e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'f20e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '7 days', TRUE),
('f30e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'f20e8400-e29b-41d4-a716-446655440004', NOW() - INTERVAL '5 days', TRUE),
('f30e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'f20e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '3 days', TRUE),
('f30e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440003', 'f20e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '1 day', TRUE);

-- ============================================
-- CURRENCY TRANSACTIONS
-- ============================================

INSERT INTO currency_transactions (id, user_id, currency_type, amount, transaction_type, source, reference_id, reference_type, balance_after, notes) VALUES
('f40e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'burst', 15, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440001', 'workout_session', 15, 'Burst workout reward'),
('f40e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'endurance', 25, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440002', 'workout_session', 25, 'Endurance workout reward'),
('f40e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'burst', 20, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440003', 'workout_session', 35, 'Burst workout reward'),
('f40e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 'burst', 15, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440004', 'workout_session', 50, 'Burst workout reward'),
('f40e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'burst', 30, 'reward', 'achievement', 'f30e8400-e29b-41d4-a716-446655440002', 'user_achievement', 80, 'Day 5 Streak achievement reward'),
('f40e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440001', 'endurance', 30, 'reward', 'achievement', 'f30e8400-e29b-41d4-a716-446655440002', 'user_achievement', 55, 'Day 5 Streak achievement reward'),
('f40e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440001', 'burst', -40, 'purchase', 'store_purchase', NULL, 'store_item', 40, 'Purchased avatar customization'),
('f40e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440002', 'burst', 15, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440005', 'workout_session', 15, 'Burst workout reward'),
('f40e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440003', 'burst', 15, 'reward', 'workout_completion', 'ddd0e8400-e29b-41d4-a716-446655440006', 'workout_session', 15, 'Burst workout reward');

-- ============================================
-- STORE ITEMS
-- ============================================

INSERT INTO store_items (id, name, description, item_category, preview_image_url, required_currency, price, minimum_level, is_available, reward_method) VALUES
('f50e8400-e29b-41d4-a716-446655440001', 'Athletic Headband', 'Sporty headband for your avatar', 'accessory', '/images/headband.png', 'burst', 20, 1, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440002', 'Energy Boost', 'Temporary endurance boost', 'consumable', '/images/energy.png', 'endurance', 30, 2, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440003', 'Cool Headphones', 'Stylish headphones accessory', 'accessory', '/images/headphones.png', 'burst', 40, 3, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440004', 'XP Boost', 'Temporary XP multiplier', 'consumable', '/images/xpboost.png', 'endurance', 50, 4, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440005', 'Designer Shirt', 'Premium clothing item', 'clothing_top', '/images/shirt.png', 'burst', 60, 5, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440006', 'Running Shoes', 'Performance footwear', 'clothing_bottom', '/images/shoes.png', 'endurance', 55, 3, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440007', 'Smart Watch', 'Tech accessory', 'accessory', '/images/watch.png', 'burst', 80, 6, TRUE, 'purchasable'),
('f50e8400-e29b-41d4-a716-446655440008', 'Basic Hair Style', 'Starting hairstyle', 'hair', '/images/hair_basic.png', 'burst', 0, 1, TRUE, 'unlockable');

-- ============================================
-- INVENTORY ITEMS
-- ============================================

INSERT INTO inventory_items (id, user_id, store_item_id, acquired_at, acquisition_method) VALUES
('f60e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'f50e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '6 days', 'purchase'),
('f60e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'f50e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '4 days', 'purchase'),
('f60e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'f50e8400-e29b-41d4-a716-446655440006', NOW() - INTERVAL '2 days', 'purchase'),
('f60e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'f50e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '2 days', 'purchase'),
('f60e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440003', 'f50e8400-e29b-41d4-a716-446655440008', NOW() - INTERVAL '1 day', 'reward');

-- ============================================
-- AVATARS
-- ============================================

INSERT INTO avatars (id, user_id, gender_presentation, body_type, skin_tone) VALUES
('f70e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'male', 'athletic', 'medium'),
('f70e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'female', 'lean', 'light'),
('f70e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440003', 'male', 'muscular', 'dark');

-- ============================================
-- AVATAR CUSTOMIZATIONS
-- ============================================

INSERT INTO avatar_customizations (id, avatar_id, customization_type, customization_value, color, has_tattoo, tattoo_design, tattoo_location, required_level) VALUES
('f80e8400-e29b-41d4-a716-446655440001', 'f70e8400-e29b-41d4-a716-446655440001', 'hair', 'short_spiky', 'brown', FALSE, NULL, NULL, 1),
('f80e8400-e29b-41d4-a716-446655440002', 'f70e8400-e29b-41d4-a716-446655440001', 'clothing_top', 'athletic_tank', 'blue', FALSE, NULL, NULL, 1),
('f80e8400-e29b-41d4-a716-446655440003', 'f70e8400-e29b-41d4-a716-446655440001', 'clothing_bottom', 'athletic_shorts', 'black', TRUE, 'tribal', 'arm', 1),
('f80e8400-e29b-41d4-a716-446655440004', 'f70e8400-e29b-41d4-a716-446655440002', 'hair', 'medium_length', 'blonde', FALSE, NULL, NULL, 1),
('f80e8400-e29b-41d4-a716-446655440005', 'f70e8400-e29b-41d4-a716-446655440002', 'clothing_top', 'basic_tshirt', 'white', FALSE, NULL, NULL, 1),
('f80e8400-e29b-41d4-a716-446655440006', 'f70e8400-e29b-41d4-a716-446655440003', 'hair', 'buzz_cut', 'black', FALSE, NULL, NULL, 1),
('f80e8400-e29b-41d4-a716-446655440007', 'f70e8400-e29b-41d4-a716-446655440003', 'clothing_top', 'sporty_jersey', 'green', FALSE, NULL, NULL, 1);

-- ============================================
-- EQUIPMENT SLOTS
-- ============================================

INSERT INTO equipment_slots (id, slot_name, display_name, allowed_item_categories) VALUES
('f90e8400-e29b-41d4-a716-446655440001', 'head', 'Head', ARRAY['accessory']),
('f90e8400-e29b-41d4-a716-446655440002', 'chest', 'Chest', ARRAY['clothing_top', 'accessory']),
('f90e8400-e29b-41d4-a716-446655440003', 'legs', 'Legs', ARRAY['clothing_bottom']),
('f90e8400-e29b-41d4-a716-446655440004', 'wrist', 'Wrist', ARRAY['accessory']);

-- ============================================
-- EQUIPPED ITEMS
-- ============================================

INSERT INTO equipped_items (id, user_id, equipment_slot_id, inventory_item_id) VALUES
('faaa0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'f90e8400-e29b-41d4-a716-446655440001', 'f60e8400-e29b-41d4-a716-446655440001'),
('faaa0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'f90e8400-e29b-41d4-a716-446655440003', 'f60e8400-e29b-41d4-a716-446655440003');

-- ============================================
-- NOTIFICATIONS
-- ============================================

INSERT INTO notifications (id, user_id, title, message, notification_type, is_read, reference_id, reference_type) VALUES
('fbb0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'Level Up!', 'You reached Level 5! New avatar options unlocked.', 'level_up', FALSE, NULL, NULL),
('fbb0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'Achievement Unlocked', 'You earned the Day 5 Streak badge!', 'achievement', FALSE, 'f30e8400-e29b-41d4-a716-446655440002', 'user_achievement'),
('fbb0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'Avatar Customization', 'New hair styles are now available!', 'avatar_unlock', TRUE, NULL, NULL),
('fbb0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'First Workout Complete', 'Great job on your first workout!', 'achievement', FALSE, 'f30e8400-e29b-41d4-a716-446655440002', 'user_achievement'),
('fbb0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', 'Welcome to FitQuest', 'Start your fitness journey today!', 'reminder', FALSE, NULL, NULL);

-- ============================================
-- USER SETTINGS
-- ============================================

INSERT INTO user_settings (id, user_id, setting_key, setting_value) VALUES
('fcc0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'notification_enabled', 'true'),
('fcc0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'reminder_time', '08:00'),
('fcc0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'preferred_workout_type', 'burst'),
('fcc0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'notification_enabled', 'true'),
('fcc0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440002', 'reminder_time', '07:30'),
('fcc0e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440003', 'notification_enabled', 'false'),
('fcc0e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440003', 'preferred_workout_type', 'endurance');

-- ============================================
-- PENALTY CONFIGURATIONS
-- ============================================

INSERT INTO penalty_configs (id, penalty_type, penalty_value, miss_threshold, is_active) VALUES
('fdd0e8400-e29b-41d4-a716-446655440001', 'xp_penalty', -10, 2, TRUE);
