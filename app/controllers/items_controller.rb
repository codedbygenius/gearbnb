class ItemsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_item, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

  def index
    @items = Item.all

    # Search by keyword
    if params[:query].present?
      @items = @items.where("title ILIKE ? OR description ILIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
    end

    # Filter by category
    if params[:category].present?
      @items = @items.where(category: params[:category])
    end

    # Filter by price range
    if params[:min_price].present?
      @items = @items.where("price_per_day >= ?", params[:min_price])
    end

    if params[:max_price].present?
      @items = @items.where("price_per_day <= ?", params[:max_price])
    end

    # Prepare markers for Leaflet map
    @markers = @items.geocoded.map do |item|
      {
        lat: item.latitude,
        lng: item.longitude,
        info_window_html: render_to_string(partial: "info_window", locals: { item: item })
      }
    end
  end

  def show
    @booking = Booking.new
    @review = Review.new

    # Single marker for show page
    @marker = {
      lat: @item.latitude,
      lng: @item.longitude,
      info_window_html: render_to_string(partial: "info_window", locals: { item: @item })
    } if @item.geocoded?
  end

  def new
    @item = Item.new
  end

  def create
    @item = current_user.items.build(item_params)

    if @item.save
      redirect_to @item, notice: "Item successfully listed!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @item.update(item_params)
      redirect_to @item, notice: "Item successfully updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @item.destroy
    redirect_to items_path, notice: "Item deleted successfully."
  end

  private

  def set_item
    @item = Item.find(params[:id])
  end

  def authorize_user!
    unless @item.user == current_user
      redirect_to items_path, alert: "You are not authorized to perform this action."
    end
  end

  def item_params
    params.require(:item).permit(:title, :description, :price_per_day, :location, :category, photos: [])
  end
end
