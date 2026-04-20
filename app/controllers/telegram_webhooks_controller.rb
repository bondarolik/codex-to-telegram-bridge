class TelegramWebhooksController < ApplicationController
  skip_forgery_protection

  def create
    Telegram::UpdateProcessor.new(payload: params.to_unsafe_h).call
    head :ok
  rescue => e
    Rails.logger.error("[TelegramWebhook] #{e.class}: #{e.message}")
    Rails.logger.error(e.backtrace.join("\n")) if e.backtrace.present?
    head :ok
  end
end
