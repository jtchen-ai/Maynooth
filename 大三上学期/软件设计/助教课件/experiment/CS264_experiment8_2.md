# ChineseSpeaker
```java
// Tourist class implementing speaking in Chinese  
class ChineseSpeaker implements SpeakChinese {  
    @Override  
    public void speakChinese() {  
        System.out.println("Tourist speaks in Chinese");  
    }  
}
```

# EnglishSpeaker
```java
// Resident class implementing speaking in English  
class EnglishSpeaker implements SpeakEnglish {  
    @Override  
    public void speakEnglish() {  
        System.out.println("English speaker says in English");  
    }  
}
```

# LanguageAdapter
```java
// Language adapter class to adapt Chinese-speaking tourist to English-speaking interface  
class LanguageAdapter implements SpeakEnglish {  
    private SpeakChinese chineseSpeaker;  
  
    public LanguageAdapter(SpeakChinese chineseSpeaker) {  
        this.chineseSpeaker = chineseSpeaker;  
    }  
  
    @Override  
    public void speakEnglish() {  
        System.out.println("Using an adapter to translate Chinese to English:");  
        chineseSpeaker.speakChinese();  
    }  
}
```

# SpeakChinese
```java
// Interface for speaking in Chinese  
interface SpeakChinese {  
    void speakChinese();  
}
```

# SpeakEnglish
```java
// Interface for speaking in English  
interface SpeakEnglish {  
    void speakEnglish();  
}
```

# Test
```java
public class Test {  
    public static void main(String[] args) {  
        // Create a Chinese-speaking tourist and an English-speaking resident  
        SpeakChinese chineseTourist = new ChineseSpeaker();  
        SpeakEnglish englishResident = new EnglishSpeaker();  
  
        // Use an adapter to facilitate communication between the tourist and the resident  
        SpeakEnglish adapter = new LanguageAdapter(chineseTourist);  
        adapter.speakEnglish();  
    }  
}
```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231103130202.png)
