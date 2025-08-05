class UserMailer < ApplicationMailer
    default from: 'sharathnagalikar@gmail.com'
  
    def welcome_vendor(user, plain_password)
      @user = user
      @password = plain_password
      mail(to: @user.email, subject: 'Welcome to the Vendor Portal')
    end
  end
  