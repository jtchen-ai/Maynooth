package homework3_2;

interface Builder {
    void startUpOperations();
    void buildBody();
    void addCPU();
    void addRam();
    void addDisplay();
    void addKeyboard();
    Product getProduct();
}
