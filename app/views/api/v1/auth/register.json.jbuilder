if !@user.valid?
  json.errors @user.errors.full_messages
end
