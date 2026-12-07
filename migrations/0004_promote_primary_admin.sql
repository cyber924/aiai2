-- 일반 회원가입을 완료한 cyber924@naver.com 계정을 관리자 권한으로 승급
UPDATE users SET role='admin' WHERE email='cyber924@naver.com';
