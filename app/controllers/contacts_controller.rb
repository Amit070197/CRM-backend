

class ContactsController < ApplicationController
  before_action :set_contact, only: %i[ show update destroy ]
  before_action :set_user
  respond_to :json

  attr_reader :current_user

  def index
    @contacts = Contact.where(user_id: current_user.id)
    render json: @contacts
  end

  def show
    if @contact.user_id == @current_user.id
      render json: @contact
    else
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  def create
    @contact = Contact.new(contact_params.merge(user_id: current_user.id))
    if @contact.save
      render json: @contact, status: :created, location: @contact
    else
      render json: @contact.errors, status: :unprocessable_entity
    end
  end

  def update
    if @contact.user_id == current_user.id
      if @contact.update(contact_params)
        render json: @contact
      else
        render json: @contact.errors, status: :unprocessable_entity
      end
    else
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  def destroy
    if @contact.user_id == current_user.id
      @contact.destroy!
      head :no_content
    else
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  private

    def set_user
      email = RedisClient.connection.get('current_user')
      puts User.find_by(email: email).inspect
      @current_user ||= User.find_by(email: email)
    end

    def set_contact
      @contact = Contact.find(params[:id])
    end

    def contact_params
      params.require(:contact).permit(:name, :email, :phone, :company, :notes)
    end
end
