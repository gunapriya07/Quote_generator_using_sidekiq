class CleanupWorker
  include Sidekiq::Job
  sidekiq_options queue: "maintenance"

  def perform
    Rails.logger.info "Cleanup performed at \\#{Time.current}"
  end
end
