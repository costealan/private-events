class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  has_many :attendances, foreign_key: :attended_event_id
  has_many :attendees, through: :attendances, source: :attendee

  has_many :invitations, foreign_key: :private_event_id
  has_many :invited_users, through: :invitations, source: :invited_user

  scope :past, -> { where("date < ?", Time.now) }
  scope :future, -> { where("date >= ?", Time.now) }
  scope :status_public, -> { where(status: :public) }
  scope :status_private, -> { where(status: :private) }

  enum :status, { public: 0, private: 1 }, prefix: true
end
