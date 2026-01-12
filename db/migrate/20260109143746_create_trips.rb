class CreateTrips < ActiveRecord::Migration[8.1]
  def change
    create_table :trips do |t|
      t.references :user, null: false, foreign_key: true
      t.string :destination
      t.date :start_date
      t.date :end_date
      t.integer :people_count

      t.timestamps
    end
  end
end
