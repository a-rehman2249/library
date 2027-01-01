class Author<ApplicationRecord
  has_many :books, dependent: :restrict_with_error
  has_many :reviews , through: :books
end