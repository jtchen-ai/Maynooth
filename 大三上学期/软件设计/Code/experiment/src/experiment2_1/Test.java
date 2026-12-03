package experiment2_1;



public class Test {

    public static void main(String[] args) throws CloneNotSupportedException{

        WeeklyLog log_previous = new WeeklyLog(); //Create prototype object

        log_previous.setName("Zhang Wuji");

        log_previous.setDate("Week 12");

        log_previous.setContent("I am very busy at work this week, working overtime every day!");



        System.out.println("****Weekly Report****");

        System.out.println("Week number:" + log_previous.getDate());

        System.out.println("Name:" + log_previous.getName());

        System.out.println("Content:" + log_previous.getContent());

        System.out.println("--------------------------------");

        WeeklyLog log_new;

        log_new = log_previous.clone(); //Call the clone method to create a clone object

        log_new.setDate("Week 13");

        System.out.println("****Weekly Report****");

        System.out.println("Week number:" + log_new.getDate());

        System.out.println("Name:" + log_new.getName());

        System.out.println("Content:" + log_new.getContent());

    }

}