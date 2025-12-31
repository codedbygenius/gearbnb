class BookingsController < ApplicationController
  before_action :authenticate_user!

  def create
    @item = Item.find(params[:item_id])
    @booking = current_user.bookings.build(booking_params)
    @booking.item = @item

    if @booking.save
      redirect_to dashboard_path, notice: "Booking confirmed! Total: R#{@booking.total_price}"
    else
      @review = Review.new
      render "items/show", status: :unprocessable_entity
    end
  end

  private

  def booking_params
    params.require(:booking).permit(:start_date, :end_date)
  end
end
