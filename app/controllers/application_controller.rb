class ApplicationController < ActionController::Base
    protected
  
    def after_sign_in_path_for(resource)
      if resource.role == 'admin'
        vendors_path
      elsif resource.role == 'vendor'
        vendor_dashboard_path # You can customize this path
      else
        root_path
      end
    end
  end
  