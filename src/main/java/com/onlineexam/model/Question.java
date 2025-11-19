package com.onlineexam.model;
public class Question {
    private int id;
    private int examId;
    private String text;
    private String a,b,c,d;
    private char correct;
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getExamId() { return examId; }
    public void setExamId(int examId) { this.examId = examId; }
    public String getText() { return text; }
    public void setText(String text) { this.text = text; }
    public String getA() { return a; }
    public void setA(String a) { this.a = a; }
    public String getB() { return b; }
    public void setB(String b) { this.b = b; }
    public String getC() { return c; }
    public void setC(String c) { this.c = c; }
    public String getD() { return d; }
    public void setD(String d) { this.d = d; }
    public char getCorrect() { return correct; }
    public void setCorrect(char correct) { this.correct = correct; }
}
