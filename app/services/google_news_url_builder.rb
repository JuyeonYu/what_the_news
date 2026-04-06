class GoogleNewsUrlBuilder
  BASE_URL = "https://news.google.com/rss/search".freeze
  DEFAULT_LANGUAGE = "ko".freeze
  DEFAULT_COUNTRY = "KR".freeze

  def initialize(keyword, language: DEFAULT_LANGUAGE, country: DEFAULT_COUNTRY)
    @keyword = keyword
    @language = language
    @country = country
  end

  def build
    params = {
      q: @keyword,
      hl: @language,
      gl: @country,
      ceid: "#{@country}:#{@language}"
    }

    "#{BASE_URL}?#{URI.encode_www_form(params)}"
  end

  def self.build(keyword, **options)
    new(keyword, **options).build
  end
end
