class StudentsController < ApplicationController
  before_action :authenticate_bearer_token!, only: [ :destroy ]

  def create
    student = Student.new(student_create_params)

    if student.save
      response.set_header("X-Auth-Token", student.auth_token)
      render json: serialize_student(student), status: :created
    else
      render json: { errors: student.errors.full_messages }, status: :method_not_allowed
    end
  end

  def destroy
    student = Student.find_by(id: params[:user_id])
    return render json: { error: "Некорректный id студента" }, status: :bad_request if student.nil?

    if @current_student.id != student.id
      return render json: { error: "Некорректная авторизация" }, status: :unauthorized
    end

    student.destroy
    head :no_content
  end

  private

  def student_create_params
    payload = params[:student].presence || params
    ActionController::Parameters.new(payload.to_unsafe_h).permit(:first_name, :last_name, :surname, :class_id, :school_id)
  end

  def serialize_student(student)
    student.slice(:id, :first_name, :last_name, :surname, :class_id, :school_id)
  end
end
