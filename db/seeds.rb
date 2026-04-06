# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# 시스템 제공 뉴스 소스 (user: nil)
# 사용자가 선택하여 구독할 수 있는 국내 주요 언론사 RSS 피드

news_sources = [
  # 종합 일간지
  { name: "조선일보", url: "https://www.chosun.com/arc/outboundfeeds/rss/?outputType=xml", source_type: :rss },
  { name: "중앙일보", url: "https://rss.joins.com/joins_news_list.xml", source_type: :rss },
  { name: "동아일보", url: "https://rss.donga.com/total.xml", source_type: :rss },
  { name: "한겨레", url: "https://www.hani.co.kr/rss/", source_type: :rss },
  { name: "경향신문", url: "https://www.khan.co.kr/rss/rssdata/total_news.xml", source_type: :rss },

  # 통신사
  { name: "연합뉴스", url: "https://www.yna.co.kr/rss/all.xml", source_type: :rss },

  # 경제지
  { name: "매일경제", url: "https://www.mk.co.kr/rss/30000001/", source_type: :rss },
  { name: "한국경제", url: "https://www.hankyung.com/feed/all-news", source_type: :rss },

  # IT/기술
  { name: "전자신문", url: "https://rss.etnews.com/Section901.xml", source_type: :rss },
  { name: "ZDNet Korea", url: "https://zdnet.co.kr/rss/all_news.xml", source_type: :rss },
  { name: "블로터", url: "https://www.bloter.net/feed", source_type: :rss }
]

news_sources.each do |source_attrs|
  NewsSource.find_or_create_by!(name: source_attrs[:name]) do |source|
    source.url = source_attrs[:url]
    source.source_type = source_attrs[:source_type]
    source.user = nil  # 시스템 제공
    source.enabled = true
  end
end

puts "Created #{NewsSource.system_provided.count} system-provided news sources"
