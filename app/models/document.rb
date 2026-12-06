class Document < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :event
  belongs_to :criterion, optional: true

  # файл документа через Active Storage (PDF, картинка, скан)
  has_one_attached :file

  has_one :achievement
  has_many :reviews

  validates :status, inclusion: { in: %w[uploaded processing pending_review approved rejected] }
  validates :level, inclusion: { in: %w[international all_russian regional city university departmental] }, allow_nil: true
  validates :scoring_type, inclusion: { in: %w[individual team] }, allow_nil: true

  # Статусы
  def evaluate
    if rejected_by_period?
      update!(status: "rejected", rejection_reason: "Дата выдачи вне периода учёта события")
    elsif rejected_by_name?
      update!(status: "rejected", rejection_reason: "ФИО на документе не совпадает с вашим")
    elsif approved?
      update!(status: "approved")
    else
      update!(status: "pending_review")
    end
  end

  # Зачтено: дата есть и в периоде, все слова ФИО совпали (порядок не важен)
  def approved?
    issued_at.present? && issued_in_period? && name_words(holder_name).sort == name_words(student.full_name).sort
  end

  # Отклонить по дате: дата есть, но не попадает в период
  def rejected_by_period?
    issued_at.present? && !issued_in_period?
  end

  # Отклонить по ФИО: ФИО найдено, но не студента
  def rejected_by_name?
    holder_name.present? && (name_words(holder_name) & name_words(student.full_name)).empty?
  end

  # Попадает ли дата выдачи в период учёта (для «Зелёного яблока» период не ограничен)
  def issued_in_period?
    if event.campaign.campaign_type.eql?("green_apple")
      true
    else
      period_range.cover?(issued_at)
    end
  end

  private

  # Период, в который должна попасть дата выдачи документа
  def period_range
    period_end = event.submission_ends_at.to_date

    if event.campaign.campaign_type.eql?("summer_vacation")
      # прошлый учебный год: с 1 сентября по 31 августа, на год раньше того, в котором закрывается приём
      if period_end.month >= 9
        start_year = period_end.year - 1
      else
        start_year = period_end.year - 2
      end

      Date.new(start_year, 9, 1)..Date.new(start_year + 1, 8, 31)
    else
      # стипендия и перевод: год до даты окончания приёма
      (period_end - 1.year)..period_end
    end
  end

  # Превращает ФИО в список слов: строчные буквы, «ё» как «е», без точек и запятых
  def name_words(name)
    name.to_s.downcase.tr("ё", "е").gsub(/[.,]/, " ").split
  end
end