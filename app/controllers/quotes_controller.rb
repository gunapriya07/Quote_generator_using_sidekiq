class QuotesController < ApplicationController
  def index
    # Display quotes or button
  end

  def generate
    SaveQuoteWorker.perform_async
    EmailQuoteWorker.perform_async("gunapriya77776@gmail.com")
    CleanupWorker.perform_async
    redirect_to quotes_path, notice: "Jobs enqueued!"
  end
end
