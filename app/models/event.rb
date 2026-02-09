class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :attendances, foreign_key: :attended_event_id
  has_many :attendees, through: :attendances, source: :attendee
  scope :past, -> { where("date < ?", Time.now) }
  scope :future, -> { where("date >= ?", Time.now) }

  enum :status, { public: 0, private: 1 }, _prefix: true
end
