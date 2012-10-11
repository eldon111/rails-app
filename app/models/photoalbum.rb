class Photoalbum < ActiveRecord::Base
  attr_accessible :album_id, :photo_id, :position
  has_many :albums, :dependent => :destroy
  has_many :photos, :dependent => :destroy
end
