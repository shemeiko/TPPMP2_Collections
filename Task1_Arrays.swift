import Playgrounds

#Playground {
    var fibonacciArr = [0, 1]

    while fibonacciArr.count < 10 {
        let n = fibonacciArr.count
        fibonacciArr.append(fibonacciArr[n - 2] + fibonacciArr[n - 1])
    }

    let reverseArr = Array(fibonacciArr.reversed())

    let primesArr = (2...100).filter { number in
        let limit = Int(Double(number).squareRoot())
        return limit < 2 || !(2...limit).contains(where: {
            number % $0 == 0
        })
    }

    print("1:", fibonacciArr)
    print("2:", reverseArr)
    print("3:", primesArr)
    print("4:", primesArr.count)
    print("5:", primesArr[9])
    print("6:", Array(primesArr[14...19]))

    let repeatArr = Array(repeating: primesArr[9], count: 10)
    print("7:", repeatArr)

    var oddArr = Array<Int>(arrayLiteral: 1, 3, 5, 7, 9)

    oddArr.append(11)
    oddArr.append(contentsOf: [15, 17, 19])
    oddArr.insert(13, at: 6)
    oddArr.removeSubrange(4..<7)

    print("13:", oddArr.removeLast())

    oddArr.replaceSubrange(1..<oddArr.count, with: [2, 3, 4])

    if let index = oddArr.firstIndex(of: 3) {
        oddArr.remove(at: index)
    }

    print("16:", oddArr.contains(3))
    print("17:", String(describing: oddArr))
}
