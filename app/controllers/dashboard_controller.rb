class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    # Load user trips
    @trips = current_user.trips.order(start_date: :asc)
  end
end
