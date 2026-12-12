/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_put_unsigned.c                                  :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rhadani <rhadani@student.1337.ma>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/12 20:10:55 by rhadani           #+#    #+#             */
/*   Updated: 2026/12/12 20:25:28 by rhadani          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

int ft_put_unsigned(unsigned int n)
{
    int count;
    char c;
    
    count = 0;
    if (n >= 10)
        count += ft_put_unasigned(n / 10);
    c = (n % 10) + '0';
    count += ft_putchar_fd(c);
    return (count);
}