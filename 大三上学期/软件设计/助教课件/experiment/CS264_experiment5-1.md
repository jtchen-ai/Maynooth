
# BlueButtons
``` java
public class BlueButtons extends Buttons {  

    BlueButtons() {  
        super("Blue");  
    }  
}
```

# BlueComboBoxes
``` java
public class BlueComboBoxes extends ComboBoxes {  
  
    BlueComboBoxes() {  
        super("Blue");  
    }  
  
}
```

# BlueTextBoxes
``` java
public class BlueTextBoxes extends TextBoxes{  
  
    BlueTextBoxes() {  
        super("Blue");  
    }  
}
```

# Buttons
``` java
public abstract class Buttons {  
  
    Buttons(String color) {  
        System.out.println(color + " Button created!");  
    }  
  
}
```

# ComboBoxes
``` java
public abstract class ComboBoxes {  
  
    ComboBoxes(String color) {  
        System.out.println(color + " Combo Boxes created!");  
    }  
  
  
}
```

# GreenButtons
``` java
public class GreenButtons extends Buttons{  
  
    GreenButtons() {  
        super("Green");  
    }  
  
}
```

# GreenComboBoxes
``` java
public class GreenComboBoxes extends ComboBoxes{  
  
    GreenComboBoxes() {  
        super("Green");  
    }  
  
}
```

# GreenTextBoxes
``` java
public class GreenTextBoxes extends TextBoxes {  
  
    GreenTextBoxes() {  
        super("Green");  
    }  
  
}
```

# SkinFactory
``` java
public interface SkinFactory {  
  
     Buttons generateButtons();  
  
     TextBoxes generateTextBoxes();  
  
     ComboBoxes generateComboBoxes();  
  
}
```

# SpringSkinFactory
``` java
public class SpringSkinFactory implements SkinFactory {  
  
    @Override  
    public Buttons generateButtons() {  
        return new GreenButtons();  
    }  
  
    @Override  
    public TextBoxes generateTextBoxes() {  
        return new GreenTextBoxes();  
    }  
  
    @Override  
    public ComboBoxes generateComboBoxes() {  
        return new GreenComboBoxes();  
    }  
  
}
```

# SummerSkinFactory
``` java
public class SummerSkinFactory implements SkinFactory{  
  
    @Override  
    public Buttons generateButtons() {  
        return new BlueButtons();  
    }  
  
    @Override  
    public TextBoxes generateTextBoxes() {  
        return new BlueTextBoxes();  
    }  
  
    @Override  
    public ComboBoxes generateComboBoxes() {  
        return new BlueComboBoxes();  
    }  
}
```

# Test
``` java
public class Test {  
  
    public static void main(String[] args) {  
  
        System.out.println("Spring Style");  
        SkinFactory springSkinFactory = new SpringSkinFactory();  
        springSkinFactory.generateButtons();  
        springSkinFactory.generateTextBoxes();  
        springSkinFactory.generateComboBoxes();  
  
        System.out.println("\nSummer Style");  
        SkinFactory summerSkinFactory = new SummerSkinFactory();  
        summerSkinFactory.generateButtons();  
        summerSkinFactory.generateTextBoxes();  
        summerSkinFactory.generateComboBoxes();  
  
    }  
  
}
```

# TextBoxes
``` java
public class TextBoxes {  
  
    TextBoxes(String color) {  
        System.out.println(color + " Text Boxes created!");  
    }  
  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021230957.png)
