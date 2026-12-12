# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/12/12 16:19:49 by rhadani           #+#    #+#              #
#    Updated: 2026/12/12 21:05:35 by rhadani          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a

CC = cc

FLAGS =  -Wall -Wextra -Werror

SRC = ./ft_printf.c ./ft_putstr.c ./ft_putchar.c ./ft_putnbr.c ./ft_put_ptr.c ./ft_put_unsigned.c\
	

OBJ = $(SRC:.c=.o);

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $(NAME) $(OBJ)

%.o: %.c
	$(CC) $(FLAGS) -c $< -o $@

clean:
	rm -rf $(OBJ)

fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all clean fclean re