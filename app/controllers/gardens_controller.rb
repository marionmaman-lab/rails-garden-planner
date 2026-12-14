class GardensController < ApplicationController

  #liste des jardins
  def index
    @gardens = Garden.all
  end

  #page d'un jardin
  def show
    @garden = Garden.find(params[:id])
    @planting = Planting.new
  end

  #formulaire d'un jardin
  def new
    @garden = Garden.new
  end

  def create
    @garden = Garden.new(garden_params)
    if @garden.save
      redirect_to garden_path(@garden)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def garden_params
    params.require(:garden).permit(:name, :photo)
  end

end
