#!/usr/bin/env python3

import sys
import os
import shutil


# 找出path目录下的所有bin文件
def list_binfiles(path):
    files = []
    list_dir = os.walk(path)
    for maindir, subdir, all_file in list_dir:
        for filename in all_file:
            apath = os.path.join(maindir, filename)
            if apath.endswith('.bin'):
                files.append(apath)

    return files



def bin_to_mem(infile):
    (filepath,tempfilename) = os.path.split(infile)
    (filename,extension) = os.path.splitext(tempfilename)
    a = shutil.copy(os.path.join('1.data'), r'D:/data_rv32im/'+filename + '.data')  #store in D:/data/
    binfile = open(infile, 'rb')
    binfile_content = binfile.read(os.path.getsize(infile))
    datafile = open(a, 'w')

    index = 0
    b0 = 0
    b1 = 0
    b2 = 0
    b3 = 0

    for b in  binfile_content:
        if index == 0:
            b0 = b
            index = index + 1
        elif index == 1:
            b1 = b
            index = index + 1
        elif index == 2:
            b2 = b
            index = index + 1
        elif index == 3:
            b3 = b
            index = 0
            array = []
            array.append(b3)
            array.append(b2)
            array.append(b1)
            array.append(b0)
            datafile.write(bytearray(array).hex() + '\n')

    binfile.close()
    datafile.close()


if __name__ == '__main__':
    bin_files = list_binfiles(r'../tests/riscv-compliance/build_generated/rv32im')
    for file in bin_files:
        bin_to_mem(file)