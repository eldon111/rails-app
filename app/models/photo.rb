class Photo < ActiveRecord::Base
  attr_accessible :image, :longdesc, :shortdesc, :taken_at
  has_attached_file :image,
  	:styles => {
  		:medium => "600x400>",
  		:small => "240x160",
  		:thumb => "120x80" }
  has_many :photoalbums
  has_many :albums, :through => :photoalbums
end
