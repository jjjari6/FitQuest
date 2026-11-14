import { useEffect, useState } from 'react'
import './App.css'

const achievements = [
  ['First Steps', 'Complete your first workout', 'Unlocked'],
  ['Day 5 Warrior', 'Reach a 5-day consistency milestone', 'Unlocked'],
  ['Level 5 Champion', 'Reach Level 5', 'Locked'],
]

const history = [
  ['Nov 13', 'Upper Body Strength', 'Burst', 'Completed'],
  ['Nov 12', 'Running Intervals', 'Endurance', 'Completed'],
  ['Nov 11', 'Rest Day', '—', 'Rest'],
  ['Nov 10', 'Full Body Power', 'Burst', 'Missed'],
]

function App() {
  const [page, setPage] = useState('account')
  const [liveStore, setLiveStore] = useState([])
  const [liveWorkouts, setLiveWorkouts] = useState([])
  const [apiStatus, setApiStatus] = useState('Loading live data...')

   useEffect(() => {
  Promise.all([
    fetch('http://localhost:3000/api/store').then(res => {
      if (!res.ok) throw new Error('Store request failed')
      return res.json()
    }),
    fetch('http://localhost:3000/api/workouts').then(res => {
      if (!res.ok) throw new Error('Workout request failed')
      return res.json()
    })
  ])
    .then(([store, workouts]) => {
      setLiveStore(store)
      setLiveWorkouts(workouts)
      setApiStatus('Live data connected')
    })
    .catch(error => {
      console.error(error)
      setApiStatus('API connection unavailable')
    })
}, [])
  const [notice, setNotice] = useState('')
  const [theme, setTheme] = useState('dark')
  const [reps, setReps] = useState(0)
  const [avatar, setAvatar] = useState({ skin: 'Medium', presentation: 'Male', body: 'Athletic', hair: 'Short' })

  const go = (next) => { setNotice(''); setPage(next); window.scrollTo(0, 0) }
  const flash = (msg) => { setNotice(msg); setTimeout(() => setNotice(''), 2200) }

  const Nav = () => (
    <nav className="nav">
      <button className="brand" onClick={() => go('dashboard')}>FQ <span>FitQuest</span></button>
      <div className="navlinks">
        <button onClick={() => go('dashboard')}>Dashboard</button>
        <button onClick={() => go('daily')}>Workout</button>
        <button onClick={() => go('store')}>Store</button>
        <button onClick={() => go('progress')}>Progress</button>
        <button onClick={() => go('settings')}>Profile</button>
      </div>
    </nav>
  )

  const Shell = ({ title, subtitle, children, back }) => (
    <div className={theme === 'light' ? 'app light' : 'app'}>
      <Nav />
      <main>
        {back && <button className="back" onClick={() => go(back)}>← Back</button>}
        <header className="pagehead"><p className="eyebrow">FITQUEST // PROTOTYPE 2</p><h1>{title}</h1>{subtitle && <p>{subtitle}</p>}</header>
        {notice && <div className="toast">{notice}</div>}
        {children}
      </main>
    </div>
  )

  if (page === 'account') return (
    <Shell title="Account Creation / Login" subtitle="Start your quest. Build consistency. Level up.">
      <div className="split">
        <section className="panel heroPanel">
          <div className="avatar big">🏋️</div><h2>Train like a player.</h2>
          <p>Complete calisthenics quests, earn XP, collect Burst and Endurance Points, and evolve your avatar.</p>
          <div className="stats"><b>10</b><span>Levels</span><b>2</b><span>Currencies</span><b>50+</b><span>Badges</span></div>
        </section>
        <form className="panel form" onSubmit={(e)=>{e.preventDefault(); go('questionnaire')}}>
          <h2>Create Account</h2>
          <label>Display name<input required placeholder="AlexFit" /></label>
          <label>Email<input required type="email" placeholder="alex@example.com" /></label>
          <label>Password<input required minLength="6" type="password" placeholder="6+ characters" /></label>
          <button className="primary">Create Account</button>
          <button type="button" className="secondary" onClick={()=>go('dashboard')}>Demo Login</button>
        </form>
      </div>
    </Shell>
  )

  if (page === 'questionnaire') return (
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

  if (page === 'avatar') return (
    <Shell title="Avatar Creation" subtitle="Create the character that represents your fitness journey." back="questionnaire">
      <div className="split">
        <section className="panel avatarStage"><div className="avatar huge">🧍‍♂️</div><h2>{avatar.presentation} · {avatar.body}</h2><p>{avatar.skin} skin · {avatar.hair} hair</p></section>
        <section className="panel form">
          {[
            ['Skin tone','skin',['Light','Medium','Dark']],
            ['Presentation','presentation',['Male','Female']],
            ['Body type','body',['Lean','Athletic','Muscular']],
            ['Hairstyle','hair',['Short','Medium','Buzz Cut']]
          ].map(([label,key,opts])=><label key={key}>{label}<select value={avatar[key]} onChange={e=>setAvatar({...avatar,[key]:e.target.value})}>{opts.map(o=><option key={o}>{o}</option>)}</select></label>)}
          <label>Optional tattoo<select><option>None</option><option>Arm band</option><option>Geometric</option></select></label>
          <button className="primary" onClick={()=>go('dashboard')}>Start Game</button>
        </section>
      </div>
    </Shell>
  )

  if (page === 'dashboard') return (
    <Shell title="Dashboard" subtitle="Welcome back, AlexFit. Your next quest is ready.">
	<div className="panel" style={{marginBottom: '16px'}}>
  <b>{apiStatus}</b>
  <p>
    {liveWorkouts.length} workouts and {liveStore.length} rewards loaded from the FitQuest API.
  </p>
</div>
      <div className="dashboard">
        <section className="panel profileCard"><div className="avatar">🏋️</div><div><span className="pill">LEVEL 5</span><h2>AlexFit</h2><p>450 / 550 XP</p><div className="xp"><span style={{width:'82%'}} /></div></div></section>
        <section className="panel quest"><p className="eyebrow">TODAY'S QUEST · BURST</p><h2>Leg Strength</h2><p>5 sets squats · 4 sets lunges · 3 sets jump squats</p><button className="primary" onClick={()=>go('burst')}>Start Workout</button></section>
        <section className="panel wallet"><h2>Wallet</h2><div className="money"><b>120</b><span>⚡ Burst</span><b>80</b><span>🔥 Endurance</span></div><button className="secondary" onClick={()=>go('store')}>Open Prize Store</button></section>
        <section className="panel chart"><h2>30-Day Activity</h2><div className="legend"><span className="burstDot"/>Burst <span className="endDot"/>Endurance</div><div className="bars">{[35,60,25,80,45,70,30,65,50,85,40,75].map((v,i)=><div key={i} className="barPair"><i className="burstBar" style={{height:`${v}%`}}/><i className="endBar" style={{height:`${Math.max(15,90-v)}%`}}/></div>)}</div></section>
        <section className="panel history"><h2>Recent Workout History</h2>{history.map(r=><div className="row" key={r[0]}><span>{r[0]}</span><b>{r[1]}</b><span>{r[2]}</span><span className={`status ${r[3].toLowerCase()}`}>{r[3]}</span></div>)}</section>
        <section className="panel"><h2>Achievement Feed</h2><p>🏅 Day 5 Warrior unlocked</p><p>⚡ +25 Burst Points earned</p><p>📈 New push-up personal record</p><button className="secondary" onClick={()=>go('progress')}>View Progress</button></section>
      </div>
    </Shell>
  )

  if (page === 'daily') return (
    <Shell title="Daily Workout" subtitle="Choose today's quest type." back="dashboard">
      <div className="cards2">
        <button className="choice burstChoice" onClick={()=>go('burst')}><span>⚡</span><h2>Burst Workout</h2><p>Strength-focused and explosive calisthenics.</p><b>Earn Burst Points →</b></button>
        <button className="choice endChoice" onClick={()=>go('endurance')}><span>🔥</span><h2>Endurance Workout</h2><p>Conditioning, sustained activity, running and circuits.</p><b>Earn Endurance Points →</b></button>
      </div>
      <section className="panel"><h2>Today's Schedule</h2><div className="row"><span>Today</span><b>Leg Strength</b><span>Burst</span><span className="status pending">Pending</span></div><div className="row"><span>Tomorrow</span><b>Rest Day</b><span>—</span><span className="status rest">Rest</span></div></section>
    </Shell>
  )

  const Workout = ({type}) => {
    const burst = type === 'Burst'
    return <Shell title={`${type} Workout`} subtitle={burst?'Strength-focused calisthenics quest.':'Conditioning and sustained activity quest.'} back="daily">
      <section className="panel workout">
        <div className={`workIcon ${burst?'burstBg':'endBg'}`}>{burst?'⚡':'🔥'}</div>
        <h2>{burst?'Leg Strength':'Running Intervals'}</h2>
        <p>{burst?'Squats · Lunges · Jump Squats':'4 × 440-yard intervals with recovery'}</p>
        <div className="metric"><b>{burst?reps:'12:40'}</b><span>{burst?'reps logged':'elapsed time'}</span></div>
        {burst && <div className="actions"><button className="secondary" onClick={()=>setReps(Math.max(0,reps-1))}>−</button><button className="primary" onClick={()=>setReps(reps+1)}>+ Add Rep</button></div>}
        <button className="complete" onClick={()=>go('complete')}>Complete {type} Workout</button>
      </section>
    </Shell>
  }
  if (page === 'burst') return <Workout type="Burst" />
  if (page === 'endurance') return <Workout type="Endurance" />

  if (page === 'complete') return (
    <Shell title="Workout Complete" subtitle="Quest cleared. Rewards calculated." back="daily">
      <section className="panel celebration"><div className="trophy">🏆</div><h2>QUEST COMPLETE!</h2><p>Leg Strength</p><div className="rewardGrid"><div><b>+30</b><span>XP</span></div><div><b>+20</b><span>Burst Points</span></div><div><b>6</b><span>Day Streak</span></div></div><button className="primary" onClick={()=>go('progress')}>View Progress & Achievements</button><button className="secondary" onClick={()=>go('dashboard')}>Return to Dashboard</button></section>
    </Shell>
  )

  if (page === 'progress') return (
    <Shell title="Progress / Achievements" subtitle="Track XP, milestones, personal records and consistency." back="dashboard">
      <div className="cards3"><div className="panel stat"><b>450</b><span>Current XP</span></div><div className="panel stat"><b>470</b><span>Lifetime XP</span></div><div className="panel stat"><b>7</b><span>Current Streak</span></div></div>
      <section className="panel"><h2>Achievement Collection</h2>{achievements.map(a=><div className="row" key={a[0]}><span>🏅</span><b>{a[0]}</b><span>{a[1]}</span><span className={`status ${a[2].toLowerCase()}`}>{a[2]}</span></div>)}</section>
      <section className="panel"><h2>Personal Records</h2><div className="grid2"><div className="record"><b>35</b><span>Push-ups / 2 min</span></div><div className="record"><b>12</b><span>Pull-ups / 2 min</span></div><div className="record"><b>105s</b><span>440-yard run</span></div><div className="record"><b>55</b><span>Squats / 2 min</span></div></div></section>
    </Shell>
  )

  if (page === 'store') return (
    <Shell title="Prize Store" subtitle="Spend the currency you earn through training." back="dashboard">
      <div className="cards2"><button className="choice burstChoice" onClick={()=>go('burstRewards')}><span>⚡</span><h2>Burst Rewards</h2><p>Balance: 120 Burst Points</p><b>Browse →</b></button><button className="choice endChoice" onClick={()=>go('endRewards')}><span>🔥</span><h2>Endurance Rewards</h2><p>Balance: 80 Endurance Points</p><b>Browse →</b></button></div>
    </Shell>
  )

  const Rewards = ({type}) => {
    const burst=type==='Burst'
    const items=burst?[['Athletic Headband',20,1],['Cool Headphones',40,3],['Designer Shirt',60,5]]:[['Energy Boost',30,2],['Running Shoes',55,3],['Elite Runner Badge',75,5]]
    return <Shell title={`${type} Rewards`} subtitle={`Use ${type} Points to unlock avatar rewards.`} back="store"><div className="shop">{items.map(([name,price,lvl])=><article className="panel item" key={name}><div className="itemPic">{burst?'⚡':'🔥'}</div><h2>{name}</h2><p>Level {lvl} required</p><b>{price} {type} Points</b><button className="primary" onClick={()=>flash(`${name} purchase simulated with mock data.`)}>Purchase</button></article>)}</div></Shell>
  }
  if (page === 'burstRewards') return <Rewards type="Burst" />
  if (page === 'endRewards') return <Rewards type="Endurance" />

  if (page === 'settings') return (
    <Shell title="Settings / Profile" subtitle="Manage your account, avatar and display preferences." back="dashboard">
      <div className="cards3"><button className="choice" onClick={()=>go('personal')}><span>👤</span><h2>Personal Info</h2><p>Profile and fitness details</p></button><button className="choice" onClick={()=>go('avatarManager')}><span>🧍</span><h2>Avatar Manager</h2><p>Appearance and equipment</p></button><button className="choice" onClick={()=>go('themes')}><span>◐</span><h2>Display Themes</h2><p>Day / night appearance</p></button></div>
      <section className="panel form wide"><h2>Engagement Settings</h2><label><input type="checkbox" defaultChecked/> Workout reminders enabled</label><label>Reminder time<input type="time" defaultValue="08:00"/></label><label>Rest days<select><option>Sunday</option><option>Saturday & Sunday</option><option>Custom</option></select></label><button className="primary" onClick={()=>flash('Settings saved locally.')}>Save Settings</button></section>
    </Shell>
  )

  if (page === 'personal') return (
    <Shell title="Personal Info" subtitle="Update your profile information and fitness goals." back="settings"><form className="panel form wide" onSubmit={e=>{e.preventDefault();flash('Profile saved locally.')}}><div className="grid2"><label>Display name<input defaultValue="AlexFit" required/></label><label>Email<input type="email" defaultValue="alex.fitness@example.com" required/></label><label>Height<input placeholder="5 ft 10 in"/></label><label>Weight<input placeholder="170 lb"/></label><label>Primary goal<select><option>Build strength</option><option>Improve endurance</option><option>Improve consistency</option></select></label><label>Time zone<select><option>Pacific Time</option><option>Mountain Time</option><option>Central Time</option><option>Eastern Time</option></select></label></div><button className="primary">Save Profile</button></form></Shell>
  )

  if (page === 'avatarManager') return (
    <Shell title="Avatar Manager" subtitle="Customize your appearance and equip owned rewards." back="settings"><div className="split"><section className="panel avatarStage"><div className="avatar huge">🏋️</div><span className="pill">LEVEL 5</span><h2>AlexFit</h2></section><section className="panel"><h2>Owned Items</h2>{['Athletic Headband','Cool Headphones','Running Shoes'].map((x,i)=><div className="row" key={x}><span>{i===2?'👟':'🎧'}</span><b>{x}</b><button className="small" onClick={()=>flash(`${x} equipped.`)}>Equip</button></div>)}<h2>Viewer Controls</h2><div className="actions"><button className="secondary" onClick={()=>flash('Avatar rotated left.')}>↺ Rotate</button><button className="secondary" onClick={()=>flash('Avatar zoom simulated.')}>＋ Zoom</button><button className="secondary" onClick={()=>flash('View reset.')}>Reset</button></div><p className="muted">Prototype 2 uses a 2D placeholder; controls demonstrate the planned 3D viewer interaction.</p></section></div></Shell>
  )

  if (page === 'themes') return (
    <Shell title="Display Themes" subtitle="Choose how FitQuest looks while you train." back="settings"><div className="cards2"><button className={`choice ${theme==='dark'?'selected':''}`} onClick={()=>setTheme('dark')}><span>🌙</span><h2>Night Mode</h2><p>Dark gaming interface with high contrast.</p></button><button className={`choice ${theme==='light'?'selected':''}`} onClick={()=>setTheme('light')}><span>☀️</span><h2>Day Mode</h2><p>Bright, clean interface for daytime use.</p></button></div></Shell>
  )

  return null
}
export default App
