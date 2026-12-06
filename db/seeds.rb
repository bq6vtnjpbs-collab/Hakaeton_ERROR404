puts "start..."

load Rails.root.join('db/seeds/users.rb')
load Rails.root.join('db/seeds/campaigns.rb')
load Rails.root.join("db/seeds/criterions.rb")
load Rails.root.join("db/seeds/events.rb")

USERS.each do |user_data|
  User.find_or_create_by!(login: user_data[:login]) do |user|
    user.full_name = user_data[:full_name]
    user.password = user_data[:password]
    user.role = user_data[:role]
    user.group_name = user_data[:group_name]
    user.institute = user_data[:institute]
    user.study_direction = user_data[:study_direction]
  end
end

CAMPAIGNS.each do |campaign_data|
  Campaign.find_or_create_by!(campaign_type: campaign_data[:campaign_type]) do |campaign|
    campaign.name = campaign_data[:name]
  end
end

CRITERIONS.each do |attributes|
  Criterion.find_or_create_by!(
    activity_area: attributes[:activity_area],
    criterion_number: attributes[:criterion_number],
    name: attributes[:name]
  ) do |criterion|
    criterion.level = attributes[:level]
    criterion.scoring_type = attributes[:scoring_type]
    criterion.points = attributes[:points]
    criterion.divide_by_authors = attributes[:divide_by_authors]
    criterion.required_documents = attributes[:required_documents]
  end
end

EVENTS.each do |event_data|
  campaign = Campaign.find_by!(campaign_type: event_data[:campaign_type])
  Event.find_or_create_by!(name: event_data[:name]) do |event|
    event.campaign = campaign
    event.submission_starts_at = event_data[:submission_starts_at]
    event.submission_ends_at = event_data[:submission_ends_at]
    event.upload_window_days = event_data[:upload_window_days]
    event.status = event_data[:status]
  end
end

puts "end..."