package homework3_2;

class Mac implements Builder{
    private String brandName;
    private Product product;
    public Mac(String brand){
        product = new Product();
        this.brandName = brand;
    }

    @Override
    public void startUpOperations() {
        product.add(String.format("Computer model is: %s", brandName));
    }

    @Override
    public void buildBody() {
        product.add("This is a body of a Mac");
    }
    @Override
    public void addCPU() {
        product.add("1 CPU is added");
    }

    @Override
    public void addRam() {
        product.add("64GB RAM is added");
    }

    @Override
    public void addDisplay() {
        product.add("1 display is added");
    }

    @Override
    public void addKeyboard() {
        product.add("1 keyboard is added");
    }

    @Override
    public Product getProduct() {
        return product;
    }
}
