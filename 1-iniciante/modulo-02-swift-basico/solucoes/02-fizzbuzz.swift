for numero in 1...15 {
    if numero % 15 == 0 {
        print("FizzBuzz")
    } else if numero % 3 == 0 {
        print("Fizz")
    } else if numero % 5 == 0 {
        print("Buzz")
    } else {
        print(numero)
    }
}
