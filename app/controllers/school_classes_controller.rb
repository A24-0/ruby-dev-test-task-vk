class SchoolClassesController < ApplicationController
  def index
    classes = SchoolClass
      .where(school_id: params[:school_id])
      .left_joins(:students)
      .group("classes.id")
      .select("classes.id, classes.number, classes.letter, COUNT(students.id) AS students_count")

    render json: {
      data: classes.map do |school_class|
        {
          id: school_class.id,
          number: school_class.number,
          letter: school_class.letter,
          students_count: school_class.students_count.to_i
        }
      end
    }
  end
end
