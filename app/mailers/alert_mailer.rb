class AlertMailer < ApplicationMailer
  def keyword_match(user:, article:, keywords:)
    @user = user
    @article = article
    @keywords = keywords
    @keyword_names = keywords.map(&:name).join(", ")

    mail(
      to: user.email_address,
      subject: "[ae_staff] 키워드 매칭: #{@keyword_names}"
    )
  end
end
