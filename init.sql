-- ACUS Pod - Core Schema
-- PostgreSQL 16+

-- ============================================
-- BIOMETRIA
-- ============================================

CREATE TABLE IF NOT EXISTS sleep_sessions (
    id SERIAL PRIMARY KEY,
    date DATE UNIQUE NOT NULL,
    start_time TIMESTAMPTZ,
    end_time TIMESTAMPTZ,
    duration_minutes INTEGER,
    deep_minutes INTEGER,
    rem_minutes INTEGER,
    light_minutes INTEGER,
    awake_minutes INTEGER,
    sleep_score INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS daily_activity (
    id SERIAL PRIMARY KEY,
    date DATE UNIQUE NOT NULL,
    steps INTEGER,
    active_calories FLOAT,
    total_calories FLOAT,
    distance_meters FLOAT,
    active_minutes INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS heart_rate_measurements (
    id SERIAL PRIMARY KEY,
    measured_at TIMESTAMPTZ NOT NULL,
    bpm INTEGER NOT NULL,
    sleep_session_id INTEGER REFERENCES sleep_sessions(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS weight_measurements (
    id SERIAL PRIMARY KEY,
    measured_at TIMESTAMPTZ NOT NULL,
    weight_kg FLOAT NOT NULL,
    bmi FLOAT,
    fat_percent FLOAT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS blood_pressure (
    id SERIAL PRIMARY KEY,
    measured_at TIMESTAMPTZ NOT NULL,
    systolic INTEGER NOT NULL,
    diastolic INTEGER NOT NULL,
    pulse INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS hrv_measurements (
    id SERIAL PRIMARY KEY,
    measured_at TIMESTAMPTZ NOT NULL,
    rmssd FLOAT NOT NULL,
    sleep_session_id INTEGER REFERENCES sleep_sessions(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS spo2_measurements (
    id SERIAL PRIMARY KEY,
    measured_at TIMESTAMPTZ NOT NULL,
    value FLOAT NOT NULL,
    sleep_session_id INTEGER REFERENCES sleep_sessions(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS lab_results (
    id SERIAL PRIMARY KEY,
    test_date DATE NOT NULL,
    parameter VARCHAR(100) NOT NULL,
    value NUMERIC NOT NULL,
    unit VARCHAR(50),
    ref_min NUMERIC,
    ref_max NUMERIC,
    flag VARCHAR(1) CHECK (flag IN ('H', 'L', 'N')),
    source VARCHAR(100),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(test_date, parameter)
);

CREATE TABLE IF NOT EXISTS exercise_sessions (
    id SERIAL PRIMARY KEY,
    date DATE NOT NULL,
    exercise_type VARCHAR(50) NOT NULL,
    start_time TIMESTAMPTZ,
    end_time TIMESTAMPTZ,
    duration_minutes INTEGER,
    calories FLOAT,
    distance_meters FLOAT,
    steps INTEGER,
    avg_hr INTEGER,
    source VARCHAR(30) DEFAULT 'manual',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(date, exercise_type, start_time)
);

-- ============================================
-- NAWYKI I DECYZJE
-- ============================================

CREATE TABLE IF NOT EXISTS habit_goals (
    id VARCHAR(64) PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT DEFAULT '',
    domain VARCHAR(64) DEFAULT '',
    perfect_description TEXT DEFAULT '',
    emergency_description TEXT DEFAULT '',
    failed_description TEXT DEFAULT '',
    skip_description TEXT DEFAULT '',
    away_description TEXT DEFAULT '',
    is_active BOOLEAN DEFAULT TRUE,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS habit_entries (
    id SERIAL PRIMARY KEY,
    goal_id VARCHAR(64) NOT NULL REFERENCES habit_goals(id),
    entry_date DATE NOT NULL,
    status VARCHAR(16) NOT NULL CHECK (status IN ('perfect', 'emergency', 'failed', 'skip', 'away')),
    reason VARCHAR(64),
    logged_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (goal_id, entry_date)
);

CREATE TABLE IF NOT EXISTS decisions (
    id SERIAL PRIMARY KEY,
    subject TEXT NOT NULL DEFAULT '',
    decision_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(16) DEFAULT 'in_progress' CHECK (status IN ('in_progress', 'completed', 'reflected')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    stop_done BOOLEAN DEFAULT FALSE,
    scan_head BOOLEAN DEFAULT FALSE,
    scan_chest BOOLEAN DEFAULT FALSE,
    scan_stomach BOOLEAN DEFAULT FALSE,
    scan_hands BOOLEAN DEFAULT FALSE,
    scan_legs BOOLEAN DEFAULT FALSE,
    scan_overall BOOLEAN DEFAULT FALSE,
    emotion_label VARCHAR(64) DEFAULT '',
    emotion_intensity INT DEFAULT 5 CHECK (emotion_intensity BETWEEN 1 AND 10),
    state_energy INT DEFAULT 5 CHECK (state_energy BETWEEN 1 AND 10),
    state_clarity INT DEFAULT 5 CHECK (state_clarity BETWEEN 1 AND 10),
    state_calm INT DEFAULT 5 CHECK (state_calm BETWEEN 1 AND 10),
    state_confidence INT DEFAULT 5 CHECK (state_confidence BETWEEN 1 AND 10),
    context TEXT DEFAULT '',
    value_1 TEXT DEFAULT '',
    value_2 TEXT DEFAULT '',
    value_3 TEXT DEFAULT '',
    gut_impulse_a TEXT DEFAULT '',
    gut_impulse_b TEXT DEFAULT '',
    gut_impulse_c TEXT DEFAULT '',
    simulate_a TEXT DEFAULT '',
    simulate_b TEXT DEFAULT '',
    simulate_c TEXT DEFAULT '',
    chosen_option VARCHAR(1) DEFAULT '' CHECK (chosen_option IN ('', 'A', 'B', 'C')),
    chosen_description TEXT DEFAULT '',
    chosen_test_mvp TEXT DEFAULT '',
    reflect_outcome TEXT DEFAULT '',
    reflect_learnings TEXT DEFAULT '',
    reflect_next_time TEXT DEFAULT ''
);

-- ============================================
-- INDEKSY
-- ============================================

CREATE INDEX IF NOT EXISTS idx_sleep_date ON sleep_sessions(date);
CREATE INDEX IF NOT EXISTS idx_activity_date ON daily_activity(date);
CREATE INDEX IF NOT EXISTS idx_hr_measured_at ON heart_rate_measurements(measured_at);
CREATE INDEX IF NOT EXISTS idx_weight_measured_at ON weight_measurements(measured_at);
CREATE INDEX IF NOT EXISTS idx_bp_measured_at ON blood_pressure(measured_at);
CREATE INDEX IF NOT EXISTS idx_hrv_measured_at ON hrv_measurements(measured_at);
CREATE INDEX IF NOT EXISTS idx_spo2_measured_at ON spo2_measurements(measured_at);
CREATE INDEX IF NOT EXISTS idx_lab_results_date ON lab_results(test_date DESC);
CREATE INDEX IF NOT EXISTS idx_lab_results_param ON lab_results(parameter);
CREATE INDEX IF NOT EXISTS idx_exercise_date ON exercise_sessions(date);
CREATE INDEX IF NOT EXISTS idx_habit_entries_date ON habit_entries(entry_date DESC);
CREATE INDEX IF NOT EXISTS idx_habit_entries_goal ON habit_entries(goal_id);
CREATE INDEX IF NOT EXISTS idx_decisions_date ON decisions(decision_date DESC);
