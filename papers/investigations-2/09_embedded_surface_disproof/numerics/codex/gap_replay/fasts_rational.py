"""Build the pinned fasts source over arbitrary-precision rational coefficients."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import sysconfig
import tempfile

BASE = Path(__file__).resolve().parent
SOURCE = BASE.parents[1] / 'claude/esd_friends/fasts/fasts.cpp'
PIN = '8ca8dd73dd6f70969a4403650f5994b03b470f594ba0b1edab13effa331aca74'

# On this scan the coefficient storage is also used in short inline morphism
# lists. Preserve its width and the native representation of scalar 0 and 1.
FIELD = '''
#include <Python.h>
// A small rational n/d uses the lower 16 bits for signed n and the
// following 15 bits for d-1. Bit 31 introduces a larger Python Fraction.
static const u32 LARGE = 0x80000000u;
static const u32 MINUS_ONE = 65535;
static PyObject* fraction_type;
static PyObject* large_ids;
static vector<PyObject*> large_values;
static unordered_map<u32, PyObject*> small_objects;
static i64 numerator(u32 a) {
    i64 n = a & 65535;
    return n < 32768 ? n : n - 65536;
}
static i64 denominator(u32 a) { return (a >> 16) + 1; }
static bool small(i64 n, i64 d) { return -32768 <= n && n <= 32767 && 1 <= d && d <= 32768; }
static u32 pack(i64 n, i64 d) { return (u32(d - 1) << 16) | (u32(n) & 65535); }
static PyObject* object(u32 a) {
    if (a & LARGE) return large_values.at(a ^ LARGE);
    auto it = small_objects.find(a);
    if (it != small_objects.end()) return it->second;
    auto value = PyObject_CallFunction(fraction_type, "LL", static_cast<long long>(numerator(a)),
                                       static_cast<long long>(denominator(a)));
    if (!value) throw runtime_error("could not construct small fraction");
    return small_objects[a] = value;
}
static u32 intern(PyObject* value) {
    if (!value) { PyErr_Print(); throw runtime_error("fraction arithmetic failed"); }
    PyObject* numerator_value = PyObject_GetAttrString(value, "numerator");
    PyObject* denominator_value = PyObject_GetAttrString(value, "denominator");
    int n_overflow, d_overflow;
    i64 n = PyLong_AsLongLongAndOverflow(numerator_value, &n_overflow);
    i64 d = PyLong_AsLongLongAndOverflow(denominator_value, &d_overflow);
    Py_DECREF(numerator_value);
    Py_DECREF(denominator_value);
    if (!n_overflow && !d_overflow && small(n, d)) {
        Py_DECREF(value);
        return pack(n, d);
    }
    PyObject* previous = PyDict_GetItemWithError(large_ids, value);
    if (previous) {
        u32 id = PyLong_AsUnsignedLong(previous);
        Py_DECREF(value);
        return id;
    }
    if (PyErr_Occurred() || large_values.size() >= LARGE)
        throw runtime_error("rational table limit");
    u32 id = LARGE | u32(large_values.size());
    PyObject* py_id = PyLong_FromUnsignedLong(id);
    if (!py_id || PyDict_SetItem(large_ids, value, py_id) < 0)
        throw runtime_error("could not index large fraction");
    Py_DECREF(py_id);
    large_values.push_back(value);
    return id;
}
static u32 fraction(i64 n, i64 d) {
    if (!d) throw runtime_error("division by zero");
    if (d < 0) { n = -n; d = -d; }
    if (d != 1) { i64 h = gcd(n, d); n /= h; d /= h; }
    if (small(n, d)) return pack(n, d);
    return intern(PyObject_CallFunction(fraction_type, "LL", static_cast<long long>(n), static_cast<long long>(d)));
}
static void initialise_field() {
    Py_Initialize();
    PyObject* mod = PyImport_ImportModule("fractions");
    if (!mod) throw runtime_error("Python fractions module unavailable");
    fraction_type = PyObject_GetAttrString(mod, "Fraction");
    large_ids = PyDict_New();
    Py_DECREF(mod);
}
static u32 addm(u32 a, u32 b) {
    if (!a) return b;
    if (!b) return a;
    if ((a | b) & LARGE) return intern(PyNumber_Add(object(a), object(b)));
    return fraction(numerator(a)*denominator(b) + numerator(b)*denominator(a),
                    denominator(a)*denominator(b));
}
static u32 mulm(u32 a, u32 b) {
    if (a == 1) return b;
    if (b == 1) return a;
    if (!a || !b) return 0;
    if ((a | b) & LARGE) return intern(PyNumber_Multiply(object(a), object(b)));
    return fraction(numerator(a)*numerator(b), denominator(a)*denominator(b));
}
static u32 negm(u32 a) {
    if (a & LARGE) return intern(PyNumber_Negative(object(a)));
    return fraction(-numerator(a), denominator(a));
}
static u32 invm(u32 a) {
    if (a & LARGE) return intern(PyNumber_TrueDivide(object(1), object(a)));
    return fraction(denominator(a), numerator(a));
}
static u32 sgnm(int e) { return (e & 1) ? MINUS_ONE : 1; }
'''

HEADERS = ('algorithm array chrono climits cmath cstdint cstdio cstdlib cstring '
           'deque fstream functional iostream limits map memory numeric queue random '
           'set sstream stdexcept string unordered_map unordered_set vector unistd.h')


def build(directory, compiler):
    raw = SOURCE.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PIN:
        raise ValueError('Review the exact source before changing its field operations')
    src = raw.decode()
    start = src.index('static u32 P = 2;')
    end = src.index('struct Fail', start)
    src = src[:start] + FIELD + '\n' + src[end:]
    src = src.replace('#include <bits/stdc++.h>',
                      '\n'.join(f'#include <{h}>' for h in HEADERS.split()))
    start = src.index('    if (pp < 2')
    end = src.index('    try {', start)
    src = src[:start] + "    initialise_field();\n" + src[end:]
    src = src.replace('long long pp = atoll(argv[2]);',
                      'if (string(argv[2]) != "Q") return 2;')
    src = src.replace('s_F%u = 0\\n", P', 's_Q = 0\\n"')
    src = src.replace('s_F%u = %d\\n", P, R.s', 's_Q = %d\\n", R.s')
    src = src.replace('girth %d, p = %u\\n", n, nplus, nminus, girth, P',
                      'girth %d, Q\\n", n, nplus, nminus, girth')
    unit = directory / 'fasts_q.cpp'
    unit.write_text(src)
    binary = directory / 'fasts_q'
    include_dir = sysconfig.get_path('include')
    lib_dir = sysconfig.get_config_var('LIBDIR')
    version = sysconfig.get_config_var('VERSION')
    subprocess.run([compiler, '-std=c++17', '-O3', '-I' + include_dir, str(unit),
                    '-L' + lib_dir, '-lpython' + version, '-o', str(binary)], check=True)
    return binary


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pd', type=Path, help='file containing a bare list of PD rows')
    parser.add_argument('--compiler', default='c++')
    args, options = parser.parse_known_args()
    with tempfile.TemporaryDirectory() as path:
        binary = build(Path(path), args.compiler)
        result = subprocess.run([str(binary), str(args.pd), 'Q', *options])
    raise SystemExit(result.returncode)
