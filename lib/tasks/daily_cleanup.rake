namespace :daily do
  desc "Example cron job"
  task cleanup: :environment do
    puts "Cron running at #{Time.now}"
  end
end
