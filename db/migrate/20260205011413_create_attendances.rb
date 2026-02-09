class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :attendee, null: false, foreign_key: { to_table: :users }
      # the typo event, correct one is events, is already fixed in other migration
      t.references :attended_event, null: false, foreign_key: { to_table: :event }
      t.boolean :attending_status, default: false

      t.timestamps
    end
  end
end
