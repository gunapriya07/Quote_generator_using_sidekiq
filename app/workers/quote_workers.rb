class SaveQuoteWorker
  include Sidekiq::Job
  sidekiq_options queue: "default"

  def perform
    quote = Quote.order("RANDOM()").first
    Quote.create(content: quote.content, author: quote.author)
  end
end

class EmailQuoteWorker
  include Sidekiq::Job
  sidekiq_options queue: "mailers"

  def perform(email)
    quote = Quote.order("RANDOM()").first
    # Simulate sending email (replace with actual mailer logic)
    Rails.logger.info "Email sent to \\#{email}: \\#{quote.content} - \\#{quote.author}"
  end
end

class CleanupWorker
  include Sidekiq::Job
  sidekiq_options queue: "maintenance"

  def perform
    Rails.logger.info "Cleanup performed at \\#{Time.current}"
  end
end
