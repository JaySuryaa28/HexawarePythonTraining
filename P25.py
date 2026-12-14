x = 100

def display():
    global x
    y = 50

    print("Global variable:", x)
    print("Local variable:", y)

    x = 200

display()

print("Modified global variable:", x)