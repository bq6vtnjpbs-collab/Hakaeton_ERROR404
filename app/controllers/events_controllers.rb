class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_reviewer, except: %i[index show]
  before_action :set_campaign, only: %i[new create]
  before_action :set_event, only: %i[edit show update close complete_ranking]
  before_action :ensure_accepting_status!, only: %i[edit update]

  def index
    filters = params.permit(:campaign_id, :status).to_h.compact_blank
    filters[:status] = 'accepting' if current_user.role == 'student'
    @events = Event.where(filters)
  end

  def new
    @event = @campaign.events.build
  end

  def create
    @event = @campaign.events.build(event_params)
    if @event.save
      redirect_to @event, notice: 'Event successfully created'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: 'Event successfully updated'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def close
    unless @event.status == 'accepting'
      redirect_to @event, alert: 'Event can be closed only in collecting data status'
      return
    end

    if @event.update(status: 'closed')
      redirect_to @event, notice: 'Data collecting is closed'
    else
      redirect_to @event, alert: @event.errors.full_messages.to_sentence
    end
  end

  def complete_ranking
    unless @event.status == 'closed'
      redirect_to @event, alert: 'U can build diagram after closing event'
      return
    end

    if @event.update(status: 'ranking_completed')
      redirect_to @event, notice: 'Diagram successfully created'
    else
      redirect_to @event, alert: @event.errors.full_messages.to_sentence
    end
  end

  private

  def set_campaign
    @campaign = Campaign.find(params.expect(:campaign_id))
  end

  def set_event
    @event = Event.find(params.expect(:id))
  end

  def event_params
    params.expect(event: %i[name submission_starts_at submission_ends_at upload_window_days])
  end

  def authorize_reviewer
    head :forbidden unless current_user&.role == 'reviewer'
  end

  def ensure_accepting_status!
    return if @event.status == 'accepting'

    redirect_to @event, alert: 'Changing available only if collecting data season is opened'
  end
end
