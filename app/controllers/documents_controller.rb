class DocumentsController < ApplicationController
  before_action :set_user

  def index
    @documents = @user.documents.order(created_at: :desc)
    @achievements = @user.achievements.includes(:criterion, :order, :document).order(achieved_at: :desc)
  end

  def new
    @events = Event.where(status: "accepting").where("submission_ends_at >= ?", Date.current)
  end

  def create
    event = Event.where(status: "accepting").where("submission_ends_at >= ?", Date.current).find(params[:event_id])

    params[:files].each do |file|
      document = Document.create!(student: @user, event: event, file: file, status: "processing")
      ProcessDocumentJob.perform_later(document)
    end

    flash[:notice] = "Документы отправлены"
    redirect_to "/#{@user.login}/documents", status: :see_other
  end

  private
  def set_user
    @user = User.find_by!(login: params[:login])
    if @user != current_user
      head :forbidden
    end
  end
end
