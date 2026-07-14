import Debug "mo:base/Debug";

persistent actor DBank {

    stable var currentValue : Float = 0.0;

    public query func getBalance() : async Float {
        return currentValue;
    };

    public func topUp(amount : Float) : async () {
        currentValue += amount;
    };

    public func withdraw(amount : Float) : async () {
        if (currentValue >= amount) {
            currentValue -= amount;
        } else {
            Debug.print("Insufficient funds");
        };
    };
};
