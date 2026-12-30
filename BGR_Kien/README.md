# BGR_Kien

Mạch bandgap reference từ `BGR_HUST`, chuyển từ Virtuoso sang Xschem. Bạn có thể chỉnh schematic, xuất netlist và chạy ngspice trực tiếp trên Mac. Bản đối chiếu dùng GPDK090 corner NN.

## 1. Vào thư mục dự án

Mở Terminal trên Mac. Chạy các lệnh trong README từ thư mục `BGR_Kien`, trừ đoạn nào tự chuyển thư mục bằng `cd`.

```bash
cd "$HOME/Desktop/Github-Kien/Spice/BGR_Kien"
export PATH="/opt/local/bin:/opt/homebrew/bin:$PATH"
command -v xschem ngspice python3
python3 -c 'import numpy, matplotlib; print("Python dependencies OK")'
```

Nếu lệnh Python báo thiếu NumPy hoặc Matplotlib, tạo môi trường riêng bằng các lệnh dưới đây.

```bash
python3 -m venv "$HOME/.venvs/bgr-kien"
source "$HOME/.venvs/bgr-kien/bin/activate"
python3 -m pip install numpy matplotlib
```

Nếu đã tạo môi trường này, chạy lại lệnh `source` khi mở Terminal mới.

## 2. Mở và chỉnh schematic

```bash
xschem --rcfile xschemrc schematics/BGR.sch &
```

Chọn một instance rồi dùng **Descend Schematic** trong Xschem để xem mạch bên trong. Nếu muốn mở trực tiếp Folded Cascode hoặc testbench bằng lệnh tương ứng.

```bash
xschem --rcfile xschemrc schematics/cells/Folded_Cascode_PMOS.sch &
xschem --rcfile xschemrc schematics/TESTBENCH.sch &
```

Lưu schematic trong Xschem trước khi xuất hoặc chạy lại mô phỏng. `TESTBENCH.sch` chứa nguồn VDD 2 V cho phép đo nhiệt độ. Các dải sweep nằm trong `simulation/sweeps.inc`.

## 3. Xuất netlist, mô phỏng và xem kết quả

Chạy `./run.sh` để thực hiện trọn quy trình.

```bash
./run.sh
```

| File đầu ra | Dùng để làm gì |
|---|---|
| `netlists/BGR.lib` | Subcircuit dùng lại trong mạch khác. Thứ tự chân **VDD, VREF, VSS** |
| `netlists/TESTBENCH.spice` | Netlist testbench đã xuất từ Xschem |
| `results/plots/supply_sweep.svg` | Vref theo VDD từ 0 đến 2 V tại 27 °C, bước 10 mV |
| `results/plots/temperature_sweep.svg` | Vref theo nhiệt độ từ −50 đến 125 °C tại VDD = 2 V, bước 1 °C |
| `results/data/*_sweep.csv` | Giá trị ngspice, Spectre và sai lệch tại mỗi điểm |
| `results/comparison.txt` | Sai lệch lớn nhất, RMS, Vref tại 27 °C và hệ số nhiệt |
| `results/logs/ngspice.log` | Log của lần chạy ngspice gần nhất qua `run.sh` |

```bash
cat results/comparison.txt
open results/plots/supply_sweep.svg results/plots/temperature_sweep.svg
```

Với schematic gốc, sai lệch lớn nhất so với Spectre khoảng **24 µV** theo VDD và **29 µV** theo nhiệt độ. Nếu sửa điều kiện sweep, hãy đối chiếu với dữ liệu Spectre chạy ở cùng điều kiện. Script so sánh hiện dùng lưới và dữ liệu của testbench gốc.

### Chạy từng bước

**Chỉ xuất netlist testbench**

```bash
xschem -x -q -n -s --rcfile xschemrc \
  -o netlists -N TESTBENCH.spice schematics/TESTBENCH.sch
```

**Chạy netlist đã xuất và tạo lại CSV, SVG**

```bash
(cd netlists && ngspice -b TESTBENCH.spice)
python3 simulation/compare.py
```

Chạy ngspice từ `netlists/` để các đường dẫn tương đối tới model, cấu hình sweep và thư mục kết quả được phân giải đúng.

## 4. Dùng GPDK090 cho mạch mới

Mở Xschem với cấu hình của dự án.

```bash
xschem --rcfile xschemrc &
```

1. Tạo schematic mới và lưu trong `schematics/`. Ví dụ `schematics/Inverter.sch`.
2. Trong hộp thoại chèn symbol, chọn linh kiện từ `pdk/symbols/`. Inverter 2 V dùng `gpdk090_nmos2v.sym` và `gpdk090_pmos2v.sym`.
3. Đặt `code_shown.sym` và thêm hai dòng SPICE dưới đây vào thuộc tính `value`. Thêm nguồn, ground và dây nối trước khi xuất netlist.

```spice
.include ../pdk/ngspice/GPDK090_catalog_NN.lib
.op
```

Lưu `schematics/Inverter.sch` và chạy các lệnh sau từ thư mục dự án.

```bash
xschem -x -q -n -s --rcfile xschemrc \
  -o netlists -N Inverter.spice schematics/Inverter.sch
(cd netlists && ngspice -b Inverter.spice)
```

Chọn **một** file include GPDK090 cho mỗi testbench. `GPDK090_catalog_NN.lib` dùng cho danh mục linh kiện mở rộng. Testbench BGR dùng `GPDK090_NN.lib` với các model cần cho BGR. Có 64 symbol đặt được, 60 loại đã chạy thử `.op`. `primRes2`, `primRes3`, `primRes3_inh_n` và `primRes3_inh_p` hiện chỉ có symbol. Xem [PDK_inventory.csv](pdk/PDK_inventory.csv) để tra model và các xấp xỉ DC.

## 5. Tìm file cần sửa

| Thư mục | Nội dung |
|---|---|
| `schematics/` | BGR, testbench, subcell và symbol hỗ trợ |
| `pdk/` | Symbol GPDK090, model ngspice và Spectre, cellview PDK |
| `simulation/` | Lệnh sweep và script đối chiếu với Spectre |
| `netlists/` | File SPICE có thể xuất lại từ schematic |
| `results/` | Dữ liệu, đồ thị, bản xem schematic, kết quả Spectre tham chiếu và hai SVG từ lần chạy cũ trong `archive/` |
| `virtuoso/` | Cellview BGR_HUST và netlist Spectre nguồn |

Chỉnh mạch trong `schematics/`. Sau mỗi lần chỉnh, lưu rồi chạy `./run.sh` để netlist và kết quả khớp với schematic hiện tại.
