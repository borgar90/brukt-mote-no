class RatingsController < ApplicationController
  before_action :set_deal
  before_action :set_rating

  def edit; end

  def update
    if @rating.submit!(score: rating_params[:score].to_i, comment: rating_params[:comment])
      redirect_to deal_path(@deal), notice: "Takk for tilbakemeldingen!"
    else
      render :edit, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordInvalid => e
    flash.now[:alert] = e.record.errors.full_messages.to_sentence
    render :edit, status: :unprocessable_entity
  end

  private

  def set_deal
    @deal = Deal.find(params[:deal_id])

    return if @deal.participants.include?(current_user)

    redirect_to root_path, alert: "Du har ikke tilgang." and return
  end

  def set_rating
    @rating = @deal.ratings.find(params[:id])

    return if @rating.rater == current_user

    redirect_to deal_path(@deal), alert: "Du kan bare oppdatere egne vurderinger." and return
  end

  def rating_params
    params.require(:rating).permit(:score, :comment)
  end
end
