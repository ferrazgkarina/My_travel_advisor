class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  has_many :chats
  has_many :itineraries, through: :chats
  has_many :messages, through: :chats

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
