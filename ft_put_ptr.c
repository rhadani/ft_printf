/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_put_ptr.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/12 20:40:30 by rhadani           #+#    #+#             */
/*   Updated: 2026/12/12 21:01:42 by rhadani          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int    ft_put_ptr(void *ptr)
{
    int count;
    char *hex;
    size_t n;

    count = 0;
    hex = "0123456789abcdef";
    if(ptr == NULL)
    {
        count += ft_putstr_fd("(nil)");
        return (count);
    }
    n = (size_t)ptr;
    count += ft_putstr("0x");
    if (n >= 16)
        count += ft_put_ptr((void *)(n / 16));
    count += ft_putchar(hex[n % 16]);
    return (count);
}
