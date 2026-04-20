require "net/http"
require "json"

namespace :telegram do
  desc "Set Telegram webhook. Usage: bin/rails telegram:set_webhook URL=https://your-url"
  task set_webhook: :environment do
    token = ENV["TELEGRAM_BOT_TOKEN"]
    url   = ENV["URL"]

    if token.blank?
      abort "❌ TELEGRAM_BOT_TOKEN is missing"
    end

    if url.blank?
      abort "❌ URL is required. Example:\n   bin/rails telegram:set_webhook URL=https://your-url/telegram/webhook"
    end

    webhook_url = "#{url}/telegram/webhook"

    uri = URI("https://api.telegram.org/bot#{token}/setWebhook")

    request = Net::HTTP::Post.new(uri)
    request.set_form_data({ url: webhook_url })

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    body = JSON.parse(response.body)

    puts "🔗 Setting webhook to: #{webhook_url}"
    puts "📡 Response status: #{response.code}"
    puts "📦 Response body: #{body}"

    if body["ok"]
      puts "✅ Webhook successfully set"
    else
      puts "❌ Failed to set webhook"
    end
  end

  desc "Get Telegram webhook info"
  task webhook_info: :environment do
    token = ENV["TELEGRAM_BOT_TOKEN"]
    abort "❌ TELEGRAM_BOT_TOKEN missing" if token.blank?

    uri = URI("https://api.telegram.org/bot#{token}/getWebhookInfo")

    response = Net::HTTP.get_response(uri)
    body = JSON.parse(response.body)

    puts JSON.pretty_generate(body)
  end
end
