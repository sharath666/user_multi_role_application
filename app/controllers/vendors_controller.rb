class VendorsController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!
  
    def index
      @vendors = User.where(role: 'vendor')
    end
  
    def new
      @vendor = User.new
    end
  
    def create
        password = SecureRandom.hex(8)
        @vendor = User.new(vendor_params.merge(
          role: 'vendor',
          password: password,
          password_confirmation: password
        ))
      
        if @vendor.save
            # Enqueue the Sidekiq job
          SendWelcomeEmailWorker.perform_async(@vendor.id, password)
      
          redirect_to vendors_path, notice: 'Vendor was successfully created and email has been sent.'
        else
          render :new
        end
    end
  
    private
  
    def vendor_params
      params.require(:user).permit(:name, :email)
    end
  
    def authorize_admin!
      redirect_to root_path, alert: 'Access Denied' unless current_user.role == 'admin'
    end
  end
  