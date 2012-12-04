class UploadController < ApplicationController

  # GET /photos/upload
  def index
    @image = Image.new
    @album = Album.new

    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @photos }
    end
  end

  def upload_photos
    chars = /[&$+,\/:;=?@<>\[\]\{\}\|\\\^~%# ]/

  	params[:image][:asset].each do |asset|

      @photo = Photo.where("image_file_name = ?",
          asset.original_filename.gsub(chars, "_")).first()

      if (!@photo)
  		  @photo = Photo.new
  		  @photo.image = asset
  		  @photo.taken_at = Date.strptime(params[:photodate], "%Y %b %d")
  		  @photo.save
      end

  		if (params[:album_id] != '-1')
  			album = Album.find(params[:album_id])
  			pa = Photoalbum.new
  			pa.album_id = album.id
        pa.photo_id = @photo.id
  			pa.save
  		end
  	end
  end

  def show
    @photos = Photo.all
  end

  def clear
  	@photos = Photo.all
  	@photos.each do |image|
  		image.delete
  	end
  end
end