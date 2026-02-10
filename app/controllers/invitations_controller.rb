class InvitationsController < ApplicationController
before_action :get_event_id, :authenticate_user!

  def create
    @invitation = current_user.sent_invitations.build(invitation_params)
    @invitation.private_event = @event

    if @invitation.save
      redirect_to event_path(@event), notice: "The invitation was sent"
    else
      flash.now[:error] = "Something went wrong and couldnt send the invitation"
      render "events/show", status: :unprocessable_entity
    end
  end

  private

  def get_event_id
    @event = Event.find(params[:event_id])
  end

  def invitation_params
    params.expect(invitation: [ :invited_user_id ])
  end
end
