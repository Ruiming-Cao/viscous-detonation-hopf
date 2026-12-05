import Round2uBatch2568Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2568G144 : Budget r2568Packed 2568 r2568Den 2304 16 1 := by decide +kernel
private theorem r2568G145 : Budget r2568Packed 2568 r2568Den 2320 16 1 := by decide +kernel
private theorem r2568G146 : Budget r2568Packed 2568 r2568Den 2336 16 1 := by decide +kernel
private theorem r2568G147 : Budget r2568Packed 2568 r2568Den 2352 16 1 := by decide +kernel
private theorem r2568G148 : Budget r2568Packed 2568 r2568Den 2368 16 1 := by decide +kernel
private theorem r2568G149 : Budget r2568Packed 2568 r2568Den 2384 16 25 := by decide +kernel
private theorem r2568G150 : Budget r2568Packed 2568 r2568Den 2400 16 16 := by decide +kernel
private theorem r2568G151 : Budget r2568Packed 2568 r2568Den 2416 16 24 := by decide +kernel
private theorem r2568G152 : Budget r2568Packed 2568 r2568Den 2432 16 14 := by decide +kernel
private theorem r2568G153 : Budget r2568Packed 2568 r2568Den 2448 16 13 := by decide +kernel
private theorem r2568G154 : Budget r2568Packed 2568 r2568Den 2464 16 6 := by decide +kernel
private theorem r2568G155 : Budget r2568Packed 2568 r2568Den 2480 16 10 := by decide +kernel
private theorem r2568G156 : Budget r2568Packed 2568 r2568Den 2496 16 15 := by decide +kernel
private theorem r2568G157 : Budget r2568Packed 2568 r2568Den 2512 16 20 := by decide +kernel
private theorem r2568G158 : Budget r2568Packed 2568 r2568Den 2528 16 20 := by decide +kernel
private theorem r2568G159 : Budget r2568Packed 2568 r2568Den 2544 16 28 := by decide +kernel
private theorem r2568G160 : Budget r2568Packed 2568 r2568Den 2560 16 31 := by decide +kernel
private theorem r2568G161 : Budget r2568Packed 2568 r2568Den 2576 16 18 := by decide +kernel
private theorem r2568G162 : Budget r2568Packed 2568 r2568Den 2592 16 68 := by decide +kernel
private theorem r2568G163 : Budget r2568Packed 2568 r2568Den 2608 16 53 := by decide +kernel
private theorem r2568G164 : Budget r2568Packed 2568 r2568Den 2624 16 68 := by decide +kernel
private theorem r2568G165 : Budget r2568Packed 2568 r2568Den 2640 16 83 := by decide +kernel
private theorem r2568G166 : Budget r2568Packed 2568 r2568Den 2656 16 80 := by decide +kernel
private theorem r2568G167 : Budget r2568Packed 2568 r2568Den 2672 16 70 := by decide +kernel
private theorem r2568G168 : Budget r2568Packed 2568 r2568Den 2688 16 4 := by decide +kernel
private theorem r2568G169 : Budget r2568Packed 2568 r2568Den 2704 4 0 := by decide +kernel
private theorem r2568S2304N32 : Budget r2568Packed 2568 r2568Den 2304 32 2 := @join r2568Packed 2568 r2568Den 2304 16 16 1 1 r2568G144 r2568G145
private theorem r2568S2336N32 : Budget r2568Packed 2568 r2568Den 2336 32 2 := @join r2568Packed 2568 r2568Den 2336 16 16 1 1 r2568G146 r2568G147
private theorem r2568S2368N32 : Budget r2568Packed 2568 r2568Den 2368 32 26 := @join r2568Packed 2568 r2568Den 2368 16 16 1 25 r2568G148 r2568G149
private theorem r2568S2400N32 : Budget r2568Packed 2568 r2568Den 2400 32 40 := @join r2568Packed 2568 r2568Den 2400 16 16 16 24 r2568G150 r2568G151
private theorem r2568S2432N32 : Budget r2568Packed 2568 r2568Den 2432 32 27 := @join r2568Packed 2568 r2568Den 2432 16 16 14 13 r2568G152 r2568G153
private theorem r2568S2464N32 : Budget r2568Packed 2568 r2568Den 2464 32 16 := @join r2568Packed 2568 r2568Den 2464 16 16 6 10 r2568G154 r2568G155
private theorem r2568S2496N32 : Budget r2568Packed 2568 r2568Den 2496 32 35 := @join r2568Packed 2568 r2568Den 2496 16 16 15 20 r2568G156 r2568G157
private theorem r2568S2528N32 : Budget r2568Packed 2568 r2568Den 2528 32 48 := @join r2568Packed 2568 r2568Den 2528 16 16 20 28 r2568G158 r2568G159
private theorem r2568S2560N32 : Budget r2568Packed 2568 r2568Den 2560 32 49 := @join r2568Packed 2568 r2568Den 2560 16 16 31 18 r2568G160 r2568G161
private theorem r2568S2592N32 : Budget r2568Packed 2568 r2568Den 2592 32 121 := @join r2568Packed 2568 r2568Den 2592 16 16 68 53 r2568G162 r2568G163
private theorem r2568S2624N32 : Budget r2568Packed 2568 r2568Den 2624 32 151 := @join r2568Packed 2568 r2568Den 2624 16 16 68 83 r2568G164 r2568G165
private theorem r2568S2656N32 : Budget r2568Packed 2568 r2568Den 2656 32 150 := @join r2568Packed 2568 r2568Den 2656 16 16 80 70 r2568G166 r2568G167
private theorem r2568S2688N20 : Budget r2568Packed 2568 r2568Den 2688 20 4 := @join r2568Packed 2568 r2568Den 2688 16 4 4 0 r2568G168 r2568G169
private theorem r2568S2304N64 : Budget r2568Packed 2568 r2568Den 2304 64 4 := @join r2568Packed 2568 r2568Den 2304 32 32 2 2 r2568S2304N32 r2568S2336N32
private theorem r2568S2368N64 : Budget r2568Packed 2568 r2568Den 2368 64 66 := @join r2568Packed 2568 r2568Den 2368 32 32 26 40 r2568S2368N32 r2568S2400N32
private theorem r2568S2432N64 : Budget r2568Packed 2568 r2568Den 2432 64 43 := @join r2568Packed 2568 r2568Den 2432 32 32 27 16 r2568S2432N32 r2568S2464N32
private theorem r2568S2496N64 : Budget r2568Packed 2568 r2568Den 2496 64 83 := @join r2568Packed 2568 r2568Den 2496 32 32 35 48 r2568S2496N32 r2568S2528N32
private theorem r2568S2560N64 : Budget r2568Packed 2568 r2568Den 2560 64 170 := @join r2568Packed 2568 r2568Den 2560 32 32 49 121 r2568S2560N32 r2568S2592N32
private theorem r2568S2624N64 : Budget r2568Packed 2568 r2568Den 2624 64 301 := @join r2568Packed 2568 r2568Den 2624 32 32 151 150 r2568S2624N32 r2568S2656N32
private theorem r2568S2304N128 : Budget r2568Packed 2568 r2568Den 2304 128 70 := @join r2568Packed 2568 r2568Den 2304 64 64 4 66 r2568S2304N64 r2568S2368N64
private theorem r2568S2432N128 : Budget r2568Packed 2568 r2568Den 2432 128 126 := @join r2568Packed 2568 r2568Den 2432 64 64 43 83 r2568S2432N64 r2568S2496N64
private theorem r2568S2560N128 : Budget r2568Packed 2568 r2568Den 2560 128 471 := @join r2568Packed 2568 r2568Den 2560 64 64 170 301 r2568S2560N64 r2568S2624N64
private theorem r2568S2304N256 : Budget r2568Packed 2568 r2568Den 2304 256 196 := @join r2568Packed 2568 r2568Den 2304 128 128 70 126 r2568S2304N128 r2568S2432N128
private theorem r2568S2560N148 : Budget r2568Packed 2568 r2568Den 2560 148 475 := @join r2568Packed 2568 r2568Den 2560 128 20 471 4 r2568S2560N128 r2568S2688N20
private theorem r2568S2304N404 : Budget r2568Packed 2568 r2568Den 2304 404 671 := @join r2568Packed 2568 r2568Den 2304 256 148 196 475 r2568S2304N256 r2568S2560N148
theorem r2568Part3 : Budget r2568Packed 2568 r2568Den 2304 404 671 := r2568S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
