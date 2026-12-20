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
    assert(pixels_hist::hist_diagnostic(0) == "ok");
    assert(pixels_hist::hist_diagnostic(1) == "empty_pixel_buffer");
    assert(pixels_hist::hist_diagnostic(2) == "invalid_bin_count");
    assert(pixels_hist::hist_diagnostic(3) == "pixel_tone_out_of_range");
    assert(pixels_hist::hist_diagnostic(99) == "unknown_error");
    let cov_emp: i64[0] = [];
    let cov_e1 = pixels_hist::count_tones(cov_emp[..], 4);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    let cov_bad: i64[2] = [10, 300];
    let cov_e3 = pixels_hist::count_tones(cov_bad[..], 4);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
