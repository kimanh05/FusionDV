"""Compare the executable image independently of GCC's temporary object name."""
import hashlib
import struct


def load_image_sha256(path):
    data = path.read_bytes()
    if data[:7] != b"\x7fELF\x02\x01\x01":
        raise ValueError(f"Expected little-endian ELF64: {path}")
    kind, machine, _, entry, table, _, flags, _, size, count = struct.unpack_from("<HHIQQQIHHH", data, 16)
    if kind != 2 or machine != 243 or size != 56 or table + size * count > len(data):
        raise ValueError(f"Invalid RISC-V executable headers: {path}")
    digest = hashlib.sha256(struct.pack("<QI", entry, flags))
    loads = 0
    for index in range(count):
        segment = struct.unpack_from("<IIQQQQQQ", data, table + index * size)
        kind, flags, offset, virtual, physical, file_size, mem_size, alignment = segment
        if kind != 1:
            continue
        if file_size > mem_size or offset + file_size > len(data):
            raise ValueError(f"Invalid load segment: {path}")
        digest.update(struct.pack("<IQQQQQ", flags, virtual, physical, file_size, mem_size, alignment))
        digest.update(data[offset:offset + file_size])
        loads += 1
    if not loads:
        raise ValueError(f"No loadable segment: {path}")
    return digest.hexdigest()
