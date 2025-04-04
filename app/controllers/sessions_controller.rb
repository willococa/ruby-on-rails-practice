class SessionsController < Clearance::SessionsController
  def create 
    identifier = params[:session][:email_or_username]
    
    user = User.find_by(email: identifier) || User.find_by(username: identifier)

    if user&.authenticated?(params[:session][:password])
      sign_in user
      redirect_to root_path
    else
      flash.now[:alert] = "Invalid email, username, or password"
      render template: "sessions/new", status: :unprocessable_entity
    end
  end

  private
  

    

  def authenticate(_) 
    super(session_params)
  end

  def session_params
    { session: session_params_with_email_or_username }  
  end

  def session_params_with_email_or_username 
    params.require(:session)
      .permit(:password)
      .merge(email: user.email)
  end
  def user 
    User.where(email: email_or_username).or(User.where(username: email_or_username)).first || Guest.new
  end
  
  def email_or_username
    params[:session][:email_or_username]
  end
  class Guest
    def email
      ""
    end
  end
end