class SongsController < ApplicationController
  # /search?query=thriller
  def search
    # @songs = Song.where(title: params[:query])
    @songs = Song.where('title ILIKE ?', "%#{params[:query]}%")
    raise
  end

  # "/songs/named/:name"
  def search_two
    # @songs = Song.where(title: params[:name])
    @songs = Song.where('title ILIKE ?', "%#{params[:name]}%")
    raise
  end

  def index
    @songs = Song.all
  end

  def show
    @song = Song.find(params[:id])
  end

  def new
    @song = Song.new
  end

  def create
    raise
    @song = Song.new(song_params)
    if @song.save
      redirect_to song_path(@song)
    else
      # show the form again
      render :new, status: :unprocessable_entity
    end
  end

  private

  def song_params
    params.require(:song).permit(:title, :year, :category)
  end
end
