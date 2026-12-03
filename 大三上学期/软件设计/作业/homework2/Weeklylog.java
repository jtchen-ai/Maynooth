package homework2_2;


class Weeklylog extends Log{
    private String name;
    private String date;
    private String content;

    public Weeklylog(String name, String date, String content){
        this.name = name;
        this.date = date;
        this.content = content;
    }

    @Override
    public Log clone() throws CloneNotSupportedException{
        return (Weeklylog)super.clone();
    }

    public void setName(String name){
        this.name = name;
    }
    public String getName(){
        return name;
    }
    public void setDate(String date){
        this.date = date;
    }
    public String getDate(){
        return date;
    }
    public void setContent(String content){
        this.content = content;
    }
    public String getContent(){
        return content;
    }
}
