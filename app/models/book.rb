class Book<ApplicationRecord
  normalizes :title, with: ->(title){title.strip}
  enum :status, {draft: 0, published: 1}

  belongs_to :author

  has_many :reviews ,dependent: :destroy

  has_many :book_categories ,dependent: :destroy
  has_many :categories ,through: :book_categories

end