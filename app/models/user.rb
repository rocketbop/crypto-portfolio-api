class User < ApplicationRecord
  has_many :assets

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
