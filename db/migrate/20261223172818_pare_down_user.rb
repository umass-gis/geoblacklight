class PareDownUser < ActiveRecord::Migration[8.1]
  def up
    change_table :users do |t|
      t.remove_index :reset_password_token
      t.remove :guest, :encrypted_password, :reset_password_token, :reset_password_sent_at, :remember_created_at
    end
  end

  def down
    change_table :users do |t|
      t.string :encrypted_password, null: false, default: ""
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.boolean :guest, default: false
      t.index :reset_password_token, unique: true
    end
  end
end
