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
  	@image = Image.new #(:asset => params[:image][:asset][0])
  	@image.asset = params[:image][:asset][0]
  	@image.save
  end

  def show
    @images = Image.all
  end

  def clear
  	@images = Image.all
  	@images.each do |image|
  		image.delete
  	end
  end
end