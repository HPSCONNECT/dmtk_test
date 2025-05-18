class User < ApplicationRecord
  belongs_to :company
  has_many :purchased_user
  validates :full_name, presence: true
  devise :database_authenticatable, :registerable,
         :recoverable, :validatable, :confirmable
end
