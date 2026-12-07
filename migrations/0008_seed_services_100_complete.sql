-- Two additional distinct services complete the 100-service directory target.
INSERT OR IGNORE INTO services
(id,name,slug,canonical_url,domain,description,category,pricing,status,source_url,confidence,quality_score,popularity_score,user_rating,rating_count,created_at,updated_at)
VALUES
('seed4-001','Open WebUI','openwebui.com','https://openwebui.com/','openwebui.com','자체 호스팅 환경에서 다양한 언어 모델과 상호작용할 수 있는 오픈소스 AI 인터페이스입니다.','other','unknown','active','https://github.com/ahdpe/awesome-ai-tools-2026',0.75,0,0,0,0,datetime('now'),datetime('now')),
('seed4-002','LM Studio','lmstudio.ai','https://lmstudio.ai/','lmstudio.ai','개인 컴퓨터에서 로컬 언어 모델을 검색하고 실행할 수 있는 데스크톱 도구입니다.','other','unknown','active','https://github.com/ahdpe/awesome-ai-tools-2026',0.75,0,0,0,0,datetime('now'),datetime('now'));
INSERT OR IGNORE INTO ranking_snapshots(service_id,category,rank,score,snapshot_date)
SELECT id,category,ROW_NUMBER() OVER (PARTITION BY category ORDER BY name),0,date('now')
FROM services WHERE id IN ('seed4-001','seed4-002') AND status='active';