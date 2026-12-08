-- Global discovery pipeline expansion. Existing services and member data are preserved.
ALTER TABLE discovery_candidates ADD COLUMN ai_status TEXT NOT NULL DEFAULT 'queued';
ALTER TABLE discovery_candidates ADD COLUMN ai_score REAL NOT NULL DEFAULT 0;
ALTER TABLE discovery_candidates ADD COLUMN category TEXT NOT NULL DEFAULT 'other';
ALTER TABLE discovery_candidates ADD COLUMN pricing TEXT NOT NULL DEFAULT 'unknown';
ALTER TABLE discovery_candidates ADD COLUMN verified_url TEXT;
ALTER TABLE discovery_candidates ADD COLUMN evidence_json TEXT;
ALTER TABLE discovery_candidates ADD COLUMN review_reason TEXT;
ALTER TABLE discovery_candidates ADD COLUMN evaluated_at TEXT;
ALTER TABLE discovery_candidates ADD COLUMN evaluation_attempts INTEGER NOT NULL DEFAULT 0;
ALTER TABLE services ADD COLUMN verification_status TEXT NOT NULL DEFAULT 'legacy';
ALTER TABLE services ADD COLUMN auto_approved INTEGER NOT NULL DEFAULT 0;
ALTER TABLE services ADD COLUMN verified_at TEXT;
ALTER TABLE services ADD COLUMN last_checked_at TEXT;
ALTER TABLE services ADD COLUMN evidence_json TEXT;
CREATE INDEX IF NOT EXISTS idx_candidate_ai_queue ON discovery_candidates(ai_status,status,first_seen_at);
CREATE INDEX IF NOT EXISTS idx_services_auto_approved ON services(auto_approved,verified_at);
CREATE TABLE IF NOT EXISTS discovery_evaluations(id TEXT PRIMARY KEY,candidate_id TEXT NOT NULL REFERENCES discovery_candidates(id),model TEXT NOT NULL,score REAL NOT NULL DEFAULT 0,decision TEXT NOT NULL,result_json TEXT NOT NULL,evidence_json TEXT NOT NULL,created_at TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS idx_discovery_evaluations_candidate ON discovery_evaluations(candidate_id,created_at DESC);
INSERT OR IGNORE INTO discovery_sources(id,name,feed_url,enabled,created_at) VALUES
('hn-ai','Hacker News','https://hnrss.org/newest?q=AI+tool+OR+AI+startup',1,datetime('now')),
('hf-blog','Hugging Face Blog','https://huggingface.co/blog/feed.xml',1,datetime('now')),
('google-ai','Google AI Blog','https://blog.google/technology/ai/rss/',1,datetime('now')),
('venturebeat-ai','VentureBeat AI','https://venturebeat.com/category/ai/feed/',1,datetime('now')),
('google-news-ai-tools','Google News AI tools','https://news.google.com/rss/search?q=new+AI+tool+launch&hl=en-US&gl=US&ceid=US:en',1,datetime('now')),
('google-news-ai-startups','Google News AI startups','https://news.google.com/rss/search?q=new+AI+startup+launch&hl=en-US&gl=US&ceid=US:en',1,datetime('now')),
('github-blog-ai','GitHub Blog','https://github.blog/category/ai/feed/',1,datetime('now'));
