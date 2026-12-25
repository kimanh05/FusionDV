set -eu
d=/tmp/fusiondv-r2-dqbiil/release
b="$d/riscv-tools/cva6-pulp-v1.0.0"
mkdir -p "$d/pmp-snapshot"
files=(core/pmp/src/pmp.sv core/pmp/src/pmp_entry.sv vendor/pulp-platform/common_cells/src/lzc.sv vendor/pulp-platform/common_cells/src/cf_math_pkg.sv)
tar -xzf "$d/source/cva6-pulp-v1.0.0-source.tar.gz" -C "$d/pmp-snapshot" "${files[@]/#/cva6-pulp-v1.0.0/}"
for f in "${files[@]}"; do
  install -D "$d/pmp-snapshot/cva6-pulp-v1.0.0/$f" "$b/$f"
done
cd "$b"
sha256sum "${files[@]}" src/cov/pmp_cov.sv
