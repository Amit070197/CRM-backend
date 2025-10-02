
class UsersController < ApplicationController
#   skip_before_action :authenticate_user, only: [:create, :login]

  def create
    user = User.create(email: params[:user][:email], encrypted_password: params[:user][:password])

    if user.save
      render json: { auth_token: user.auth_token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:user][:email])

    if user && user.authenticate(params[:user][:email], params[:user][:password])
      render json: { auth_token: user.auth_token }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end
end
