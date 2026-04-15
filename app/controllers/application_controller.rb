class ApplicationController < ActionController::API
  private

  def authenticate_bearer_token!
    header = request.headers["Authorization"].to_s
    token = header.delete_prefix("Bearer ").strip
    @current_student = Student.find_by(auth_token: token)
    return if @current_student.present?

    render json: { error: "Некорректная авторизация" }, status: :unauthorized
  end
end
