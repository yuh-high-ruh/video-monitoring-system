-- Video Monitoring System Database Schema
-- Phase 2: SQLite Implementation

-- Persons Table: Core identity records
CREATE TABLE IF NOT EXISTS Persons (
    person_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    flagged INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

-- Detections Table: Records when flagged persons are detected
CREATE TABLE IF NOT EXISTS Detections (
    detection_id INTEGER PRIMARY KEY AUTOINCREMENT,
    person_id INTEGER NOT NULL,
    image_path TEXT NOT NULL,
    confidence_score REAL NOT NULL,
    face_embedding BLOB NOT NULL,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (person_id) REFERENCES Persons(person_id)
);

-- Alerts Table: Notifications sent to business owner
CREATE TABLE IF NOT EXISTS Alerts (
    alert_id INTEGER PRIMARY KEY AUTOINCREMENT,
    person_id INTEGER NOT NULL,
    detection_id INTEGER NOT NULL,
    resolved INTEGER DEFAULT 0,
    resolved_at TIMESTAMP,
    resolution_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (person_id) REFERENCES Persons(person_id),
    FOREIGN KEY (detection_id) REFERENCES Detections(detection_id)
);

-- Resolution Log: Audit trail for owner actions
CREATE TABLE IF NOT EXISTS Resolution_Log (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    alert_id INTEGER NOT NULL,
    action TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (alert_id) REFERENCES Alerts(alert_id)
);

-- Indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_persons_flagged ON Persons(flagged);
CREATE INDEX IF NOT EXISTS idx_detections_person ON Detections(person_id);
CREATE INDEX IF NOT EXISTS idx_detections_detected_at ON Detections(detected_at);
CREATE INDEX IF NOT EXISTS idx_alerts_person ON Alerts(person_id);
CREATE INDEX IF NOT EXISTS idx_alerts_resolved ON Alerts(resolved);
