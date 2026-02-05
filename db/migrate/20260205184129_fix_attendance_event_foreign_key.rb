class FixAttendanceEventForeignKey < ActiveRecord::Migration[8.1]
  def change
    remove_foreign_key :attendances, column: :attended_event_id
    add_foreign_key :attendances, :events, column: :attended_event_id
  end
end
