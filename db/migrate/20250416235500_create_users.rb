class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :password_digest
      t.string :email
      t.integer :points_balance

      t.timestamps
    end
  end
end
