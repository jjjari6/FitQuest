-- FitQuest Row Level Security Policies
-- Version: Prototype 2 (Revised)

-- ============================================
-- ENABLE RLS ON USER-OWNED TABLES
-- ============================================

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE fitness_assessments ENABLE ROW LEVEL SECURITY;
ALTER TABLE fitness_goals ENABLE ROW LEVEL SECURITY;
ALTER TABLE scheduled_workouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_exercise_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE xp_transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE currency_transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventory_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE avatars ENABLE ROW LEVEL SECURITY;
ALTER TABLE avatar_customizations ENABLE ROW LEVEL SECURITY;
ALTER TABLE equipped_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_settings ENABLE ROW LEVEL SECURITY;

-- Note: RLS is NOT enabled on tables that should be publicly accessible:
-- - users (managed by auth system)
-- - exercises (public workout library)
-- - workout_plans (public workout plans)
-- - workout_plan_exercises (public workout plan details)
-- - level_definitions (public level progression data)
-- - xp_award_configs (public XP award configuration)
-- - achievement_definitions (public achievement definitions)
-- - store_items (public store catalog)
-- - equipment_slots (public equipment slot definitions)
-- - penalty_configs (public penalty configuration)

-- ============================================
-- PROFILES POLICIES
-- ============================================

CREATE POLICY "Users can view own profile"
    ON profiles FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own profile"
    ON profiles FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own profile"
    ON profiles FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own profile"
    ON profiles FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- FITNESS ASSESSMENTS POLICIES
-- ============================================

CREATE POLICY "Users can view own fitness assessments"
    ON fitness_assessments FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own fitness assessments"
    ON fitness_assessments FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own fitness assessments"
    ON fitness_assessments FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own fitness assessments"
    ON fitness_assessments FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- FITNESS GOALS POLICIES
-- ============================================

CREATE POLICY "Users can view own fitness goals"
    ON fitness_goals FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own fitness goals"
    ON fitness_goals FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own fitness goals"
    ON fitness_goals FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own fitness goals"
    ON fitness_goals FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- SCHEDULED WORKOUTS POLICIES
-- ============================================

CREATE POLICY "Users can view own scheduled workouts"
    ON scheduled_workouts FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own scheduled workouts"
    ON scheduled_workouts FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own scheduled workouts"
    ON scheduled_workouts FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own scheduled workouts"
    ON scheduled_workouts FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- WORKOUT SESSIONS POLICIES
-- ============================================

CREATE POLICY "Users can view own workout sessions"
    ON workout_sessions FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own workout sessions"
    ON workout_sessions FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own workout sessions"
    ON workout_sessions FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own workout sessions"
    ON workout_sessions FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- WORKOUT EXERCISE RESULTS POLICIES
-- ============================================

CREATE POLICY "Users can view own workout exercise results"
    ON workout_exercise_results FOR SELECT
    USING (
        workout_session_id IN (
            SELECT id FROM workout_sessions WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own workout exercise results"
    ON workout_exercise_results FOR INSERT
    WITH CHECK (
        workout_session_id IN (
            SELECT id FROM workout_sessions WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own workout exercise results"
    ON workout_exercise_results FOR UPDATE
    USING (
        workout_session_id IN (
            SELECT id FROM workout_sessions WHERE user_id = auth.uid()
        )
    )
    WITH CHECK (
        workout_session_id IN (
            SELECT id FROM workout_sessions WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own workout exercise results"
    ON workout_exercise_results FOR DELETE
    USING (
        workout_session_id IN (
            SELECT id FROM workout_sessions WHERE user_id = auth.uid()
        )
    );

-- ============================================
-- XP TRANSACTIONS POLICIES
-- ============================================

CREATE POLICY "Users can view own XP transactions"
    ON xp_transactions FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Service can insert XP transactions"
    ON xp_transactions FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Users cannot update XP transactions"
    ON xp_transactions FOR UPDATE
    USING (false);

CREATE POLICY "Users cannot delete XP transactions"
    ON xp_transactions FOR DELETE
    USING (false);

-- ============================================
-- USER ACHIEVEMENTS POLICIES
-- ============================================

CREATE POLICY "Users can view own achievements"
    ON user_achievements FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Service can insert user achievements"
    ON user_achievements FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Users cannot update user achievements"
    ON user_achievements FOR UPDATE
    USING (false);

CREATE POLICY "Users cannot delete permanent achievements"
    ON user_achievements FOR DELETE
    USING (NOT is_permanent AND user_id = auth.uid());

-- ============================================
-- CURRENCY TRANSACTIONS POLICIES
-- ============================================

CREATE POLICY "Users can view own currency transactions"
    ON currency_transactions FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Service can insert currency transactions"
    ON currency_transactions FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Users cannot update currency transactions"
    ON currency_transactions FOR UPDATE
    USING (false);

CREATE POLICY "Users cannot delete currency transactions"
    ON currency_transactions FOR DELETE
    USING (false);

-- ============================================
-- INVENTORY ITEMS POLICIES
-- ============================================

CREATE POLICY "Users can view own inventory"
    ON inventory_items FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Service can insert inventory items"
    ON inventory_items FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Users can update own inventory items"
    ON inventory_items FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own inventory items"
    ON inventory_items FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- AVATARS POLICIES
-- ============================================

CREATE POLICY "Users can view own avatar"
    ON avatars FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own avatar"
    ON avatars FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own avatar"
    ON avatars FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own avatar"
    ON avatars FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- AVATAR CUSTOMIZATIONS POLICIES
-- ============================================

CREATE POLICY "Users can view own avatar customizations"
    ON avatar_customizations FOR SELECT
    USING (
        avatar_id IN (
            SELECT id FROM avatars WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own avatar customizations"
    ON avatar_customizations FOR INSERT
    WITH CHECK (
        avatar_id IN (
            SELECT id FROM avatars WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own avatar customizations"
    ON avatar_customizations FOR UPDATE
    USING (
        avatar_id IN (
            SELECT id FROM avatars WHERE user_id = auth.uid()
        )
    )
    WITH CHECK (
        avatar_id IN (
            SELECT id FROM avatars WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own avatar customizations"
    ON avatar_customizations FOR DELETE
    USING (
        avatar_id IN (
            SELECT id FROM avatars WHERE user_id = auth.uid()
        )
    );

-- ============================================
-- EQUIPPED ITEMS POLICIES
-- ============================================

CREATE POLICY "Users can view own equipped items"
    ON equipped_items FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own equipped items"
    ON equipped_items FOR INSERT
    WITH CHECK (
        user_id = auth.uid() AND
        inventory_item_id IN (
            SELECT id FROM inventory_items WHERE user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own equipped items"
    ON equipped_items FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own equipped items"
    ON equipped_items FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- NOTIFICATIONS POLICIES
-- ============================================

CREATE POLICY "Users can view own notifications"
    ON notifications FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Service can insert notifications"
    ON notifications FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Users can update read status"
    ON notifications FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid() AND is_read = true);

CREATE POLICY "Users can delete own notifications"
    ON notifications FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- USER SETTINGS POLICIES
-- ============================================

CREATE POLICY "Users can view own settings"
    ON user_settings FOR SELECT
    USING (user_id = auth.uid());

CREATE POLICY "Users can insert own settings"
    ON user_settings FOR INSERT
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own settings"
    ON user_settings FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own settings"
    ON user_settings FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- PUBLIC ACCESS POLICIES
-- ============================================

CREATE POLICY "Public can view exercises"
    ON exercises FOR SELECT
    USING (true);

CREATE POLICY "Public can view workout plans"
    ON workout_plans FOR SELECT
    USING (true);

CREATE POLICY "Public can view workout plan exercises"
    ON workout_plan_exercises FOR SELECT
    USING (true);

CREATE POLICY "Public can view level definitions"
    ON level_definitions FOR SELECT
    USING (true);

CREATE POLICY "Public can view XP award configs"
    ON xp_award_configs FOR SELECT
    USING (true);

CREATE POLICY "Public can view achievement definitions"
    ON achievement_definitions FOR SELECT
    USING (true);

CREATE POLICY "Public can view store items"
    ON store_items FOR SELECT
    USING (true);

CREATE POLICY "Public can view equipment slots"
    ON equipment_slots FOR SELECT
    USING (true);

CREATE POLICY "Public can view penalty configs"
    ON penalty_configs FOR SELECT
    USING (true);
