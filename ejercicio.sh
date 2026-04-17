
variable1=3

if [ $#  -ne 3 ]; then
	echo "uso: $0 {sum|substract|multiply|divide} num1 num2"
	exit 1
fi

operation=sum
num1=1
num2=2

case $operation in
	sum)
		result=$(( num1 + num2 ))
		;;
	substract)
		result=$(( num1 - num2 ))
		;;
