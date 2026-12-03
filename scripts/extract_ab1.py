#!/usr/bin/env python3
import struct
import sys

def extract_ab1(ab1_path, out_fa):
    with open(ab1_path, "rb") as f:
        if f.read(4) != b"ABIF":
            raise ValueError(f"{ab1_path} is not a valid ABIF (.ab1) file")
        f.read(2)
        _, _, _, _, num_elems, _, data_offset, _ = struct.unpack(">4sIHHIIII", f.read(28))

        f.seek(data_offset)
        pbas = {}
        sample_name = "Th2_G46_wild-type"
        for _ in range(num_elems):
            tag, num, _, _, _, d_size, d_off, _ = struct.unpack(">4sIHHIIII", f.read(28))
            if tag in (b"PBAS", b"SMPL"):
                pos = f.tell()
                if d_size <= 4:
                    raw = struct.pack(">I", d_off)[:d_size]
                else:
                    f.seek(d_off)
                    raw = f.read(d_size)
                if tag == b"PBAS":
                    pbas[num] = raw.decode("ascii", errors="ignore").strip()
                elif tag == b"SMPL" and num == 1 and len(raw) > 1:
                    sample_name = raw[1:].decode("ascii", errors="ignore").strip()
                f.seek(pos)

    seq = pbas.get(2) or pbas.get(1)
    if not seq:
        raise ValueError("No basecalls (PBAS) found in AB1 file")

    with open(out_fa, "w") as out:
        out.write(f">{sample_name} ({len(seq)} bp)\n")
        for i in range(0, len(seq), 80):
            out.write(seq[i:i+80] + "\n")

    print(f"Extracted {sample_name}: {len(seq)} bp -> {out_fa}")

if __name__ == "__main__":
    extract_ab1(sys.argv[1], sys.argv[2])
