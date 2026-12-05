class OrdersController < ApplicationController
  before_action :set_user
  before_action :require_organization

  # GET /:login/orders
  def index
    @orders = Order.includes(:criterion, :order_students).order(issued_at: :desc, id: :desc)
  end

  # GET /:login/orders/new
  def new
    @order = Order.new
    load_form_data
  end

  # POST /:login/orders
  def create
    attrs = order_params
    students = Array(attrs[:students_ids]).reject(&:blank?).map(&:to_i).uniq
    @order = Order.new(attrs.except(:students_ids))
    @selected_student_ids = students_ids

    return render_new_with_error('Не выбраны студенты') if students.empty?

    criterion = Criterion.find_by(id: attrs[:criterion_id])
    return render_new_with_error('Не выбран критерий') if criterion.nil?

    students = User.where(role: 'student', id: student_ids).to_a
    return render_new_with_error('Выбранные пользователи должны быть студентами') if students.size != student_ids.size

    # Использование транзакции для атомарности
    ActiveRecord::Base.transaction do
      order = Order.create!(
        order_number: attrs[:order_number],
        issued_at: attrs[:issued_at],
        criterion: criterion
      )

      students.each do |student|
        OrderStudent.create!(order: order, user: student)

        Achievement.create!(
          student: student,
          criterion: criterion,
          order: order,
          document: nil,
          points: criterion.points,
          achieved_at: order.issued_at
        )
      end
    end

    flash[:notice] = 'Приказ создан, баллы начислены'
    redirect_to orders_path(login: @user.login), status: :see_other
  rescue ActiveRecord::RecordInvalid => e
    render_new_with_error(e.record.errors.full_messages.to_sentence)
  rescue ActiveRecord::RecordNotUnique
    render_new_with_error('Студент уже внесен в приказ')
  end

  private

  def set_user
    @user = User.find_by!(login: params[:login])
  end

  def require_organization
    allowed = current_user.present? && current_user.role == 'organizator' && current_user == @user
    head :forbidden unless allowed
  end

  def order_params
    params.fetch(:order, {}).permit(:order_number, :issued_at, :criterion_id, students_ids: [])
  end

  def load_form_data
    @criteria = Criterion.order(:criterion_number)
    @students = User.where(role: 'student').order(:full_name)
  end

  def render_new_with_error(message)
    flash.now[:alert] = message
    load_form_data
    render :new, status: :unprocessable_entity
  end
end
