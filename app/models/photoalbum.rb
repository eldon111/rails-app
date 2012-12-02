class Photoalbum < ActiveRecord::Base
  attr_accessible :position #:album_id, :photo_id, 
  belongs_to :album
  belongs_to :photo
  # has_many :albums, :dependent => :destroy
  # has_many :photos, :dependent => :destroy
end
