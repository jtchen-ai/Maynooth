# GifReader
```java
public class GifReader extends ImageReader {  
    @Override  
    public void readImage(String filename) {  
        System.out.println("正在读取GIF格式图片：" + filename);  
    }  
}
```

# GifReaderFactory
```java
public class GifReaderFactory extends ImageReaderFactory {  
    @Override  
    public ImageReader createImageReader() {  
        return new GifReader();  
    }  
}
```

# ImageReader
```java
public abstract class ImageReader {  
    public abstract void readImage(String filename);  
}
```

# ImageReaderFactory
```java
public abstract class ImageReaderFactory {  
    public abstract ImageReader createImageReader();  
}
```

# JpegReader
```java
public class JpegReader extends ImageReader {  
    @Override  
    public void readImage(String filename) {  
        System.out.println("正在读取JPEG格式图片：" + filename);  
    }  
}
```

# JpegReaderFactory
```java
public class JpegReaderFactory extends ImageReaderFactory {  
    @Override  
    public ImageReader createImageReader() {  
        return new JpegReader();  
    }  
}
```

# TestImageReader
```java
public class TestImageReader {  
    public static void main(String[] args) {  
        ImageReaderFactory gifFactory = new GifReaderFactory();  
        ImageReaderFactory jpegFactory = new JpegReaderFactory();  
        ImageReaderFactory tiffFactory = new TiffReaderFactory();  
  
        ImageReader gifReader = gifFactory.createImageReader();  
        ImageReader jpegReader = jpegFactory.createImageReader();  
        ImageReader tiffReader = tiffFactory.createImageReader();  
  
        gifReader.readImage("sample.gif");  
        jpegReader.readImage("sample.jpeg");  
        tiffReader.readImage("sample.tiff");  
    }  
}
```

# TiffReader
```java
public class TiffReader extends ImageReader {  
    @Override  
    public void readImage(String filename) {  
        System.out.println("正在读取TIFF格式图片：" + filename);  
    }  
}
```

# TiffReaderFactory
```java
public class TiffReaderFactory extends ImageReaderFactory {  
    @Override  
    public ImageReader createImageReader() {  
        return new TiffReader();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007012756.png)
