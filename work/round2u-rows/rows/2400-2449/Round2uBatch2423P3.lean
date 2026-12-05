import Round2uBatch2423Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2423G144 : Budget r2423Packed 2423 r2423Den 2304 16 1 := by decide +kernel
private theorem r2423G145 : Budget r2423Packed 2423 r2423Den 2320 16 1 := by decide +kernel
private theorem r2423G146 : Budget r2423Packed 2423 r2423Den 2336 16 1 := by decide +kernel
private theorem r2423G147 : Budget r2423Packed 2423 r2423Den 2352 16 1 := by decide +kernel
private theorem r2423G148 : Budget r2423Packed 2423 r2423Den 2368 16 2 := by decide +kernel
private theorem r2423G149 : Budget r2423Packed 2423 r2423Den 2384 16 28 := by decide +kernel
private theorem r2423G150 : Budget r2423Packed 2423 r2423Den 2400 16 19 := by decide +kernel
private theorem r2423G151 : Budget r2423Packed 2423 r2423Den 2416 16 30 := by decide +kernel
private theorem r2423G152 : Budget r2423Packed 2423 r2423Den 2432 16 28 := by decide +kernel
private theorem r2423G153 : Budget r2423Packed 2423 r2423Den 2448 16 12 := by decide +kernel
private theorem r2423G154 : Budget r2423Packed 2423 r2423Den 2464 16 15 := by decide +kernel
private theorem r2423G155 : Budget r2423Packed 2423 r2423Den 2480 16 9 := by decide +kernel
private theorem r2423G156 : Budget r2423Packed 2423 r2423Den 2496 16 11 := by decide +kernel
private theorem r2423G157 : Budget r2423Packed 2423 r2423Den 2512 16 14 := by decide +kernel
private theorem r2423G158 : Budget r2423Packed 2423 r2423Den 2528 16 11 := by decide +kernel
private theorem r2423G159 : Budget r2423Packed 2423 r2423Den 2544 16 25 := by decide +kernel
private theorem r2423G160 : Budget r2423Packed 2423 r2423Den 2560 16 48 := by decide +kernel
private theorem r2423G161 : Budget r2423Packed 2423 r2423Den 2576 16 47 := by decide +kernel
private theorem r2423G162 : Budget r2423Packed 2423 r2423Den 2592 16 46 := by decide +kernel
private theorem r2423G163 : Budget r2423Packed 2423 r2423Den 2608 16 85 := by decide +kernel
private theorem r2423G164 : Budget r2423Packed 2423 r2423Den 2624 16 81 := by decide +kernel
private theorem r2423G165 : Budget r2423Packed 2423 r2423Den 2640 16 95 := by decide +kernel
private theorem r2423G166 : Budget r2423Packed 2423 r2423Den 2656 16 130 := by decide +kernel
private theorem r2423G167 : Budget r2423Packed 2423 r2423Den 2672 16 93 := by decide +kernel
private theorem r2423G168 : Budget r2423Packed 2423 r2423Den 2688 16 5 := by decide +kernel
private theorem r2423G169 : Budget r2423Packed 2423 r2423Den 2704 4 0 := by decide +kernel
private theorem r2423S2304N32 : Budget r2423Packed 2423 r2423Den 2304 32 2 := @join r2423Packed 2423 r2423Den 2304 16 16 1 1 r2423G144 r2423G145
private theorem r2423S2336N32 : Budget r2423Packed 2423 r2423Den 2336 32 2 := @join r2423Packed 2423 r2423Den 2336 16 16 1 1 r2423G146 r2423G147
private theorem r2423S2368N32 : Budget r2423Packed 2423 r2423Den 2368 32 30 := @join r2423Packed 2423 r2423Den 2368 16 16 2 28 r2423G148 r2423G149
private theorem r2423S2400N32 : Budget r2423Packed 2423 r2423Den 2400 32 49 := @join r2423Packed 2423 r2423Den 2400 16 16 19 30 r2423G150 r2423G151
private theorem r2423S2432N32 : Budget r2423Packed 2423 r2423Den 2432 32 40 := @join r2423Packed 2423 r2423Den 2432 16 16 28 12 r2423G152 r2423G153
private theorem r2423S2464N32 : Budget r2423Packed 2423 r2423Den 2464 32 24 := @join r2423Packed 2423 r2423Den 2464 16 16 15 9 r2423G154 r2423G155
private theorem r2423S2496N32 : Budget r2423Packed 2423 r2423Den 2496 32 25 := @join r2423Packed 2423 r2423Den 2496 16 16 11 14 r2423G156 r2423G157
private theorem r2423S2528N32 : Budget r2423Packed 2423 r2423Den 2528 32 36 := @join r2423Packed 2423 r2423Den 2528 16 16 11 25 r2423G158 r2423G159
private theorem r2423S2560N32 : Budget r2423Packed 2423 r2423Den 2560 32 95 := @join r2423Packed 2423 r2423Den 2560 16 16 48 47 r2423G160 r2423G161
private theorem r2423S2592N32 : Budget r2423Packed 2423 r2423Den 2592 32 131 := @join r2423Packed 2423 r2423Den 2592 16 16 46 85 r2423G162 r2423G163
private theorem r2423S2624N32 : Budget r2423Packed 2423 r2423Den 2624 32 176 := @join r2423Packed 2423 r2423Den 2624 16 16 81 95 r2423G164 r2423G165
private theorem r2423S2656N32 : Budget r2423Packed 2423 r2423Den 2656 32 223 := @join r2423Packed 2423 r2423Den 2656 16 16 130 93 r2423G166 r2423G167
private theorem r2423S2688N20 : Budget r2423Packed 2423 r2423Den 2688 20 5 := @join r2423Packed 2423 r2423Den 2688 16 4 5 0 r2423G168 r2423G169
private theorem r2423S2304N64 : Budget r2423Packed 2423 r2423Den 2304 64 4 := @join r2423Packed 2423 r2423Den 2304 32 32 2 2 r2423S2304N32 r2423S2336N32
private theorem r2423S2368N64 : Budget r2423Packed 2423 r2423Den 2368 64 79 := @join r2423Packed 2423 r2423Den 2368 32 32 30 49 r2423S2368N32 r2423S2400N32
private theorem r2423S2432N64 : Budget r2423Packed 2423 r2423Den 2432 64 64 := @join r2423Packed 2423 r2423Den 2432 32 32 40 24 r2423S2432N32 r2423S2464N32
private theorem r2423S2496N64 : Budget r2423Packed 2423 r2423Den 2496 64 61 := @join r2423Packed 2423 r2423Den 2496 32 32 25 36 r2423S2496N32 r2423S2528N32
private theorem r2423S2560N64 : Budget r2423Packed 2423 r2423Den 2560 64 226 := @join r2423Packed 2423 r2423Den 2560 32 32 95 131 r2423S2560N32 r2423S2592N32
private theorem r2423S2624N64 : Budget r2423Packed 2423 r2423Den 2624 64 399 := @join r2423Packed 2423 r2423Den 2624 32 32 176 223 r2423S2624N32 r2423S2656N32
private theorem r2423S2304N128 : Budget r2423Packed 2423 r2423Den 2304 128 83 := @join r2423Packed 2423 r2423Den 2304 64 64 4 79 r2423S2304N64 r2423S2368N64
private theorem r2423S2432N128 : Budget r2423Packed 2423 r2423Den 2432 128 125 := @join r2423Packed 2423 r2423Den 2432 64 64 64 61 r2423S2432N64 r2423S2496N64
private theorem r2423S2560N128 : Budget r2423Packed 2423 r2423Den 2560 128 625 := @join r2423Packed 2423 r2423Den 2560 64 64 226 399 r2423S2560N64 r2423S2624N64
private theorem r2423S2304N256 : Budget r2423Packed 2423 r2423Den 2304 256 208 := @join r2423Packed 2423 r2423Den 2304 128 128 83 125 r2423S2304N128 r2423S2432N128
private theorem r2423S2560N148 : Budget r2423Packed 2423 r2423Den 2560 148 630 := @join r2423Packed 2423 r2423Den 2560 128 20 625 5 r2423S2560N128 r2423S2688N20
private theorem r2423S2304N404 : Budget r2423Packed 2423 r2423Den 2304 404 838 := @join r2423Packed 2423 r2423Den 2304 256 148 208 630 r2423S2304N256 r2423S2560N148
theorem r2423Part3 : Budget r2423Packed 2423 r2423Den 2304 404 838 := r2423S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
