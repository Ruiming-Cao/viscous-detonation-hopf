import ctypes as c
import sys
k=c.WinDLL('kernel32')
n=c.WinDLL('ntdll')
for pid in sys.argv[1:]:
 p=k.OpenProcess(0x0410,0,int(pid))
 b=c.create_string_buffer(65536)
 s=n.NtQueryInformationProcess(p,60,b,len(b),None)
 print(pid,s,c.wstring_at(c.c_void_p.from_buffer(b,8).value,c.c_ushort.from_buffer(b).value//2) if s==0 else '')
