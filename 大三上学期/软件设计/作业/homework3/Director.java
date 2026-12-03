package homework3_2;

class Director {
    Builder builder;
    public void construct(Builder builder){
        this.builder = builder;
        builder.startUpOperations();
        builder.buildBody();
        builder.addCPU();
        builder.addRam();
        builder.addDisplay();
        builder.addKeyboard();
    }
}
