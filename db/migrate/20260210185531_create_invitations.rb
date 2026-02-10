class CreateInvitations < ActiveRecord::Migration[8.1]
  def change
    create_table :invitations do |t|
      t.references :host, null: false, foreign_key: { to_table: :users }
      t.references :invited_user, null: false, foreign_key: { to_table: :users }
      t.references :private_event, null: false, foreign_key: { to_table: :events }

      t.timestamps
    end
  end
end
