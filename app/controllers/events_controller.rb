class EventsController < ApplicationController
  def new
    @campaign = Campaign.find(params[:campaign_id])
    @event = Event.new
  end

  def create
    @campaign = Campaign.find(params[:campaign_id])

    @event = @campaign.events.new(event_params)
    @event.name = @campaign.name
    @event.status = "accepting"

    if @event.save
      redirect_to "/reviewer", notice: "Мероприятие успешно опубликовано"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def event_params
    params.require(:event).permit(:submission_starts_at, :submission_ends_at)
  end
end