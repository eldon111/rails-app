class Album < ActiveRecord::Base
  attr_accessible :longdesc, :shortdesc, :taken_at, :title
  belongs_to :photoalbum
  has_many :photos, :through => :photoalbum
end
