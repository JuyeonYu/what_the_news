# ae_staff

뉴스 스크랩 자동화 SaaS

## 프로젝트 개요

ae_staff는 RSS 피드 기반 뉴스 스크랩 자동화 서비스입니다. 사용자가 등록한 키워드와 매칭되는 뉴스를 자동으로 수집하고 알림을 제공합니다.

**대상 사용자**: 특정 주제나 키워드 관련 뉴스를 지속적으로 모니터링해야 하는 개인/기업

## 기술 스택

- **Framework**: Rails 8.1.2
- **Ruby**: 4.0
- **Database**: SQLite3 (개발/프로덕션)
- **Frontend**: Hotwire (Turbo + Stimulus)
- **Background Jobs**: Solid Queue
- **인증**: Rails 8 내장 인증 생성기

## 핵심 기능

1. **RSS 피드 뉴스 수집**
   - 언론사 RSS 피드 지원
   - 구글 뉴스 RSS 지원
   - 1시간마다 자동 수집

2. **키워드 필터링**
   - 사용자별 키워드 등록
   - 키워드 매칭 뉴스 자동 분류

3. **알림 시스템**
   - 이메일 알림
   - 웹훅 알림

4. **리포트 (향후)**
   - 주간/월간 리포트 생성

## 데이터 모델

```
User
├── has_many :keywords
├── has_many :news_sources
├── has_many :alerts
└── has_many :reports

Keyword
├── belongs_to :user
└── has_many :articles, through: :article_keywords

NewsSource
├── belongs_to :user
├── has_many :articles
└── url, name, source_type (rss/google_news)

Article
├── belongs_to :news_source
├── has_many :keywords, through: :article_keywords
└── title, url, content, published_at

Alert
├── belongs_to :user
└── alert_type (email/webhook), endpoint, enabled

Report (향후)
├── belongs_to :user
└── report_type, period_start, period_end, content
```

## RSS 피드 시스템 (핵심 구조)

### 서비스 클래스
- `app/services/rss_fetcher.rb` - RSS 피드 HTTP 요청 및 파싱
- `app/services/keyword_matcher.rb` - 키워드 매칭 로직
- `app/services/alert_sender.rb` - 알림 발송 (이메일/웹훅)

### 백그라운드 잡
- `app/jobs/fetch_feeds_job.rb` - 모든 피드 수집 (1시간 주기)
- `app/jobs/process_article_job.rb` - 개별 기사 처리 및 키워드 매칭
- `app/jobs/send_alert_job.rb` - 알림 발송

### Solid Queue 설정 (config/recurring.yml)
```yaml
fetch_feeds:
  class: FetchFeedsJob
  schedule: every hour
```

### RSS 파싱 흐름
1. FetchFeedsJob → NewsSource 순회
2. RssFetcher로 피드 파싱
3. 새 기사 발견 시 Article 생성
4. KeywordMatcher로 매칭 키워드 연결
5. 매칭 시 AlertSender로 알림

## 개발 가이드

### 인증
- Devise 대신 Rails 8 내장 인증 생성기 사용
- 회원가입 기능은 직접 구현

### 백그라운드 잡
- Solid Queue 사용 (Redis 불필요)
- RSS 수집은 1시간 주기 recurring job

### 요금 플랜
- 추후 구현 예정

## 명령어

```bash
# 서버 실행
bin/rails server

# 콘솔
bin/rails console

# 데이터베이스
bin/rails db:migrate
bin/rails db:seed

# 테스트
bin/rails test

# Solid Queue 워커
bin/jobs
```
