import { useEffect, useState } from 'react'
import './App.css'

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000'
const DEMO_USER_ID = '550e8400-e29b-41d4-a716-446655440001'

const fetchJson = async (path) => {
  const res = await fetch(`${API_URL}${path}`)
  if (!res.ok) throw new Error(`${path} failed with ${res.status}`)
  return res.json()
}

const formatDate = (value) => {
  if (!value) return '—'
  const date = new Date(value.length === 10 ? `${value}T00:00:00` : value)
  return Number.isNaN(date.getTime()) ? '—' : date.toLocaleDateString(undefined, { month: 'short', day: 'numeric' })
}

const workoutTypeLabel = (type) => type === 'burst' ? 'Burst' : type === 'endurance' ? 'Endurance' : type || '—'
const statusLabel = (status) => status ? status[0].toUpperCase() + status.slice(1) : '—'
const exerciseNames = (plan) => (plan?.workout_plan_exercises || []).map(pe => pe.exercises?.name).filter(Boolean).join(' · ')

const SKIN_TONES = { Light: '#f3c89b', Medium: '#e0a878', Dark: '#8a5a33' }
const HAIR_COLOR = '#3f2d20'

function AvatarFigure({ skin = 'Medium', presentation = 'Male', body = 'Athletic', hair = 'Short', size = 120 }) {
  const skinColor = SKIN_TONES[skin] || SKIN_TONES.Medium
  const isFemale = presentation === 'Female'
  const spec = { Lean: { s: 30, h: 26, l: 9 }, Athletic: { s: 38, h: 32, l: 11 }, Muscular: { s: 46, h: 34, l: 13 } }[body] || { s: 38, h: 32, l: 11 }
  const shoulder = spec.s * (isFemale ? 0.86 : 1)
  const hip = spec.h * (isFemale ? 1.14 : 1)
  const legW = spec.l
  const topColor = isFemale ? '#db2777' : '#2563eb'
  const cx = 50
  const headCy = 26
  const headR = 13
  const shoulderY = 46
  const hipY = 88
  const legBottom = 128
  const hipHalf = hip / 2
  const shoulderHalf = shoulder / 2
  const hairY = hair === 'Buzz Cut' ? 21 : hair === 'Medium' ? 27 : 25
  const sideHair = hair === 'Medium' ? 20 : hair === 'Short' ? 9 : 0
  const hairSideY = headCy - 1
  return (
    <svg viewBox="0 0 100 140" width={size} height={Math.round(size * 1.4)} style={{ display: 'block', margin: '0 auto', maxWidth: '100%' }} role="img" aria-label="Avatar preview">
      <rect x={cx - hipHalf + 2} y={hipY} width={legW} height={legBottom - hipY} fill="#1f2937" />
      <rect x={cx + hipHalf - legW - 2} y={hipY} width={legW} height={legBottom - hipY} fill="#1f2937" />
      <rect x={cx - hipHalf + 1} y={legBottom - 4} width={legW + 2} height={6} rx={3} fill="#111827" />
      <rect x={cx + hipHalf - legW - 3} y={legBottom - 4} width={legW + 2} height={6} rx={3} fill="#111827" />
      <path d={`M ${cx - shoulderHalf} ${shoulderY} C ${cx - shoulderHalf - 6} ${shoulderY + 18} ${cx - hipHalf - 4} ${hipY - 14} ${cx - hipHalf} ${hipY} L ${cx + hipHalf} ${hipY} C ${cx + hipHalf + 4} ${hipY - 14} ${cx + shoulderHalf + 6} ${shoulderY + 18} ${cx + shoulderHalf} ${shoulderY} Q ${cx} ${shoulderY - 6} ${cx - shoulderHalf} ${shoulderY} Z`} fill={topColor} />
      <path d={`M ${cx - shoulderHalf + 3} ${shoulderY + 4} Q ${cx - shoulderHalf - 9} ${shoulderY + 24} ${cx - hipHalf - 5} ${hipY - 8}`} stroke={skinColor} strokeWidth="9" strokeLinecap="round" fill="none" />
      <path d={`M ${cx + shoulderHalf - 3} ${shoulderY + 4} Q ${cx + shoulderHalf + 9} ${shoulderY + 24} ${cx + hipHalf + 5} ${hipY - 8}`} stroke={skinColor} strokeWidth="9" strokeLinecap="round" fill="none" />
      <rect x={cx - 4} y={headCy + headR - 3} width="8" height="9" fill={skinColor} />
      <circle cx={cx} cy={headCy} r={headR} fill={skinColor} />
      <path d={`M ${cx - headR - 1} ${hairY} Q ${cx} ${headCy - headR - 8} ${cx + headR + 1} ${hairY} Z`} fill={HAIR_COLOR} />
      {sideHair > 0 && <>
        <path d={`M ${cx - headR + 1} ${hairSideY} L ${cx - headR - 2} ${hairSideY + sideHair}`} stroke={HAIR_COLOR} strokeWidth="6" strokeLinecap="round" fill="none" />
        <path d={`M ${cx + headR - 1} ${hairSideY} L ${cx + headR + 2} ${hairSideY + sideHair}`} stroke={HAIR_COLOR} strokeWidth="6" strokeLinecap="round" fill="none" />
      </>}
      <circle cx={cx - 5} cy={headCy + 4} r="1.8" fill="#1c2430" />
      <circle cx={cx + 5} cy={headCy + 4} r="1.8" fill="#1c2430" />
      <path d={`M ${cx - 4} ${headCy + 10} Q ${cx} ${headCy + 13} ${cx + 4} ${headCy + 10}`} stroke="#1c2430" strokeWidth="1.6" fill="none" strokeLinecap="round" />
    </svg>
  )
}

const achievements = [
  ['First Steps', 'Complete your first workout', 'Unlocked'],
  ['Day 5 Warrior', 'Reach a 5-day consistency milestone', 'Unlocked'],
  ['Level 5 Champion', 'Reach Level 5', 'Locked'],
]

function App() {
  const [page, setPage] = useState('account')
  const [session, setSession] = useState(null)
  const loggedIn = session !== null
  const [liveStore, setLiveStore] = useState([])
  const [liveWorkouts, setLiveWorkouts] = useState([])
  const [apiStatus, setApiStatus] = useState('Loading catalog data...')
  const [dashboardData, setDashboardData] = useState(null)
  const [walletData, setWalletData] = useState(null)
  const [userStatus, setUserStatus] = useState('Loading user data...')
  const [activeWorkout, setActiveWorkout] = useState(null)

  useEffect(() => {
    let cancelled = false
    Promise.all([
      fetchJson('/api/store'),
      fetchJson('/api/workouts')
    ])
      .then(([store, workouts]) => {
        if (cancelled) return
        setLiveStore(store)
        setLiveWorkouts(workouts)
        setApiStatus('Live catalog connected')
      })
      .catch(error => {
        if (cancelled) return
        console.error(error)
        setApiStatus('Catalog API unavailable')
      })
    return () => { cancelled = true }
  }, [])

  useEffect(() => {
    if (session?.mode !== 'demo') return
    let cancelled = false
    Promise.all([
      fetchJson(`/api/dashboard/${DEMO_USER_ID}`),
      fetchJson(`/api/wallet/${DEMO_USER_ID}`)
    ])
      .then(([dashboard, wallet]) => {
        if (cancelled) return
        setDashboardData(dashboard)
        setWalletData(wallet)
        setUserStatus('Live user data connected')
      })
      .catch(error => {
        if (cancelled) return
        console.error(error)
        setUserStatus('User data API unavailable')
      })
    return () => { cancelled = true }
  }, [session])
  const [notice, setNotice] = useState('')
  const [theme, setTheme] = useState('dark')
  const [reps, setReps] = useState(0)
  const [avatar, setAvatar] = useState({ skin: 'Medium', presentation: 'Male', body: 'Athletic', hair: 'Short' })
  const [signupName, setSignupName] = useState('')

  const go = (next) => { setNotice(''); setPage(next); window.scrollTo(0, 0) }
  const flash = (msg) => { setNotice(msg); setTimeout(() => setNotice(''), 2200) }
  const isDemo = session?.mode === 'demo'
  const profile = isDemo
    ? dashboardData?.profile
    : session?.mode === 'new'
      ? {
          display_name: session.displayName || 'FitQuest Athlete',
          current_level: 1,
          current_xp: 0,
          xp_required_for_next_level: 100,
          lifetime_xp: 0,
          burst_points: 0,
          endurance_points: 0,
          total_workouts_completed: 0,
          current_streak_days: 0,
          longest_streak_days: 0
        }
      : null
  const userLevel = profile?.current_level ?? null
  const burstBalance = isDemo ? (walletData?.burstPoints ?? profile?.burst_points ?? 0) : 0
  const enduranceBalance = isDemo ? (walletData?.endurancePoints ?? profile?.endurance_points ?? 0) : 0
  const startWorkout = (plan) => {
    if (!plan) return
    setActiveWorkout(plan)
    setNotice('')
    setPage(plan.workout_type === 'endurance' ? 'endurance' : 'burst')
    window.scrollTo(0, 0)
  }
  const demoLogin = () => {
    setSession({ mode: 'demo' })
    setActiveWorkout(null)
    setUserStatus('Loading user data...')
    setNotice('')
    setPage('dashboard')
    window.scrollTo(0, 0)
  }
  const completeOnboarding = () => {
    setSession({ mode: 'new', displayName: signupName || 'FitQuest Athlete' })
    setActiveWorkout(null)
    setDashboardData(null)
    setWalletData(null)
    setUserStatus('Prototype account (not saved to Supabase)')
    setNotice('')
    setPage('dashboard')
    window.scrollTo(0, 0)
  }
  const logout = () => {
    setSession(null)
    setActiveWorkout(null)
    setDashboardData(null)
    setWalletData(null)
    setUserStatus('Log in to load user data')
    setSignupName('')
    setNotice('')
    setPage('account')
    window.scrollTo(0, 0)
  }
  const publicPages = ['account', 'questionnaire', 'avatar']
  const currentPage = !loggedIn && !publicPages.includes(page) ? 'account' : page

  const Nav = () => (
    <nav className="nav">
      <button className="brand" onClick={() => go(loggedIn ? 'dashboard' : 'account')}>FQ <span>FitQuest</span></button>
      <div className="navlinks">
        {loggedIn ? (
          <>
            <button onClick={() => go('dashboard')}>Dashboard</button>
            <button onClick={() => go('daily')}>Workout</button>
            <button onClick={() => go('store')}>Store</button>
            <button onClick={() => go('progress')}>Progress</button>
            <button onClick={() => go('settings')}>Profile</button>
            <button onClick={logout}>Logout</button>
          </>
        ) : (
          <button onClick={() => go('account')}>Sign In</button>
        )}
      </div>
    </nav>
  )

  const Shell = ({ title, subtitle, children, back }) => (
    <div className={theme === 'light' ? 'app light' : 'app'}>
      <Nav />
      <main>
        {back && <button className="back" onClick={() => go(back)}>← Back</button>}
        <header className="pagehead"><p className="eyebrow">FITQUEST // PROTOTYPE 3</p><h1>{title}</h1>{subtitle && <p>{subtitle}</p>}</header>
        {notice && <div className="toast">{notice}</div>}
        {children}
      </main>
    </div>
  )

  if (currentPage === 'account') return (
    <Shell title="Account Creation / Login" subtitle="Start your quest. Build consistency. Level up.">
      <div className="split">
        <section className="panel heroPanel">
          <div className="avatar big">🏋️</div><h2>Train like a player.</h2>
          <p>Complete calisthenics quests, earn XP, collect Burst and Endurance Points, and evolve your avatar.</p>
          <div className="stats"><b>10</b><span>Levels</span><b>2</b><span>Currencies</span><b>50+</b><span>Badges</span></div>
        </section>
        <form className="panel form" onSubmit={(e)=>{e.preventDefault(); setSignupName(String(new FormData(e.currentTarget).get('displayName') || '').trim()); go('questionnaire')}}>
          <h2>Create Account</h2>
          <label>Display name<input name="displayName" required placeholder="e.g. JayFit" /></label>
          <label>Email<input required type="email" placeholder="alex@example.com" /></label>
          <label>Password<input required minLength="6" type="password" placeholder="6+ characters" /></label>
          <button className="primary">Create Account</button>
          <button type="button" className="secondary" onClick={demoLogin}>Demo Login</button>
        </form>
      </div>
    </Shell>
  )

  if (currentPage === 'questionnaire') return (
    <Shell title="Fitness Goal Questionnaire" subtitle="Set your baseline and goals so FitQuest can personalize your journey." back="account">
      <form className="panel form wide" onSubmit={(e)=>{e.preventDefault(); go('avatar')}}>
        <div className="progress"><span style={{width:'50%'}} /></div>
        <h2>Baseline Assessment</h2>
        <p className="muted">Enter 0 if you attempted an exercise but completed zero reps. Leave optional fields blank if skipped.</p>
        <div className="grid2">
          {['Push-ups in 2 min','Sit-ups in 2 min','Squats in 2 min','Pull-ups in 2 min'].map(x=><label key={x}>{x}<input type="number" min="0" placeholder="0" /></label>)}
          <label>440-yard run (seconds)<input type="number" min="1" step="0.1" placeholder="120" /></label>
          <label>Primary goal<select><option>Build strength</option><option>Improve endurance</option><option>Improve consistency</option><option>Calisthenics skills</option></select></label>
        </div>
        <h2>Goal Targets</h2>
        <div className="grid2"><label>Push-up goal<input type="number" min="0" defaultValue="40"/></label><label>Weekly workouts<input type="number" min="1" max="7" defaultValue="4"/></label></div>
        <button className="primary">Save & Create Avatar</button>
      </form>
    </Shell>
  )

  if (currentPage === 'avatar') return (
    <Shell title="Avatar Creation" subtitle="Create the character that represents your fitness journey." back="questionnaire">
      <div className="split">
        <section className="panel avatarStage"><AvatarFigure skin={avatar.skin} presentation={avatar.presentation} body={avatar.body} hair={avatar.hair} size={180} /><h2>{avatar.presentation} · {avatar.body}</h2><p>{avatar.skin} skin · {avatar.hair} hair</p></section>
        <section className="panel form">
          {[
            ['Skin tone','skin',['Light','Medium','Dark']],
            ['Presentation','presentation',['Male','Female']],
            ['Body type','body',['Lean','Athletic','Muscular']],
            ['Hairstyle','hair',['Short','Medium','Buzz Cut']]
          ].map(([label,key,opts])=><label key={key}>{label}<select value={avatar[key]} onChange={e=>setAvatar({...avatar,[key]:e.target.value})}>{opts.map(o=><option key={o}>{o}</option>)}</select></label>)}
          <label>Optional tattoo<select><option>None</option><option>Arm band</option><option>Geometric</option></select></label>
          <button className="primary" onClick={completeOnboarding}>Start Game</button>
        </section>
      </div>
    </Shell>
  )

  if (currentPage === 'dashboard') {
    const schedule = dashboardData?.recentSchedule || []
    const upcoming = schedule
      .filter(s => s.status === 'pending' || s.status === 'rest')
      .sort((a, b) => new Date(`${a.scheduled_date}T00:00:00`) - new Date(`${b.scheduled_date}T00:00:00`))
    const historyRows = schedule
      .filter(s => s.status === 'completed' || s.status === 'missed')
      .slice(0, 5)
    const achievementRows = dashboardData?.achievements || []
    const questSchedule = upcoming.find(s => s.status === 'pending' && s.workout_plan_id) || upcoming.find(s => s.workout_plan_id)
    const questPlan = liveWorkouts.find(w => w.id === questSchedule?.workout_plan_id) || liveWorkouts.find(w => w.workout_type === 'burst') || liveWorkouts[0]
    const xp = profile?.current_xp ?? 0
    const xpNext = profile?.xp_required_for_next_level ?? 0
    const xpPct = xpNext > 0 ? Math.min(100, Math.round((xp / xpNext) * 100)) : 0
    const level = profile?.current_level ?? '—'
    return (
      <Shell title="Dashboard" subtitle={profile ? `Welcome back, ${profile.display_name}. Your next quest is ready.` : 'Welcome back. Your next quest is ready.'}>
        <div className="panel" style={{marginBottom: '16px'}}>
          <b>{userStatus}</b> · <b>{apiStatus}</b>
          {(userStatus.includes('unavailable') || apiStatus.includes('unavailable')) && <p className="muted">Some live data may be missing. The app will keep showing available data.</p>}
        </div>
        <div className="dashboard">
          <section className="panel profileCard"><div className="avatar">🏋️</div><div><span className="pill">LEVEL {level}</span><h2>{profile?.display_name || 'FitQuest Athlete'}</h2><p>{userStatus.startsWith('Loading') ? 'Loading XP…' : `${xp} / ${xpNext} XP`}</p><div className="xp"><span style={{width:`${xpPct}%`}} /></div></div></section>
          <section className="panel quest"><p className="eyebrow">TODAY'S QUEST{questPlan ? ` · ${workoutTypeLabel(questPlan.workout_type).toUpperCase()}` : ''}</p><h2>{questPlan?.name || (apiStatus.startsWith('Loading') ? 'Loading workout…' : 'No workout plan found')}</h2><p>{questPlan ? (questPlan.description || exerciseNames(questPlan) || 'Complete this live workout plan.') : 'Live workout plans will appear here once the catalog connects.'}</p>{questPlan ? <button className="primary" onClick={()=>startWorkout(questPlan)}>Start Workout</button> : <button className="secondary" onClick={()=>go('daily')}>Open Daily Workout</button>}</section>
          <section className="panel wallet"><h2>Wallet</h2>{profile ? <div className="money"><b>{burstBalance}</b><span>⚡ Burst</span><b>{enduranceBalance}</b><span>🔥 Endurance</span></div> : <p className="muted">{userStatus}</p>}<button className="secondary" onClick={()=>go('store')}>Open Prize Store</button></section>
          <section className="panel"><h2>Progress Snapshot</h2><div className="stats"><b>{level}</b><span>Level</span><b>{xp}</b><span>Current XP</span><b>{profile?.lifetime_xp ?? '—'}</b><span>Lifetime XP</span><b>{profile?.total_workouts_completed ?? '—'}</b><span>Workouts</span><b>{profile?.current_streak_days ?? '—'}</b><span>Day Streak</span></div></section>
          <section className="panel history"><h2>Recent Workout History</h2>{historyRows.length ? historyRows.map(s=><div className="row" key={s.id}><span>{formatDate(s.scheduled_date)}</span><b>{s.workout_plans?.name || 'Rest Day'}</b><span>{s.workout_plans ? workoutTypeLabel(s.workout_plans.workout_type) : '—'}</span><span className={`status ${s.status}`}>{statusLabel(s.status)}</span></div>) : <p className="muted">{userStatus.startsWith('Loading') ? 'Loading history…' : 'No recent workouts yet.'}</p>}</section>
          <section className="panel"><h2>Achievement Feed</h2>{achievementRows.length ? achievementRows.slice(0,4).map(a=><div className="row" key={a.id}><span>🏅</span><b>{a.achievement_definitions?.name || 'Achievement'}</b><span>{formatDate(a.earned_at)}</span><span className="status completed">Unlocked</span></div>) : <p className="muted">{userStatus.startsWith('Loading') ? 'Loading achievements…' : 'No achievements yet.'}</p>}<button className="secondary" onClick={()=>go('progress')}>View Progress</button></section>
        </div>
      </Shell>
    )
  }

  if (currentPage === 'daily') {
    const burstPlans = liveWorkouts.filter(w => w.workout_type === 'burst')
    const endurancePlans = liveWorkouts.filter(w => w.workout_type === 'endurance')
    const schedule = (dashboardData?.recentSchedule || [])
      .filter(s => s.status === 'pending' || s.status === 'rest')
      .sort((a, b) => new Date(`${a.scheduled_date}T00:00:00`) - new Date(`${b.scheduled_date}T00:00:00`))
      .slice(0, 5)
    const planCard = (plan) => {
      const locked = userLevel != null && plan.required_level > userLevel
      return <article className="panel item" key={plan.id}><div className="itemPic">{plan.workout_type === 'burst' ? '⚡' : '🔥'}</div><h2>{plan.name}</h2><p>{plan.description || 'Live workout plan'}</p><p className="muted">Lv {plan.required_level} · {plan.estimated_duration_minutes} min · {plan.workout_plan_exercises?.length || 0} exercises</p>{locked && <p className="muted">Requires Level {plan.required_level}</p>}<button className={locked ? 'secondary' : 'primary'} disabled={locked} onClick={()=>startWorkout(plan)}>{locked ? `Level ${plan.required_level} required` : 'Start Workout'}</button></article>
    }
    return (
      <Shell title="Daily Workout" subtitle="Choose a live workout plan from Supabase." back="dashboard">
        <div className="panel" style={{marginBottom: '16px'}}><b>{apiStatus}</b> · <b>{userStatus}</b></div>
        <section className="panel" style={{marginBottom: '20px'}}><h2>Upcoming Schedule</h2>{schedule.length ? schedule.map(s=><div className="row" key={s.id}><span>{formatDate(s.scheduled_date)}</span><b>{s.workout_plans?.name || 'Rest Day'}</b><span>{s.workout_plans ? workoutTypeLabel(s.workout_plans.workout_type) : '—'}</span><span className={`status ${s.status}`}>{statusLabel(s.status)}</span></div>) : <p className="muted">{userStatus.startsWith('Loading') ? 'Loading schedule…' : 'No upcoming workouts scheduled.'}</p>}</section>
        <section className="panel" style={{marginBottom: '20px'}}><h2>Burst Workouts</h2>{apiStatus.startsWith('Loading') ? <p className="muted">Loading Burst workouts…</p> : burstPlans.length ? <div className="shop">{burstPlans.map(planCard)}</div> : <p className="muted">{apiStatus.includes('unavailable') ? 'Burst workouts unavailable.' : 'No Burst workout plans found.'}</p>}</section>
        <section className="panel"><h2>Endurance Workouts</h2>{apiStatus.startsWith('Loading') ? <p className="muted">Loading Endurance workouts…</p> : endurancePlans.length ? <div className="shop">{endurancePlans.map(planCard)}</div> : <p className="muted">{apiStatus.includes('unavailable') ? 'Endurance workouts unavailable.' : 'No Endurance workout plans found.'}</p>}</section>
      </Shell>
    )
  }

  const Workout = ({type}) => {
    const expected = type.toLowerCase()
    const plan = activeWorkout?.workout_type === expected ? activeWorkout : liveWorkouts.find(w => w.workout_type === expected)
    const exercises = (plan?.workout_plan_exercises || []).slice().sort((a, b) => a.sequence_order - b.sequence_order)
    const burst = expected === 'burst'
    return <Shell title={`${type} Workout`} subtitle={plan ? `${plan.description || 'Live workout plan'} · ${plan.estimated_duration_minutes} min estimated` : 'Loading workout plan…'} back="daily">
      <section className="panel workout">
        <div className={`workIcon ${burst?'burstBg':'endBg'}`}>{burst?'⚡':'🔥'}</div>
        <h2>{plan?.name || (apiStatus.startsWith('Loading') ? 'Loading workout…' : 'No workout plan found')}</h2>
        <p>{plan ? (exerciseNames(plan) || plan.description || 'Complete this live workout plan.') : 'Live workout plans will appear here once the catalog connects.'}</p>
        {plan && <p className="muted">Level {plan.required_level} required · {plan.estimated_duration_minutes} min estimated</p>}
        {exercises.length > 0 && <><h2>Exercises</h2>{exercises.map(pe=><div className="row" key={pe.sequence_order}><span>{pe.sequence_order}.</span><b>{pe.exercises?.name || 'Exercise'}</b><span>{pe.sets} × {pe.reps_per_set ?? `${pe.duration_per_set_seconds ?? '—'}s`}</span><span>{pe.rest_seconds ? `${pe.rest_seconds}s rest` : ''}</span></div>)}</>}
        <div className="metric"><b>{reps}</b><span>reps logged</span></div>
        <div className="actions"><button className="secondary" onClick={()=>setReps(Math.max(0,reps-1))}>−</button><button className="primary" onClick={()=>setReps(reps+1)}>+ Add Rep</button></div>
        <button className="complete" onClick={()=>go('complete')}>Complete {type} Workout</button>
      </section>
    </Shell>
  }
  if (currentPage === 'burst') return <Workout type="Burst" />
  if (currentPage === 'endurance') return <Workout type="Endurance" />

  if (currentPage === 'complete') return (
    <Shell title="Workout Complete" subtitle="Quest cleared. Rewards calculated." back="daily">
      <section className="panel celebration"><div className="trophy">🏆</div><h2>QUEST COMPLETE!</h2><p>{activeWorkout?.name || 'Workout'}</p><div className="rewardGrid"><div><b>+30</b><span>XP</span></div><div><b>+20</b><span>{activeWorkout?.workout_type === 'endurance' ? 'Endurance' : 'Burst'} Points</span></div><div><b>6</b><span>Day Streak</span></div></div><button className="primary" onClick={()=>go('progress')}>View Progress & Achievements</button><button className="secondary" onClick={()=>go('dashboard')}>Return to Dashboard</button></section>
    </Shell>
  )

  if (currentPage === 'progress') return (
    <Shell title="Progress / Achievements" subtitle="Track XP, milestones, personal records and consistency." back="dashboard">
      <div className="cards3"><div className="panel stat"><b>450</b><span>Current XP</span></div><div className="panel stat"><b>470</b><span>Lifetime XP</span></div><div className="panel stat"><b>7</b><span>Current Streak</span></div></div>
      <section className="panel"><h2>Achievement Collection</h2>{achievements.map(a=><div className="row" key={a[0]}><span>🏅</span><b>{a[0]}</b><span>{a[1]}</span><span className={`status ${a[2].toLowerCase()}`}>{a[2]}</span></div>)}</section>
      <section className="panel"><h2>Personal Records</h2><div className="grid2"><div className="record"><b>35</b><span>Push-ups / 2 min</span></div><div className="record"><b>12</b><span>Pull-ups / 2 min</span></div><div className="record"><b>105s</b><span>440-yard run</span></div><div className="record"><b>55</b><span>Squats / 2 min</span></div></div></section>
    </Shell>
  )

  if (currentPage === 'store') {
    const burstItems = liveStore.filter(i => i.required_currency === 'burst')
    const enduranceItems = liveStore.filter(i => i.required_currency === 'endurance')
    return (
      <Shell title="Prize Store" subtitle="Spend the currency you earn through training." back="dashboard">
        <div className="panel" style={{marginBottom: '16px'}}><b>{apiStatus}</b> · <b>{userStatus}</b></div>
        <div className="cards2"><button className="choice burstChoice" onClick={()=>go('burstRewards')}><span>⚡</span><h2>Burst Rewards</h2><p>Balance: {burstBalance} Burst Points · {burstItems.length} live items</p><b>Browse →</b></button><button className="choice endChoice" onClick={()=>go('endRewards')}><span>🔥</span><h2>Endurance Rewards</h2><p>Balance: {enduranceBalance} Endurance Points · {enduranceItems.length} live items</p><b>Browse →</b></button></div>
      </Shell>
    )
  }

  const Rewards = ({type}) => {
    const burst = type === 'Burst'
    const currency = burst ? 'burst' : 'endurance'
    const balance = burst ? burstBalance : enduranceBalance
    const items = liveStore.filter(i => i.required_currency === currency)
    const renderItem = (item) => {
      const locked = userLevel != null && item.minimum_level > userLevel
      const affordable = balance >= item.price
      const available = item.is_available
      const disabled = locked || !available || !affordable
      const reason = !available ? 'Unavailable' : locked ? `Requires Level ${item.minimum_level}` : !affordable ? `Need ${item.price - balance} more` : ''
      const action = item.reward_method === 'unlockable' ? 'Unlock' : 'Purchase'
      return <article className="panel item" key={item.id}><div className="itemPic">{burst ? '⚡' : '🔥'}</div><h2>{item.name}</h2><p>{item.description || 'Store reward'}</p><p className="muted">{item.item_category} · Min level {item.minimum_level}{item.is_limited ? ' · Limited' : ''}</p><b>{item.price} {type} Points</b><button className="primary" disabled={disabled} onClick={()=>flash(`${item.name} ${action.toLowerCase()} simulated.`)}>{disabled ? reason : action}</button></article>
    }
    return <Shell title={`${type} Rewards`} subtitle={`Use ${type} Points to unlock avatar rewards.`} back="store"><div className="panel" style={{marginBottom:'16px'}}><b>{apiStatus}</b> · <b>Balance: {balance} {type} Points</b> · <b>Level {userLevel ?? '—'}</b></div><div className="shop">{apiStatus.startsWith('Loading') ? <p className="muted">Loading {type} rewards…</p> : items.length ? items.map(renderItem) : <p className="muted">{apiStatus.includes('unavailable') ? `${type} rewards unavailable.` : `No ${type} rewards available.`}</p>}</div></Shell>
  }
  if (currentPage === 'burstRewards') return <Rewards type="Burst" />
  if (currentPage === 'endRewards') return <Rewards type="Endurance" />

  if (currentPage === 'settings') return (
    <Shell title="Settings / Profile" subtitle="Manage your account, avatar and display preferences." back="dashboard">
      <div className="cards3"><button className="choice" onClick={()=>go('personal')}><span>👤</span><h2>Personal Info</h2><p>Profile and fitness details</p></button><button className="choice" onClick={()=>go('avatarManager')}><span>🧍</span><h2>Avatar Manager</h2><p>Appearance and equipment</p></button><button className="choice" onClick={()=>go('themes')}><span>◐</span><h2>Display Themes</h2><p>Day / night appearance</p></button></div>
      <section className="panel form wide"><h2>Engagement Settings</h2><label><input type="checkbox" defaultChecked/> Workout reminders enabled</label><label>Reminder time<input type="time" defaultValue="08:00"/></label><label>Rest days<select><option>Sunday</option><option>Saturday & Sunday</option><option>Custom</option></select></label><button className="primary" onClick={()=>flash('Settings saved locally.')}>Save Settings</button></section>
    </Shell>
  )

  if (currentPage === 'personal') return (
    <Shell title="Personal Info" subtitle="Update your profile information and fitness goals." back="settings"><form className="panel form wide" onSubmit={e=>{e.preventDefault();flash('Profile saved locally.')}}><div className="grid2"><label>Display name<input defaultValue={profile?.display_name || 'FitQuest Athlete'} required/></label><label>Email<input type="email" defaultValue="athlete@fitquest.local" required/></label><label>Height<input placeholder="5 ft 10 in"/></label><label>Weight<input placeholder="170 lb"/></label><label>Primary goal<select><option>Build strength</option><option>Improve endurance</option><option>Improve consistency</option></select></label><label>Time zone<select><option>Pacific Time</option><option>Mountain Time</option><option>Central Time</option><option>Eastern Time</option></select></label></div><button className="primary">Save Profile</button></form></Shell>
  )

  if (currentPage === 'avatarManager') return (
    <Shell title="Avatar Manager" subtitle="Customize your appearance and equip owned rewards." back="settings"><div className="split"><section className="panel avatarStage"><AvatarFigure skin={avatar.skin} presentation={avatar.presentation} body={avatar.body} hair={avatar.hair} size={180} /><span className="pill">LEVEL {profile?.current_level ?? '—'}</span><h2>{profile?.display_name || 'FitQuest Athlete'}</h2></section><section className="panel"><h2>Owned Items</h2>{['Athletic Headband','Cool Headphones','Running Shoes'].map((x,i)=><div className="row" key={x}><span>{i===2?'👟':'🎧'}</span><b>{x}</b><button className="small" onClick={()=>flash(`${x} equipped.`)}>Equip</button></div>)}<h2>Viewer Controls</h2><div className="actions"><button className="secondary" onClick={()=>flash('Avatar rotated left.')}>↺ Rotate</button><button className="secondary" onClick={()=>flash('Avatar zoom simulated.')}>＋ Zoom</button><button className="secondary" onClick={()=>flash('View reset.')}>Reset</button></div><p className="muted">Avatar preview is a lightweight prototype; appearance is chosen during Avatar Creation.</p></section></div></Shell>
  )

  if (currentPage === 'themes') return (
    <Shell title="Display Themes" subtitle="Choose how FitQuest looks while you train." back="settings"><div className="cards2"><button className={`choice ${theme==='dark'?'selected':''}`} onClick={()=>setTheme('dark')}><span>🌙</span><h2>Night Mode</h2><p>Dark gaming interface with high contrast.</p></button><button className={`choice ${theme==='light'?'selected':''}`} onClick={()=>setTheme('light')}><span>☀️</span><h2>Day Mode</h2><p>Bright, clean interface for daytime use.</p></button></div></Shell>
  )

  return null
}
export default App
