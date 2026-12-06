class ReviewersController < ApplicationController
  def show
    @campaigns = Campaign.all
    @events = Event.includes(:campaign).order(created_at: :desc)
  end
end