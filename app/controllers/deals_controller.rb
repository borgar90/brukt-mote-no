class DealsController < ApplicationController
  before_action :set_deal

  def show
    unless @deal.participants.include?(current_user)
      redirect_to root_path, alert: "Du har ikke tilgang til denne handelen."
      return
    end

    @listing = @deal.listing
    @my_rating = @deal.ratings.find_by(rater: current_user)
    @partner_rating = @deal.ratings.find_by(rater: (@deal.participants - [current_user]).first)
  end

  private

  def set_deal
    @deal = Deal.includes(:listing, :seller, :buyer, ratings: [:rater, :ratee]).find(params[:id])
  end
end
