class ListingsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[index show]
  before_action :set_listing, only: %i[show edit update destroy complete]
  before_action :require_owner!, only: %i[edit update destroy complete]

  def index
    @listings = Listing.includes(:user, :deal).recent
    @my_pending_ratings = current_user&.ratings_given&.pending || Rating.none
  end

  def show
    @conversation = Conversation.new
    @messages = @listing.messages.includes(:user).order(:created_at)
  end

  def new
    @listing = current_user.listings.build
  end

  def create
    @listing = current_user.listings.build(listing_params)

    if @listing.save
      redirect_to @listing, notice: "Annonsen ble publisert."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @listing.update(listing_params)
      redirect_to @listing, notice: "Annonsen er oppdatert."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @listing.destroy
    redirect_to listings_path, notice: "Annonsen er fjernet."
  end

  def complete
    buyer = User.find(params[:buyer_id])

    unless @listing.conversations.for_user(buyer).exists?
      redirect_to @listing, alert: "Bare kjopere som har deltatt i samtalen kan velges."
      return
    end

    Deal.transaction do
      deal = @listing.deal || @listing.build_deal(seller: current_user, buyer:)
      deal.assign_attributes(status: :completed, completed_at: Time.current)
      deal.save!

      @listing.update!(status: :completed)
    end

    redirect_to deal_path(@listing.deal), notice: "Handelen er markert som fullfort."
  rescue ActiveRecord::RecordInvalid => e
    redirect_to @listing, alert: e.record.errors.full_messages.to_sentence
  end

  private

  def set_listing
    @listing = Listing.find(params[:id])
  end

  def require_owner!
    return if @listing.owner?(current_user)

    redirect_to listings_path, alert: "Du kan bare endre dine egne annonser."
  end

  def listing_params
    params.require(:listing).permit(:title, :description, :category, :condition, :listing_type, :status, :location)
  end
end
