class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  protected
  
  # Redireccionar usuarios después del login
  def after_sign_in_path_for(resource)
    if resource.is_a?(User) && resource.admin?
      admin_root_path  # Redirigir al dashboard de admin
    else
      root_path  # Redirigir al index principal para usuarios normales
    end
  end
end
