class CreateRewards < ActiveRecord::Migration[8.0]
  def change
    create_table :rewards do |t|
      t.string :name
      t.string :description
      t.integer :points_required
      t.string :image_url

      t.timestamps
    end
  end
end
