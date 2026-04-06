class KeywordMatcher
  def initialize(article)
    @article = article
  end

  def match
    matched_keywords = []
    searchable_text = build_searchable_text

    Keyword.enabled.find_each do |keyword|
      if matches?(searchable_text, keyword.name)
        matched_keywords << keyword
      end
    end

    matched_keywords
  end

  def match_and_link!
    matched_keywords = match
    matched_keywords.each do |keyword|
      ArticleKeyword.find_or_create_by!(article: @article, keyword: keyword)
    end
    matched_keywords
  end

  def self.match(article)
    new(article).match
  end

  def self.match_and_link!(article)
    new(article).match_and_link!
  end

  private

  def build_searchable_text
    [ @article.title, @article.content ].compact.join(" ").downcase
  end

  def matches?(text, keyword)
    normalized_keyword = keyword.downcase.strip
    text.include?(normalized_keyword)
  end
end
