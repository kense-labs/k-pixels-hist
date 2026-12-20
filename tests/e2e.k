import std;
import pixels_hist from "..";

fn main() {
    let px: i64[6] = [10, 20, 200, 210, 220, 250];
    let r = pixels_hist::count_tones(px[..], 4);
    assert(r.ok && r.rc == 0 && r.total_pixels == 6 && r.min_tone == 10 && r.max_tone == 250 && r.peak_bucket == 3 && r.peak_count == 4);

    let e = pixels_hist::count_tones(px[..], 20);
    assert(!e.ok && e.rc == 2);
    assert(pixels_hist::hist_diagnostic(e.rc) == "invalid_bin_count");

    let single: i64[1] = [128];
    let r2 = pixels_hist::count_tones(single[..], 2);
    assert(r2.ok && r2.peak_bucket == 1 && r2.total_pixels == 1);
    print("E2E OK");
}
