class SchoolClassStudentsController < ApplicationController
  def index
    students = Student
      .where(school_id: params[:school_id], class_id: params[:class_id])
      .select(:id, :first_name, :last_name, :surname, :class_id, :school_id)

    render json: { data: students.as_json }
  end
end
