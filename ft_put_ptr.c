/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_put_ptr.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/12 20:40:30 by rhadani           #+#    #+#             */
/*   Updated: 2026/12/13 21:30:45 by rhadani          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

static int	ft_put_ptr_hex(size_t n)
{
	int		count;
	char	*hex;

	count = 0;
	hex = "0123456789abcdef";
	if (n >= 16)
		count += ft_put_ptr_hex(n / 16);
	count += ft_putchar(hex[n % 16]);
	return (count);
}

int	ft_put_ptr(void *ptr)
{
	int		count;
	size_t	n;

	if (ptr == NULL)
		return (ft_putstr("(nil)"));
	count = ft_putstr("0x");
	n = (size_t)ptr;
	count += ft_put_ptr_hex(n);
	return (count);
}
