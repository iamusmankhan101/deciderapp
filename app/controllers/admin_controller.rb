class AdminController < ApplicationController
  def index
    @signups = WaitlistSignup.order(created_at: :desc)
  end
end
