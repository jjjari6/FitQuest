const WebSocket = require('ws');
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { createClient } = require('@supabase/supabase-js');

const app = express();
const PORT = process.env.PORT || 3000;

if (!process.env.SUPABASE_URL || !process.env.SUPABASE_SERVICE_ROLE_KEY) {
  console.error('Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY in api/.env');
  process.exit(1);
}

const supabase = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_ROLE_KEY,
  {
    auth: {
      persistSession: false,
      autoRefreshToken: false
    },
    realtime: {
      transport: WebSocket
    }
  }
);

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => {
  res.json({ message: 'FitQuest API', status: 'ok' });
});

// GET 1: public store catalog
app.get('/api/store', async (req, res) => {
  const { data, error } = await supabase
    .from('store_items')
    .select('*')
    .eq('is_available', true)
    .order('minimum_level', { ascending: true });

  if (error) return res.status(500).json({ error: error.message });
  res.json(data);
});

// GET 2: workout plans
app.get('/api/workouts', async (req, res) => {
  const { data, error } = await supabase
    .from('workout_plans')
    .select('*')
    .eq('is_public', true)
    .order('required_level', { ascending: true });

  if (error) return res.status(500).json({ error: error.message });
  res.json(data);
});

// GET 3: profile/dashboard summary for a user
app.get('/api/dashboard/:userId', async (req, res) => {
  const { userId } = req.params;

  const [profileResult, scheduleResult, achievementsResult] = await Promise.all([
    supabase.from('profiles').select('*').eq('user_id', userId).maybeSingle(),
    supabase.from('scheduled_workouts')
      .select('id, scheduled_date, status, workout_plan_id')
      .eq('user_id', userId)
      .order('scheduled_date', { ascending: false })
      .limit(10),
    supabase.from('user_achievements')
      .select('id, earned_at, is_permanent, achievement_id')
      .eq('user_id', userId)
      .order('earned_at', { ascending: false })
      .limit(10)
  ]);

  const firstError = profileResult.error || scheduleResult.error || achievementsResult.error;
  if (firstError) return res.status(500).json({ error: firstError.message });
  if (!profileResult.data) return res.status(404).json({ error: 'User profile not found' });

  res.json({
    profile: profileResult.data,
    recentSchedule: scheduleResult.data || [],
    achievements: achievementsResult.data || []
  });
});

// GET 4: wallet ledger/balances
app.get('/api/wallet/:userId', async (req, res) => {
  const { userId } = req.params;

  const { data: profile, error: profileError } = await supabase
    .from('profiles')
    .select('burst_points,endurance_points')
    .eq('user_id', userId)
    .maybeSingle();

  if (profileError) return res.status(500).json({ error: profileError.message });
  if (!profile) return res.status(404).json({ error: 'User profile not found' });

  const { data: transactions, error } = await supabase
    .from('currency_transactions')
    .select('*')
    .eq('user_id', userId)
    .order('created_at', { ascending: false })
    .limit(20);

  if (error) return res.status(500).json({ error: error.message });

  res.json({
    burstPoints: profile.burst_points,
    endurancePoints: profile.endurance_points,
    transactions
  });
});

// WRITE: create a notification for an existing user.
// This is intentionally simple for Prototype 2 and proves an end-to-end DB write.
app.post('/api/notifications', async (req, res) => {
  const { user_id, title, message, notification_type = 'reminder' } = req.body;

  if (!user_id || !title || !message) {
    return res.status(400).json({
      error: 'user_id, title, and message are required'
    });
  }

  const { data: user, error: userError } = await supabase
    .from('users')
    .select('id')
    .eq('id', user_id)
    .maybeSingle();

  if (userError) return res.status(500).json({ error: userError.message });
  if (!user) return res.status(404).json({ error: 'User not found' });

  const { data, error } = await supabase
    .from('notifications')
    .insert({
      user_id,
      title,
      message,
      notification_type,
      is_read: false
    })
    .select()
    .single();

  if (error) return res.status(400).json({ error: error.message });
  res.status(201).json(data);
});

app.use((req, res) => res.status(404).json({ error: 'Route not found' }));

app.listen(PORT, () => {
  console.log(`FitQuest API running at http://localhost:${PORT}`);
});
