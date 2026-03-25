class WorkoutLog < ApplicationRecord
  belongs_to :exercise
  has_many :workout_sets, dependent: :destroy

  validates :performed_on, presence: true
  validates :exercise_id, uniqueness: { scope: :performed_on, message: "はこの日付で既に記録されています" }
end
