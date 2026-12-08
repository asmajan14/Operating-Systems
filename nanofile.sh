x = "Asma"
y = "38"
echo "Hello $x"

echo "Enter your department"
read dept
echo"OK , you are from department of $dept"

read -p "Enter your city: " z
echo " So, you are from : $z"
echo "Your shell scipt name is 40"

echo "You have entered a few command line arguments"
echo "First argument:  $1"
echo "Second argument: $2"
echo "Third argument:  $3"
echo "Fourth argument: $4"
echo "Fifth argument:  $5"

echo "Number of arguments: $#"
echo "All arguments: $@"
echo 
echo

echo "Your biodata summarised:"
echo "Your Name: $x"
echo "Your Roll Number: $y"
echo "Your Department: $dept"
echo "Your  City: $z"
echo "Your entered arguments: $@"

