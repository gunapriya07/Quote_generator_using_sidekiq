class EmailQuoteWorker
  include Sidekiq::Job
  sidekiq_options queue: "mailers"

  def perform(email)
    quote = Quote.order("RANDOM()").first
    # Send real email
    QuoteMailer.send_quote(quote, email).deliver_later
  end
end
