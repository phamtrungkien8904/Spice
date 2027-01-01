# BGR_Kien

## Mở mạch và chạy

```bash
cd "$HOME/Desktop/Github-Kien/Spice/BGR_Kien"
xschem --rcfile xschemrc schematics/BGR.sch &
./run.sh
open results/supply_sweep.svg results/temperature_sweep.svg
```

Lưu schematic trong Xschem trước khi chạy lại `./run.sh`. `netlists/TESTBENCH.spice` nạp `BGR.lib`. File `BGR.lib` chứa top-level, theo thứ tự chân VDD, VREF, VSS, và nạp từng subcell từ `netlists/cells/`. Hai đồ thị SVG nằm trong `results/`.

## Chỉnh mạch

- Mở trực tiếp subcell trong `schematics/cells/` hoặc dùng **Descend Schematic** trong Xschem.
- Đổi nguồn tại `schematics/TESTBENCH.sch`. Đổi dải sweep tại `simulation.inc`.
- Với mạch mới, dùng symbol trong `pdk/symbols/` và thêm dòng sau vào testbench.

```spice
.include ../pdk/ngspice/GPDK090_catalog_NN.lib
```

Khi chạy ngspice thủ công, đứng trong `netlists/` để đường dẫn include hoạt động.

```bash
(cd netlists && ngspice -b TESTBENCH.spice)
```

## Dùng `run.sh` cho dự án khác

Chép `run.sh` vào thư mục gốc của dự án. Chạy lệnh đầu để xuất và chạy testbench. Dùng lệnh thứ hai nếu muốn tách thêm netlist theo subcell.

```bash
./run.sh schematics/TESTBENCH.sch
./run.sh schematics/TESTBENCH.sch schematics/MyCircuit.sch
```
