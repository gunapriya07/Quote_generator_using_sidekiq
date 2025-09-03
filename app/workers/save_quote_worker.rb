class SaveQuoteWorker
  include Sidekiq::Job
  sidekiq_options queue: "default"

  def perform
    quote = Quote.order("RANDOM()").first
    Quote.create(content: quote.content, author: quote.author)
  end
end
