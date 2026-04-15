class SchoolClass < ApplicationRecord
  self.table_name = "classes"

  belongs_to :school
  has_many :students, foreign_key: :class_id, dependent: :restrict_with_error, inverse_of: :school_class

  validates :number, presence: true
  validates :letter, presence: true
end
