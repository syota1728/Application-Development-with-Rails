class WorkoutSetsController < ApplicationController
  def create
    @workout_log = WorkoutLog.find(params[:workout_log_id])
    @workout_set = @workout_log.workout_sets.build(workout_set_params)
    @workout_set.set_number = @workout_log.workout_sets.count + 1

    if @workout_set.save
      @new_workout_set = @workout_log.workout_sets.build
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @workout_log }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("workout_set_form", partial: "workout_sets/form", locals: { workout_log: @workout_log, workout_set: @workout_set }) }
        format.html { redirect_to @workout_log, alert: "セットの追加に失敗しました。" }
      end
    end
  end

  def destroy
    @workout_set = WorkoutSet.find(params[:id])
    @workout_log = @workout_set.workout_log
    @workout_set.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @workout_log }
    end
  end

  private

  def workout_set_params
    params.expect(workout_set: [ :reps, :weight ])
  end
end
