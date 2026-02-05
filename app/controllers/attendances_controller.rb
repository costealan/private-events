class AttendancesController < ApplicationController
  before_action :authenticate_user!, :get_event_id

  def new
    @attendance = Attendance.new
  end

  def create
    @attendance = current_user.attendances.build(attendance_params)
    @attendance.attended_event = @event

    if @attendance.save
      redirect_to event_path(@event), notice: "Your attendance is confirmed!"
    else
      flash.now[:error] = "Something whent wrong 😨 try again."
      render "events/show", status: :unprocessable_entity
    end
  end

  private

  def attendance_params
    params.expect(attendance: [ :attending_status ])
  end

  def get_event_id
    @event = Event.find(params[:event_id])
  end
end
