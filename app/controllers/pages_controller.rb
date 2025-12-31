class PagesController < ApplicationController
  before_action :authenticate_user!, only: [:dashboard]

  def home
    @featured_items = Item.limit(6)
  end

  def dashboard
    @my_items = current_user.items
    @my_bookings = current_user.bookings.includes(:item)
  end
end
