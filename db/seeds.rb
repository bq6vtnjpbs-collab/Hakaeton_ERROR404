puts "start..."

load Rails.root.join('db/seeds/users.rb')
load Rails.root.join('db/seeds/campaigns.rb')
load Rails.root.join("db/seeds/criterions.rb")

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

puts "end..."