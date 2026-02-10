class User < ApplicationRecord
  has_many :created_events, foreign_key: :creator_id, class_name: "Event"

  has_many :attendances, foreign_key: :attendee_id, dependent: :destroy
  has_many :attended_events, through: :attendances, source: :attended_event

  has_many :sent_invitations, foreign_key: :host_id, class_name: "Invitation"
  has_many :received_invitations, foreign_key: :invited_user_id, class_name: "Invitation"
  has_many :private_events, through: :received_invitations, source: :private_event

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
