class OrganizersController < ApplicationController
  before_action :set_user
  before_action :require_organizer

  def index
    @orders = Order.includes(:criterion, :order_students).order(issued_at: :desc, id: :desc)
  end

  def new
    @criteria = Criterion.order(:criterion_number)
    @students = User.where(role: "student").order(:full_name)
  end

  def create
    criterion = Criterion.find(params[:criterion_id])
    students = User.where(role: "student", id: params[:student_ids])

    ActiveRecord::Base.transaction do
      order = Order.create!(order_number: params[:order_number], issued_at: params[:issued_at], criterion: criterion)

      students.each do |student|
        OrderStudent.create!(order: order, user: student)
        Achievement.create!(student: student, criterion: criterion, order: order, points: criterion.points, achieved_at: order.issued_at)
      end
    end

    flash[:notice] = "Приказ внесён, баллы начислены"
    redirect_to "/#{@user.login}/orders", status: :see_other
  end

  private

  def set_user
    @user = User.find_by!(login: params[:login])
  end

  def require_organizer
    head :forbidden unless current_user == @user && current_user.role == "organizer"
  end
end