class CreateHotels < ActiveRecord::Migration[8.1]
  def change
    create_table :hotels do |t|
      t.string :name
      t.string :address
      t.decimal :price_per_night
      t.decimal :rating
      t.string :image_url
      t.text :amenities
      t.string :currency

      t.timestamps
    end
  end
end
