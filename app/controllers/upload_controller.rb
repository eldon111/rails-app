class UploadController < ApplicationController
  # GET /photos/upload
  def index
    @image = Image.new

    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @photos }
    end
  end

  def upload_photos
  	params[:image][:asset].each do |asset|
  		@photo = Photo.new
  		@photo.image = asset
  		@photo.save

  		if (params[:album_id] != '-1')
			album = Album.find(params[:album_id])
			pa = Photoalbum.new
			pa.photo_id = @photo.id
			pa.album_id = album.id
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