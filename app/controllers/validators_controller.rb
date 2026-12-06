class ValidatorsController < ApplicationController
  def show
    @documents = Document.includes(:student, :event).where(status: "pending_review").order(created_at: :desc)
  end

  def document
    @document = Document.includes(:student, :event).find(params[:id])
  end

  def review
    document = Document.find(params[:id])

    review = document.reviews.new(
      validator: current_user,
      decision: params[:decision],
      comment: params[:comment]
    )

    if review.save
      document.update!(status: review.decision)
      redirect_to "/validator", notice: "Решение сохранено"
    else
      redirect_to "/validator", alert: review.errors.full_messages.to_sentence
    end
  end
end