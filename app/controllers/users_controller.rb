class UsersController < ApplicationController
  before_action :authenticate_user
  def show
    @events = @user.created_events
  end

  private
  def authenticate_user
    @user = User.find(params[:id])
  end
end
