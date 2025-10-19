access(all) contract HelloWorld {
    access(all) let message: String

    init() {
        self.message = "Hello, Flow!"
    }

    access(all) fun sayHello(): String {
        return self.message
    }
}
