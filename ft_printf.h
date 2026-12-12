/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.h                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/12 16:19:43 by rhadani           #+#    #+#             */
/*   Updated: 2026/12/12 21:13:32 by rhadani          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef FT_PRINTF_H
# define FT_PRINTF_H

#include <unistd.h>
#include <stdarg.h>

int ft_printf(const char *, ...);
int	ft_putstr_fd(char *s);
int	ft_putchar_fd(char c);
int	ft_putnbr_fd(int n);
int	ft_put_unsigned(unsigned int n);
int ft_put_hex(unsigned int n, char c);
int ft_put_ptr(void *ptr);

#endif