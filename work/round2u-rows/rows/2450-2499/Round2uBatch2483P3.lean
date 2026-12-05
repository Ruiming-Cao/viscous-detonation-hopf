import Round2uBatch2483Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2483G144 : Budget r2483Packed 2483 r2483Den 2304 16 1 := by decide +kernel
private theorem r2483G145 : Budget r2483Packed 2483 r2483Den 2320 16 1 := by decide +kernel
private theorem r2483G146 : Budget r2483Packed 2483 r2483Den 2336 16 1 := by decide +kernel
private theorem r2483G147 : Budget r2483Packed 2483 r2483Den 2352 16 1 := by decide +kernel
private theorem r2483G148 : Budget r2483Packed 2483 r2483Den 2368 16 1 := by decide +kernel
private theorem r2483G149 : Budget r2483Packed 2483 r2483Den 2384 16 96 := by decide +kernel
private theorem r2483G150 : Budget r2483Packed 2483 r2483Den 2400 16 46 := by decide +kernel
private theorem r2483G151 : Budget r2483Packed 2483 r2483Den 2416 16 45 := by decide +kernel
private theorem r2483G152 : Budget r2483Packed 2483 r2483Den 2432 16 47 := by decide +kernel
private theorem r2483G153 : Budget r2483Packed 2483 r2483Den 2448 16 53 := by decide +kernel
private theorem r2483G154 : Budget r2483Packed 2483 r2483Den 2464 16 58 := by decide +kernel
private theorem r2483G155 : Budget r2483Packed 2483 r2483Den 2480 16 45 := by decide +kernel
private theorem r2483G156 : Budget r2483Packed 2483 r2483Den 2496 16 29 := by decide +kernel
private theorem r2483G157 : Budget r2483Packed 2483 r2483Den 2512 16 21 := by decide +kernel
private theorem r2483G158 : Budget r2483Packed 2483 r2483Den 2528 16 13 := by decide +kernel
private theorem r2483G159 : Budget r2483Packed 2483 r2483Den 2544 16 46 := by decide +kernel
private theorem r2483G160 : Budget r2483Packed 2483 r2483Den 2560 16 53 := by decide +kernel
private theorem r2483G161 : Budget r2483Packed 2483 r2483Den 2576 16 88 := by decide +kernel
private theorem r2483G162 : Budget r2483Packed 2483 r2483Den 2592 16 77 := by decide +kernel
private theorem r2483G163 : Budget r2483Packed 2483 r2483Den 2608 16 131 := by decide +kernel
private theorem r2483G164 : Budget r2483Packed 2483 r2483Den 2624 16 205 := by decide +kernel
private theorem r2483G165 : Budget r2483Packed 2483 r2483Den 2640 16 208 := by decide +kernel
private theorem r2483G166 : Budget r2483Packed 2483 r2483Den 2656 16 209 := by decide +kernel
private theorem r2483G167 : Budget r2483Packed 2483 r2483Den 2672 16 180 := by decide +kernel
private theorem r2483G168 : Budget r2483Packed 2483 r2483Den 2688 16 6 := by decide +kernel
private theorem r2483G169 : Budget r2483Packed 2483 r2483Den 2704 4 0 := by decide +kernel
private theorem r2483S2304N32 : Budget r2483Packed 2483 r2483Den 2304 32 2 := @join r2483Packed 2483 r2483Den 2304 16 16 1 1 r2483G144 r2483G145
private theorem r2483S2336N32 : Budget r2483Packed 2483 r2483Den 2336 32 2 := @join r2483Packed 2483 r2483Den 2336 16 16 1 1 r2483G146 r2483G147
private theorem r2483S2368N32 : Budget r2483Packed 2483 r2483Den 2368 32 97 := @join r2483Packed 2483 r2483Den 2368 16 16 1 96 r2483G148 r2483G149
private theorem r2483S2400N32 : Budget r2483Packed 2483 r2483Den 2400 32 91 := @join r2483Packed 2483 r2483Den 2400 16 16 46 45 r2483G150 r2483G151
private theorem r2483S2432N32 : Budget r2483Packed 2483 r2483Den 2432 32 100 := @join r2483Packed 2483 r2483Den 2432 16 16 47 53 r2483G152 r2483G153
private theorem r2483S2464N32 : Budget r2483Packed 2483 r2483Den 2464 32 103 := @join r2483Packed 2483 r2483Den 2464 16 16 58 45 r2483G154 r2483G155
private theorem r2483S2496N32 : Budget r2483Packed 2483 r2483Den 2496 32 50 := @join r2483Packed 2483 r2483Den 2496 16 16 29 21 r2483G156 r2483G157
private theorem r2483S2528N32 : Budget r2483Packed 2483 r2483Den 2528 32 59 := @join r2483Packed 2483 r2483Den 2528 16 16 13 46 r2483G158 r2483G159
private theorem r2483S2560N32 : Budget r2483Packed 2483 r2483Den 2560 32 141 := @join r2483Packed 2483 r2483Den 2560 16 16 53 88 r2483G160 r2483G161
private theorem r2483S2592N32 : Budget r2483Packed 2483 r2483Den 2592 32 208 := @join r2483Packed 2483 r2483Den 2592 16 16 77 131 r2483G162 r2483G163
private theorem r2483S2624N32 : Budget r2483Packed 2483 r2483Den 2624 32 413 := @join r2483Packed 2483 r2483Den 2624 16 16 205 208 r2483G164 r2483G165
private theorem r2483S2656N32 : Budget r2483Packed 2483 r2483Den 2656 32 389 := @join r2483Packed 2483 r2483Den 2656 16 16 209 180 r2483G166 r2483G167
private theorem r2483S2688N20 : Budget r2483Packed 2483 r2483Den 2688 20 6 := @join r2483Packed 2483 r2483Den 2688 16 4 6 0 r2483G168 r2483G169
private theorem r2483S2304N64 : Budget r2483Packed 2483 r2483Den 2304 64 4 := @join r2483Packed 2483 r2483Den 2304 32 32 2 2 r2483S2304N32 r2483S2336N32
private theorem r2483S2368N64 : Budget r2483Packed 2483 r2483Den 2368 64 188 := @join r2483Packed 2483 r2483Den 2368 32 32 97 91 r2483S2368N32 r2483S2400N32
private theorem r2483S2432N64 : Budget r2483Packed 2483 r2483Den 2432 64 203 := @join r2483Packed 2483 r2483Den 2432 32 32 100 103 r2483S2432N32 r2483S2464N32
private theorem r2483S2496N64 : Budget r2483Packed 2483 r2483Den 2496 64 109 := @join r2483Packed 2483 r2483Den 2496 32 32 50 59 r2483S2496N32 r2483S2528N32
private theorem r2483S2560N64 : Budget r2483Packed 2483 r2483Den 2560 64 349 := @join r2483Packed 2483 r2483Den 2560 32 32 141 208 r2483S2560N32 r2483S2592N32
private theorem r2483S2624N64 : Budget r2483Packed 2483 r2483Den 2624 64 802 := @join r2483Packed 2483 r2483Den 2624 32 32 413 389 r2483S2624N32 r2483S2656N32
private theorem r2483S2304N128 : Budget r2483Packed 2483 r2483Den 2304 128 192 := @join r2483Packed 2483 r2483Den 2304 64 64 4 188 r2483S2304N64 r2483S2368N64
private theorem r2483S2432N128 : Budget r2483Packed 2483 r2483Den 2432 128 312 := @join r2483Packed 2483 r2483Den 2432 64 64 203 109 r2483S2432N64 r2483S2496N64
private theorem r2483S2560N128 : Budget r2483Packed 2483 r2483Den 2560 128 1151 := @join r2483Packed 2483 r2483Den 2560 64 64 349 802 r2483S2560N64 r2483S2624N64
private theorem r2483S2304N256 : Budget r2483Packed 2483 r2483Den 2304 256 504 := @join r2483Packed 2483 r2483Den 2304 128 128 192 312 r2483S2304N128 r2483S2432N128
private theorem r2483S2560N148 : Budget r2483Packed 2483 r2483Den 2560 148 1157 := @join r2483Packed 2483 r2483Den 2560 128 20 1151 6 r2483S2560N128 r2483S2688N20
private theorem r2483S2304N404 : Budget r2483Packed 2483 r2483Den 2304 404 1661 := @join r2483Packed 2483 r2483Den 2304 256 148 504 1157 r2483S2304N256 r2483S2560N148
theorem r2483Part3 : Budget r2483Packed 2483 r2483Den 2304 404 1661 := r2483S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
