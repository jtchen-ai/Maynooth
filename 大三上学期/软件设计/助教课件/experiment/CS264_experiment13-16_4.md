# CricketGame
```java
package CS370.experiment13_16_4;  
  
public class CricketGame extends GameTemplate {  
    @Override  
    void initialize() {  
        System.out.println("Cricket Game Initialized! Start playing.");  
    }  
  
    @Override  
    void startPlay() {  
        System.out.println("Cricket Game Started. Enjoy the game!");  
    }  
  
    @Override  
    void endPlay() {  
        System.out.println("Cricket Game Finished!");  
    }  
}
```

# FootballGame
```java
package CS370.experiment13_16_4;  
  
public class FootballGame extends GameTemplate {  
    @Override  
    void initialize() {  
        System.out.println("Football Game Initialized! Start playing.");  
    }  
  
    @Override  
    void startPlay() {  
        System.out.println("Football Game Started. Enjoy the game!");  
    }  
  
    @Override  
    void endPlay() {  
        System.out.println("Football Game Finished!");  
    }  
}
```

# GameDemo
```java
package CS370.experiment13_16_4;  
  
public class GameDemo {  
    public static void main(String[] args) {  
        GameTemplate game = new CricketGame();  
        game.play();  
  
        System.out.println();  
  
        game = new FootballGame();  
        game.play();  
    }  
}
```

# GameTemplate
```java
package CS370.experiment13_16_4;  
  
public abstract class GameTemplate {  
     void play() {  
        initialize();  
        startPlay();  
        endPlay();  
    }  
  
    abstract void initialize();  
    abstract void startPlay();  
    abstract void endPlay();  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228060533.png)
