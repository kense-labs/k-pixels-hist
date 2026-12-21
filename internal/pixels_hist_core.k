namespace pixels_hist_core;

import std;

inline fn bucket_for(v: i64, bins: i64) -> i64 {
    let b = (v * bins) >> 8;
    if b >= bins { return bins - 1; }
    return b;
}
