class ApplicationController < ActionController::Base
  
  allow_browser versions: :modern
  
  protected
  
 
  def after_sign_in_path_for(resource)
    if resource.is_a?(User) && resource.admin?
      admin_root_path  
    else
      root_path  
    end
  end
end
