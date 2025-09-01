class Itinerary < ApplicationRecord
  has_many :chats

  validates :title, :destination, :content, :trip_duration, :how_many_people, presence: true
  validates :destination, length: { minimum: 4 }
  validates :trip_duration, inclusion: { in: [1, 2, 3, 4, 5] }
end
