class CreateItineraries < ActiveRecord::Migration[7.1]
  def change
    create_table :itineraries do |t|
      t.string :title
      t.string :destination
      t.text :content
      t.integer :trip_duration
      t.integer :how_many_people

      t.timestamps
    end
  end
end
