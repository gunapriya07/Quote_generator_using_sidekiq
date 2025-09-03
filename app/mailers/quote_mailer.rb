class QuoteMailer < ApplicationMailer
  def send_quote(quote, email)
    @quote = quote
    mail(to: email, subject: "Your Quote of the Day")
  end
end
