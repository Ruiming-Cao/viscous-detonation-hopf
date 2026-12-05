import Round2uBatch1568Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1568G144 : Budget r1568Packed 1568 r1568Den 2304 16 1 := by decide +kernel
private theorem r1568G145 : Budget r1568Packed 1568 r1568Den 2320 16 1 := by decide +kernel
private theorem r1568G146 : Budget r1568Packed 1568 r1568Den 2336 16 1 := by decide +kernel
private theorem r1568G147 : Budget r1568Packed 1568 r1568Den 2352 16 1 := by decide +kernel
private theorem r1568G148 : Budget r1568Packed 1568 r1568Den 2368 16 1 := by decide +kernel
private theorem r1568G149 : Budget r1568Packed 1568 r1568Den 2384 16 1 := by decide +kernel
private theorem r1568G150 : Budget r1568Packed 1568 r1568Den 2400 16 1 := by decide +kernel
private theorem r1568G151 : Budget r1568Packed 1568 r1568Den 2416 16 1 := by decide +kernel
private theorem r1568G152 : Budget r1568Packed 1568 r1568Den 2432 16 1 := by decide +kernel
private theorem r1568G153 : Budget r1568Packed 1568 r1568Den 2448 16 1 := by decide +kernel
private theorem r1568G154 : Budget r1568Packed 1568 r1568Den 2464 16 1 := by decide +kernel
private theorem r1568G155 : Budget r1568Packed 1568 r1568Den 2480 16 1 := by decide +kernel
private theorem r1568G156 : Budget r1568Packed 1568 r1568Den 2496 16 1 := by decide +kernel
private theorem r1568G157 : Budget r1568Packed 1568 r1568Den 2512 16 1 := by decide +kernel
private theorem r1568G158 : Budget r1568Packed 1568 r1568Den 2528 16 1 := by decide +kernel
private theorem r1568G159 : Budget r1568Packed 1568 r1568Den 2544 16 1 := by decide +kernel
private theorem r1568G160 : Budget r1568Packed 1568 r1568Den 2560 16 1 := by decide +kernel
private theorem r1568G161 : Budget r1568Packed 1568 r1568Den 2576 16 1 := by decide +kernel
private theorem r1568G162 : Budget r1568Packed 1568 r1568Den 2592 16 1 := by decide +kernel
private theorem r1568G163 : Budget r1568Packed 1568 r1568Den 2608 16 1 := by decide +kernel
private theorem r1568G164 : Budget r1568Packed 1568 r1568Den 2624 16 1 := by decide +kernel
private theorem r1568G165 : Budget r1568Packed 1568 r1568Den 2640 16 1 := by decide +kernel
private theorem r1568G166 : Budget r1568Packed 1568 r1568Den 2656 16 1 := by decide +kernel
private theorem r1568G167 : Budget r1568Packed 1568 r1568Den 2672 16 1 := by decide +kernel
private theorem r1568G168 : Budget r1568Packed 1568 r1568Den 2688 16 1 := by decide +kernel
private theorem r1568G169 : Budget r1568Packed 1568 r1568Den 2704 4 0 := by decide +kernel
private theorem r1568S2304N32 : Budget r1568Packed 1568 r1568Den 2304 32 2 := @join r1568Packed 1568 r1568Den 2304 16 16 1 1 r1568G144 r1568G145
private theorem r1568S2336N32 : Budget r1568Packed 1568 r1568Den 2336 32 2 := @join r1568Packed 1568 r1568Den 2336 16 16 1 1 r1568G146 r1568G147
private theorem r1568S2368N32 : Budget r1568Packed 1568 r1568Den 2368 32 2 := @join r1568Packed 1568 r1568Den 2368 16 16 1 1 r1568G148 r1568G149
private theorem r1568S2400N32 : Budget r1568Packed 1568 r1568Den 2400 32 2 := @join r1568Packed 1568 r1568Den 2400 16 16 1 1 r1568G150 r1568G151
private theorem r1568S2432N32 : Budget r1568Packed 1568 r1568Den 2432 32 2 := @join r1568Packed 1568 r1568Den 2432 16 16 1 1 r1568G152 r1568G153
private theorem r1568S2464N32 : Budget r1568Packed 1568 r1568Den 2464 32 2 := @join r1568Packed 1568 r1568Den 2464 16 16 1 1 r1568G154 r1568G155
private theorem r1568S2496N32 : Budget r1568Packed 1568 r1568Den 2496 32 2 := @join r1568Packed 1568 r1568Den 2496 16 16 1 1 r1568G156 r1568G157
private theorem r1568S2528N32 : Budget r1568Packed 1568 r1568Den 2528 32 2 := @join r1568Packed 1568 r1568Den 2528 16 16 1 1 r1568G158 r1568G159
private theorem r1568S2560N32 : Budget r1568Packed 1568 r1568Den 2560 32 2 := @join r1568Packed 1568 r1568Den 2560 16 16 1 1 r1568G160 r1568G161
private theorem r1568S2592N32 : Budget r1568Packed 1568 r1568Den 2592 32 2 := @join r1568Packed 1568 r1568Den 2592 16 16 1 1 r1568G162 r1568G163
private theorem r1568S2624N32 : Budget r1568Packed 1568 r1568Den 2624 32 2 := @join r1568Packed 1568 r1568Den 2624 16 16 1 1 r1568G164 r1568G165
private theorem r1568S2656N32 : Budget r1568Packed 1568 r1568Den 2656 32 2 := @join r1568Packed 1568 r1568Den 2656 16 16 1 1 r1568G166 r1568G167
private theorem r1568S2688N20 : Budget r1568Packed 1568 r1568Den 2688 20 1 := @join r1568Packed 1568 r1568Den 2688 16 4 1 0 r1568G168 r1568G169
private theorem r1568S2304N64 : Budget r1568Packed 1568 r1568Den 2304 64 4 := @join r1568Packed 1568 r1568Den 2304 32 32 2 2 r1568S2304N32 r1568S2336N32
private theorem r1568S2368N64 : Budget r1568Packed 1568 r1568Den 2368 64 4 := @join r1568Packed 1568 r1568Den 2368 32 32 2 2 r1568S2368N32 r1568S2400N32
private theorem r1568S2432N64 : Budget r1568Packed 1568 r1568Den 2432 64 4 := @join r1568Packed 1568 r1568Den 2432 32 32 2 2 r1568S2432N32 r1568S2464N32
private theorem r1568S2496N64 : Budget r1568Packed 1568 r1568Den 2496 64 4 := @join r1568Packed 1568 r1568Den 2496 32 32 2 2 r1568S2496N32 r1568S2528N32
private theorem r1568S2560N64 : Budget r1568Packed 1568 r1568Den 2560 64 4 := @join r1568Packed 1568 r1568Den 2560 32 32 2 2 r1568S2560N32 r1568S2592N32
private theorem r1568S2624N64 : Budget r1568Packed 1568 r1568Den 2624 64 4 := @join r1568Packed 1568 r1568Den 2624 32 32 2 2 r1568S2624N32 r1568S2656N32
private theorem r1568S2304N128 : Budget r1568Packed 1568 r1568Den 2304 128 8 := @join r1568Packed 1568 r1568Den 2304 64 64 4 4 r1568S2304N64 r1568S2368N64
private theorem r1568S2432N128 : Budget r1568Packed 1568 r1568Den 2432 128 8 := @join r1568Packed 1568 r1568Den 2432 64 64 4 4 r1568S2432N64 r1568S2496N64
private theorem r1568S2560N128 : Budget r1568Packed 1568 r1568Den 2560 128 8 := @join r1568Packed 1568 r1568Den 2560 64 64 4 4 r1568S2560N64 r1568S2624N64
private theorem r1568S2304N256 : Budget r1568Packed 1568 r1568Den 2304 256 16 := @join r1568Packed 1568 r1568Den 2304 128 128 8 8 r1568S2304N128 r1568S2432N128
private theorem r1568S2560N148 : Budget r1568Packed 1568 r1568Den 2560 148 9 := @join r1568Packed 1568 r1568Den 2560 128 20 8 1 r1568S2560N128 r1568S2688N20
private theorem r1568S2304N404 : Budget r1568Packed 1568 r1568Den 2304 404 25 := @join r1568Packed 1568 r1568Den 2304 256 148 16 9 r1568S2304N256 r1568S2560N148
theorem r1568Part3 : Budget r1568Packed 1568 r1568Den 2304 404 25 := r1568S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
