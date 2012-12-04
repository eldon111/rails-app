class Photo < ActiveRecord::Base

	require 'paperclip/storage/ftp'

  attr_accessible :image, :longdesc, :shortdesc, :taken_at
  has_attached_file :image,
  	:styles => {
  		:medium => "600x400>",
  		:small => "240x160",
  		:thumb => "120x80" },
  	:storage => :s3,
 		:s3_credentials => "config/s3.yml",
 		:path => ":attachment/:id/:style/:filename"
  	# :storage => :ftp,
  	# :url => "http://photos.emathias.com/paperclip/:attachment/:id/:style/:filename",
  	# :path => "/paperclip/:attachment/:id/:style/:filename",
  	# :ftp_servers => [{
   #    :host     => "emathias.com",
   #    :user     => "paperclip@emathias.com",
   #    :password => "Moron8!09",
   #    :port     => 21, # optional
   #   }],
   #   :ftp_passive_mode => true

  validates :image_file_name, :uniqueness => true
  has_many :photoalbums
  has_many :albums, :through => :photoalbums
end
