# Module map

Generated from the current .tg source tree for **tigr_h264**.

- Distribution/import identifiers: `h264, h264_bits, h264_bitwriter, h264_cavlc, h264_deblock, h264_decoder, h264_info, h264_inter, h264_mb, h264_output, h264_params, h264_recon, h264_state, h264_tables, h264_encoder, h264_encoder_workers`

## Capabilities

Install with `daomai install tigr_h264`. Imports: [`h264_bits` and 12 other entry points](#public-entry-points). No external Tigr packages. See the [consumer example](../README.md#quick-start).

| Task | Public API | Source owner |
| --- | --- | --- |
| Read RBSP bits, decode Exp-Golomb codes and split Annex B NAL units | `BitReader`, `br_u`, `br_ue`, `annexb_split` from `h264_bits` | `h264/bitstream/reader.tg` |
| Write escaped NAL units and inspect SPS, PPS and video metadata | `bw_emit_nal`, `parse_sps`, `parse_pps`, `h264_scan_stream` | `h264/bitstream/writer.tg`, `h264/bitstream/parameters.tg`, `h264/bitstream/inspection.tg` |
| Encode YUV420P pictures to Constrained Baseline, optionally in worker processes (compiler with `mem` video kernels; written from ITU-T H.264, no third-party encoder code) | `H264Encoder`, `h264enc_encode`, `H264Pool` from `h264_encoder`, `h264_encoder_workers` | `h264/encode/` |
| Decode NAL units and export planar I420 or RGB frames | `H264Decoder`, `h264_decode_nal`, `h264_frame_i420`, `h264_frame_rgb` | `h264/decode/state.tg`, `h264/decode/decoder.tg`, `h264/decode/output.tg` |

The bitstream fixture runs on Windows x64 and Linux x64. The frame decoder supports a subset of H.264 and reports unsupported bitstream features. It handles decode-order output without B-slice reordering. The writer emits syntax and NAL units.

## Source ownership

Paths are relative to the repository root.

- `h264/__init__.tg`
- `h264/bitstream/inspection.tg`
- `h264/bitstream/parameters.tg`
- `h264/bitstream/reader.tg`
- `h264/bitstream/writer.tg`
- `h264/decode/deblock.tg`
- `h264/decode/decoder.tg`
- `h264/decode/inter_prediction.tg`
- `h264/decode/macroblock.tg`
- `h264/decode/output.tg`
- `h264/decode/reconstruction.tg`
- `h264/decode/state.tg`
- `h264/encode/bits.tg`
- `h264/encode/encoder.tg`
- `h264/encode/headers.tg`
- `h264/encode/loopfilter.tg`
- `h264/encode/pixels.tg`
- `h264/encode/residual.tg`
- `h264/encode/session.tg`
- `h264/encode/slice.tg`
- `h264/encode/workers_windows.tg`
- `h264_encoder.tg`
- `h264_encoder_workers.tg`
- `h264/entropy/cavlc.tg`
- `h264/entropy/tables.tg`
- `h264_bits.tg`
- `h264_bitwriter.tg`
- `h264_cavlc.tg`
- `h264_deblock.tg`
- `h264_decoder.tg`
- `h264_info.tg`
- `h264_inter.tg`
- `h264_mb.tg`
- `h264_output.tg`
- `h264_params.tg`
- `h264_recon.tg`
- `h264_state.tg`
- `h264_tables.tg`

## Public API

- `h264/bitstream/inspection.tg` — `h264_print_info(info: StreamInfo)`
- `h264/bitstream/inspection.tg` — `h264_scan_stream(data: list[int], info: StreamInfo, verbose: int)`
- `h264/bitstream/inspection.tg` — `profile_name(profile_idc: int, constraint_flags: int)`
- `h264/bitstream/parameters.tg` — `parse_pps(r: BitReader, p: Pps)`
- `h264/bitstream/parameters.tg` — `parse_slice_header(d: H264Decoder, nal_type: int, ref_idc: int)`
- `h264/bitstream/parameters.tg` — `parse_sps(r: BitReader, s: Sps)`
- `h264/bitstream/parameters.tg` — `pps_load(tab: list[int], pps_id: int, p: Pps)`
- `h264/bitstream/parameters.tg` — `pps_store(tab: list[int], p: Pps)`
- `h264/bitstream/parameters.tg` — `profile_has_chroma_info(p: int)`
- `h264/bitstream/parameters.tg` — `skip_scaling_list(r: BitReader, size: int)`
- `h264/bitstream/parameters.tg` — `sps_height(s: Sps)`
- `h264/bitstream/parameters.tg` — `sps_load(tab: list[int], sps_id: int, s: Sps)`
- `h264/bitstream/parameters.tg` — `sps_store(tab: list[int], s: Sps)`
- `h264/bitstream/parameters.tg` — `sps_width(s: Sps)`
- `h264/bitstream/reader.tg` — `annexb_split(data: list[int], starts: list[int], ends: list[int])`
- `h264/bitstream/reader.tg` — `br_align(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_bit(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_bits_left(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_byte_aligned(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_load_bytes(r: BitReader, src: list[int], start: int, end: int)`
- `h264/bitstream/reader.tg` — `br_me(r: BitReader, intra: bool)`
- `h264/bitstream/reader.tg` — `br_more_data(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_peek16(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_se(r: BitReader)`
- `h264/bitstream/reader.tg` — `br_skip(r: BitReader, n: int)`
- `h264/bitstream/reader.tg` — `br_te(r: BitReader, max_value: int)`
- `h264/bitstream/reader.tg` — `br_u(r: BitReader, n: int)`
- `h264/bitstream/reader.tg` — `br_ue(r: BitReader)`
- `h264/bitstream/reader.tg` — `clz16(v: int)`
- `h264/bitstream/reader.tg` — `nal_forbidden_bit(b: int)`
- `h264/bitstream/reader.tg` — `nal_ref_idc(b: int)`
- `h264/bitstream/reader.tg` — `nal_unit_type(b: int)`
- `h264/bitstream/writer.tg` — `bw_align_zero(w: BitWriter)`
- `h264/bitstream/writer.tg` — `bw_bit_count(w: BitWriter)`
- `h264/bitstream/writer.tg` — `bw_bit(w: BitWriter, b: int)`
- `h264/bitstream/writer.tg` — `bw_emit_nal(w: BitWriter, out: list[int], nal_ref_idc: int, nal_type: int)`
- `h264/bitstream/writer.tg` — `bw_reset(w: BitWriter)`
- `h264/bitstream/writer.tg` — `bw_se(w: BitWriter, v: int)`
- `h264/bitstream/writer.tg` — `bw_te(w: BitWriter, max_value: int, v: int)`
- `h264/bitstream/writer.tg` — `bw_trailing(w: BitWriter)`
- `h264/bitstream/writer.tg` — `bw_u(w: BitWriter, n: int, v: int)`
- `h264/bitstream/writer.tg` — `bw_ue(w: BitWriter, v: int)`
- `h264/decode/deblock.tg` — `bs_inner(d: H264Decoder, g: int, p: int)`
- `h264/decode/deblock.tg` — `clip51(v: int)`
- `h264/decode/deblock.tg` — `db_chroma(plane: list[int], q0i: int, step: int, lstep: int, bs: int, alpha: int, beta: int, tc0: int)`
- `h264/decode/deblock.tg` — `db_luma(plane: list[int], q0i: int, step: int, lstep: int, bs: int, alpha: int, beta: int, tc0: int)`
- `h264/decode/deblock.tg` — `db_tc0(index_a: int, bs: int)`
- `h264/decode/deblock.tg` — `deblock_mb(d: H264Decoder, mb: int)`
- `h264/decode/deblock.tg` — `deblock_picture(d: H264Decoder)`
- `h264/decode/decoder.tg` — `abandon_picture(d: H264Decoder)`
- `h264/decode/decoder.tg` — `alloc_sequence(d: H264Decoder, nslots: int)`
- `h264/decode/decoder.tg` — `build_ref_list(d: H264Decoder)`
- `h264/decode/decoder.tg` — `compute_pic_nums(d: H264Decoder, cur_frame_num: int)`
- `h264/decode/decoder.tg` — `count_short(d: H264Decoder)`
- `h264/decode/decoder.tg` — `decode_slice(d: H264Decoder, nal_type: int, ref_idc: int)`
- `h264/decode/decoder.tg` — `find_short(d: H264Decoder, pic_num: int)`
- `h264/decode/decoder.tg` — `finish_picture(d: H264Decoder)`
- `h264/decode/decoder.tg` — `free_all_slots(d: H264Decoder)`
- `h264/decode/decoder.tg` — `free_oldest_short(d: H264Decoder)`
- `h264/decode/decoder.tg` — `h264_decode_nal(d: H264Decoder, data: list[int], start: int, end: int)`
- `h264/decode/decoder.tg` — `h264_init(d: H264Decoder)`
- `h264/decode/decoder.tg` — `h264_release_frames(d: H264Decoder) -> None`
- `h264/decode/decoder.tg` — `h264_reset(d: H264Decoder)`
- `h264/decode/decoder.tg` — `start_picture(d: H264Decoder, nal_type: int, ref_idc: int)`
- `h264/decode/inter_prediction.tg` — `mc_chroma_plane(pool: list[int], sbase: int, dbase: int, cw: int, ch: int, x0: int, y0: int, w: int, h: int, mx: int, my: int)`
- `h264/decode/inter_prediction.tg` — `mc_copy_within(pool: list[int], sb: int, db: int, stride: int, w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_copy(src: list[int], sb: int, ss: int, out: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_fetch_patch(pool: list[int], sbase: int, pw_pic: int, ph_pic: int, x0: int, y0: int, patch: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_filt_h(src: list[int], sb: int, ss: int, out: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_filt_hv(src: list[int], sb: int, ss: int, mid: list[int], out: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_filt_v(src: list[int], sb: int, ss: int, out: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_luma(d: H264Decoder, slot: int, x0: int, y0: int, w: int, h: int, mx: int, my: int)`
- `h264/decode/inter_prediction.tg` — `mc_partition(d: H264Decoder, bx: int, by: int, w4: int, h4: int, slot: int, mx: int, my: int)`
- `h264/decode/inter_prediction.tg` — `mc_put_avg(dst: list[int], db: int, ds: int, a: list[int], b: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `mc_put(dst: list[int], db: int, ds: int, a: list[int], w: int, h: int)`
- `h264/decode/inter_prediction.tg` — `median3(a: int, b: int, c: int)`
- `h264/decode/inter_prediction.tg` — `mv_predict_skip(d: H264Decoder)`
- `h264/decode/inter_prediction.tg` — `mv_predict(d: H264Decoder, bx: int, by: int, w4: int, ref: int, mode: int)`
- `h264/decode/inter_prediction.tg` — `mv_store(d: H264Decoder, bx: int, by: int, w4: int, h4: int, ref: int, slot: int, mx: int, my: int)`
- `h264/decode/macroblock.tg` — `add_chroma_residual(d: H264Decoder)`
- `h264/decode/macroblock.tg` — `add_luma_block(d: H264Decoder, sb: int)`
- `h264/decode/macroblock.tg` — `add_luma_residual(d: H264Decoder)`
- `h264/decode/macroblock.tg` — `chroma_nc(nz: list[int], cx: int, cy: int, c: int, stride: int, avail_a: int, avail_b: int)`
- `h264/decode/macroblock.tg` — `chroma_qp(qp: int, offset: int)`
- `h264/decode/macroblock.tg` — `decode_inter_mb(d: H264Decoder, mb: int, mbt: int)`
- `h264/decode/macroblock.tg` — `decode_intra_mb(d: H264Decoder, mb: int, mbt: int)`
- `h264/decode/macroblock.tg` — `decode_ipcm(d: H264Decoder, mb: int)`
- `h264/decode/macroblock.tg` — `decode_mb(d: H264Decoder, mb: int)`
- `h264/decode/macroblock.tg` — `decode_skip_mb(d: H264Decoder, mb: int)`
- `h264/decode/macroblock.tg` — `decode_slice_data(d: H264Decoder)`
- `h264/decode/macroblock.tg` — `inter_part(d: H264Decoder, bx: int, by: int, w4: int, h4: int, ref: int, mode: int)`
- `h264/decode/macroblock.tg` — `luma_nc(d: H264Decoder, bx: int, by: int, g: int)`
- `h264/decode/macroblock.tg` — `mb_begin(d: H264Decoder, mb: int)`
- `h264/decode/macroblock.tg` — `neighbour_i4_mode(d: H264Decoder, nb_mb: int, g_nb: int, inside: bool, avail: int)`
- `h264/decode/macroblock.tg` — `parse_residual(d: H264Decoder, cbp: int, i16: int)`
- `h264/decode/macroblock.tg` — `read_qp_delta(d: H264Decoder)`
- `h264/decode/macroblock.tg` — `read_ref_idx(d: H264Decoder)`
- `h264/decode/output.tg` — `h264_chroma_height(d: H264Decoder)`
- `h264/decode/output.tg` — `h264_chroma_width(d: H264Decoder)`
- `h264/decode/output.tg` — `h264_compare_i420(d: H264Decoder, ref: list[int], off: int)`
- `h264/decode/output.tg` — `h264_frame_i420(d: H264Decoder, out: list[int])`
- `h264/decode/output.tg` — `h264_frame_rgb(d: H264Decoder, rgb: list[int], matrix: int, full_range: int)`
- `h264/decode/output.tg` — `h264_frame_size_i420(d: H264Decoder)`
- `h264/decode/output.tg` — `h264_frame_u(d: H264Decoder, out: list[int])`
- `h264/decode/output.tg` — `h264_frame_v(d: H264Decoder, out: list[int])`
- `h264/decode/output.tg` — `h264_frame_y(d: H264Decoder, out: list[int])`
- `h264/decode/output.tg` — `pgm_row(plane: list[int], off: int, n: int)`
- `h264/decode/output.tg` — `print_pgm(plane: list[int], w: int, h: int)`
- `h264/decode/output.tg` — `print_ppm(rgb: list[int], w: int, h: int)`
- `h264/decode/output.tg` — `write_pgm(path: str, plane: list[int], w: int, h: int)`
- `h264/decode/output.tg` — `write_ppm(path: str, rgb: list[int], w: int, h: int)`
- `h264/decode/output.tg` — `yuv420_to_rgb(yp: list[int], up: list[int], vp: list[int], w: int, h: int, rgb: list[int], matrix: int, full_range: int)`
- `h264/decode/reconstruction.tg` — `chroma_dc_block(plane: list[int], po: int, stride: int, bx: int, by: int, has_left: int, has_top: int)`
- `h264/decode/reconstruction.tg` — `chroma_dc_transform(c: list[int], co: int, qpc: int)`
- `h264/decode/reconstruction.tg` — `clip255(v: int)`
- `h264/decode/reconstruction.tg` — `idct_dc_add(dc: int, plane: list[int], po: int, stride: int)`
- `h264/decode/reconstruction.tg` — `idct4x4_add(coef: list[int], co: int, plane: list[int], po: int, stride: int)`
- `h264/decode/reconstruction.tg` — `luma_dc_transform(c: list[int], qp: int)`
- `h264/decode/reconstruction.tg` — `pred_chroma8x8(plane: list[int], po: int, stride: int, mode: int, has_left: int, has_top: int, has_tl: int)`
- `h264/decode/reconstruction.tg` — `pred16x16(plane: list[int], po: int, stride: int, mode: int, has_left: int, has_top: int, has_tl: int)`
- `h264/decode/reconstruction.tg` — `pred4x4(plane: list[int], po: int, stride: int, mode: int, has_left: int, has_top: int, has_tl: int, has_tr: int, e: list[int])`
- `h264/decode/state.tg` — `fill_value(out: list[int], n: int, v: int)`
- `h264/decode/state.tg` — `fill_zeros(out: list[int], n: int)`
- `h264/decode/state.tg` — `set_error(d: H264Decoder, code: int, msg: str)`
- `h264/decode/state.tg` — `set_unsupported(d: H264Decoder, reason: int, msg: str)`
- `h264/decode/state.tg` — `unsup_name(reason: int)`
- `h264/entropy/cavlc.tg` — `bit_length(v: int)`
- `h264/entropy/cavlc.tg` — `cavlc_init(d: H264Decoder)`
- `h264/entropy/cavlc.tg` — `cavlc_residual(d: H264Decoder, nc: int, max_coeff: int)`
- `h264/entropy/cavlc.tg` — `vlc_build(vlc: list[int], lens: list[int], codes: list[int], off: int, n: int)`
- `h264/entropy/cavlc.tg` — `vlc_get(r: BitReader, vlc: list[int], base: int)`

## Public entry points

Each public entry file `<name>.tg` is at the repository root and at the root of the ZIP. The main entry `h264` is [`h264/__init__.tg`](__init__.tg) and re-exports the parser, writer and decoder API from the `h264_*` entries.

| Import | Implementation |
| --- | --- |
| `h264` | `h264/__init__.tg` |
| `h264_bits` | `h264/bitstream/reader.tg` |
| `h264_bitwriter` | `h264/bitstream/writer.tg` |
| `h264_cavlc` | `h264/entropy/cavlc.tg` |
| `h264_deblock` | `h264/decode/deblock.tg` |
| `h264_decoder` | `h264/decode/decoder.tg` |
| `h264_encoder` | `h264/encode/encoder.tg` |
| `h264_encoder_workers` | `h264/encode/workers_windows.tg` |
| `h264_info` | `h264/bitstream/inspection.tg` |
| `h264_inter` | `h264/decode/inter_prediction.tg` |
| `h264_mb` | `h264/decode/macroblock.tg` |
| `h264_output` | `h264/decode/output.tg` |
| `h264_params` | `h264/bitstream/parameters.tg` |
| `h264_recon` | `h264/decode/reconstruction.tg` |
| `h264_state` | `h264/decode/state.tg` |
| `h264_tables` | `h264/entropy/tables.tg` |

## Dependencies

- `h264/bitstream/inspection.tg` → `h264_bits`
- `h264/bitstream/inspection.tg` → `h264_params`
- `h264/bitstream/inspection.tg` → `h264_state`
- `h264/bitstream/parameters.tg` → `h264_bits`
- `h264/bitstream/parameters.tg` → `h264_state`
- `h264/bitstream/reader.tg` → `h264_tables`
- `h264/decode/deblock.tg` → `h264_state`
- `h264/decode/deblock.tg` → `h264_tables`
- `h264/decode/decoder.tg` → `h264_bits`
- `h264/decode/decoder.tg` → `h264_cavlc`
- `h264/decode/decoder.tg` → `h264_deblock`
- `h264/decode/decoder.tg` → `h264_mb`
- `h264/decode/decoder.tg` → `h264_params`
- `h264/decode/decoder.tg` → `h264_state`
- `h264/decode/decoder.tg` → `h264_tables`
- `h264/decode/inter_prediction.tg` → `h264_state`
- `h264/decode/macroblock.tg` → `h264_bits`
- `h264/decode/macroblock.tg` → `h264_cavlc`
- `h264/decode/macroblock.tg` → `h264_inter`
- `h264/decode/macroblock.tg` → `h264_recon`
- `h264/decode/macroblock.tg` → `h264_state`
- `h264/decode/macroblock.tg` → `h264_tables`
- `h264/decode/output.tg` → `fs`
- `h264/decode/output.tg` → `h264_state`
- `h264/decode/reconstruction.tg` → `h264_tables`
- `h264/decode/state.tg` → `h264_bits`
- `h264/entropy/cavlc.tg` → `h264_bits`
- `h264/entropy/cavlc.tg` → `h264_state`
- `h264/entropy/cavlc.tg` → `h264_tables`
- `h264_bits.tg` → `h264.bitstream.reader`
- `h264_bits.tg` → `h264_tables`
- `h264_bitwriter.tg` → `h264.bitstream.writer`
- `h264_cavlc.tg` → `h264.entropy.cavlc`
- `h264_cavlc.tg` → `h264_bits`
- `h264_cavlc.tg` → `h264_state`
- `h264_cavlc.tg` → `h264_tables`
- `h264_deblock.tg` → `h264.decode.deblock`
- `h264_deblock.tg` → `h264_state`
- `h264_deblock.tg` → `h264_tables`
- `h264_decoder.tg` → `h264.decode.decoder`
- `h264_decoder.tg` → `h264_bits`
- `h264_decoder.tg` → `h264_cavlc`
- `h264_decoder.tg` → `h264_deblock`
- `h264_decoder.tg` → `h264_mb`
- `h264_decoder.tg` → `h264_params`
- `h264_decoder.tg` → `h264_state`
- `h264_decoder.tg` → `h264_tables`
- `h264_info.tg` → `h264.bitstream.inspection`
- `h264_info.tg` → `h264_bits`
- `h264_info.tg` → `h264_params`
- `h264_info.tg` → `h264_state`
- `h264_inter.tg` → `h264.decode.inter_prediction`
- `h264_inter.tg` → `h264_state`
- `h264_mb.tg` → `h264.decode.macroblock`
- `h264_mb.tg` → `h264_bits`
- `h264_mb.tg` → `h264_cavlc`
- `h264_mb.tg` → `h264_inter`
- `h264_mb.tg` → `h264_recon`
- `h264_mb.tg` → `h264_state`
- `h264_mb.tg` → `h264_tables`
- `h264_output.tg` → `fs`
- `h264_output.tg` → `h264.decode.output`
- `h264_output.tg` → `h264_state`
- `h264_params.tg` → `h264.bitstream.parameters`
- `h264_params.tg` → `h264_bits`
- `h264_params.tg` → `h264_state`
- `h264_recon.tg` → `h264.decode.reconstruction`
- `h264_recon.tg` → `h264_tables`
- `h264_state.tg` → `h264.decode.state`
- `h264_state.tg` → `h264_bits`
- `h264_tables.tg` → `h264.entropy.tables`
- `h264/__init__.tg` → `h264_bits`, `h264_bitwriter`, `h264_decoder`, `h264_info`, `h264_output`, `h264_params`, `h264_state`
