class User < ApplicationRecord
  has_one :teacher_profiles
  has_secure_password

  enum :role, {admin: 0, teacher: 1, student: 2}
  
  validates :name,
    presence: true,
    length: {minimum:3, maximum:50}

  validates :email,
    presence: true,
    uniqueness: true,
    format: {with: /\A[a-zA-Z0-9][a-zA-Z0-9._-]{2,40}@[a-z]{3,10}\.[a-z]{2,10}(\.[a-z]{2,4})?\z/}

    validates :phone,
      presence: true,
      uniqueness: true,
      format: {with: /\A\(?\d{2}\)?\s?\d{4,5}-?\d{4}\z/}

    validates :status,
      inclusion: {
        in: [true, false]
      }

end
