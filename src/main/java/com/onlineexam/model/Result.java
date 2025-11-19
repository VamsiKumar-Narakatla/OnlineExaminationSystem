package com.onlineexam.model;
import java.sql.Timestamp;
public class Result {
    private int id;
    private int examId;
    private int score;
    private int total;
    private Timestamp submittedAt;
    private String examTitle;
    public int getId(){return id;} public void setId(int id){this.id=id;}
    public int getExamId(){return examId;} public void setExamId(int examId){this.examId=examId;}
    public int getScore(){return score;} public void setScore(int score){this.score=score;}
    public int getTotal(){return total;} public void setTotal(int total){this.total=total;}
    public Timestamp getSubmittedAt(){return submittedAt;} public void setSubmittedAt(Timestamp t){this.submittedAt=t;}
    public String getExamTitle(){return examTitle;} public void setExamTitle(String s){this.examTitle=s;}
}
