# Linux I/O Basics
## Context
C and C++ are similar languages, but they have some key differences. For example, C++ has many helpful libraries like `string` and `iostream`. `iostream` is particularly popular amongst C++ programmers, since it makes streaming data easier. C programmers, on the other hand, have to use the [`printf`](https://en.wikipedia.org/wiki/Printf) function to print data out to the console, which (for many) has more confusing syntax. 

## Requirements
Write a shell script called `c2cpp.sh` that removes the `printf` statements from a C source file, and replaces them with a `cout` statements. 
- The script should have two input values: 1) the input `.c` file, and 2) the output `.cpp` file.
- If the `.c` file doesn't exist, then the script should output `C source file not found!` and exit with an error code of 1.
- If no `.cpp` file is provided, then the script should output `No output file provided!` and exit with an error code of 1.
- If the `.c` file does exist, then the script should output `C source file is converted!` and exit with an error code of 0.
- If the `.c` file does exist, then the script should output `C source file converted!` and exit with an error code of 0.
- The new `.cpp` file should be compilable C++ code. 

Your script should at include the following commands
- `echo`
- `cat`
- [`sed`](https://www.geeksforgeeks.org/sed-command-in-linux-unix-with-examples/)
- [`if`](https://www.geeksforgeeks.org/bash-scripting-if-statement/)

it should include the following operators:
- Pipe (`|`)
- Redirect (`>`)

## Assumptions
You may assume: 
- All `printf` statements end with exactly in `");` with only white space after until the end of the line
- The `printf` statements do **not** contain any string manipulators (e.g., `%s`, `%d`, `%f`)

## Example
Below is an example of a run where the input file is found:
```
$ c2cpp.sh input.c output.cpp
C source file is converted!
```
And below is an example of a run where the input file is not found. 
```
$ c2cpp.sh alkwejfalwkejflkawjef.c output.cpp
C source file not found!
```

## Generative AI note  
This may be an easy assignment to have chatGPT solve. However, I'd recommend _not_ using a generative AI chatbot, because figuring out the problem by yourself (with help from documentation) will help you learn the content required to succeed in this course. I generally don't mind students using generative AI, but for these kinds of exercises you're better off learning _how_ shell scripting works than just getting the code right. 