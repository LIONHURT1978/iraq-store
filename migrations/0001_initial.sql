PRAGMA foreign_keys=ON;
CREATE TABLE IF NOT EXISTS users (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, phone TEXT NOT NULL UNIQUE, email TEXT NOT NULL DEFAULT '',
 salt TEXT NOT NULL, password_hash TEXT NOT NULL, created_at INTEGER NOT NULL, is_demo INTEGER NOT NULL DEFAULT 0
);
CREATE UNIQUE INDEX IF NOT EXISTS users_email_unique ON users(email) WHERE email<>'';
CREATE TABLE IF NOT EXISTS sessions (
 token TEXT PRIMARY KEY, role TEXT NOT NULL CHECK(role IN ('user','admin')), user_id TEXT,
 expires_at INTEGER NOT NULL, FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE INDEX IF NOT EXISTS sessions_expiry ON sessions(expires_at);
CREATE TABLE IF NOT EXISTS properties (
 id TEXT PRIMARY KEY, title TEXT NOT NULL, section TEXT NOT NULL DEFAULT 'عقارات', type TEXT NOT NULL DEFAULT 'بيع',
 category TEXT NOT NULL DEFAULT '', price REAL NOT NULL DEFAULT 0, currency TEXT NOT NULL DEFAULT 'USD',
 city TEXT NOT NULL DEFAULT '', area TEXT NOT NULL DEFAULT '', size REAL NOT NULL DEFAULT 0,
 rooms INTEGER NOT NULL DEFAULT 0, bathrooms INTEGER NOT NULL DEFAULT 0, description TEXT NOT NULL DEFAULT '',
 images TEXT NOT NULL DEFAULT '[]', phone TEXT NOT NULL DEFAULT '', featured INTEGER NOT NULL DEFAULT 0,
 owner_id TEXT, status TEXT NOT NULL DEFAULT 'approved', created_at INTEGER NOT NULL, demo INTEGER NOT NULL DEFAULT 0,
 FOREIGN KEY(owner_id) REFERENCES users(id) ON DELETE SET NULL
);
CREATE INDEX IF NOT EXISTS properties_status_created ON properties(status,created_at DESC);
CREATE INDEX IF NOT EXISTS properties_owner ON properties(owner_id,created_at DESC);
CREATE TABLE IF NOT EXISTS inquiries (
 id TEXT PRIMARY KEY, property_id TEXT NOT NULL DEFAULT '', name TEXT NOT NULL, phone TEXT NOT NULL,
 message TEXT NOT NULL DEFAULT '', created_at INTEGER NOT NULL
);
