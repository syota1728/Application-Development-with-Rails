class WorkoutSet < ApplicationRecord
  belongs_to :workout_log

  validates :set_number, presence: true, numericality: { greater_than: 0 }
  validates :reps, presence: true, numericality: { greater_than: 0 }
  validates :weight, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
