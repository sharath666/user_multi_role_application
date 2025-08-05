class SendWelcomeEmailWorker
    include Sidekiq::Worker
  
    def perform(user_id, plain_password)
      user = User.find_by(id: user_id)
      return unless user&.vendor?
  
      UserMailer.welcome_vendor(user, plain_password).deliver_now
    end
  end
  