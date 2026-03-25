class Exercise < ApplicationRecord
  has_many :workout_logs, dependent: :restrict_with_error

  BODY_PARTS = %w[胸 背中 肩 腕 脚 腹 その他].freeze

  validates :name, presence: true, uniqueness: true
  validates :body_part, presence: true, inclusion: { in: BODY_PARTS }
end
