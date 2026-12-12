/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_put_hex.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/12 21:09:15 by rhadani           #+#    #+#             */
/*   Updated: 2026/12/12 21:13:04 by rhadani          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

int ft_put_hex(unsigned int n, char c)
{
    int count;
    char *hex;
    
    count = 0;
    if (c == 'x')
        hex = "0123456789abcdef";
    else if (c == 'X')
        hex = "0123456789ABCDEF";
    if (n >= 16)
        count += ft_put_hex(n /16, c);
    count += ft_putchar(hex[n % 16]);
    return (count);
}