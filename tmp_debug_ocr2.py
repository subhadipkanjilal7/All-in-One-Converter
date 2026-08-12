import os
import tempfile
from examples.generate_table_image import generate_table_image
from src.converters.ocr import _detect_table_grids_cv

with tempfile.TemporaryDirectory() as td:
    img_path = os.path.join(td, 'tbl.png')
    generate_table_image(img_path, rows=4, cols=3)
    tables = _detect_table_grids_cv(img_path)
    print('img_path=', img_path)
    print('table_count=', len(tables))
    for i, table in enumerate(tables, 1):
        print('table', i)
        print('bbox', table['bbox'])
        print('x_coords', table['x_coords'])
        print('y_coords', table['y_coords'])
