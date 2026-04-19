"""
Initialize SQLite Database for Video Monitoring System
Phase 2: Database Setup
"""

import sqlite3
from pathlib import Path

def init_database(db_path="data/video_monitoring.db"):
    """Create SQLite database with schema"""
    
    db_path = Path(db_path)
    db_path.parent.mkdir(parents=True, exist_ok=True)
    
    # Read schema
    with open("database_schema.sql", "r") as f:
        schema = f.read()
    
    # Create database
    conn = sqlite3.connect(str(db_path))
    cursor = conn.cursor()
    
    # Execute schema
    cursor.executescript(schema)
    conn.commit()
    
    print(f"✓ Database created: {db_path}")
    
    # Verify tables
    cursor.execute(
        "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"
    )
    tables = cursor.fetchall()
    print(f"✓ Tables created: {[t[0] for t in tables]}")
    
    conn.close()

if __name__ == "__main__":
    init_database()
    print("\n✓ Phase 2 Database Setup Complete!")
