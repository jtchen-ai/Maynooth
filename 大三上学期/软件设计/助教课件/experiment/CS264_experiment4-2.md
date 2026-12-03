# DatabaseLogger
```java
public class DatabaseLogger extends Logger {  
    @Override  
    public void log(String message) {  
        // 实现将日志消息保存到数据库的逻辑  
        System.out.println("将日志消息保存到数据库: " + message);  
    }  
}
```

# DatabaseLoggerFactory
```java
public class DatabaseLoggerFactory extends LoggerFactory {  
    @Override  
    public Logger createLogger() {  
        return new DatabaseLogger();  
    }  
}
```

# FileLogger
```java
public class FileLogger extends Logger {  
    @Override  
    public void log(String message) {  
        // 实现将日志消息写入文件的逻辑  
        System.out.println("将日志消息写入文件: " + message);  
    }  
}
```

# FileLoggerFactory
```java
public class FileLoggerFactory extends LoggerFactory {  
    @Override  
    public Logger createLogger() {  
        return new FileLogger();  
    }  
}
```

# Logger
```java
public abstract class Logger {  
    public abstract void log(String message);  
}
```

# LoggerFactory
```java
public abstract class LoggerFactory {  
    public abstract Logger createLogger();  
}
```

# TestLogger
```java
public class TestLogger {  
    public static void main(String[] args) {  
        LoggerFactory fileLoggerFactory = new FileLoggerFactory();  
        LoggerFactory databaseLoggerFactory = new DatabaseLoggerFactory();  
  
        Logger fileLogger = fileLoggerFactory.createLogger();  
        Logger databaseLogger = databaseLoggerFactory.createLogger();  
  
        fileLogger.log("这是文件日志记录");  
        databaseLogger.log("这是数据库日志记录");  
    }  
}
```

# result 
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007013558.png)
