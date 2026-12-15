*This project has been created as part of the 42 curriculum by rhadani.*

# ft_printf

## Description

The **ft_printf** project consists of recreating the behavior of the standard C library function `printf()`.

The goal is to create a static library called `libftprintf.a` containing my own implementation of `printf()`, named `ft_printf()`.

This project focuses on variadic functions in C and handling a variable number of arguments. It also helps develop a better understanding of pointers, type conversions, memory management, and formatted output.

### Supported Conversions

The mandatory part supports the following conversions:

| Conversion | Description |
|:---:|---|
| `%c` | Prints a single character. |
| `%s` | Prints a string. |
| `%p` | Prints a pointer address in hexadecimal format. |
| `%d` | Prints a decimal number (base 10). |
| `%i` | Prints an integer in base 10. |
| `%u` | Prints an unsigned decimal number. |
| `%x` | Prints a number in lowercase hexadecimal format. |
| `%X` | Prints a number in uppercase hexadecimal format. |
| `%%` | Prints a percent sign. |

## Instructions

### Compilation

Compile the library:

```bash
make
```

This generates the static library:

```text
libftprintf.a
```

### Makefile Rules

| Command | Description |
|---|---|
| `make` | Compiles the library. |
| `make all` | Compiles the library. |
| `make clean` | Removes object files. |
| `make fclean` | Removes object files and the library. |
| `make re` | Removes and recompiles everything. |

### Usage

Include the header file in your source code:

```c
#include "ft_printf.h"
```

Compile your program with the library:

```bash
cc main.c libftprintf.a
```

Example:

```c
#include "ft_printf.h"

int main(void)
{
    ft_printf("Hello, %s!\n", "World");
    ft_printf("Number: %d\n", 42);
    ft_printf("Hexadecimal: %x\n", 255);
    ft_printf("Character: %c\n", 'A');
    ft_printf("Pointer: %p\n", (void *)0);
    return (0);
}
```

## Algorithm and Data Structure

### Algorithm

The implementation uses a format-string parsing approach.

The function processes the format string character by character:

1. It reads the format string until it reaches the null terminator.
2. If the current character is not `%`, it prints that character.
3. If it encounters `%`, it checks the next character to identify the conversion specifier.
4. It retrieves the corresponding argument using `va_arg`.
5. It calls the appropriate function to print the argument in the required format.
6. It counts the number of characters printed and returns the total.

### Data Structure

The project uses `va_list` to manage the variable number of arguments.

The standard `<stdarg.h>` macros are used:

- `va_start`: Initializes access to the variadic arguments.
- `va_arg`: Retrieves the next argument with the requested type.
- `va_end`: Ends the access to the variadic arguments.

No complex data structure is required. The format string and the `va_list` are enough to control the parsing and retrieve the arguments.

### Return Value

The function returns the total number of characters printed, excluding the terminating null byte.

## Resources

### Documentation

- [printf - Linux Manual Page](https://man7.org/linux/man-pages/man3/printf.3.html)
- [stdarg.h - Variable Arguments](https://en.cppreference.com/w/c/variadic.html)
- [write - Linux Manual Page](https://man7.org/linux/man-pages/man2/write.2.html)
- [C Programming Language - Variadic Functions](https://en.cppreference.com/w/c/variadic.html)

### AI Usage

AI tools were used as learning support during the project.

They helped clarify concepts related to variadic functions, `va_list`, `va_start`, `va_arg`, and `va_end`, as well as understand how variable arguments are handled in memory and how format specifiers work.

The implementation and understanding of the project were developed through personal coding, testing, debugging, and learning.