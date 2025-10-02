
class ApplicationController < ActionController::API
	# Simple token-based authentication
	# before_action :authenticate_user

	attr_reader :current_user

	private
		def authenticate_user
            @current_user = User.find_by(email: params[:user][:email])
            render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
		end
end
