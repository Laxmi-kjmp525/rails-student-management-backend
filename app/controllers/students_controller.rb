class StudentsController < ApplicationController
  include Rails.application.routes.url_helpers

  skip_before_action :verify_authenticity_token
  before_action :set_student, only: %i[ show edit update destroy ]

  # GET /students or /students.json
  def index
    @students = Student.includes(:board, :school_class).all

    respond_to do |format|
      format.html
      format.json { render json: @students.map { |s| student_json(s) } }
    end
  end

  # GET /students/1 or /students/1.json
  def show
    respond_to do |format|
      format.html
      format.json { render json: student_json(@student) }
    end
  end

  # GET /students/new
  def new
    @student = Student.new
  end

  # GET /students/1/edit
  def edit
  end

  # POST /students or /students.json
  def create
    @student = Student.new(student_params)

    respond_to do |format|
      if @student.save
        format.html { redirect_to @student, notice: "Student was successfully created." }
        format.json { render json: student_json(@student), status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /students/1 or /students/1.json
  def update
    respond_to do |format|
      if @student.update(student_params)
        format.html { redirect_to @student, notice: "Student was successfully updated." }
        format.json { render json: student_json(@student), status: :ok }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /students/1 or /students/1.json
  def destroy
    @student.destroy

    respond_to do |format|
      format.html { redirect_to students_url, notice: "Student was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_student
    @student = Student.includes(:board, :school_class).find(params[:id])
  end

  # ✅ photo + board_id + school_class_id added here
  def student_params
    params.require(:student).permit(
      :name, :roll_no, :email, :department, :year,
      :photo, :board_id, :school_class_id
    )
  end

  def student_json(student)
    student.as_json.merge(
      photo_url: student.photo.attached? ? url_for(student.photo) : nil,
      board: student.board ? { id: student.board.id, name: student.board.name } : nil,
      school_class: student.school_class ? { id: student.school_class.id, name: student.school_class.name } : nil
    )
  end
end
