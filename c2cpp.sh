#Check if input C exists
if [ ! -f "$1" ]; then
echo "C source file not found!"
exit 1
fi

#Check if output file was shown
if [ -z "$2" ]; then 
echo "No output file shown"
exit 1
fi 

#Convert C to C++
echo "#include <iostream>" > "$2"
echo "using namespace std;" >> "$2"
echo "" >> "$2"

#Convert printf statements to cout
cat "$1" | sed 's/printf("\(.*\)");/cout << "\1" << endl;/' >> "$2"

echo "C source file is converted!"
exit 0