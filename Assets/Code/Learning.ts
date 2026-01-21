/*
print("Program has Started");
function AddNumber(originalNum: number, addingAmount: number) {
	return originalNum + addingAmount;
}
let num1: number = 5;
num1 = AddNumber(num1, 10);
print(num1);

function SubNum(ogNum:number, subAmount:number) {
	return ogNum - subAmount;
}
let num2: number = 5
print("numer is...... " + SubNum(num2, 10));




// Sort of Defining the Dog as a Class
class Dog {
	age: number = 7;
	weight: number = 1;
	breed: string = "actually a cat..";

	constructor(initialAge: number) {
		this.age = initialAge;
	}

	HaveBirthday() {
		this.age++;
	}
}

// creating dogs
const myDog: Dog = new Dog(1);
const hisDog: Dog = new Dog(6);

print(`dog age: ${myDog.age}`)
myDog.HaveBirthday();
print(`dog age: ${myDog.age}`)

// instead of print("dog's age is: " + myDog.age + " his dog's age is: " + hisDog.age);
print(`My Dog: ${myDog.age}, His Dog: ${hisDog.age}`);
*/