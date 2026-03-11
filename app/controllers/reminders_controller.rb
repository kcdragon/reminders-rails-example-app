class RemindersController < ApplicationController
  def index
    @reminders = Reminder.all
  end

  def show
    @reminder = Reminder.find(params.expect(:id))
  end

  def edit
    @reminder = Reminder.find(params.expect(:id))
  end

  def create
    reminder = Reminder.new(reminder_params)
    reminder.save
    redirect_to reminders_path, status: :see_other
  end

  def update
    reminder = Reminder.find(params.expect(:id))
    reminder.update(reminder_params)
    redirect_to reminders_path, status: :see_other
  end

  def destroy
    reminder = Reminder.find(params.expect(:id))
    reminder.destroy!
    redirect_to reminders_path, status: :see_other
  end

  private

  def reminder_params
    params.expect(reminder: [ :title ])
  end
end
