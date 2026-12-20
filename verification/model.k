import std;
import pixels_hist from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let good:     i64[4] = [10, 20, 200, 220];
    let bad:      i64[4] = [10, 260, 200, 220];
    let bins_arr: i64[5] = [0, 1, 4, 16, 20];
    for bi in 0..5 {
        for kind in 0..2 {
            let b = bins_arr[bi];
            let res = if kind == 0 {
                pixels_hist::count_tones(good[..], b)
            } else {
                pixels_hist::count_tones(bad[..], b)
            };
            let exp = (kind == 0) && (b >= 1 && b <= 16);
            let post = if exp {
                res.rc == 0 && res.total_pixels == 4 && res.min_tone == 10 && res.max_tone == 220
            } else {
                res.rc > 0 && res.total_pixels == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
