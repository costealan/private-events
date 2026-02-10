class EventsController < ApplicationController
  before_action :authenticate_user!, except: [ :index ]

  def index
    @events = Event.all
  end

  def show
    @event = Event.find(params[:id])
    users_invite
  end

  def new
    @event = Event.new
  end

  def create
   @event = current_user.created_events.build(event_params)
   if @event.save
     redirect_to @event
   else
    render :new, status: :unprocessable_entity
   end
  end

  private
  def event_params
    params.expect(event: [ :location, :date, :status ])
  end

  def users_invite
    @users = User.where.not(id: current_user.id)
                 .where.not(id: @event.invited_users.select(:id))
  end
end
