import torch
import math

def logx(input):
    log_left = torch.floor(torch.log2(input)) #torch.log2不准确
    x_dec = torch.pow(2,log_left)
    log_mqe = log_left + (input - x_dec)/x_dec
    return log_mqe

def squart_root(x):
    x_log = logx(x)
    x_log1 = 0.5 * x_log
    y = 2**x_log1
    return y
    
x = torch.rand(5,5)*256
y = squart_root(x)
y_real = x**0.5

error_max = ((y-y_real)/y_real).abs().max()
error_mean = ((y-y_real)/y_real).abs().mean()
print('Maximum Error is {}%'.format(100*error_max))
print('Mean Error is {}%'.format(100*error_mean))
print(y)
print(y_real)