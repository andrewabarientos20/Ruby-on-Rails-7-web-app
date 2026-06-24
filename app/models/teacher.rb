class Teacher < ApplicationRecord
  has_many :subjects
  has_one_attached :avatar
  validate :acceptable_image

  def acceptable_image
    return unless avatar.attached? #return if !avatar.attached?

    unless avatar.blob.byte_size <= 1.megabyte
      errors.add(:avatar, "is too big")
    end

    acceptable_types = ["image/jpeg", "image/png"] #array
    unless acceptable_types.include?(avatar.content_type) #traverse
      errors.add(:avatar, "must be a JPEG or PNG.")
    end
  end

  def full_name
    "#{first_name} #{last_name}"
  end

end
