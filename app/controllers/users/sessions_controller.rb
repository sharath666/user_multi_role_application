class Users::SessionsController < Devise::SessionsController
    layout :set_layout


    def new
        self.resource = resource_class.new(sign_in_params)
        store_location_for(resource, params[:redirect_to])
        
        respond_to do |format|
          format.html do
            if params[:role] == 'vendor'
              render 'users/sessions/new_vendor'
            elsif params[:role] == 'admin'
              render 'users/sessions/new_admin'
            else
              super
            end
          end
        end
      end
  
    def new_admin
      @role = 'admin'
      self.resource = resource_class.new(sign_in_params)
      clean_up_passwords(resource)
      render :new_admin
    end
  
    def new_vendor
      @role = 'vendor'
      self.resource = resource_class.new(sign_in_params)
      clean_up_passwords(resource)
      render :new_vendor
    end
  
    def create
      user = User.find_by(email: params[:user][:email])
      
      if user && user.valid_password?(params[:user][:password])
        expected_role = params[:user][:role]
        
        if user.role == expected_role
          set_flash_message!(:notice, :signed_in)
          sign_in(resource_name, user)
          redirect_to root_path
        else
          flash[:alert] = "Access denied: You are not a #{expected_role}"
          redirect_to root_path
        end
      else
        flash[:alert] = 'Invalid Email or Password'
        redirect_to request.referer || root_path
      end
    end
  
    private
  
    def set_layout
      case action_name
      when 'new_admin' then 'admin_login'
      when 'new_vendor' then 'vendor_login'
      else 'application'
      end
    end
  end
  