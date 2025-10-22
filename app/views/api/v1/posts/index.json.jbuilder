
json.count @posts.length
json.posts @posts do |post|
  json.partial! "post", post: post
end
