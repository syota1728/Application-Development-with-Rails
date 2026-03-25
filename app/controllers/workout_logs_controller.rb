class WorkoutLogsController < ApplicationController
  def create
    @workout_log = Current.user.workout_logs.build(workout_log_params)
    if @workout_log.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to daily_workout_path(date: @workout_log.performed_on) }
      end
    else
      redirect_to daily_workout_path(date: @workout_log.performed_on), alert: @workout_log.errors.full_messages.join(", ")
    end
  end

  def show
    @workout_log = Current.user.workout_logs.includes(:exercise, :workout_sets).find(params[:id])
    @workout_set = @workout_log.workout_sets.build
  end

  def destroy
    @workout_log = Current.user.workout_logs.find(params[:id])
    date = @workout_log.performed_on
    @workout_log.destroy
    redirect_to daily_workout_path(date: date), notice: "#{@workout_log.exercise.name}の記録を削除しました。"
  end

  private

  def workout_log_params
    params.expect(workout_log: [ :exercise_id, :performed_on ])
  end
end
