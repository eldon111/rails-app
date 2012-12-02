class Image < ActiveRecord::Base
  attr_accessible :asset
  has_attached_file :asset,
  	:styles => {
  		:medium => "600x400>",
  		:small => "240x160",
  		:thumb => "120x80" }
end
