"""Integridad de 'particionar 5' y de los ';' entre comillas. Uso: verificar_particiones.py a4.csv dir_partes"""
import sys, os, collections
src, d = sys.argv[1], sys.argv[2]
def leer(f): return [l for l in open(f, 'rb').read().replace(b'\r', b'').split(b'\n') if l]
def h(doc):  # misma funcion que hashPaciente en Fissal.hs
    x = 7
    for c in doc: x = (x * 31 + c) % 1000003
    return x
todo = leer(src)
datos = todo[1:]
print('origen: filas', len(datos), 'bytes', os.path.getsize(src))
q = sum(b'"' in l for l in todo)
dentro = sum(any(b';' in t for t in l.split(b'"')[1::2]) for l in todo)
impar = sum(l.count(b'"') % 2 for l in todo)
print('lineas con comillas', q, '| con ; dentro de comillas', dentro, '| con comillas impares', impar)
print('campos por linea', dict(collections.Counter(l.count(b';') + 1 for l in todo)))
union, pacientes = collections.Counter(), []
for j in range(5):
    f = os.path.join(d, f'{os.path.basename(src)}.p{j}')
    L = leer(f)
    mal = sum(h(l.split(b';')[0]) % 5 != j for l in L)
    mal20 = sum(l.count(b';') != 19 for l in L)
    p = {l.split(b';')[0] for l in L}
    union.update(L); pacientes.append(p)
    print(f'p{j}: filas {len(L)} bytes {os.path.getsize(f)} pacientes {len(p)} filas_mal_asignadas {mal} filas_sin_20_campos {mal20}')
    assert not mal and not mal20
assert union == collections.Counter(datos), 'la union de las partes no es igual al origen'
total = sum(map(len, pacientes))
assert total == len(set().union(*pacientes)), 'hay pacientes en dos partes'
print('union de partes = origen (mismas filas y repeticiones): OK')
print('pacientes', total, '| pacientes en mas de una parte: 0')
