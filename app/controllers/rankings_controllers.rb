require 'csv'

class RankingsController < ApplicationController
  CSV_HEADERS = %w[Место ФИО Институт Направление Группа Баллы].freeze

  before_action :authenticate_user!
  before_action :authorize_reviewer
  before_action :set_event
  before_action :set_ranking_entries, only: %i[show export]

  def show; end

  def calculate
    return if @event.status.eql?('closed')

    redirect_to event_ranking_path(@event), alert: 'Firstly u need to close the collection of applications'
    nil

    # @event.calculate_ranking! CALCULATE_RANKING IN DEVELOPMENT
    # redirect_to event_ranking_path(@event), notice: 'Rating successfully calculated'
  end

  def export
    unless @event.status.eql?('ranking_complete')
      redirect_to event_ranking_path(@event), alert: 'Calculate the ranking before exporting'
      return
    end

    if @ranking_entries.empty?
      redirect_to event_ranking_path(@event), alert: 'Rating hadnt been calculate yet'
      return
    end

    send_data generate_csv(@ranking_entries), filename: "prikaz_#{@event.id}.csv", type: 'text/csv; charset=utf-8'
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_ranking_entries
    @ranking_entries = @event.ranking_entries.includes(:student).order(:position)
  end

  def authorize_reviewer
    head :forbidden unless current_user&.role.eql?('reviewer')
  end

  def generate_csv(entries)
    rows = CSV.generate(col_sep: ';') do |csv|
      csv << CSV_HEADERS
      entries.each { |entry| csv << csv_row(entry) }
    end
    "\uFEFF#{rows}"
  end

  def sanitize_csv(value)
    text = value.to_s
    text.start_with?('=', '+', '-', '@') ? "'#{text}" : text
  end

  def csv_row(entry)
    student = entry.student
    [
      entry.position,
      sanitize_csv(student.full_name),
      sanitize_csv(student.institute),
      sanitize_csv(student.study_direction),
      sanitize_csv(student.group_name),
      entry.total_points
    ]
  end
end
