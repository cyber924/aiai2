-- AIAI initial curated directory seed.
-- Idempotent: existing service rows are preserved; unique slug/domain prevents duplicate inserts.
-- Scores intentionally start at zero; do not imply measured popularity or quality.
INSERT OR IGNORE INTO services
(id,name,slug,canonical_url,domain,description,category,pricing,status,source_url,confidence,quality_score,popularity_score,user_rating,rating_count,created_at,updated_at)
VALUES
('seed-001','ChatGPT','chatgpt','https://chatgpt.com/','chatgpt.com','OpenAI의 대화형 AI 서비스로 글쓰기, 분석, 코딩, 이미지 등 범용 작업을 지원합니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-002','Claude','claude','https://claude.ai/','claude.ai','Anthropic의 AI 어시스턴트로 문서 이해, 글쓰기, 분석 및 코딩 작업을 지원합니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-003','Gemini','gemini','https://gemini.google.com/','gemini.google.com','Google의 멀티모달 AI 어시스턴트입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-004','Microsoft Copilot','microsoft-copilot','https://copilot.microsoft.com/','copilot.microsoft.com','Microsoft의 AI 어시스턴트 및 생산성 서비스입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-005','Grok','grok','https://grok.com/','grok.com','xAI의 대화형 AI 서비스입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-006','DeepSeek','deepseek','https://www.deepseek.com/','deepseek.com','DeepSeek의 AI 어시스턴트 및 모델 서비스입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-007','Perplexity','perplexity','https://www.perplexity.ai/','perplexity.ai','웹 검색과 출처 기반 답변을 제공하는 AI 검색 서비스입니다.','search','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-008','Poe','poe','https://poe.com/','poe.com','여러 AI 모델과 사용자 제작 봇을 이용할 수 있는 대화형 플랫폼입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-009','Meta AI','meta-ai','https://www.meta.ai/','meta.ai','Meta의 생성형 AI 어시스턴트입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-010','Qwen Chat','qwen-chat','https://chat.qwen.ai/','chat.qwen.ai','Alibaba의 Qwen 모델 기반 AI 어시스턴트입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-011','Mistral Le Chat','mistral-le-chat','https://chat.mistral.ai/','chat.mistral.ai','Mistral AI의 대화형 어시스턴트입니다.','chatbot','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-012','NotebookLM','notebooklm','https://notebooklm.google.com/','notebooklm.google.com','사용자가 제공한 자료를 바탕으로 질의응답과 요약을 지원하는 Google의 리서치 도구입니다.','productivity','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-013','Hugging Face','hugging-face','https://huggingface.co/','huggingface.co','AI 모델, 데이터셋, 데모 및 개발자 커뮤니티를 제공하는 플랫폼입니다.','other','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-014','OpenRouter','openrouter','https://openrouter.ai/','openrouter.ai','여러 제공사의 언어 모델을 통합된 API로 연결하는 플랫폼입니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-015','Replicate','replicate','https://replicate.com/','replicate.com','클라우드에서 다양한 머신러닝 모델을 실행할 수 있는 플랫폼입니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-016','Midjourney','midjourney','https://www.midjourney.com/','midjourney.com','텍스트 프롬프트 기반 이미지 생성 서비스입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-017','Adobe Firefly','adobe-firefly','https://firefly.adobe.com/','firefly.adobe.com','Adobe의 생성형 이미지 및 크리에이티브 도구입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-018','Ideogram','ideogram','https://ideogram.ai/','ideogram.ai','이미지 생성과 이미지 내 텍스트 표현에 초점을 둔 서비스입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-019','Leonardo AI','leonardo-ai','https://leonardo.ai/','leonardo.ai','이미지 및 시각 콘텐츠 생성·편집 플랫폼입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-020','Canva','canva','https://www.canva.com/','canva.com','디자인·프레젠테이션 제작 플랫폼으로 AI 기반 제작 기능을 제공합니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-021','Freepik','freepik','https://www.freepik.com/','freepik.com','디자인 리소스와 AI 이미지 생성·편집 기능을 제공하는 플랫폼입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-022','Photoroom','photoroom','https://www.photoroom.com/','photoroom.com','제품 사진 및 이미지 배경 제거·편집을 지원하는 AI 도구입니다.','image','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-023','Runway','runway','https://runwayml.com/','runwayml.com','생성형 영상 제작 및 영상 편집 도구를 제공하는 플랫폼입니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-024','Pika','pika','https://pika.art/','pika.art','생성형 AI 기반 영상 제작 서비스입니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-025','Kling AI','kling-ai','https://klingai.com/','klingai.com','텍스트와 이미지 기반 영상 생성 서비스를 제공합니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-026','Luma AI','luma-ai','https://lumalabs.ai/','lumalabs.ai','영상 생성 및 3D 관련 생성형 AI 도구를 제공합니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-027','HeyGen','heygen','https://www.heygen.com/','heygen.com','AI 아바타와 다국어 영상 제작 플랫폼입니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-028','Synthesia','synthesia','https://www.synthesia.io/','synthesia.io','AI 아바타 기반 비즈니스 영상 제작 플랫폼입니다.','video','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-029','Cursor','cursor','https://cursor.com/','cursor.com','AI 기능을 중심으로 설계된 코드 편집기입니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-030','GitHub Copilot','github-copilot','https://github.com/features/copilot','github.com','코드 작성과 개발 워크플로를 지원하는 AI 코딩 도구입니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-031','Replit','replit','https://replit.com/','replit.com','브라우저 기반 개발 환경과 AI 앱 제작 기능을 제공합니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-032','Lovable','lovable','https://lovable.dev/','lovable.dev','자연어 프롬프트로 웹 애플리케이션 제작을 지원합니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-033','Windsurf','windsurf','https://windsurf.com/','windsurf.com','AI 에이전트 기능을 갖춘 개발 환경입니다.','coding','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-034','ElevenLabs','elevenlabs','https://elevenlabs.io/','elevenlabs.io','AI 음성 생성, 텍스트 음성 변환 및 오디오 도구를 제공합니다.','audio','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-035','Suno','suno','https://suno.com/','suno.com','텍스트 프롬프트 등을 활용한 AI 음악 생성 서비스입니다.','audio','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-036','Udio','udio','https://www.udio.com/','udio.com','생성형 AI 음악 제작 서비스입니다.','audio','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-037','Descript','descript','https://www.descript.com/','descript.com','텍스트 기반 오디오·영상 편집과 전사 기능을 제공하는 도구입니다.','audio','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-038','Gamma','gamma','https://gamma.app/','gamma.app','AI를 활용해 프레젠테이션과 문서, 웹페이지 제작을 지원합니다.','productivity','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-039','Notion','notion','https://www.notion.com/','notion.com','문서·프로젝트 워크스페이스에 AI 검색과 작성 기능을 결합한 플랫폼입니다.','productivity','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-040','Grammarly','grammarly','https://www.grammarly.com/','grammarly.com','AI 기반 글쓰기 보조 및 문장 개선 도구입니다.','productivity','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now')),
('seed-041','Genspark','genspark','https://www.genspark.ai/','genspark.ai','검색과 리서치 및 작업 수행을 지원하는 AI 플랫폼입니다.','search','unknown','active','https://a16z.com/100-gen-ai-apps-7/',0.8,0,0,0,0,datetime('now'),datetime('now'));

-- Build the first category ranking snapshot from neutral seed scores.
INSERT OR IGNORE INTO ranking_snapshots(service_id,category,rank,score,snapshot_date)
SELECT id,category,
       ROW_NUMBER() OVER (PARTITION BY category ORDER BY name),
       0,
       date('now')
FROM services
WHERE id LIKE 'seed-%' AND status='active';
