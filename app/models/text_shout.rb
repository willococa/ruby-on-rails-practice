class TextShout < ApplicationRecord
  validates :body, presence: true, length: { in: 1..144 }
 p searchable do
    text :body_text
  end
end
