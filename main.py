def main():
    print("Simple Interest Calculator")
    try:
        principal = float(input("Principal amount: "))
        annual_rate = float(input("Annual interest rate (%): "))
        years = float(input("Time (years): "))
        if principal < 0 or annual_rate < 0 or years < 0:
            raise ValueError("Values must be zero or greater.")
    except ValueError as error:
        print(f"Please enter valid non-negative numbers. {error}")
        return

    interest = principal * annual_rate * years / 100
    total = principal + interest
    print(f"Simple interest: {interest:.2f}")
    print(f"Total amount: {total:.2f}")

if __name__ == "__main__":
    main()
