json.username current_user.username
json.email current_user.email
json.full_name current_user.full_name
json.verfied current_user.verified
json.website current_user.website
json.bio current_user.bio
json.followers current_user.followers do |follower|
  json.partial! "user", user: follower
end
json.following current_user.following do |following|
  json.partial! "user", user: following
end
json.blocked_users current_user.blocks do |blocked|
  json.partial! "user", user: blocked
end
