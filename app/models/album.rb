class Album < ActiveRecord::Base
  attr_accessible :longdesc, :shortdesc, :taken_at, :title
  validates :title, :uniqueness => true
  has_many :photoalbums
  has_many :photos, :through => :photoalbums
end
