class WaitlistSignupsController < ApplicationController
  def create
    @waitlist_signup = WaitlistSignup.new(waitlist_signup_params)
    
    if @waitlist_signup.save
      redirect_to root_path, notice: "You're on the list! We'll notify you when we launch."
    else
      redirect_to root_path, alert: @waitlist_signup.errors.full_messages.join(", ")
    end
  end

  private

  def waitlist_signup_params
    params.require(:waitlist_signup).permit(:name, :email)
  end
end
