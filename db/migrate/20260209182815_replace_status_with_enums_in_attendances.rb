class ReplaceStatusWithEnumsInAttendances < ActiveRecord::Migration[8.1]
  def change
    add_column :attendances, :status, :integer, default: 0

    reversible do |direction|
      direction.up do
        execute <<-SQL.squish
          UPDATE attendances
          SET status = CASE
            WHEN attending_status = TRUE THEN 1
            ELSE 0
          END
        SQL
      end
    end

    remove_column :attendances, :attending_status, :boolean
  end
end
