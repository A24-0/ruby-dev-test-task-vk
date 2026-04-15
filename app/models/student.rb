class Student < ApplicationRecord
  belongs_to :school
  belongs_to :school_class, class_name: "SchoolClass", foreign_key: :class_id, inverse_of: :students

  before_create :assign_auth_token

  validates :first_name, :last_name, :surname, :class_id, :school_id, presence: true
  validate :class_belongs_to_school

  private

  def assign_auth_token
    self.auth_token = SecureRandom.hex(32)
  end

  def class_belongs_to_school
    return if school_class.blank? || school_id.blank?
    return if school_class.school_id == school_id

    errors.add(:class_id, "должен принадлежать указанной школе")
  end
end
