import Round2uBatch2705Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2705G144 : Budget r2705Packed 2705 r2705Den 2304 16 1 := by decide +kernel
private theorem r2705G145 : Budget r2705Packed 2705 r2705Den 2320 16 1 := by decide +kernel
private theorem r2705G146 : Budget r2705Packed 2705 r2705Den 2336 16 1 := by decide +kernel
private theorem r2705G147 : Budget r2705Packed 2705 r2705Den 2352 16 1 := by decide +kernel
private theorem r2705G148 : Budget r2705Packed 2705 r2705Den 2368 16 1 := by decide +kernel
private theorem r2705G149 : Budget r2705Packed 2705 r2705Den 2384 16 3 := by decide +kernel
private theorem r2705G150 : Budget r2705Packed 2705 r2705Den 2400 16 3 := by decide +kernel
private theorem r2705G151 : Budget r2705Packed 2705 r2705Den 2416 16 3 := by decide +kernel
private theorem r2705G152 : Budget r2705Packed 2705 r2705Den 2432 16 3 := by decide +kernel
private theorem r2705G153 : Budget r2705Packed 2705 r2705Den 2448 16 4 := by decide +kernel
private theorem r2705G154 : Budget r2705Packed 2705 r2705Den 2464 16 3 := by decide +kernel
private theorem r2705G155 : Budget r2705Packed 2705 r2705Den 2480 16 3 := by decide +kernel
private theorem r2705G156 : Budget r2705Packed 2705 r2705Den 2496 16 3 := by decide +kernel
private theorem r2705G157 : Budget r2705Packed 2705 r2705Den 2512 16 3 := by decide +kernel
private theorem r2705G158 : Budget r2705Packed 2705 r2705Den 2528 16 4 := by decide +kernel
private theorem r2705G159 : Budget r2705Packed 2705 r2705Den 2544 16 8 := by decide +kernel
private theorem r2705G160 : Budget r2705Packed 2705 r2705Den 2560 16 7 := by decide +kernel
private theorem r2705G161 : Budget r2705Packed 2705 r2705Den 2576 16 6 := by decide +kernel
private theorem r2705G162 : Budget r2705Packed 2705 r2705Den 2592 16 9 := by decide +kernel
private theorem r2705G163 : Budget r2705Packed 2705 r2705Den 2608 16 9 := by decide +kernel
private theorem r2705G164 : Budget r2705Packed 2705 r2705Den 2624 16 20 := by decide +kernel
private theorem r2705G165 : Budget r2705Packed 2705 r2705Den 2640 16 20 := by decide +kernel
private theorem r2705G166 : Budget r2705Packed 2705 r2705Den 2656 16 18 := by decide +kernel
private theorem r2705G167 : Budget r2705Packed 2705 r2705Den 2672 16 29 := by decide +kernel
private theorem r2705G168 : Budget r2705Packed 2705 r2705Den 2688 16 305607 := by decide +kernel
private theorem r2705G169 : Budget r2705Packed 2705 r2705Den 2704 4 0 := by decide +kernel
private theorem r2705S2304N32 : Budget r2705Packed 2705 r2705Den 2304 32 2 := @join r2705Packed 2705 r2705Den 2304 16 16 1 1 r2705G144 r2705G145
private theorem r2705S2336N32 : Budget r2705Packed 2705 r2705Den 2336 32 2 := @join r2705Packed 2705 r2705Den 2336 16 16 1 1 r2705G146 r2705G147
private theorem r2705S2368N32 : Budget r2705Packed 2705 r2705Den 2368 32 4 := @join r2705Packed 2705 r2705Den 2368 16 16 1 3 r2705G148 r2705G149
private theorem r2705S2400N32 : Budget r2705Packed 2705 r2705Den 2400 32 6 := @join r2705Packed 2705 r2705Den 2400 16 16 3 3 r2705G150 r2705G151
private theorem r2705S2432N32 : Budget r2705Packed 2705 r2705Den 2432 32 7 := @join r2705Packed 2705 r2705Den 2432 16 16 3 4 r2705G152 r2705G153
private theorem r2705S2464N32 : Budget r2705Packed 2705 r2705Den 2464 32 6 := @join r2705Packed 2705 r2705Den 2464 16 16 3 3 r2705G154 r2705G155
private theorem r2705S2496N32 : Budget r2705Packed 2705 r2705Den 2496 32 6 := @join r2705Packed 2705 r2705Den 2496 16 16 3 3 r2705G156 r2705G157
private theorem r2705S2528N32 : Budget r2705Packed 2705 r2705Den 2528 32 12 := @join r2705Packed 2705 r2705Den 2528 16 16 4 8 r2705G158 r2705G159
private theorem r2705S2560N32 : Budget r2705Packed 2705 r2705Den 2560 32 13 := @join r2705Packed 2705 r2705Den 2560 16 16 7 6 r2705G160 r2705G161
private theorem r2705S2592N32 : Budget r2705Packed 2705 r2705Den 2592 32 18 := @join r2705Packed 2705 r2705Den 2592 16 16 9 9 r2705G162 r2705G163
private theorem r2705S2624N32 : Budget r2705Packed 2705 r2705Den 2624 32 40 := @join r2705Packed 2705 r2705Den 2624 16 16 20 20 r2705G164 r2705G165
private theorem r2705S2656N32 : Budget r2705Packed 2705 r2705Den 2656 32 47 := @join r2705Packed 2705 r2705Den 2656 16 16 18 29 r2705G166 r2705G167
private theorem r2705S2688N20 : Budget r2705Packed 2705 r2705Den 2688 20 305607 := @join r2705Packed 2705 r2705Den 2688 16 4 305607 0 r2705G168 r2705G169
private theorem r2705S2304N64 : Budget r2705Packed 2705 r2705Den 2304 64 4 := @join r2705Packed 2705 r2705Den 2304 32 32 2 2 r2705S2304N32 r2705S2336N32
private theorem r2705S2368N64 : Budget r2705Packed 2705 r2705Den 2368 64 10 := @join r2705Packed 2705 r2705Den 2368 32 32 4 6 r2705S2368N32 r2705S2400N32
private theorem r2705S2432N64 : Budget r2705Packed 2705 r2705Den 2432 64 13 := @join r2705Packed 2705 r2705Den 2432 32 32 7 6 r2705S2432N32 r2705S2464N32
private theorem r2705S2496N64 : Budget r2705Packed 2705 r2705Den 2496 64 18 := @join r2705Packed 2705 r2705Den 2496 32 32 6 12 r2705S2496N32 r2705S2528N32
private theorem r2705S2560N64 : Budget r2705Packed 2705 r2705Den 2560 64 31 := @join r2705Packed 2705 r2705Den 2560 32 32 13 18 r2705S2560N32 r2705S2592N32
private theorem r2705S2624N64 : Budget r2705Packed 2705 r2705Den 2624 64 87 := @join r2705Packed 2705 r2705Den 2624 32 32 40 47 r2705S2624N32 r2705S2656N32
private theorem r2705S2304N128 : Budget r2705Packed 2705 r2705Den 2304 128 14 := @join r2705Packed 2705 r2705Den 2304 64 64 4 10 r2705S2304N64 r2705S2368N64
private theorem r2705S2432N128 : Budget r2705Packed 2705 r2705Den 2432 128 31 := @join r2705Packed 2705 r2705Den 2432 64 64 13 18 r2705S2432N64 r2705S2496N64
private theorem r2705S2560N128 : Budget r2705Packed 2705 r2705Den 2560 128 118 := @join r2705Packed 2705 r2705Den 2560 64 64 31 87 r2705S2560N64 r2705S2624N64
private theorem r2705S2304N256 : Budget r2705Packed 2705 r2705Den 2304 256 45 := @join r2705Packed 2705 r2705Den 2304 128 128 14 31 r2705S2304N128 r2705S2432N128
private theorem r2705S2560N148 : Budget r2705Packed 2705 r2705Den 2560 148 305725 := @join r2705Packed 2705 r2705Den 2560 128 20 118 305607 r2705S2560N128 r2705S2688N20
private theorem r2705S2304N404 : Budget r2705Packed 2705 r2705Den 2304 404 305770 := @join r2705Packed 2705 r2705Den 2304 256 148 45 305725 r2705S2304N256 r2705S2560N148
theorem r2705Part3 : Budget r2705Packed 2705 r2705Den 2304 404 305770 := r2705S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
