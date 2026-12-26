# Live encoding

`h264_encoder` takes one YUV420P picture at a time from memory addresses and
returns its access unit (Annex B) immediately. Windows x64 native builds.

## Compiler requirement

The encoder uses the `mem` video kernels (`sad_u8_rect`, `sixtap_h_u8_rect`,
`sixtap_v_u8_rect`, `avg_u8_span`, `dct4x4_u8`, `quant_i16_span`,
`idct4x4_add_u8`). A compiler without them stops with
`module mem has no function ...`. Use DaoMai 0.2.50 or later. That release has
the kernels on x86-64 only, so the encoder does not build for ARM targets. There
is no fallback. The parser and decoder of this module do not need them.

## One process

```python
import mem
from h264_encoder import H264EncConfig, H264Encoder, h264enc_open, h264enc_encode, h264enc_max_bytes, h264enc_force_keyframe, h264enc_close

cfg = H264EncConfig()
cfg.width = 1280
cfg.height = 720
cfg.bitrate = 4000000
enc = H264Encoder()
if h264enc_open(enc, cfg):
    y = mem.alloc(1280 * 720 * 3 // 2)        # your picture
    u = y + 1280 * 720
    v = u + 640 * 360
    cap = h264enc_max_bytes(enc)
    out = mem.alloc(cap)
    n = h264enc_encode(enc, y, 1280, u, 640, v, 640, out, cap)   # bytes at out, -1 on overflow
    h264enc_force_keyframe(enc)               # the next picture is an IDR picture
    h264enc_close(enc)
    mem.free(out)
    mem.free(y)
```

## Several processes

```python
from h264_encoder_workers import H264Pool, h264pool_open, h264pool_encode, h264pool_close, h264pool_worker_main

def main():
    if h264pool_worker_main():       # must be the first thing the program does
        return
    pool = H264Pool()
    cfg = H264EncConfig()
    cfg.slices = 36
    if h264pool_open(pool, cfg, 18):
        ...                          # h264pool_encode(pool, y, ys, u, us, v, vs, out, cap)
        h264pool_close(pool)

main()
```

The pool starts further copies of the running executable. All state is in one
named file mapping; processes take slices from an atomic counter, so the
stream is the same whoever encodes a slice. More processes need more slices,
and every slice boundary costs some quality (no prediction or deblocking
across it).

## Configuration

| Field | Default | Meaning |
| --- | --- | --- |
| `width`, `height` | 1280, 720 | even, 16..4096 |
| `fps_num`, `fps_den` | 30, 1 | frame rate |
| `bitrate` | 4000000 | target in bit/s; change with `h264enc_set_bitrate` |
| `gop` | 60 | IDR interval; 0: only on request |
| `slices` | 1 | horizontal bands |
| `fixed_qp` | -1 | 0..51 turns rate control off |
| `qp_min`, `qp_max` | 16, 48 | rate control range |
| `search` | 32 | most motion search steps per macroblock |

## Stream

Constrained Baseline, CAVLC, I and P pictures, one reference frame, in-loop
deblocking inside each slice (`disable_deblocking_filter_idc` 2), SPS and PPS
before every IDR picture. Macroblocks are P_Skip, P_L0_16x16 with
quarter-sample vectors, or Intra16x16.

Not implemented: Intra4x4, partitions below 16x16, more than one reference,
per-macroblock QP, HRD buffer control (rate control is per picture and
averages over about a second). The 3200-bit macroblock limit of annex A is not
enforced: noise at a very low fixed QP exceeds it (ffmpeg decodes it).

## Tools and tests

- `tools/h264_encode.tg`: encode a raw file, report fps, bitrate and PSNR.
- `tests/test_encoder.tg`: streams decoded by this module's decoder.
- `tests/verify_encoder_ffmpeg.ps1 -Ffmpeg PATH -Daomai PATH`: decoded frames of
  ffmpeg against the encoder's reconstruction.
- `tests/bench_encoder.ps1 -Ffmpeg PATH -Daomai PATH`: fps and PSNR at 720p and
  1080p.
