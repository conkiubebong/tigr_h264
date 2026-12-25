# tigr_h264

Parse H.264 bitstreams and decode video frames, written in Tigr with no external Tigr packages. The decoder handles a [subset of H.264](h264/docs/supported-streams.md) (CAVLC, progressive, I and P slices) and reports what it cannot decode. The bitstream test runs on Windows x64 and Linux x64. A live [encoder](h264/docs/encoding.md) (Constrained Baseline, Windows x64) needs a compiler with the `mem` video kernels, which DaoMai 0.2.46 as released does not have.

## Install

```sh
daomai install tigr_h264
```

## Quick start

Save as `app.tg`, put an Annex B stream named `input.h264` next to it and run `daomai run app.tg`.

```tigr
import fs
from h264_bits import annexb_split
from h264_state import H264Decoder, H264_PICTURE
from h264_decoder import h264_init, h264_decode_nal

def main() -> None:
    data: list[int] = fs.read_bytes("input.h264")
    starts: list[int] = []
    ends: list[int] = []
    count = annexb_split(data, starts, ends)

    decoder = H264Decoder()
    h264_init(decoder)
    i = 0
    while i < count:
        rc = h264_decode_nal(decoder, data, starts[i], ends[i])
        if rc < 0:
            print("error: " + decoder.err_msg)
        elif rc == H264_PICTURE:
            print(str(decoder.out_width) + "x" + str(decoder.out_height))
        i = i + 1

main()
```

## Imports

| Import | Gives | Page |
| --- | --- | --- |
| `h264` | parser, writer and decoder API in one import (releases after v0.2.2) | [Documentation index](h264/docs/README.md) |
| `h264_bits` | RBSP bit reader, Exp-Golomb codes, Annex B splitting | [Bitstream reading and writing](h264/docs/bitstream.md) |
| `h264_bitwriter` | bit writer and NAL unit output | [Bitstream reading and writing](h264/docs/bitstream.md) |
| `h264_info`, `h264_params` | stream inspection, SPS, PPS and slice headers | [Stream inspection](h264/docs/inspection.md) |
| `h264_decoder`, `h264_state` | decoder and its state | [Decoding](h264/docs/decoding.md) |
| `h264_output` | decoded planes, RGB conversion, PGM and PPM | [Decoding](h264/docs/decoding.md#reading-a-picture) |
| `h264_encoder` | live encoder: YUV420P in, Annex B out (needs the video kernels) | [Live encoding](h264/docs/encoding.md) |
| `h264_encoder_workers` | the same with slices in worker processes | [Live encoding](h264/docs/encoding.md#several-processes) |
| `h264_cavlc`, `h264_deblock`, `h264_inter`, `h264_mb`, `h264_recon`, `h264_tables` | lower-level codec routines and tables | [Codec building blocks](h264/docs/building-blocks.md) |

Full index: [h264/docs/README.md](h264/docs/README.md). Licence: [MIT](h264/LICENSE-MIT) or [Apache-2.0](h264/LICENSE-APACHE).
