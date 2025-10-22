json.following @following do |follower|
  json.id follower.id
  json.username follower.username
  json.email follower.email
  json.full_name follower.full_name
  json.verfied follower.verified
  json.website follower.website
end
