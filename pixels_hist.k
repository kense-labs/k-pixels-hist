namespace pixels_hist;

import std;
import .internal.pixels_hist_core;

struct HistSummary {
    ok:           bool = false,
    rc:           i64  = 0,
    total_pixels: i64  = 0,
    min_tone:     i64  = 0,
    max_tone:     i64  = 0,
    peak_bucket:  i64  = 0,
    peak_count:   i64  = 0,
}

inline fn hist_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_pixel_buffer"; }
    if rc == 2 { return "invalid_bin_count"; }
    if rc == 3 { return "pixel_tone_out_of_range"; }
    return "unknown_error";
}

inline fn count_tones(pixels: const i64[:], bins: i64) -> HistSummary {
    if pixels.len == 0 {
        return HistSummary { ok: false, rc: 1, .. };
    }
    if bins <= 0 || bins > 16 {
        return HistSummary { ok: false, rc: 2, .. };
    }
    var counts: i64[16] = [0; 16];
    var mn:     i64     = 255;
    var mx:     i64     = 0;
    for i in 0..pixels.len {
        let v = pixels[i];
        if v < 0 || v > 255 {
            return HistSummary { ok: false, rc: 3, .. };
        }
        if v < mn { mn = v; }
        if v > mx { mx = v; }
        let b = pixels_hist_core::bucket_for(v, bins);
        counts[b & 15] += 1;
    }
    var peak_b: i64 = 0;
    var peak_c: i64 = 0;
    var sum:    i64 = 0;
    for b in 0..bins {
        sum += counts[b];
        if counts[b] > peak_c {
            peak_c = counts[b];
            peak_b = b;
        }
    }
    return HistSummary {
        ok:           true,
        rc:           0,
        total_pixels: sum,
        min_tone:     mn,
        max_tone:     mx,
        peak_bucket:  peak_b,
        peak_count:   peak_c,
    };
}
