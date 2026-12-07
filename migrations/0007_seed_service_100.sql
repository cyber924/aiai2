-- One additional curated service to complete the first 100-service milestone.
INSERT OR IGNORE INTO services
(id,name,slug,canonical_url,domain,description,category,pricing,status,source_url,confidence,quality_score,popularity_score,user_rating,rating_count,created_at,updated_at)
VALUES
('seed3-001','Ollama','ollama.com','https://ollama.com/','ollama.com','로컬 환경에서 대규모 언어 모델을 실행하고 관리할 수 있는 도구입니다. 운영사: Ollama.','other','unknown','active','https://github.com/ahdpe/awesome-ai-tools-2026',0.75,0,0,0,0,datetime('now'),datetime('now'));
INSERT OR IGNORE INTO ranking_snapshots(service_id,category,rank,score,snapshot_date)
SELECT id,category,ROW_NUMBER() OVER (PARTITION BY category ORDER BY name),0,date('now')
FROM services WHERE id='seed3-001' AND status='active';