class DailyWorkoutsController < ApplicationController
  def show
    @date = Date.parse(params[:date])
    @workout_logs = WorkoutLog.includes(:exercise, :workout_sets)
                              .where(performed_on: @date)
                              .order(:created_at)
    @exercises = Exercise.order(:name)
  end
end
