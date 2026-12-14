class PlantingsController < ApplicationController

  def new
    @garden = Garden.find(params[:garden_id])
    @planting = Planting.new
  end

  def create
    @garden = Garden.find(params[:garden_id])
    @planting = Planting.new(planting_params)
    @planting.garden = @garden
    if @planting.save
      redirect_to garden_path(@garden)
    else
      render "gardens/show", status: :unprocessable_entity
    end
  end

  def destroy
    @planting = Planting.find(params[:id])
    @planting.destroy
    redirect_to garden_path(@planting.garden), status: :see_other
  end

  private

  def planting_params
    params.require(:planting).permit(:comment, :plant_id)
  end

end
