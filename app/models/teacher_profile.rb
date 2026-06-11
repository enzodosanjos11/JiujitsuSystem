class TeacherProfile < ApplicationRecord
  belong_to :user

  validates :age, :salary,
    numericality: {only_integer: true,
    greater_than: 0}

  validates :age, :belt, :salary, :bio,
    presence: true

end
