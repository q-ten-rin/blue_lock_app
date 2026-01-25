class DiagnosesController < ApplicationController
  def top
  end

  def new
  end

  def create
    freedom_score = 0
    self_score = 0
    
    freedom_score += 1 if params[:q1] == "A"
    freedom_score += 1 if params[:q2] == "A"
    freedom_score += 1 if params[:q3] == "A"
    
    self_score += 1 if params[:q4] == "A"
    self_score += 1 if params[:q5] == "A"
    self_score += 1 if params[:q6] == "A"
    
    @style = freedom_score >= 2 ? "自由型" : "不自由型"
    @ego = self_score >= 2 ? "自分型" : "世界型"

    render :result
  end
end
