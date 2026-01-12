class TripsController < ApplicationController
  before_action :authenticate_user!

  def create
    @trip = current_user.trips.build(trip_params)
    
    if @trip.save
      redirect_to @trip, notice: 'Wycieczka została utworzona pomyślnie! 🎉'
    else
      redirect_to dashboard_path, alert: "Błąd tworzenia: #{@trip.errors.full_messages.join(', ')}"
    end
  end

  def show
    @trip = current_user.trips.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to dashboard_path, alert: "Nie znaleziono takiej wycieczki."
  end

  private

  def trip_params
    params.require(:trip).permit(:destination, :start_date, :end_date, :people_count)
  end
end
