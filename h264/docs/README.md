# tigr_h264 documentation

| Page | Read it to |
| --- | --- |
| [Decoding](decoding.md) | decode NAL units and export I420 or RGB frames |
| [Live encoding](encoding.md) | encode YUV420P to H.264, in one or several processes |
| [Supported streams and errors](supported-streams.md) | check what the decoder accepts and find out why it refused a stream |
| [Stream inspection](inspection.md) | report profile, size and slice types without decoding; parse SPS and PPS |
| [Bitstream reading and writing](bitstream.md) | read RBSP bits, split Annex B, write NAL units |
| [Codec building blocks](building-blocks.md) | use CAVLC, prediction, transforms, deblocking and tables directly |
| [Developers: source layout, tests and tools](developers/build.md) | work on the module from a checkout |
| [Developers: source signature index](developers/signatures.md) | look up parameter and return types |

The [module map](../MODULE_MAP.md) lists source ownership and import edges.

## Install

Run from the consumer project's directory:

```sh
daomai install tigr_h264
```

You can also pass the exact ZIP URL from the [latest release](https://github.com/conkiubebong/tigr_h264/releases/latest) to `daomai install`. The distribution is named `tigr_h264`; the imports are named `h264_*`. An installed module needs no `--path`.

## Main import

In releases after v0.2.2, `from h264 import ...` gives the names of `h264_bits`, `h264_bitwriter`, `h264_decoder` and `h264_output` listed in these pages, plus:

- from `h264_info`: `StreamInfo`, `h264_scan_stream`, `h264_print_info`, `profile_name`
- from `h264_params`: `parse_sps`, `parse_pps`, `parse_slice_header`, `sps_width`, `sps_height`
- from `h264_state`: `H264Decoder`, `Sps`, `Pps`, `SliceHdr`, `unsup_name`, `H264_OK`, `H264_PICTURE`, `H264_ERR_*`, `UNSUP_*`

The remaining names (parameter table helpers, error setters, size limits, decoder internals and the [building blocks](building-blocks.md)) stay in their own imports. The examples here use the specific imports, which work with v0.2.2 and later.
