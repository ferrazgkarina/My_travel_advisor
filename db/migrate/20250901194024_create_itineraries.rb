class CreateItineraries < ActiveRecord::Migration[7.1]
  def change
    create_table :itineraries do |t|
      t.string :title
      t.string :destination
      t.text :content
      t.integer :trip_duration
      t.integer :how_many_people

      t.references :chat, null: false, foreign_key: true
      t.timestamps
    end
  end
end
